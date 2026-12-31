################################################################################
# EKS Capabilities
################################################################################

locals {
  ack_pod_identity_association_arn = "${replace(module.eks.cluster_arn, ":cluster/", ":podidentityassociation/")}/*"

  ack_iam_policy_statements = {
    PodIdentityAssociationsOnCluster = {
      actions = [
        "eks:CreatePodIdentityAssociation",
        "eks:ListPodIdentityAssociations",
      ]
      resources = [module.eks.cluster_arn]
    }
    PodIdentityAssociations = {
      actions = [
        "eks:DeletePodIdentityAssociation",
        "eks:DescribePodIdentityAssociation",
        "eks:ListTagsForResource",
        "eks:TagResource",
        "eks:UntagResource",
        "eks:UpdatePodIdentityAssociation",
      ]
      resources = [local.ack_pod_identity_association_arn]
    }
    GetAssociatedRoles = {
      actions   = ["iam:GetRole"]
      resources = ["arn:aws:iam::${local.account_id}:role/*"]
    }
    PassRolesToPodIdentity = {
      actions   = ["iam:PassRole"]
      resources = ["arn:aws:iam::${local.account_id}:role/*"]
      condition = [{
        test     = "StringEquals"
        variable = "iam:PassedToService"
        values   = ["pods.eks.amazonaws.com"]
      }]
    }
  }
}

module "ack_capability" {
  source  = "terraform-aws-modules/eks/aws//modules/capability"
  version = "21.29.0"

  create = var.enable_ack

  type         = "ACK"
  cluster_name = module.eks.cluster_name

  iam_role_name            = "ack-${local.id}"
  iam_role_use_name_prefix = false

  iam_policy_statements = var.ack_iam_policy_arn == null ? local.ack_iam_policy_statements : null
  iam_role_policies     = var.ack_iam_policy_arn == null ? {} : { ack = var.ack_iam_policy_arn }

  tags = local.tags

  depends_on = [
    time_sleep.wait_after_karpenter
  ]
}

################################################################################
# Argo CD (AWS-managed EKS capability)
#
# The managed Argo CD server requires IAM Identity Center for authentication. The
# instance ARN is taken from var.argocd_capability.idc_instance_arn, or
# auto-discovered from the account/org Identity Center instance. Argo CD is
# publicly accessible unless argocd_capability.vpc_endpoint_ids is set.
data "aws_ssoadmin_instances" "this" {
  count = var.enable_argocd_capability && var.argocd_capability.idc_instance_arn == null ? 1 : 0
}

locals {
  argocd_idc_instance_arn = var.enable_argocd_capability ? (
    var.argocd_capability.idc_instance_arn != null
    ? var.argocd_capability.idc_instance_arn
    : try(data.aws_ssoadmin_instances.this[0].arns[0], null)
  ) : null
}

check "argocd_capability_idc" {
  assert {
    condition     = !var.enable_argocd_capability || local.argocd_idc_instance_arn != null
    error_message = "enable_argocd_capability is true but no IAM Identity Center instance ARN could be resolved. Set argocd_capability.idc_instance_arn, or ensure an Identity Center instance exists and the apply role has sso:ListInstances."
  }
}

module "argocd_capability" {
  source  = "terraform-aws-modules/eks/aws//modules/capability"
  version = "21.29.0"

  create = var.enable_argocd_capability

  type         = "ARGOCD"
  cluster_name = module.eks.cluster_name

  iam_role_name            = "argocd-${local.id}"
  iam_role_use_name_prefix = false

  configuration = {
    argo_cd = {
      aws_idc = {
        idc_instance_arn = local.argocd_idc_instance_arn
        idc_region       = var.argocd_capability.idc_region
      }
      namespace         = var.argocd_capability.namespace
      rbac_role_mapping = length(var.argocd_capability.rbac_role_mapping) > 0 ? var.argocd_capability.rbac_role_mapping : null
      # Public endpoint unless VPC endpoints are provided (setting vpc_endpoint_ids blocks public access).
      # Inner key stays vpce_ids: that's the upstream module's/AWS API's field name.
      network_access = length(var.argocd_capability.vpc_endpoint_ids) > 0 ? { vpce_ids = var.argocd_capability.vpc_endpoint_ids } : null
    }
  }

  iam_policy_statements = length(var.argocd_capability.iam_policy_statements) > 0 ? var.argocd_capability.iam_policy_statements : null

  tags = local.tags

  depends_on = [
    module.eks
  ]
}
