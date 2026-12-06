# setup-apidly

[![License: Apache-2.0](https://img.shields.io/badge/license-Apache--2.0-blue.svg)](./LICENSE)
[![Docs](https://img.shields.io/badge/docs-apidly.com-informational)](https://apidly.com/docs)
[![OpenSSF Scorecard](https://api.securityscorecards.dev/projects/github.com/apidly-ltd/setup-apidly/badge)](https://securityscorecards.dev/viewer/?uri=github.com/apidly-ltd/setup-apidly)

![setup-apidly](./docs/social-preview.png)

GitHub Action that installs the [Apidly](https://apidly.com) CLI on a runner and, optionally, sets `APIDLY_API_KEY` for the steps that follow.
The download is verified against the published SHA-256 before anything is installed.

Works on `ubuntu-*`, `macos-*` and `windows-*` runners. Needs Node 18 or newer (preinstalled on GitHub-hosted runners).

## Usage

```yaml
- uses: apidly-ltd/setup-apidly@v1
  with:
    api-key: ${{ secrets.APIDLY_API_KEY }}
- run: apidly --version
```

## Inputs

| Name | Default | Description |
| --- | --- | --- |
| `version` | `latest` | CLI version, for example `0.1.58`. `latest` is resolved from https://apidly.com/downloads/latest.json. |
| `api-key` | empty | Optional API key. Masked in logs and exported as `APIDLY_API_KEY` for later steps in the job. |

## Outputs

| Name | Description |
| --- | --- |
| `version` | The installed CLI version. |

## Example workflow

Pin a version in CI so builds are repeatable, and run a deploy as a dry run on pull requests. See `apidly deploy --help` and
[apidly.com/docs](https://apidly.com/docs) for the exact commands and flags of your CLI version.

```yaml
name: apidly
on:
  pull_request:
  workflow_dispatch:
jobs:
  deploy-dry-run:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: apidly-ltd/setup-apidly@v1
        with:
          version: "0.1.58"
          api-key: ${{ secrets.APIDLY_API_KEY }}
      - name: Deploy (dry run)
        run: apidly deploy --dry-run
  price-check:
    runs-on: ubuntu-latest
    steps:
      - uses: apidly-ltd/setup-apidly@v1
        with:
          api-key: ${{ secrets.APIDLY_API_KEY }}
      - name: Check GPU prices
        run: apidly plans
```

## Security notes

- The archive is fetched over HTTPS from apidly.com/downloads and installed only if its SHA-256 matches the entry in `SHA256SUMS`; a mismatch fails the job.
- The `version` input must look like a version number; anything else fails before a download starts.
- `api-key` is masked and written only to the job environment. Always pass it from a repository or environment secret, never inline. Secrets are not available to workflows from forks.
- For stricter pinning, reference the action by full commit SHA instead of `@v1`.

See [SECURITY.md](./SECURITY.md) to report a vulnerability.

## License

Apache-2.0, see [LICENSE](./LICENSE). Contributions: [CONTRIBUTING.md](./CONTRIBUTING.md).

<!-- apidly-family -->
---

Part of [Apidly](https://apidly.com) by APIDLY LTD. Docs: [apidly.com/docs](https://apidly.com/docs). More open source: [CLI](https://github.com/apidly-ltd/apidly-cli) · [examples](https://github.com/apidly-ltd/apidly-examples) · [GPU benchmarks](https://github.com/apidly-ltd/apidly-gpu-benchmarks) · [LangChain, LlamaIndex, Vercel AI SDK](https://github.com/apidly-ltd/apidly-integrations) · [JavaScript SDK](https://github.com/apidly-ltd/apidly-js) · [MCP server](https://github.com/apidly-ltd/apidly-mcp) · [Python SDK](https://github.com/apidly-ltd/apidly-python) · [voice agent](https://github.com/apidly-ltd/apidly-voice-agent) · [GPU budget desk](https://github.com/apidly-ltd/gpu-budget-desk) · [n8n node](https://github.com/apidly-ltd/n8n-nodes-apidly) · [Terraform provider](https://github.com/apidly-ltd/terraform-provider-apidly).
