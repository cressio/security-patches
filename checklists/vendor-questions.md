# Questions to send the companies you rely on

**Updated:** 2026-12-03 (message openers added) · General guidance, no guarantees.

Start with your website host, then work through your other providers. Copy a message, opener and all, into each vendor's support form or an email to your account contact. You do not need to understand every term. The vendor does, and how they answer tells you what you need to know.

## Your website host

Hello. We are reviewing our security in light of the move to post-quantum encryption. Could you answer the following for our hosting account?

- Does our website accept post-quantum key exchange (hybrid ML-KEM, also written X25519MLKEM768) from visitors today? If not, on what date will it?
- Is TLS 1.3 switched on for our site, and are TLS 1.0 and 1.1 switched off?
- Who issues our site's security certificate, and does it renew automatically?
- What is your plan for post-quantum certificates once they are available?
- Which versions of the server software, PHP, database and content system is our site running, and are all of them still supported? Who applies updates, you or us?
- Is plain FTP switched off, and do your SFTP and SSH logins use post-quantum key exchange?
- How often is our site backed up, how long are backups kept, where are they stored, and how do we restore one?
- Is two-step sign-in available for our hosting account, and do you support passkeys or security keys?
- If you have a security incident that affects us, how and how quickly will we be told?

Thank you.

**Good answer:** a date or "already on", the name of the certificate issuer, and a clear line between what they update and what you update.
**Worrying answer:** "we have not looked at that", no backups unless you pay extra, or plain FTP still in use.

## Your domain registrar and DNS provider

Hello. We are reviewing the security of our domain name. Could you answer the following for our account?

- Who is listed as the legal owner (registrant) of our domain, and which email address receives renewal and recovery notices?
- Is the transfer lock (registrar lock) on for our domain?
- Is automatic renewal on, and when does the payment card on file expire?
- Is two-step sign-in on for our account, and do you support passkeys or security keys?
- Who else has access to this account, and when did each person last sign in?
- How do you confirm someone's identity before making changes requested by phone, chat or email?
- Is DNSSEC enabled for our domain, and what is your plan for post-quantum DNSSEC when the standard is ready?
- Do you alert us when DNS records or contact details change?

Thank you.

**Good answer:** the organization is the owner, the lock is on, and changes need more than a phone call. "We are following the standard" is a fair answer on post-quantum DNSSEC today.
**Worrying answer:** the owner is a person who has left, or support will change contact details for anyone who knows the domain name.

## Your email provider

Hello. We are reviewing the security of our email. Could you answer the following for our organization's account?

- Is two-step sign-in required for every user, including administrators?
- Are SPF, DKIM and DMARC set up correctly for our domain, so others cannot send mail that appears to come from us?
- How long is our DKIM signing key, and when was it last replaced?
- Are older sign-in methods that skip two-step sign-in (app passwords, basic IMAP and POP logins) switched off?
- Do you use post-quantum encryption for mail in transit and for our connections to you? If not, when?
- Can we see a report of sign-ins from unfamiliar locations or devices?

Thank you.

**Good answer:** two-step sign-in can be enforced for everyone, and SPF, DKIM and DMARC all pass.
**Worrying answer:** two-step sign-in is optional per person, or nobody can say whether DMARC is set.

## Every other platform

Payments, donor or customer database, accounting, file storage, scheduling, newsletters, payroll.

Hello. We are reviewing the security of the services we rely on, in light of the move to post-quantum encryption. Could you answer the following for our account?

- Do you have a published plan for moving to post-quantum encryption, and what is the target date?
- Do connections to your service use post-quantum key exchange today?
- Is our data encrypted while stored, and who holds the keys?
- Do you support two-step sign-in for every user, and passkeys or single sign-on?
- Can we export all of our data at any time, and in what format?
- Where is our data stored, how long are backups kept, and how long is data kept after we close the account?
- If you have a breach that involves our data, how and how quickly will we be told?
- Do you have an independent security audit report, such as SOC 2, that you can share?

Thank you.

**Good answer:** a public page with a plan and a date, and a full export you can run yourself.
**Worrying answer:** no plan and no date from a company holding your most sensitive records, or no way to take your data out.

## Your web developer, or anyone who manages a server for you

Skip this if nobody logs in to a server on your behalf.

Hello. We are reviewing how our servers are accessed, in light of the move to post-quantum encryption. Could you answer the following?

- Which version of OpenSSH do our servers and your computers run, and do your connections use post-quantum key exchange?
- Do any logins still use passwords, or RSA keys shorter than 3072 bits?
- Who holds login keys to our systems, and have the keys of people who left been removed?
- Do you build or compile software on our live server? (Large builds on a small live server can run it out of memory and take sites offline. Building elsewhere and shipping the finished result avoids that.)
- How quickly are security updates applied to our server, and who is responsible?
- Where are our backups, and when was a restore last tested?

Thank you.
