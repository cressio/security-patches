# After the inventory: what to do next, without an IT team

**Updated:** 2026-12-03 · General guidance for small organizations, no guarantees. It does not replace advice specific to your systems or your legal obligations.

You have a list of the systems you rely on. Go through it one line at a time. Every line ends in one of three places: an action for you, a question for a vendor, or "fine for now".

## Start here: three moves, based on NSA guidance

1. **Inventory what you rely on.** Ask whoever runs your systems where cryptography protects your website, VPN, customer data and software updates. Include the systems your vendors run for you.
2. **Decide what moves first.** Sensitive data that has to stay private for years, and critical systems that are hard to replace or update.
3. **Put a migration plan on the calendar.** Ask vendors when they will support NIST's post-quantum standards. Name one person to own the plan, pilot the upgrades, and set dates for the highest-risk systems.

## The path for each item

- **You keep it running:** turn on automatic updates. If its maker no longer sends updates, schedule a replacement. Otherwise log it and recheck in 90 days.
- **A vendor keeps it running:** send the questions. If they have a plan and a date, log it and recheck in 90 days. If not, and it holds records that must stay private for years, move at the next renewal. Otherwise log it and recheck in 90 days.

## The steps, in order

1. **Sort the list by what each item holds.** Add a column: how long would it hurt if this became public? Donor and customer records, health details, payroll, legal files and bank access go to the top. A public events calendar goes to the bottom. Someone can record encrypted traffic today and unlock it years from now, so data that still matters in years goes first.
2. **Update everything you own, and turn on automatic updates.** Phones, computers, browsers, the office router, printers, and your website's software and plugins. The new encryption arrives through ordinary updates. If something no longer gets updates from its maker, give it a replacement date.
3. **Lock the doors you control today.** A password manager with a different password for each account. Two-step sign-in everywhere it is offered, starting with email, the domain registrar, the bank and the website admin; an authenticator app, passkey or security key beats a text message. Remove the logins of people who have left. Most break-ins at small organizations start with a stolen password or a fake email, and new encryption does nothing about either.
4. **Confirm who owns your domain name.** It should be registered to the organization, with a shared mailbox the organization controls as the contact. A domain held by a former staff member or an outside web designer is the most common way small organizations lose their website and email.
5. **Send the questions.** Use [vendor-questions.md](vendor-questions.md). Start with the vendors at the top of your sorted list.
6. **Record the answers and set the next check.** Add columns: date asked, what they said, date to ask again. Ninety days is a sensible gap. A vendor with no plan that also holds long-lived private records becomes a decision at the next renewal.
7. **Test one backup.** Pick one system that matters and restore something from its backup. A backup that has never been restored is a hope.

## How soon

| When | What |
|---|---|
| This week | Updates on, two-step sign-in on the four key accounts, domain ownership checked, questions sent |
| This month | Answers recorded, former staff removed, one backup restored as a test |
| This quarter | Unsupported devices replaced, a decision made on any vendor with no plan |
| Every 90 days | Ask again wherever the answer was "not yet", and add anything new to the list |
| After 2030 | NIST deprecates quantum-vulnerable public-key algorithms |
| After 2035 | NIST disallows them under its standards and guidelines ([NIST IR 8547](https://csrc.nist.gov/pubs/ir/8547/final)) |

## What you can skip

- Products sold as "quantum-proof". The upgrade comes through the software and services you already use.
- Changing every password because of this news. Change the reused and weak ones because they are reused and weak.
- Replacing working devices that still get updates. Updating them is enough.
