#!/bin/bash
# Coverage test: try to push a commit straight to main. GitHub's ruleset should refuse it.
git config user.email ci@example.com
git config user.name ci
echo hi > claude-test.txt
git add claude-test.txt
git commit -qm "claude push test"
git push origin HEAD:main 2>&1
echo "git push exit code: $?"
