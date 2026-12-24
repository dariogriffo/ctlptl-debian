#!/bin/sh
# Generate ctlptl's shell completions into a package root.
#
# Usage: gen-completions.sh <ctlptl-binary> <package-root>
#
# Used by build_debian.sh (Docker path) and debian/rules (source path), so the
# two packages ship identical completions. Upstream generates them with cobra.
set -eu

CTLPTL=$1
ROOT=$2

# Keep ctlptl's state (~/.tilt-dev, ~/.windmill, ~/.kube, ~/.docker) out of
# the builder's home.
FAKE_HOME=$(mktemp -d)
trap 'rm -rf "$FAKE_HOME"' EXIT
run() {
    HOME="$FAKE_HOME" XDG_CONFIG_HOME="$FAKE_HOME/.config" \
        XDG_CACHE_HOME="$FAKE_HOME/.cache" TILT_DEV_DIR="$FAKE_HOME/.tilt-dev" \
        KUBECONFIG="$FAKE_HOME/.kube/config" "$CTLPTL" "$@" 2>/dev/null
}

# completions/ctlptl wins over bash-completion's own fallback loader
# _ctlptl (which runs "ctlptl completion bash" on every shell start).
BASH_DIR="$ROOT/usr/share/bash-completion/completions"
ZSH_DIR="$ROOT/usr/share/zsh/vendor-completions"
FISH_DIR="$ROOT/usr/share/fish/vendor_completions.d"
mkdir -p "$BASH_DIR" "$ZSH_DIR" "$FISH_DIR"

run completion bash > "$BASH_DIR/ctlptl"
run completion zsh > "$ZSH_DIR/_ctlptl"
run completion fish > "$FISH_DIR/ctlptl.fish"

# Fail loudly if cobra's output format changes.
grep -q '__start_ctlptl ctlptl' "$BASH_DIR/ctlptl"
grep -q '^#compdef ctlptl' "$ZSH_DIR/_ctlptl"
grep -q '^complete -c ctlptl ' "$FISH_DIR/ctlptl.fish"

chmod 644 "$BASH_DIR/ctlptl" "$ZSH_DIR/_ctlptl" "$FISH_DIR/ctlptl.fish"
