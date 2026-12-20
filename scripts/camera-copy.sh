#!/usr/bin/env nix-shell
#! nix-shell -i bash --pure
#! nix-shell -p rclone

set -euo pipefail

# rclone copy "/run/media/$USER/OM SYSTEM/DCIM/100OMSYS" /mnt/nas/public/Camera/ --dry-run --verbose

rclone copy "/run/media/$USER/OM SYSTEM/DCIM/100OMSYS" /mnt/nas/public/Camera/ --progress --verbose
