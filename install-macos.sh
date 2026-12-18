#!/bin/sh
# Install the portable pet into the current user's Codex home.
set -eu

replace=false
case "${1-}" in
  "") ;;
  --replace) replace=true ;;
  *) echo "Usage: sh install-macos.sh [--replace]" >&2; exit 2 ;;
esac
[ "$#" -le 1 ] || { echo "Too many arguments." >&2; exit 2; }

source_dir="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)/alien-codex-pet"
codex_dir="${CODEX_HOME:-$HOME/.codex}"
pets_dir="$codex_dir/pets"
pet_id=alien-codex-pet
target="$pets_dir/$pet_id"

for file in pet.json spritesheet.png; do
  [ -f "$source_dir/$file" ] || { echo "Missing package file: $file" >&2; exit 1; }
done

mkdir -p "$pets_dir"
lock="$codex_dir/.alien-codex-pet-install.lock"
if ! mkdir "$lock" 2>/dev/null; then
  echo "Another installation may be running. See the lock at $lock." >&2
  exit 1
fi
stage=
backup=
cleanup() {
  if [ -n "$stage" ]; then rm -rf -- "$stage"; fi
  rmdir "$lock" 2>/dev/null || true
}
trap cleanup EXIT
trap 'exit 130' INT TERM HUP

if [ -L "$target" ]; then
  echo "Refusing to replace a symbolic link: $target" >&2
  exit 1
fi

if [ -e "$target" ]; then
  if [ -d "$target" ] &&
     cmp -s "$source_dir/pet.json" "$target/pet.json" &&
     cmp -s "$source_dir/spritesheet.png" "$target/spritesheet.png"; then
    echo "Alien Codex Pet v5.2 is already installed at $target"
    exit 0
  fi
  if [ "$replace" != true ]; then
    echo "A different installation already exists at $target." >&2
    echo "Run again with --replace to back it up and install this release." >&2
    exit 1
  fi
fi

stage="$(mktemp -d "$codex_dir/.alien-pet-stage.XXXXXX")"
mkdir "$stage/$pet_id"
cp "$source_dir/pet.json" "$source_dir/spritesheet.png" "$stage/$pet_id/"

if [ -e "$target" ]; then
  mkdir -p "$codex_dir/pet-backups"
  backup="$(mktemp -d "$codex_dir/pet-backups/alien-codex-pet.XXXXXX")"
  mv -- "$target" "$backup/"
  echo "Previous installation backed up to: $backup/$pet_id"
fi
if ! mv -- "$stage/$pet_id" "$target"; then
  if [ -n "$backup" ] && [ ! -e "$target" ]; then
    mv -- "$backup/$pet_id" "$target"
    echo "Previous installation restored." >&2
  fi
  echo "Installation failed." >&2
  exit 1
fi

echo "Installed Alien Codex Pet v5.2 at: $target"
echo "Restart the desktop app or refresh Settings > Pets, then select Alien Codex Pet v5.2."
