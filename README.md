# Veynorq Reconciliation Lite (v0.1.0)

A minimal, free, local Windows PowerShell trial of exact-key USD transaction reconciliation. It compares two small CSV exports and prints match statuses. No account, dependencies, upload, network connection, or modification of source files is required.

## Try it
1. Download the repository as a ZIP and extract it. Review the short script before running it.
2. Open PowerShell in the extracted directory.
3. Run `./reconcile-lite.ps1 -Left ./left.csv -Right ./right.csv | Format-Table -AutoSize`

The included synthetic example returns one match, one amount mismatch, one left-only and one right-only row. Both inputs preserve leading zeros. Left total USD 195.50; right total USD 190.50; right minus left = -5.00.

## Limits
- 1–10 rows per input, exactly two headers `id,amount` (UTF-8 CSV).
- IDs are exact and case-sensitive, with 1–64 ASCII letters, digits, underscore or hyphen.
- USD only; decimal amounts with up to 2 decimal places. Duplicate or invalid rows stop processing.
- No fuzzy matching, split settlements, currency conversion, refunds handling, Excel workbook editing, automated accounting, or production integrations. Review original records. This is an educational trial, not accounting or tax advice.

Do not publish real transaction details in GitHub issues. Use synthetic or redacted samples for demonstrations.

## Related paid services
If you need human-assisted processing of larger or more complicated datasets, Veynorq has two public Fiverr services with defined scope:
- [CSV reconciliation (from US$25)](https://www.fiverr.com/s/gvNk2ba)
- [Excel data cleaning (from US$15)](https://www.fiverr.com/s/qbj7Neg)

Purchases and communication take place on Fiverr, not GitHub.

Veynorq — Intelligence. Precision. Autonomy.

## Use
This original lightweight demonstration is available at no charge for evaluation and educational use. Public GitHub viewing and forking rights under GitHub's terms are unaffected. It is not the proprietary delivery toolkit; no paid product code, customer records, or internal infrastructure are included.


## Veynorq product catalog

Explore the [USD reconciliation Excel template](https://veynorq-command-center.pages.dev/?lang=en&utm_source=github#product-usd-excel) and other original digital tools in our [multilingual website](https://veynorq-command-center.pages.dev/?lang=en&utm_source=github#products). The website directs purchases to their official marketplace. GitHub launch coupon **VEYGIT10** gives 10% off the three listed Gumroad Excel templates through 2026-12-29 10:32 UTC; regular pricing resumes after expiration.
