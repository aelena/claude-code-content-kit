#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

usage() {
    echo "Usage: deploy.sh <portable|full> <target-directory>"
    echo ""
    echo "Modes:"
    echo "  portable  — Just the 17 custom commands (.claude/commands/)"
    echo "  full      — Commands + CLAUDE.md + rules + voice templates + directory structure"
    echo ""
    echo "Examples:"
    echo "  ./deploy.sh portable ~/my-content-project"
    echo "  ./deploy.sh full ~/my-content-project"
    exit 1
}

if [[ $# -lt 2 ]]; then
    usage
fi

MODE="$1"
TARGET="$2"

if [[ ! -d "$TARGET" ]]; then
    echo "Error: Target directory '$TARGET' does not exist."
    echo "Create it first: mkdir -p $TARGET"
    exit 1
fi

# Always deploy commands
echo "Deploying commands to $TARGET/.claude/commands/"
mkdir -p "$TARGET/.claude/commands"
cp "$SCRIPT_DIR"/commands/*.md "$TARGET/.claude/commands/"
echo "  ✓ 17 custom commands installed"

if [[ "$MODE" == "full" ]]; then
    echo "Deploying full configuration..."

    # CLAUDE.md at project root
    cp "$SCRIPT_DIR/full/CLAUDE.md" "$TARGET/CLAUDE.md"
    echo "  ✓ CLAUDE.md (content creation conventions)"

    # Settings
    cp "$SCRIPT_DIR/full/.claude/settings.json" "$TARGET/.claude/settings.json"
    echo "  ✓ .claude/settings.json (permissions)"

    # Rules
    mkdir -p "$TARGET/.claude/rules"
    cp "$SCRIPT_DIR/full/.claude/rules/content.md" "$TARGET/.claude/rules/content.md"
    cp "$SCRIPT_DIR/full/.claude/rules/short-form.md" "$TARGET/.claude/rules/short-form.md"
    echo "  ✓ .claude/rules/ (content + short-form writing rules)"

    # Voice profile template
    mkdir -p "$TARGET/voices"
    if [[ ! -f "$TARGET/voices/default.yaml" ]]; then
        cp "$SCRIPT_DIR/full/templates/voice-profile.yaml" "$TARGET/voices/default.yaml"
        echo "  ✓ voices/default.yaml (starter voice profile)"
        if [[ ! -f "$TARGET/voices/.active" ]]; then
            echo "default.yaml" > "$TARGET/voices/.active"
            echo "  ✓ voices/.active (default.yaml is the active voice)"
        fi
    else
        echo "  — voices/default.yaml already exists, skipping"
    fi

    # References directory
    mkdir -p "$TARGET/references"
    if [[ ! -f "$TARGET/references/README.md" ]]; then
        cp "$SCRIPT_DIR/full/references/README.md" "$TARGET/references/README.md"
        echo "  ✓ references/README.md (instructions)"
    else
        echo "  — references/README.md already exists, skipping"
    fi

    # Templates (only copy if targets don't exist)
    mkdir -p "$TARGET/templates"
    for template in content-brief.md series-plan.md; do
        if [[ ! -f "$TARGET/templates/$template" ]]; then
            cp "$SCRIPT_DIR/full/templates/$template" "$TARGET/templates/$template"
            echo "  ✓ templates/$template"
        else
            echo "  — templates/$template already exists, skipping"
        fi
    done

    # Create content directories
    mkdir -p "$TARGET/content/linkedin" "$TARGET/content/substack" "$TARGET/content/medium" "$TARGET/content/short-form"
    mkdir -p "$TARGET/drafts" "$TARGET/research" "$TARGET/briefs" "$TARGET/series"
    echo "  ✓ Created directories: content/{linkedin,substack,medium,short-form}/ drafts/ research/ briefs/ series/"

elif [[ "$MODE" == "portable" ]]; then
    echo "Portable mode — commands only. Done."
else
    echo "Error: Unknown mode '$MODE'. Use 'portable' or 'full'."
    exit 1
fi

echo ""
echo "Deployment complete. Open your project and run: claude"
echo ""
echo "Quick start:"
echo "  /voice create        — Set up your writing voice"
echo "  /ideate              — Brainstorm content ideas"
echo "  /draft <topic>       — Start writing"
