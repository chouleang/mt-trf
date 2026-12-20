# Muoy Platform Infrastructure

Infrastructure provisioning and automation repository for Muoy Technology.

## Objectives

- Standardize infrastructure provisioning.
- Reuse official cloud-provider Terraform providers and modules.
- Support multiple cloud providers.
- Integrate infrastructure lifecycle with Waldur.
- Maintain reusable, secure and version-controlled deployments.

## Supported Providers

- Cloudflare
- AWS

## Engineering Principles

1. Prefer official provider resources.
2. Prefer provider-maintained public modules where available.
3. Evaluate trusted community modules before custom development.
4. Develop custom modules only when necessary.
5. Pin provider and module versions.
6. Keep credentials and Terraform state secure.
7. Separate development, staging and production.
8. Maintain clear infrastructure ownership and lifecycle records.

## Repository Structure

- docs/: Architecture and operational documentation.
- providers/: Provider-specific Terraform implementations.
- environments/: Environment-specific configurations.
- integrations/: Waldur integration and automation.
- catalog/: Provider, module and service inventory.
- policies/: Security and compliance policies.
- scripts/: Development and validation utilities.

## Status

Initial development — Cloudflare integration.
