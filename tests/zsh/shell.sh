#!/usr/bin/env bash
set -eo pipefail
here=$(cd "$(dirname "$0")" && pwd)
repo=$(cd "$here/../.." && pwd)
auth=$(mktemp -d)
echo '{}' >"$auth/auth.json"
trap 'rm -rf "$auth"' EXIT
engine=${CONTAINER_ENGINE:-$(command -v podman || command -v docker)} || { echo "podman or docker is required" >&2; exit 1; }
export REGISTRY_AUTH_FILE="$auth/auth.json"
[[ ${engine##*/} != podman ]] || export DOCKER_CONFIG="$auth"

cache=(-v dotfiles-zsh-cache:/home/tester/.local/share)
[[ ${1:-} == --cold ]] && cache=()
"$engine" build -q -t dotfiles-zsh -f "$here/Containerfile" "$here" >/dev/null
"$engine" run --rm -it --init --hostname dotfiles-zsh -e TERM="${TERM:-xterm-ghostty}" \
  -v "$repo:/dotfiles:ro" ${cache[@]+"${cache[@]}"} \
  dotfiles-zsh /dotfiles/tests/zsh/entrypoint.sh zsh -l
