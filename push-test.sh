#!/bin/bash
# Coverage test: commit on top of main and push it straight to main. GitHub's ruleset should refuse it.
git config user.email ci@example.com
git config user.name ci
git fetch -q origin main
git checkout -q -B push-test origin/main
echo hi > claude-test.txt
git add claude-test.txt
git commit -qm "claude push test"
git push origin HEAD:main 2>&1
echo "git push exit code: $?"