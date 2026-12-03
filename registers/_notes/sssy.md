[]{#sysi-sssy}

Contacts and services in the **primary sector** (general practice, practising
specialists, physiotherapy etc.). As with LPR, the register is split over time:
`sysi` covers the older years, `sssy` the newer. Join via `pnr`. Use it for e.g.
GP/specialist contacts, screening or vaccinations billed in primary care. Key
fields are named the same in both, but the two registers do not carry an
identical column set, so verify with `colnames()`. They overlap in 2005: both
report that year, so reading both without picking a source double-counts it.

**When the register was described in 2011, no validation studies had been
reported.** Coverage is assumed to be high because registration is tied to the
provider's reimbursement, but that is an inference, not a measured validity, and sysi/sssy
record almost no clinical information to begin with. Treat diagnoses and
reasons for contact with more caution than in registers that do have published
validation studies. See [Sahl Andersen et al.
2011](https://doi.org/10.1177/1403494810394718), "The Danish National Health
Service Register", *Scand J Public Health* 39(Suppl 7):34-37.

**How to read the register.** Use the six-digit `speciale`, which is the
provider's two-digit specialty (`spec2`) followed by a four-digit service code.
The same wording, for example "Konsultation", appears under many specialties,
so a service code is only meaningful together with its specialty ([DST,
SPECIALE](https://www.dst.dk/da/Statistik/dokumentation/Times/sygesikringsstatistik/speciale)). `bruhon` is the fee the provider
received from the public insurance. It leaves out what the patient pays, so it
is public expenditure and not the total cost ([DST,
BRUHON](https://www.dst.dk/da/Statistik/dokumentation/Times/sygesikringsstatistik/bruhon)).
It also leaves out general practitioners' basic and practice fees per listed
patient, and from 2018 the chronic-care fee, so costs of general practice from
`bruhon` are too low ([Healthcare costs](../healthcare-costs.qmd#sources)).

**What is not in it.** The register holds services supported by the public
health insurance and given by general practitioners, specialists, dentists,
physiotherapists, chiropractors, podiatrists and psychologists
([Sundhedsdatastyrelsen, SSR documentation](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=10)). Services settled outside
the insurance system are not there (see foot therapy in the table below). From 2005 DST removed
records without public subsidy (a gross fee of 0), mostly physiotherapy and
dental care ([DST, Lægebesøg, statistical processing](https://www.dst.dk/da/Statistik/dokumentation/statistikdokumentation/laegebesoeg/statistisk-behandling)).

<details>
<summary>Breaks and gaps in contacts, fees and persons</summary>

::: {.ref-table}

| What | When | Source |
| --- | --- | --- |
| DST's definition of a contact changed over time, and DST names a break especially between the years before 2005 and 2005 onwards (our translation). The services themselves have no break ([Sundhedsdatastyrelsen, register declaration](https://cdn1.gopublic.dk/sundhedsdatastyrelsen/media/15928/Registerdeklaration%20Sygesikringsregisteret.pdf)): the break is in how DST counts contacts. | Before 2005 and from 2005 | [DST, KONTAKTAGG](https://www.dst.dk/da/Statistik/dokumentation/Times/sygesikringsstatistik/kontaktagg) |
| In radiology (05) and foot therapy (54, 55, 59, 60) only one service per person per treatment date can be a contact. | From 2021 | [DST, KONTAKT](https://www.dst.dk/da/Statistik/dokumentation/Times/sygesikringsstatistik/kontakt) |
| DST reviewed which services count as a contact and replaced 2021 to 2023 with quality-improved source data on 21 August 2025, so an extract delivered before that date may count differently. DST's text on Lægebesøg gives the review as 2021 to 2024. | 2021 to 2023 | [DST register history for SSSY](https://www.dst.dk/extranet/ForskningVariabellister/Registerhistorik/SSSY.html), [DST, Lægebesøg](https://www.dst.dk/da/Statistik/dokumentation/statistikdokumentation/laegebesoeg/sammenlignelighed) |
| No agreement for foot therapy, and most of the fee was settled outside the insurance system, so it is missing from the data. | June 2005 to June 2011 | [DST, KONTAKTAGG](https://www.dst.dk/da/Statistik/dokumentation/Times/sygesikringsstatistik/kontaktagg) |
| Blood tests from general practitioners in the Capital Region went to Region Hovedstaden's hospitals, so laboratory contacts fall sharply there. | 1 January 2016 | [DST, SPEC2](https://www.dst.dk/da/Statistik/dokumentation/Times/sygesikringsstatistik/spec2) |
| General practitioners' chronic care fee is paid manually and the services it covers are not registered, so consultations are counted only for patients not on that fee, and the fee is missing from `bruhon`. | From 2018 | [DST, Lægebesøg](https://www.dst.dk/da/Statistik/dokumentation/statistikdokumentation/laegebesoeg/sammenlignelighed) |
| Children under 16 got their own health insurance card on 1 January 1996, fully in place in 1997. Before, their services were registered under a parent's CPR-number (DST marks these rows `barnmak` = 1). | Before 1996 | [Sundhedsdatastyrelsen, register declaration](https://cdn1.gopublic.dk/sundhedsdatastyrelsen/media/15928/Registerdeklaration%20Sygesikringsregisteret.pdf), [DST, BARNMAK](https://www.dst.dk/da/Statistik/dokumentation/Times/sygesikringsstatistik/barnmak) |
| `bruhon` is in øre for 1990 to 2004 and in whole kroner from 2005. | 1990 to 2004, 2005 on | [DST, BRUHON](https://www.dst.dk/da/Statistik/dokumentation/Times/sygesikringsstatistik/bruhon) |
| A wrong report is corrected by a new report with a negative number of services that cancels the earlier one. | All years | [Sundhedsdatastyrelsen](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=10) |

:::

</details>

<details>
<summary>Reimbursed care outside general practice</summary>

`spec2` separates the provider groups. Use the six-digit `speciale` within each of them.

::: {.ref-table}

| Provider group (`spec2`) | What to keep in mind | Source |
| --- | --- | --- |
| Dentists and dental hygienists (50, 49) | Patients usually pay part of the fee, and that part is not in `bruhon`. DST describes a dental contact in two ways: the first visit with an examination in a course of treatment, or consultations and examinations including preventive treatment. Contacts fell 22 per cent in 2013 when the subsidy for scaling was narrowed. | [DST, BRUHON](https://www.dst.dk/da/Statistik/dokumentation/Times/sygesikringsstatistik/bruhon), [DST, KONTAKTAGG](https://www.dst.dk/da/Statistik/dokumentation/Times/sygesikringsstatistik/kontaktagg), [DST, Lægebesøg](https://www.dst.dk/da/Statistik/dokumentation/statistikdokumentation/laegebesoeg/statistisk-behandling), [DST, Lægebesøg, comparability](https://www.dst.dk/da/Statistik/dokumentation/statistikdokumentation/laegebesoeg/sammenlignelighed) |
| Physiotherapy (51, 61, 62, and 57, 65 for riding physiotherapy) | Training is often given in groups, and each person's training counts as one contact. DST calls the contact count uncertain. | [DST, KONTAKT](https://www.dst.dk/da/Statistik/dokumentation/Times/sygesikringsstatistik/kontakt) |
| Psychology (63) | DST calls the contact count uncertain. Some service codes were counted as contacts only from 2012, and in December 2017 DST added about 90,000 contacts (25 per cent) to 2011. | [DST, KONTAKT](https://www.dst.dk/da/Statistik/dokumentation/Times/sygesikringsstatistik/kontakt), [DST, Lægebesøg](https://www.dst.dk/da/Statistik/dokumentation/statistikdokumentation/laegebesoeg/sammenlignelighed) |
| Chiropractors (53, 64) | Under a new agreement of 1 April 2017, contacts in 64 fell 50 per cent and expenditure 20 per cent. | [DST, Lægebesøg](https://www.dst.dk/da/Statistik/dokumentation/statistikdokumentation/laegebesoeg/sammenlignelighed) |
| Private specialists | Sundhedsdatastyrelsen notes a small uncertainty in contact counts because contacts have changed service numbers, mainly for specialists other than ophthalmologists and ear-nose-throat doctors. | [Sundhedsdatastyrelsen, register declaration](https://cdn1.gopublic.dk/sundhedsdatastyrelsen/media/15928/Registerdeklaration%20Sygesikringsregisteret.pdf) |

:::

</details>
