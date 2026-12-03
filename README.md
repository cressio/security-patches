# Cressio security patches

Free, small security fixes and checklists for owner/operators of small organizations, published as our team finds them in our own work.

The plain-language plan that goes with this repo, including a dated log of what changed and what to do about it, is at **https://cressio.com/ai-cybersecurity**.

## No guarantees

Everything here is provided as is, with no warranty of any kind (see [LICENSE](LICENSE)). These are the fixes we applied to our own systems, written up so others can use them. They are not advice specific to your systems or your legal obligations.

- Read a patch before you apply it, and make a backup of any file it changes.
- Test on one machine before rolling a change out.
- If someone manages your servers or website for you, send them the patch and let them apply it.

## What is here

| Path | What it is | Who it is for |
|---|---|---|
| [checklists/after-inventory.md](checklists/after-inventory.md) | The steps to take after you have listed your systems, in order, with a schedule | Anyone, no IT team needed |
| [checklists/vendor-questions.md](checklists/vendor-questions.md) | Copy-ready questions for your website host, domain registrar, email provider, other platforms and your web developer, with good and worrying answers | Anyone, no IT team needed |
| [patches/2026-12-03-ssh-post-quantum-key-exchange](patches/2026-12-03-ssh-post-quantum-key-exchange) | One line that makes SSH prefer post-quantum key exchange | Whoever logs in to servers with SSH |
| [patches/2026-12-01-ssh-key-passphrases](patches/2026-12-01-ssh-key-passphrases) | Find SSH key files that have no passphrase, and add one | Whoever logs in to servers with SSH |

New entries are listed in [CHANGELOG.md](CHANGELOG.md), newest first.

## Questions

If something here is wrong or out of date, open an issue. To talk it through with a person, book a free session at https://cressio.com/contact.
