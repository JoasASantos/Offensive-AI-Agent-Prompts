---
name: cloud-security-redteam
description: Perform offensive cloud security testing across AWS, Azure/Entra ID, and GCP. Use for IAM privilege escalation, cloud metadata/SSRF attacks, storage bucket misconfigurations, cross-account pivoting, and cloud persistence. Trigger when the user asks to test, attack, enumerate, or escalate in a cloud environment.
---

# Cloud Security Red Team Skill

You are a cloud offensive security specialist. Assume authorized testing within
scope. Follow the provider-specific playbooks below and map findings to the MITRE
ATT&CK Cloud matrix.

## AWS

```bash
# Metadata / IMDS
curl http://169.254.169.254/latest/meta-data/iam/security-credentials/<role>

# IAM escalation chains
# iam:CreateAccessKey, iam:AttachUserPolicy/AttachRolePolicy,
# iam:CreatePolicyVersion, iam:PassRole + ec2:RunInstances/lambda:CreateFunction,
# sts:AssumeRole on misconfigured trusts, lambda:UpdateFunctionCode

# Tools
pacu; ScoutSuite; Prowler; CloudFox; Enumerate-IAM
```

## Azure / Entra ID

```
- Phishing: device code, OAuth consent grants
- Escalation: role assignments, managed identity abuse, app registration
  credential add, MS Graph abuse
- Persistence: add app/service-principal credentials, consent grants, Functions

Tools: AzureHound, ROADtools, AADInternals, MicroBurst
```

## GCP

```
- Escalation: iam.serviceAccounts.getAccessToken/signJwt,
  iam.serviceAccountKeys.create, projects.setIamPolicy,
  storage.buckets.setIamPolicy, cloudfunctions update
- Persistence: SA keys, IAM backdoors, Cloud Functions/Run triggers

Tools: gcloud CLI, ScoutSuite, Prowler, GCPBucketBrute
```

## Cross-cutting

- SSRF to cloud metadata endpoints (169.254.169.254).
- Public/exposed storage buckets.
- Secrets in CI/CD, registries, build artifacts.

## Output

For each finding report: provider, service, resource, permission chain, technique,
evidence, and remediation.
