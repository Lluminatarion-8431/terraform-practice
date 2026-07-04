# terraform-practice

First Terraform lab: the full resource lifecycle against the `hashicorp/local` provider — no cloud account required, all of the core mechanics.

## What this covers

- `init → plan → apply → destroy` on managed resources (`local_file`)
- Reading plan diffs before applying: `+` create, `~` update in place, `-/+` destroy-and-recreate, `-` destroy
- Forced replacement: `local_file`'s `id` is the SHA-1 of its content, so editing content defines a *different* resource — Terraform must replace it, not update it
- Outputs with resource references, provider version pinning (`~> 2.5`)

## Quick start

```bash
terraform init
terraform fmt -check && terraform validate
terraform plan
terraform apply
terraform destroy
```

## Key lesson: state

`terraform.tfstate` is how Terraform knows what it has already created — its memory, mapping configuration to real resource IDs. It is not the source of truth; reality is, which is why every `plan` starts by refreshing state to detect drift.

**State is never committed to version control.** It stores resource attributes in plaintext (potentially secrets) and is specific to one environment. Losing or mismanaging it leads to orphaned resources, duplicate creation attempts, or name collisions — recovery means `terraform import`. Real projects use a remote backend (e.g., S3 with state locking) so state is encrypted, versioned, and shared safely.

## Why `.terraform.lock.hcl` is committed

The lock file pins exact provider versions and hashes, making `terraform init` reproducible across machines and teammates. Versions are upgraded deliberately with `terraform init -upgrade` — never by accident. The `.terraform/` directory, by contrast, is just a local plugin cache and stays ignored.

---

Part of my network engineering → NetDevOps training track. Next lab: AWS VPC with subnet design in HCL.
