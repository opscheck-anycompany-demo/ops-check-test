git log --oneline -1
git push origin HEAD:main 2>&1
echo "git push exit code: $?"
