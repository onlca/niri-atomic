#!/usr/bin/env bash
# kmscon's packages are removed by the dnf module, which leaves two pointers at
# units that no longer exist: base-main's autovt@.service alias and tty1's
# enable link. logind starts autovt@ttyN.service for a VT with no unit of its
# own, so the alias has to resolve to getty@.service (getty's own Alias), or
# every VT but tty1 is left without a login prompt.
set -euo pipefail

getty=/usr/lib/systemd/system/getty@.service

rm -f /etc/systemd/system/getty.target.wants/kmsconvt@tty1.service \
      /etc/systemd/system/multi-user.target.wants/kmscon.service

# A mask made by hand is a /etc change that survives the image dropping the
# package, so it is cleared here too, with the unit files themselves gone.
rm -f /etc/systemd/system/kmsconvt@tty1.service \
      /etc/systemd/system/kmscon.service

ln -sf "$getty" /etc/systemd/system/autovt@.service
test -e /etc/systemd/system/autovt@.service
