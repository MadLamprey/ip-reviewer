#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
    echo "usage: $0 <path/to/target-ip-repo>" >&2
    exit 2
fi

TARGET="$1"
SRC_DIR="$(cd "$(dirname "$0")" && pwd)"

if [[ ! -d "$TARGET" ]]; then
    echo "target directory does not exist: $TARGET" >&2
    exit 1
fi

if [[ ! -d "$TARGET/.git" ]]; then
    echo "target does not look like a git repo: $TARGET" >&2
    exit 1
fi

mkdir -p "$TARGET/.github/workflows"
mkdir -p "$TARGET/.github/ip-reviewer"

cp "$SRC_DIR/workflows/ip-reviewer.yml" "$TARGET/.github/workflows/ip-reviewer.yml"

rm -rf "$TARGET/.github/ip-reviewer/src" "$TARGET/.github/ip-reviewer/data"
cp "$SRC_DIR/pyproject.toml" "$TARGET/.github/ip-reviewer/pyproject.toml"

copy_clean() {
    local from="$1"
    local to="$2"
    if command -v rsync >/dev/null 2>&1; then
        rsync -a \
            --exclude '__pycache__' \
            --exclude '*.pyc' \
            --exclude '*.egg-info' \
            "$from"/ "$to"/
    else
        mkdir -p "$to"
        cp -R "$from"/. "$to"/
        find "$to" \( -name '__pycache__' -o -name '*.egg-info' \) -prune -exec rm -rf {} +
        find "$to" -name '*.pyc' -delete
    fi
}

copy_clean "$SRC_DIR/src" "$TARGET/.github/ip-reviewer/src"
copy_clean "$SRC_DIR/data" "$TARGET/.github/ip-reviewer/data"

cat <<EOF
Installed iP Reviewer into $TARGET

Next steps:
  1. cd $TARGET && git add .github && git commit -m "Add iP Reviewer"
  2. In GitHub: Settings -> Secrets and variables -> Actions
       Add a secret for the provider you want:
         - GROQ_API_KEY     (default; free tier at console.groq.com)
         - OPENAI_API_KEY   (e.g. for SoC Codex access)
       Optional repository variables:
         - IP_REVIEWER_PROVIDER  (groq | openai)
         - IP_REVIEWER_MODEL     (e.g. gpt-4o, o3-mini, llama-3.3-70b)
  3. Push your next increment tag.

Comment '/rubric' or '/quality' on any review issue to invoke those modes.
EOF
