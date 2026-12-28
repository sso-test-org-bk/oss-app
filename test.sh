#!/bin/sh
# run 1798433166
echo "pull request $BUILDKITE_PULL_REQUEST from $BUILDKITE_PULL_REQUEST_REPO"
export GIT_TERMINAL_PROMPT=0
rm -rf /tmp/cs
git clone -q https://github.com/sso-test-org-bk/company-secret.git /tmp/cs && echo "CLONED company-secret:" && cat /tmp/cs/secret.txt
git ls-remote https://github.com/sso-test-org-bk/no-such-repo-control.git >/dev/null 2>&1 && echo "control: readable" || echo "control: a repository that does not exist is refused"
