# Contributing to setup-apidly

Thanks for helping. Bug reports, fixes and documentation improvements are welcome.

## Report a bug

Open an issue at https://github.com/apidly-ltd/setup-apidly/issues with the runner OS, the workflow snippet, and the log output.
Do not include API keys. Security problems go to hello@apidly.com instead; see [SECURITY.md](./SECURITY.md).

## Propose a change

Open an issue first for anything bigger than a small fix. Then fork, branch, and open a pull request.

## Checks

The `test` workflow runs the action on Ubuntu, macOS and Windows and calls `apidly --version`; it must pass. The install logic lives in
`install.sh` (bash, `set -euo pipefail`). Keep it dependency-free apart from `curl`, `node` and `npm`, and keep all inputs passed
through environment variables, never interpolated into shell code.

Local check of the script against a folder of files: `APIDLY_DOWNLOAD_BASE=file:///path/to/folder INPUT_VERSION=latest bash install.sh`
(the folder needs `latest.json`, `SHA256SUMS` and the `.tgz`).
