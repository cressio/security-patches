# Changelog

Newest first. Each entry matches the log at https://cressio.com/ai-cybersecurity.

## 2026-12-03

- Checklists updated: an opening line for each vendor message, three start moves based on NSA guidance, the per-item decision path, and NIST IR 8547 dates (deprecate after 2030, disallow after 2035).
- Added `checklists/after-inventory.md` and `checklists/vendor-questions.md`: what to do after listing your systems, and the questions to send each vendor, following the joint industry statement backing US guidance to move to post-quantum encryption.
- Added `patches/2026-12-03-ssh-post-quantum-key-exchange`: one SSH setting that makes connections prefer post-quantum key exchange. Requires OpenSSH 9.9 or newer on your computer.
- Noted: post-quantum SSH login keys need OpenSSH 10.6 on both ends. Few servers accept them yet, so this is readiness only. No patch.

## 2026-12-01

- Added `patches/2026-12-01-ssh-key-passphrases`: find SSH key files with no passphrase and add one.
