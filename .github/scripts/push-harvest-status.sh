#!/usr/bin/env bash
set -euo pipefail

environment=$1
status_file=".github/harvest-status/${environment}.txt"

git config user.name 'github-actions[bot]'
git config user.email '41898282+github-actions[bot]@users.noreply.github.com'

# Base the status commit on the current branch tip, which may have moved during harvesting.
for attempt in 1 2 3; do
    git fetch --depth=1 origin "$GITHUB_REF"
    git switch --detach FETCH_HEAD

    mkdir -p "$(dirname "$status_file")"
    printf 'Last harvest attempt (UTC): %s\nStatus: %s\nWorkflow run: %s/%s/actions/runs/%s/attempts/%s\n' \
        "$(date -u +'%Y-%m-%dT%H:%M:%SZ')" "$HARVEST_STATUS" "$GITHUB_SERVER_URL" "$GITHUB_REPOSITORY" \
        "$GITHUB_RUN_ID" "$GITHUB_RUN_ATTEMPT" > "$status_file"
    git add -- "$status_file"
    if git diff --cached --quiet -- "$status_file"; then
        exit 0
    fi
    git commit -m "Record ${environment} harvest status" -- "$status_file"
    if git push origin "HEAD:$GITHUB_REF"; then
        exit 0
    fi
    echo "Push attempt $attempt failed." >&2
done

exit 1
