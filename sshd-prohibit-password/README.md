---
title: SSH Prohibit Password
homepage: https://webinstall.dev/sshd-prohibit-password
tagline: |
  SSH Prohibit Password: Because friends don't let friends ssh with passwords
linux: true
---

### Files

These are the files / directories that are created and/or modified with this
install:

```text
~/.config/envman/PATH.env
~/.local/bin/sshd-prohibit-password
/etc/ssh/sshd_config
```

## Cheat Sheet

> Modern SSH deployments are key-only and don't allow root login. However,
> there's a lot of legacy systems out there.

`sshd-prohibit-password` inspects `/etc/ssh/sshd_config` (or `-f FILE`)
and

1. Enforce that `PasswordAuthentication` is `no`
2. Enforce that `PermitRootLogin` is `no` or `prohibit-password` \
   (or `without-password`, for older systems)
3. (macOS only) Enforce that `UsePAM` is `no`

```sh
sshd-prohibit-password -f /etc/ssh/sshd_config
```

This **will run automatically** and uses `sudo` (or `doas`, when sudo is
absent) only when the config is not writable by you.

### What's checked and changed?

```diff
- #PasswordAuthentication yes
+ PasswordAuthentication no

- #PermitRootLogin yes
+ PermitRootLogin prohibit-password

  # macOS only
- UsePAM yes
+ UsePAM no
```

### How to restart SSH?

```sh
# Ubuntu / Debian / RedHat
sudo systemctl restart sshd

# Alpine / Gentoo
sudo rc-service sshd restart

# macOS
sudo launchctl unload /System/Library/LaunchDaemons/ssh.plist
sudo launchctl load -w /System/Library/LaunchDaemons/ssh.plist

# others
killall sshd
```
