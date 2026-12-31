#!/usr/bin/env bash

set -euo pipefail

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$repo_dir"

for command in git gh; do
  if ! command -v "$command" >/dev/null 2>&1; then
    printf 'Error: required command not found: %s\n' "$command" >&2
    exit 1
  fi
done

branch="$(git branch --show-current)"
if [[ -z "$branch" ]]; then
  printf 'Error: cannot publish while in detached HEAD state.\n' >&2
  exit 1
fi

datestamp="$branch"
race_file="content/race/${datestamp}.md"
car_image="static/images/${datestamp}-car.png"

for file in "$race_file" "$car_image"; do
  if [[ ! -f "$file" ]]; then
    printf 'Error: required publish file not found: %s\n' "$file" >&2
    exit 1
  fi
done

git add -- "$race_file" "$car_image"
if git diff --cached --quiet -- "$race_file" "$car_image"; then
  printf 'Error: no changes to commit.\n' >&2
  exit 1
fi

git commit -m "new race" -- "$race_file" "$car_image"
git push --set-upstream origin "$branch"

pr_url="$(gh pr create --title "new race" --body "Adds the latest race updates.")"
printf 'Created pull request: %s\n' "$pr_url"
gh pr merge "$pr_url" --merge
