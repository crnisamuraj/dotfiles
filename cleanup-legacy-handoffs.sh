#!/usr/bin/env bash
set -euo pipefail

usage() {
    cat <<'EOF'
Usage: ./cleanup-legacy-handoffs.sh [--dry-run] [--target DIR]

Remove legacy per-model handoff files from your home directory that were
replaced by unified worker-handoffs files (install.sh never deletes
destination-only files).

  --dry-run     Show which legacy files exist without deleting anything.
  --target DIR  Clean an existing directory instead of $HOME.
  -h, --help    Show this help.
EOF
}

die() {
    printf 'Error: %s\n' "$*" >&2
    exit 1
}

target_dir=${HOME:-}
is_dry_run=0

while (($#)); do
    case "$1" in
        --dry-run)
            is_dry_run=1
            shift
            ;;
        --target)
            (($# >= 2)) && [[ -n $2 ]] || die '--target requires a directory.'
            target_dir=$2
            shift 2
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        *)
            die "Unknown argument: $1 (see --help)."
            ;;
    esac
done

[[ -n $target_dir && -d $target_dir ]] || die 'The target must be an existing directory.'

repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
target_dir=$(cd -- "$target_dir" && pwd -P)

case "$target_dir/" in
    "$repo_dir/"*) die 'The target cannot be the repository or a directory inside it.' ;;
esac

legacy_files=(
    '.codex/rules/terra-handoffs.md'
    '.config/opencode/rules/sonnet-handoffs.md'
    '.config/opencode/rules/terra-handoffs.md'
    '.copilot/instructions/sonnet-handoffs.instructions.md'
    '.copilot/instructions/terra-handoffs.instructions.md'
    '.gemini/config/plugins/personal-setup/rules/hydrogen-handoffs.md'
)

printf 'Target: %s\n' "$target_dir"

found=0
removed=0
skipped=0

for rel in "${legacy_files[@]}"; do
    dest="$target_dir/$rel"
    if [[ ! -e $dest && ! -L $dest ]]; then
        continue
    fi
    found=$((found + 1))
    if [[ -d $dest && ! -L $dest ]]; then
        printf 'Skipped (directory, not a file): %s\n' "$dest" >&2
        skipped=$((skipped + 1))
        continue
    fi
    if ((is_dry_run)); then
        printf 'Would remove: %s\n' "$dest"
    else
        rm -- "$dest"
        printf 'Removed: %s\n' "$dest"
        removed=$((removed + 1))
    fi
done

if ((found == 0)); then
    printf 'No legacy handoff files found.\n'
elif ((is_dry_run)); then
    printf 'Dry run complete: %d legacy file(s) would be removed.\n' "$((found - skipped))"
else
    printf 'Cleanup complete: %d removed, %d skipped.\n' "$removed" "$skipped"
fi
