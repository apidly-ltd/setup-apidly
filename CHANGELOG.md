# Changelog

All notable changes to this project are listed here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [1.0.0] - 2026-12-04

### Added
- Composite action that installs the Apidly CLI from apidly.com/downloads, verified against SHA256SUMS.
- `version` input (default `latest`, resolved from `latest.json`) and optional `api-key` input exported as a masked `APIDLY_API_KEY`.
- `version` output with the installed CLI version.
