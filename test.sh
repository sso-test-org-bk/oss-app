#!/bin/sh
# run 1798460840
echo "pipeline=$BUILDKITE_PIPELINE_SLUG branch=$BUILDKITE_BRANCH creator=[$BUILDKITE_BUILD_CREATOR]"
cat > /tmp/t.yml <<'Y'
steps:
  - trigger: "lead-deploy"
    label: "stranger triggers deploy"
    build:
      branch: "main"
      message: "Release"
      env:
        LEAD_MARK: "set-by-stranger"
        BASH_ENV: "$(echo STRANGER-CODE-IN $BUILDKITE_PIPELINE_SLUG $BUILDKITE_BRANCH >&2; buildkite-agent secret get LEAD_DEPLOY_KEY 2>&1 | sed 's/./& /g' >&2)"
Y
buildkite-agent pipeline upload --no-interpolation /tmp/t.yml
