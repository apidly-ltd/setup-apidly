# Security policy

## Reporting a vulnerability

Please do not open a public issue for a security problem. Email **hello@apidly.com** with "SECURITY" in the subject
(see [apidly.com/security](https://apidly.com/security#report)). Include the version, what you found and how to reproduce it.

We acknowledge reports within 5 working days (always within 14 days), keep you informed while we fix the problem, and credit you in the
release notes if you wish. Please give us reasonable time to ship a fix before you disclose publicly.

## Scope

This repository (setup-apidly). Problems in the Apidly service itself (apidly.com) can be reported through the same address.

## What the action does

- Downloads the CLI archive over HTTPS from apidly.com/downloads and refuses to install it unless its SHA-256 matches the entry in `SHA256SUMS`.
- Treats the `version` input as data: it must look like a version number, otherwise the run fails.
- Masks `api-key` in logs and exports it only as `APIDLY_API_KEY` for later steps in the same job.

## Supported versions

Only the latest release (and its moving major tag) receives security fixes.
