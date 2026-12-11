---
title: SSH Pub Key
homepage: https://webinstall.dev/ssh-pubkey
tagline: |
  Get your SSH public key.
---

### Files

These are the files / directories that are created and/or modified with this
install:

```text
~/.config/envman/PATH.env
~/.local/bin/ssh-pubkey
~/.ssh/id_ecdsa
~/.ssh/id_ecdsa.pub
~/Downloads/id_ecdsa.<USERNAME>.pub
```

## Cheat Sheet

> Your SSH Public Key is used for secure login from your laptop to servers and
> other network devices - such as Raspberry Pis, game consoles, and home cloud
> systems. The file public key _always_ ends in `.pub`.

`ssh-pubkey` will:

1. Use your existing SSH key (ecdsa, then ed25519, then RSA 3072+),
   or create a new ecdsa-sha2-nistp384 keypair if you don't have one
2. Copy your new or existing SSH Public Key to your `Downloads` folder
3. Print the location of the copied key, and its contents to the screen

The easiest way to get your SSH Public Key:

```sh
curl https://webi.sh/ssh-pubkey | sh
```

```text
~/Downloads/id_ecdsa.johndoe.pub:

ecdsa-sha2-nistp384 AAAA...[truncated]...== johndoe@MacBook-Air
```

The standard location for your SSH Public Key:

```sh
~/.ssh/id_ecdsa.pub
```

How to create an SSH Keypair if it doesn't already exist:

```sh
if [ -f "$HOME/.ssh/id_ecdsa" ];then
    ssh-keygen -t ecdsa -b 384 -f "$HOME/.ssh/id_ecdsa" -q -N ""
fi
```

How to copy your SSH Public Key to from its hidden folder to your `Downloads`
folder:

```sh
rsync -av "$HOME/.ssh/id_ecdsa.pub" \
    "$HOME/Downloads/id_ecdsa.$(id -u -n).pub"
```

How to print your public key to the Terminal:

```sh
cat "$HOME/Downloads/id_ecdsa.$(id -u -n).pub"
```
