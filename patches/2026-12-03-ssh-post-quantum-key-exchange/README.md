# SSH: prefer post-quantum key exchange

**Published:** 2026-12-03 · **No guarantees** (see the repo [LICENSE](../../LICENSE))

## Why

When your computer connects to a server over SSH, the two sides first agree on a secret key for the session. Someone who records that traffic today could decrypt it later if the older method is ever broken. Newer OpenSSH versions support hybrid post-quantum methods that protect against that, but some systems, including macOS's built-in SSH as we found it, still choose an older method first.

This setting only changes the order of preference. A server that does not support the new methods falls back to what it uses now.

## Before you start

The setting names below must be known to your SSH program, or SSH will refuse to start. Check first:

```sh
ssh -V
ssh -Q kex | grep -E 'mlkem768x25519-sha256|sntrup761x25519-sha512'
```

You need OpenSSH 9.9 or newer, and the second command must print both names. If it does not, update your operating system or SSH first and stop here.

## The patch

Back up your SSH config, then add one line under `Host *` in `~/.ssh/config` (create a `Host *` block at the end of the file if there is none):

```sh
cp ~/.ssh/config ~/.ssh/config.bak-$(date +%Y%m%d) 2>/dev/null || true
```

```
Host *
    KexAlgorithms ^mlkem768x25519-sha256,sntrup761x25519-sha512,sntrup761x25519-sha512@openssh.com
```

The file [`ssh_config.snippet`](ssh_config.snippet) holds the same line.

## Check it worked

Connect to a server you use and look at the method chosen:

```sh
ssh -v you@your-server exit 2>&1 | grep 'kex: algorithm'
```

You want to see `mlkem768x25519-sha256` or `sntrup761x25519-sha512`. In our own testing, servers on OpenSSH 9.x and major git hosts switched with no change on the server side.

## Undo

Remove the line, or restore the backup.

## What this does not do

It does not change your login keys. Post-quantum login keys need OpenSSH 10.6 on both your computer and the server, and few servers accept them yet. Treat that as something to be ready for, not something to do today.
