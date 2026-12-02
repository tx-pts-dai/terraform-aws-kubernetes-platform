# Changelog

All notable changes to this project will be documented in this file.

## [9.3.0](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v9.2.0...v9.3.0) (2026-12-02)

### Features

* **karpenter:** Bottlerocket 1.70.0, disable zram swap, set eviction threshold (FUM-4454) ([#345](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/345)) ([a75f0cd](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/a75f0cd5d3cb4c23ff1b2319767abc70b5c32cfc))

## [9.2.0](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v9.1.0...v9.2.0) (2026-11-30)

### Features

* CoreDNS Corefile with prefer_udp by default (FUM-4456) ([#342](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/342)) ([66d7a48](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/66d7a48fdc61c127c4fb44e47ef31fcdf213821f))

## [9.1.0](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v9.0.0...v9.1.0) (2026-11-25)

### Features

* configurable resources for EKS managed add-ons (FUM-4504) ([#341](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/341)) ([be94a4c](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/be94a4cae49a26f9c1c57265a8d2b1f2be5fa4d5))

## [9.0.0](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v8.8.0...v9.0.0) (2026-11-05)

### ⚠ BREAKING CHANGES

* the enable_kubecost variable is removed. Remove it from
the module call. If it was true, Terraform deletes the kubecost_kubecost
add-on on the next apply; move the cluster to the Helm chart in
fission-argocd (label enable-kubecost) before upgrading.

FUM-3347

* ci: pin tf-feature and tf-cleanup to their per-workflow tags

Signed-off-by: Alfredo <alfredo.gottardo@tx.group>

* ci: pin notify-slack to its per-workflow tag

Signed-off-by: Alfredo <alfredo.gottardo@tx.group>

### Features

* remove kubecost add-on and fix PR cluster cleanup (FUM-3347) ([#334](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/334)) ([6975bed](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/6975bede15a5e56312bfb54ba7209772e8bd6cb7)), closes [alekc/terraform-provider-kubectl#283](https://github.com/alekc/terraform-provider-kubectl/issues/283)

## [8.8.0](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v8.7.0...v8.8.0) (2026-10-29)

### Features

* update dependency bottlerocket-os/bottlerocket to v1.68.0 ([#307](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/307)) ([db720b4](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/db720b4cee162d94b0919daeb692e4660b3264f5))

## [8.6.0](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v8.5.0...v8.6.0) (2026-10-28)

### Features

* **karpenter:** tune image GC on default EC2NodeClass ([#325](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/325)) ([150f3f7](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/150f3f7106b2cba2ace4eb944cbcc07b5600634b))

## [8.5.0](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v8.4.1...v8.5.0) (2026-09-07)

### Features

* allowing eks logging tuning ([#318](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/318)) ([756fccf](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/756fccf6f1969f8640e18499facd77e1a8342100))

## [8.4.1](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v8.4.0...v8.4.1) (2026-08-28)

### Bug Fixes

* avoid error when eks.iam_role_additional_policies is unset ([#317](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/317)) ([96437b0](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/96437b0b292cc8ab80a5f3681ed14890e1486283))

## [8.4.0](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v8.3.0...v8.4.0) (2026-08-24)

### Features

* enabling kubecost as an EKS addon ([#314](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/314)) ([e0070c6](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/e0070c60725b906d1d17fd5c1c6b83f3c829a9d6))

## [8.3.0](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v8.2.0...v8.3.0) (2026-08-20)

### Features

* upgrading Karpenter version ([#313](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/313)) ([b8b1bd2](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/b8b1bd2cdeca838d9648c0a47964399767bf957a))

## [8.2.0](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v8.1.0...v8.2.0) (2026-07-03)

### Features

* add EKS Auto Mode with Karpenter coexistence and managed ArgoCD ([#292](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/292)) ([a54033b](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/a54033b1c52168d86f497e633f4ad0491a5ab561))

## [8.1.0](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v8.0.0...v8.1.0) (2026-07-02)

### Features

* **addons:** make efs csi driver installation optional ([#301](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/301)) ([1cf6e89](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/1cf6e8998d242384607d393515f0365e660fbadf))

## [8.0.0](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v7.0.1...v8.0.0) (2026-07-02)

### ⚠ BREAKING CHANGES

* default kubernetes_version is now 1.36; consumers pinned to
older module majors are unaffected, but upgrading requires stepping the
control plane through 1.36 and reviewing the version notes in the README.

### Features

* bump default kubernetes version to 1.36 ([#299](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/299)) ([b591d40](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/b591d4024c1c36cf2784837b975e5caf16cd1cb7))

## [7.0.1](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v7.0.0...v7.0.1) (2026-07-01)

### Bug Fixes

* align karpenter controller IAM policy with upstream module ([#298](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/298)) ([4199874](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/4199874a18a5a5a5a77dc94d629524955d28db64))

## [7.0.0](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v6.14.0...v7.0.0) (2026-06-30)

### ⚠ BREAKING CHANGES

* default kubernetes_version is now 1.35. Clusters on 1.34 are
upgraded in place on apply and cannot be skipped or rolled back. Note cgroup v1
is deprecated and 1.35 is the last release supporting containerd 1.x. Pin
kubernetes_version = "1.34" to defer.

* feat: bump karpenter to 1.13.0, pin bottlerocket AMI, add renovate tracking

- Upgrade karpenter helm chart/CRDs 1.10.0 -> 1.13.0
- Pin bottlerocket AMI alias to v1.62.1
- Add inline # renovate: github-releases markers for karpenter and the AMI
- Add a custom manager in renovate.json for the bottlerocket alias

* docs: move 1.35 upgrade notes out of manual CHANGELOG Unreleased section

CHANGELOG.md is managed by semantic-release; a manual Unreleased section
goes stale once the next release notes are prepended above it. Keep the
durable 1.35 upgrade caveats in the README and let semantic-release own
the changelog.

### Features

* bump default Kubernetes version to 1.35 ([#297](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/297)) ([02283df](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/02283df6580b2c5290661c1b2b3fc2b54136e412))

## [6.14.0](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v6.13.0...v6.14.0) (2026-06-29)

### Features

* adding efs driver ([#296](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/296)) ([f3456f5](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/f3456f514ce33ab54db3481e05a23110553f08db))

## [6.13.0](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v6.12.1...v6.13.0) (2026-06-15)

### Features

* allow reusing existing cluster IAM role and arbitrary access entries ([#293](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/293)) ([c8b3950](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/c8b3950f66225eebdeca10e971d74d5b2a6f9880))

## [6.12.1](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v6.12.0...v6.12.1) (2026-06-01)

### Bug Fixes

* **deps:** bump terraform-aws-modules for missing ec2:DescribeSecurityGroups ([#287](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/287)) ([29df42e](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/29df42eb74b8dc85299383ec1d239066711ed181)), closes [#646](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/646) [#61](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/61) [aws/amazon-vpc-cni-k8s#3705](https://github.com/aws/amazon-vpc-cni-k8s/issues/3705)

## [6.12.0](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v6.11.0...v6.12.0) (2026-04-14)

### Features

* add Backstage catalog-info.yaml ([#277](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/277)) ([3f645dc](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/3f645dcdb26e61f9abd51a241596ac2bd3459870))

## [6.11.0](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v6.10.0...v6.11.0) (2026-04-08)

### Features

* ecr pullthrough cache policy ([#280](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/280)) ([f24ec06](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/f24ec0678a24ab3dc50a95f827d7a3726d77ccfc))

## [6.10.0](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v6.9.0...v6.10.0) (2026-03-23)

### Features

* Bump module default Kubernetes version to 1.34 ([#274](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/274)) ([5738ef3](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/5738ef3da98a36c4c145134eb3a28f6270e82cfd))

## [6.9.0](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v6.8.0...v6.9.0) (2026-03-06)

### Features

* add ack capability ([#270](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/270)) ([7787f08](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/7787f08a5415e888652651b5648601b0d4c793e7))

## [6.8.0](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v6.7.0...v6.8.0) (2026-02-09)

### Features

* Add AssumeRole permissions to the external secrets role ([#269](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/269)) ([c76d4ab](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/c76d4ab70c4c01bad24adb0e4a89c03117639fc0))

## [6.7.0](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v6.6.2...v6.7.0) (2026-01-19)

### Features

* chore(deps): update terraform minor / patch updates ([#265](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/265)) ([2299507](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/22995076db3bb7e2383ba0eb4591c901fa1ee31f))

## [6.6.2](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v6.6.1...v6.6.2) (2025-12-09)

### Bug Fixes

* **argocd:** use static cluster name to prevent dependency issues ([#263](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/263)) ([b356f5f](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/b356f5fc0331c1432b0730f3e5fae320d5916629))

## [6.6.1](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/compare/v6.6.0+1.33...v6.6.1) (2025-12-03)

### Bug Fixes

* allow custom settings for default addons ([#260](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/issues/260)) ([315aa1d](https://github.com/tx-pts-dai/terraform-aws-kubernetes-platform/commit/315aa1df2f9fb70fb1e3f025ec6f28be30a318fa))

# v6.0.0

**Breaking Changes:**

- **Helm Provider Version**: The Helm provider version has been updated to `3.0.2`.
- **Addons Module Removed**: The entire addons module has been removed. All Kubernetes addons must now be installed and managed externally.
- **Simplified Examples**: Removed `simple` and `disable-addons` examples as they are no longer relevant with the addons module removal.

# v5.0.0

**Breaking Changes:**

- **Addons Module Disabled**: Kubernetes resources have been disabled and will be uninstalled. They're required to be installed externally. IRAS Roles will be removed in the next major version.
- **Reloader Module Removed**: The Reloader module has been removed. It's required to be installed externally.
- **Downscaler Module Removed**: The Downscaler module has been removed. It's required to be installed externally.
- **Metrics Server Removed**: The Metrics Server has been removed. It's required to be installed externally.

**Features:**

- Pod Identity Roles enabled by default
- EKS Addons submodule added to support managed addons after Karpenter Resources have been created

# v4.0.0

**Breaking Changes:**

- **AWS Provider Version**: The AWS provider version has been updated to `6.9.0`

# v3.0.0

**Breaking Changes:**

- **VPC Configuration Structure**: The `vpc` variable type has been changed from `any` to a typed object with specific fields:
  ```hcl
  vpc = {
    vpc_id          = optional(string)
    vpc_cidr        = optional(string)
    private_subnets = optional(list(string))
    intra_subnets   = optional(list(string))
  }
  ```

- **Network Module Integration**: The network module has been refactored with cleaner separation of concerns
  - VPC provisioning is now controlled by the `create_vpc` variable in the network module
  - When using an existing VPC, pass configuration through the `vpc` variable only
  - Removed complex VPC lookup logic from main.tf

- **Karpenter Configuration Simplified**: The `karpenter` variable now only contains `subnet_cidrs`
  ```hcl
  karpenter = {
    subnet_cidrs = optional(list(string), [])
  }
  ```

- **IAM Role Name Changes**: Shortened IAM role names to prevent AWS character limit issues
  - AWS Load Balancer Controller role prefix: `aws-load-balancer-controller-` → `lb-controller-`

**New Features:**

- **Timestamp ID Control**: Added `enable_timestamp_id` variable (default: `true`)
  - Set to `false` to disable timestamp-based ID generation for predictable resource naming
  - When disabled, `stack_name` equals `name` without timestamp suffix

- **SSO Admin Auto-Discovery Control**: Added `enable_sso_admin_auto_discovery` variable (default: `true`)
  - Controls automatic discovery of AWS SSO admin roles
  - When `false`, only explicitly defined `cluster_admins` are used
  - Ensures consistent behavior between CI and local environments

**Bug Fixes:**

- **SSM Module**: Fixed duplicate object key errors in parameter lookup
  - Added ellipsis operator to handle multiple parameters with same names
- **Karpenter Dependencies**: Fixed dependency chain for proper resource creation order
  - Added explicit dependency on `karpenter_crd` in karpenter release

**Migration Guide:**

Update VPC configuration:
```hcl
# Old
vpc = {
  enabled = true
  vpc_id = "vpc-123"
  # ... other complex fields
}

# New
vpc = {
  vpc_id          = "vpc-123"
  vpc_cidr        = "10.0.0.0/16"
  private_subnets = ["subnet-1", "subnet-2"]
  intra_subnets   = ["subnet-3", "subnet-4"]
}
```

Control timestamp generation:
```hcl
# Disable for predictable naming
enable_timestamp_id = false
```

Control SSO discovery:
```hcl
# Disable auto-discovery in CI
enable_sso_admin_auto_discovery = false
cluster_admins = {
  cicd = {
    role_name = "cicd-iac"
  }
}
```

# v2.2.0+1.32.0

**Breaking Changes:**

- Karpenter helm release and Karpenter Resources inputs have been moved to dedicated variables.

```yaml
karpenter_helm_values = [
  <<-EOT
  replicas: 1
  EOT
]

karpenter_helm_set = [
  {
    name = "replicas"
    value = 1
  }
]

karpenter_resources_helm_values = [
  <<-EOT
  ec2NodeClasses:
    blockDeviceMappings:
      - deviceName: /dev/xvda
        ebs:
          volumeSize: 80Gi
          volumeType: gp3
          encrypted: true
  EOT
]

karpenter_resources_helm_set = [
  {
    name = "ec2NodeClasses.blockDeviceMappings[0].deviceName"
    value = "/dev/xvda"
  },
  {
    name = "ec2NodeClasses.blockDeviceMappings[0].ebs.volumeSize"
    value = 80
  },
  {
    name = "ec2NodeClasses.blockDeviceMappings[0].ebs.volumeType"
    value = "gp3"
  },
  {
    name = "ec2NodeClasses.blockDeviceMappings[0].ebs.encrypted"
    value = true
  }
]
```

- ArgoCD variable type changed from any to object.

```hcl
variable "argocd" {
  description = "Argo CD configurations"
  type = object({
    # Hub specific
    enable_hub        = optional(bool, false)
    namespace         = optional(string, "argocd")
    hub_iam_role_name = optional(string, "argocd-controller")

    helm_values = optional(list(string), [])
    helm_set = optional(list(object({
      name  = string
      value = string
    })), [])

    # Spoke specific
    enable_spoke = optional(bool, false)

    hub_iam_role_arn  = optional(string, null)
    hub_iam_role_arns = optional(list(string), null)

    # Common
    tags = optional(map(string), {})
  })
  default = {}
}
```


# v2.0.0+1.32.0

**Breaking Changes:**

- Setting disk size via the karpenter variable is now deprecated. Use the karpenter_resources variable instead.

```
karpenter = {
  ...
  data_volume_size = 80Gi
  ...
}
```

Use the karpenter_resources variable instead.

```
karpenter = {
  ...
  karpenter_resources = {
    ...
    ec2NodeClasses:
      blockDeviceMappings:
        - deviceName: /dev/xvda
          ebs:
            volumeSize: 80Gi
            volumeType: gp3
            encrypted: true
      }
    }
  }
  ...
}
```

- Patching Helm Chart annotations - these need to be added to the root modules and then removed.
```
# These annotations allow the new helm chart to own the resources
resource "kubernetes_annotations" "karpenter_ec2_node_class" {
  api_version = "karpenter.k8s.aws/v1"
  kind        = "EC2NodeClass"
  metadata {
    name = "default"
  }
  annotations = {
    "meta.helm.sh/release-name" = "karpenter-resources"
  }

  force = true

  lifecycle {
    ignore_changes = all
  }
}

resource "kubernetes_annotations" "karpenter_node_pool" {
  api_version = "karpenter.sh/v1"
  kind        = "NodePool"
  metadata {
    name = "default"
  }
  annotations = {
    "meta.helm.sh/release-name" = "karpenter-resources"
  }

  force = true

  lifecycle {
    ignore_changes = all
  }
}
```
