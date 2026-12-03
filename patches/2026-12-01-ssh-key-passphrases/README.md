# SSH: find key files with no passphrase, and add one

**Published:** 2026-12-01 · **No guarantees** (see the repo [LICENSE](../../LICENSE))

## Why

An SSH key file is a login. Credential-stealing malware, including malicious packages slipped into public code libraries, copies these files off computers. A key file with no passphrase works for whoever has the copy. A key file with a passphrase is useless on its own.

## Find them

```sh
sh find-keys-without-passphrase.sh            # checks ~/.ssh
sh find-keys-without-passphrase.sh /some/dir  # or another folder
```

It prints file names only and changes nothing.

## Add a passphrase

First check what uses the key. A key used by an unattended job (a backup, a sync, a scheduled script) may stop that job if it suddenly needs a passphrase. Fix those separately, for example with a key that is allowed to do only that one job.

For a key you use yourself:

```sh
cp ~/.ssh/KEYNAME ~/.ssh/KEYNAME.bak   # back it up first
ssh-keygen -p -f ~/.ssh/KEYNAME        # asks for a new passphrase
```

On a Mac, store the passphrase in the Keychain so you are not asked every time:

```sh
ssh-add --apple-use-keychain ~/.ssh/KEYNAME
```

and add these under the matching `Host` in `~/.ssh/config`:

```
    AddKeysToAgent yes
    UseKeychain yes
```

Once the new passphrase works, delete the `.bak` copy.

## Also worth doing

- Remove keys you no longer use, both from your computer and from the servers that accept them.
- Remove the keys of people who have left from every server and service.
- Replace RSA keys shorter than 3072 bits.
