<!-- Generated from schema/definitions/ by tools/build-schema-tables.R. Do not edit by hand. -->

| Condition | Codes | Validated in | Version |
| --- | --- | --- | --- |
| [Acute myocardial infarction](#myocardial-infarction) | ICD-10 | [Sundbøll et al. 2016](https://doi.org/10.1136/bmjopen-2016-012832) | 1 |
| [Acute stroke](#stroke) | ICD-10 | [Wildenschild et al. 2014](https://doi.org/10.2147/CLEP.S50449) | 1 |
| [Atrial fibrillation or flutter](#atrial-fibrillation) | ICD-10 | [Sundbøll et al. 2016](https://doi.org/10.1136/bmjopen-2016-012832) | 1 |
| [Charlson comorbidity conditions](#charlson-conditions) | ICD-10 | [Thygesen et al. 2011](https://doi.org/10.1186/1471-2288-11-83) | 1 |
| [Heart failure](#heart-failure) | ICD-10 | [Sundbøll et al. 2016](https://doi.org/10.1136/bmjopen-2016-012832) | 1 |
| [Hip fracture](#hip-fracture) | ICD-10 | [Hjelholt et al. 2020](https://doi.org/10.2147/CLEP.S238722) | 1 |
| [Venous thromboembolism](#venous-thromboembolism) | ICD-10 | [Sundbøll et al. 2016](https://doi.org/10.1136/bmjopen-2016-012832) | 1 |

### Acute myocardial infarction {#myocardial-infarction}

Version 1. [Download the codes as CSV](assets/case-definitions/myocardial-infarction.csv).

As published in [Sundbøll et al. 2016](https://doi.org/10.1136/bmjopen-2016-012832), *BMJ Open*: ICD-10 I21 as a primary or secondary diagnosis on an inpatient contact, as validated for first-time myocardial infarction in three hospitals in the Central Denmark Region in 2010 to 2012.

| Code list | System | Codes | As printed |
| --- | --- | --- | --- |
| Acute myocardial infarction | ICD-10 | `I21` | I21 |
| Acute myocardial infarction, ICD-8 (earlier events only) | ICD-8 | `410` | 410 |

Every code also covers its sub-codes. In LPR an ICD-10 code has a D in front (`S720` is `DS720`).

Lists marked *earlier events only* were used to decide whether an event was the first, not to find the event itself.

**Where these codes are at DST:** [`lpr_adm`](registers/lpr_adm.qmd) and [`lpr_diag`](registers/lpr_diag.qmd) (LPR2), [`lpr_a_kontakt`](registers/lpr_a_kontakt.qmd) and [`lpr_a_diagnose`](registers/lpr_a_diagnose.qmd) (LPR3). [Extract from LPR](extract-from-lpr.qmd#fetch-diagnoses-from-lpr) reads them together. What the study itself searched is under *Data searched* below.

**LPR2 and LPR3:** The study covers 2010 to 2012, which is LPR2 only. It says nothing about the same codes in LPR3. The ICD-8 code matters only when you look back before 1994 for an earlier infarction. To use the codes in LPR3, the guide shows [how to read the LPR3 tables](extract-from-lpr.qmd#part-2-lpr3), [which diagnosis types LPR3 has](understand-lpr-codes.qmd#diagtype), [how to tell an admission from other contacts, which LPR3 has no field for](understand-lpr-patient-type.qmd#patienttype) and [how to check your counts across 2019](understand-lpr-transition.qmd#lpr3-spike). None of these steps was part of the validation, so say in your methods how you carried the definition into LPR3.

**As published in Sundbøll et al. 2016**

- **What was validated:** The positive predictive value of a first-time diagnosis of myocardial infarction, and of a recurrent one. The study validated other cardiovascular diagnoses in the same way. Sensitivity could not be estimated, because patients were sampled on the codes.
- **Data searched:** LPR, which the paper calls the Danish National Patient Registry (DNPR). Diagnoses were sampled from it for the three hospitals.
- **Population:** Up to 100 randomly sampled patients per diagnosis, discharged with a first-time primary or secondary diagnosis from departments of cardiology, internal medicine, acute medicine and neurology at Aarhus University Hospital and the regional hospitals of Randers and Herning. For myocardial infarction only inpatient diagnoses were sampled.
- **Period:** 2010 to 2012 (LPR2)
- **Diagnosis types:** `A` (action diagnosis), `B` (secondary diagnosis)
- **Contact types:** inpatient
- **Lookback for earlier events:** Not given as a number of years. ICD-8 codes were used to identify first-time and recurrent ICD-10 diagnoses (Supplementary Table 1, footnote a).
- **Reference standard:** The discharge summary, or the full medical record where the summary did not settle it, reviewed by one of three physicians, with a second review where in doubt. Descriptions of ECGs and other tests were used, not the recordings themselves.

| Codes | Measure | Result | Count | From the paper |
| --- | --- | --- | --- | --- |
| Acute myocardial infarction, first-time | PPV | 97% (95% CI 91 to 99) | 96/99 | Figure 1 |
| Acute myocardial infarction, first-time, primary diagnosis | PPV | 99% (95% CI 94 to 100) | 88/89 | Table 4 |
| Acute myocardial infarction, first-time, secondary diagnosis | PPV | 80% (95% CI 49 to 94) | 8/10 | Table 4 |
| Acute myocardial infarction, recurrent, the first readmission after the initial diagnosis | PPV | 88% (95% CI 80 to 93) | 88/100 | Figure 1 |

*A recurrent infarction counted only if the patient had been discharged for more than 24 hours, so that a transfer between departments was not taken for a new event. Confidence intervals are Wilson score intervals.*

**How to cite:** Sundbøll J, Adelborg K, Munch T, Frøslev T, Sørensen HT, Bøtker HE, Schmidt M. Positive predictive value of cardiovascular diagnoses in the Danish National Patient Registry: a validation study. BMJ Open. 2016;6(11):e012832. doi:10.1136/bmjopen-2016-012832

### Acute stroke {#stroke}

Version 1. [Download the codes as CSV](assets/case-definitions/stroke.csv).

As published in [Wildenschild et al. 2014](https://doi.org/10.2147/CLEP.S50449), *Clin Epidemiol*: ICD-10 I61 (intracerebral haemorrhage), I63 (cerebral infarction) and I64 (stroke, not specified) as the primary diagnosis on an inpatient contact in adults, as validated nationally for 2009 and on four neurology wards in 2010. Subarachnoid haemorrhage (I60) is not included.

| Code list | System | Codes | As printed |
| --- | --- | --- | --- |
| Intracerebral haemorrhage | ICD-10 | `I61` | I61 |
| Cerebral infarction | ICD-10 | `I63` | I63 |
| Stroke, not specified | ICD-10 | `I64` | I64 |

Every code also covers its sub-codes. In LPR an ICD-10 code has a D in front (`S720` is `DS720`).

**Where these codes are at DST:** [`lpr_adm`](registers/lpr_adm.qmd) and [`lpr_diag`](registers/lpr_diag.qmd) (LPR2), [`lpr_a_kontakt`](registers/lpr_a_kontakt.qmd) and [`lpr_a_diagnose`](registers/lpr_a_diagnose.qmd) (LPR3). [Extract from LPR](extract-from-lpr.qmd#fetch-diagnoses-from-lpr) reads them together. What the study itself searched is under *Data searched* below.

**LPR2 and LPR3:** The study covers 2009 and January 2010, which is LPR2 only. It says nothing about the same codes in LPR3. To use the codes in LPR3, the guide shows [how to read the LPR3 tables](extract-from-lpr.qmd#part-2-lpr3), [which diagnosis types LPR3 has](understand-lpr-codes.qmd#diagtype), [how to tell an admission from other contacts, which LPR3 has no field for](understand-lpr-patient-type.qmd#patienttype) and [how to check your counts across 2019](understand-lpr-transition.qmd#lpr3-spike). None of these steps was part of the validation, so say in your methods how you carried the definition into LPR3.

**As published in Wildenschild et al. 2014: national sample, 2009**

- **What was validated:** Sensitivity and positive predictive value of LPR and of the Danish Stroke Registry for acute stroke. Assuming every hospitalised stroke was in at least one of the two, the study reviewed 25 records registered only in the stroke registry, 25 only in LPR and 25 in both, and extrapolated to all patients registered in 2009.
- **Data searched:** LPR, which the paper calls the Danish National Registry of Patients (DNRP), and the Danish Stroke Registry, a clinical quality database. The sample was drawn from patients registered in one of them or in both.
- **Population:** Patients aged 18 or older, inpatients at a Danish hospital, with acute stroke as the primary diagnosis, discharged in 2009. 72 of the 75 records could be used.
- **Period:** 2009 (LPR2)
- **Diagnosis types:** `A` (action diagnosis)
- **Contact types:** inpatient
- **Lookback for earlier events:** not stated
- **Reference standard:** The medical record, including descriptions of CT and MRI scans, reviewed by a physician, with uncertain cases decided by two neurologists. Stroke followed the World Health Organization criteria; subarachnoid haemorrhage, transient ischaemic attack and old, non-acute strokes did not count.

| Codes | Measure | Result | Count | From the paper |
| --- | --- | --- | --- | --- |
| All codes | Sensitivity | 79% (worst and best case 73 to 84) |  | Table 1 |
| All codes | PPV | 79% (worst and best case 62 to 88) |  | Table 1 |
| All codes, patients in LPR but not in the Danish Stroke Registry | PPV | 20% (95% CI 9 to 39) | 5/25 | Results, and Appendix Table 1 |

*The sensitivity and the PPV for LPR as a whole are extrapolated from the reviewed records to all 12,429 patients registered with stroke in either source in 2009. Their ranges are worst and best case scenarios from the confidence intervals of the samples, not confidence intervals.*

**As published in Wildenschild et al. 2014: four neurology wards, January 2010**

- **What was validated:** Sensitivity, specificity, positive and negative predictive value of LPR and of the Danish Stroke Registry for acute stroke, against a review of every patient discharged from four high-volume neurology wards in one week who might have had a stroke.
- **Data searched:** The discharge summaries of the four wards, set against what LPR (the paper's DNRP) and the Danish Stroke Registry recorded for the same patients.
- **Population:** Patients discharged from four neurology wards from 4 to 10 January 2010 whose discharge diagnoses were in I60-I69, G00-G09, G40-G47, G81-G83, R25-R29, S062-S069 or Z501. 156 of 160 could be used, and 74 had an acute stroke.
- **Period:** 2010-01 (LPR2)
- **Diagnosis types:** not stated
- **Contact types:** not stated
- **Lookback for earlier events:** not stated
- **Reference standard:** The discharge summary, and the medical record and scan descriptions where stroke was suspected, judged by the same criteria as the national sample.

| Codes | Measure | Result | Count | From the paper |
| --- | --- | --- | --- | --- |
| All codes | Sensitivity | 58% (95% CI 46 to 69) | 43/74 | Table 2 |
| All codes | Specificity | 96% (95% CI 90 to 99) | 79/82 | Table 2 |
| All codes | PPV | 93% (95% CI 82 to 99) | 43/46 | Table 2 |
| All codes | NPV | 72% (95% CI 62 to 80) | 79/110 | Table 2 |

*The paper does not restate for this sample which codes counted as a stroke in LPR.*

**How to cite:** Wildenschild C, Mehnert F, Thomsen RW, Iversen HK, Vestergaard K, Ingeman A, Johnsen SP. Registration of acute stroke: validity in the Danish Stroke Registry and the Danish National Registry of Patients. Clin Epidemiol. 2014;6:27-36. doi:10.2147/CLEP.S50449

### Atrial fibrillation or flutter {#atrial-fibrillation}

Version 1. [Download the codes as CSV](assets/case-definitions/atrial-fibrillation.csv).

As published in [Sundbøll et al. 2016](https://doi.org/10.1136/bmjopen-2016-012832), *BMJ Open*: ICD-10 I48 as a primary or secondary diagnosis on an inpatient or outpatient contact, as validated in three hospitals in the Central Denmark Region in 2010 to 2012.

| Code list | System | Codes | As printed |
| --- | --- | --- | --- |
| Atrial fibrillation or flutter | ICD-10 | `I48` | I48 |
| Atrial fibrillation or flutter, ICD-8 (earlier events only) | ICD-8 | `42793`, `42794` | 42793, 42794 |

Every code also covers its sub-codes. In LPR an ICD-10 code has a D in front (`S720` is `DS720`).

Lists marked *earlier events only* were used to decide whether an event was the first, not to find the event itself.

**Where these codes are at DST:** [`lpr_adm`](registers/lpr_adm.qmd) and [`lpr_diag`](registers/lpr_diag.qmd) (LPR2), [`lpr_a_kontakt`](registers/lpr_a_kontakt.qmd) and [`lpr_a_diagnose`](registers/lpr_a_diagnose.qmd) (LPR3). [Extract from LPR](extract-from-lpr.qmd#fetch-diagnoses-from-lpr) reads them together. What the study itself searched is under *Data searched* below.

**LPR2 and LPR3:** The study covers 2010 to 2012, which is LPR2 only. It says nothing about the same codes in LPR3. The ICD-8 codes matter only when you look back before 1994 for an earlier event. To use the codes in LPR3, the guide shows [how to read the LPR3 tables](extract-from-lpr.qmd#part-2-lpr3), [which diagnosis types LPR3 has](understand-lpr-codes.qmd#diagtype), [how to tell an admission from other contacts, which LPR3 has no field for](understand-lpr-patient-type.qmd#patienttype) and [how to check your counts across 2019](understand-lpr-transition.qmd#lpr3-spike). None of these steps was part of the validation, so say in your methods how you carried the definition into LPR3.

**As published in Sundbøll et al. 2016**

- **What was validated:** The positive predictive value of a first-time diagnosis of atrial fibrillation or flutter. Sensitivity could not be estimated, because patients were sampled on the codes.
- **Data searched:** LPR, which the paper calls the Danish National Patient Registry (DNPR). Diagnoses were sampled from it for the three hospitals.
- **Population:** Up to 100 randomly sampled patients per diagnosis, discharged with a first-time primary or secondary diagnosis from departments of cardiology, internal medicine, acute medicine and neurology at Aarhus University Hospital and the regional hospitals of Randers and Herning. Both inpatient and outpatient diagnoses were sampled.
- **Period:** 2010 to 2012 (LPR2)
- **Diagnosis types:** `A` (action diagnosis), `B` (secondary diagnosis)
- **Contact types:** inpatient, outpatient
- **Lookback for earlier events:** Not given as a number of years. ICD-8 codes were used to identify first-time and recurrent ICD-10 diagnoses (Supplementary Table 1, footnote a).
- **Reference standard:** The discharge summary, or the full medical record where the summary did not settle it, reviewed by one of three physicians, with a second review where in doubt. Descriptions of ECGs and other tests were used, not the recordings themselves.

| Codes | Measure | Result | Count | From the paper |
| --- | --- | --- | --- | --- |
| Atrial fibrillation or flutter | PPV | 95% (95% CI 89 to 98) | 92/97 | Figure 1 |
| Atrial fibrillation or flutter, primary diagnosis | PPV | 95% (95% CI 86 to 98) | 55/58 | Table 4 |
| Atrial fibrillation or flutter, secondary diagnosis | PPV | 95% (95% CI 83 to 99) | 37/39 | Table 4 |
| Atrial fibrillation or flutter, inpatient | PPV | 100% (95% CI 95 to 100) | 75/75 | Table 4 |
| Atrial fibrillation or flutter, outpatient | PPV | 77% (95% CI 57 to 90) | 17/22 | Table 4 |

*Confidence intervals are Wilson score intervals.*

**How to cite:** Sundbøll J, Adelborg K, Munch T, Frøslev T, Sørensen HT, Bøtker HE, Schmidt M. Positive predictive value of cardiovascular diagnoses in the Danish National Patient Registry: a validation study. BMJ Open. 2016;6(11):e012832. doi:10.1136/bmjopen-2016-012832

### Charlson comorbidity conditions {#charlson-conditions}

Version 1. [Download the codes as CSV](assets/case-definitions/charlson-conditions.csv).

As published in [Thygesen et al. 2011](https://doi.org/10.1186/1471-2288-11-83), *BMC Med Res Methodol*: The ICD-10 codes for the 19 conditions of the Charlson comorbidity index, as validated for first-listed diagnoses on inpatient and outpatient contacts in the North Jutland Region in 1998 to 2007. A record counted as confirmed if it described a diagnosis in the same Charlson condition, which is what the index needs, not necessarily the exact code.

| Code list | System | Codes | As printed |
| --- | --- | --- | --- |
| Myocardial infarction | ICD-10 | `I21`, `I22`, `I23` | I21;I22;I23 |
| Congestive heart failure | ICD-10 | `I50`, `I110`, `I130`, `I132` | I50; I11.0; I13.0; I13.2 |
| Peripheral vascular disease | ICD-10 | `I70`, `I71`, `I72`, `I73`, `I74`, `I77` | I70; I71; I72; I73; I74; I77 |
| Cerebrovascular disease | ICD-10 | `I60-I69`, `G45`, `G46` | I60-I69; G45; G46 |
| Dementia | ICD-10 | `F00-F03`, `F051`, `G30` | F00-F03; F05.1; G30 |
| Chronic pulmonary disease | ICD-10 | `J40-J47`, `J60-J67`, `J684`, `J701`, `J703`, `J841`, `J920`, `J961`, `J982`, `J983` | J40-J47; J60-J67; J68.4; J70.1; J70.3; J84.1; J92.0; J96.1; J98.2; J98.3 |
| Connective tissue disease | ICD-10 | `M05`, `M06`, `M08`, `M09`, `M30`, `M31`, `M32`, `M33`, `M34`, `M35`, `M36`, `D86` | M05; M06; M08; M09;M30;M31; M32; M33; M34; M35; M36; D86 |
| Ulcer disease | ICD-10 | `K221`, `K25-K28` | K22.1; K25-K28 |
| Mild liver disease | ICD-10 | `B18`, `K700-K703`, `K709`, `K71`, `K73`, `K74`, `K760` | B18; K70.0-K70.3; K70.9; K71; K73; K74; K76.0 |
| Diabetes mellitus | ICD-10 | `E100`, `E101`, `E109`, `E110`, `E111`, `E119` | E10.0, E10.1; E10.9; E11.0; E11.1; E11.9 |
| Hemiplegia | ICD-10 | `G81`, `G82` | G81; G82 |
| Moderate/severe renal disease | ICD-10 | `I12`, `I13`, `N00-N05`, `N07`, `N11`, `N14`, `N17-N19`, `Q61` | I12; I13; N00-N05; N07; N11; N14; N17-N19; Q61 |
| Diabetes mellitus with chronic complications | ICD-10 | `E102-E108`, `E112-E118` | E10.2-E10.8; E11.2-E11.8 |
| Any tumour | ICD-10 | `C00-C75` | C00-C75 |
| Leukaemia | ICD-10 | `C91-C95` | C91-C95 |
| Lymphoma | ICD-10 | `C81-C85`, `C88`, `C90`, `C96` | C81-C85; C88; C90; C96 |
| Moderate/severe liver disease | ICD-10 | `B150`, `B160`, `B162`, `B190`, `K704`, `K72`, `K766`, `I85` | B15.0; B16.0; B16.2; B19.0; K70.4; K72; K76.6; I85 |
| Metastatic solid tumour | ICD-10 | `C76-C80` | C76-C80 |
| AIDS | ICD-10 | `B21-B24` | B21-B24 |

Every code also covers its sub-codes. In LPR an ICD-10 code has a D in front (`S720` is `DS720`).

**Where these codes are at DST:** [`lpr_adm`](registers/lpr_adm.qmd) and [`lpr_diag`](registers/lpr_diag.qmd) (LPR2), [`lpr_a_kontakt`](registers/lpr_a_kontakt.qmd) and [`lpr_a_diagnose`](registers/lpr_a_diagnose.qmd) (LPR3). [Extract from LPR](extract-from-lpr.qmd#fetch-diagnoses-from-lpr) reads them together. What the study itself searched is under *Data searched* below.

**LPR2 and LPR3:** The study covers 1998 to 2007, which is LPR2 only, and ICD-10 only. It says nothing about the same codes in LPR3 or about the ICD-8 years before 1994. To use the codes in LPR3, the guide shows [how to read the LPR3 tables](extract-from-lpr.qmd#part-2-lpr3), [which diagnosis types LPR3 has](understand-lpr-codes.qmd#diagtype) and [how to check your counts across 2019](understand-lpr-transition.qmd#lpr3-spike). None of these steps was part of the validation, so say in your methods how you carried the definition into LPR3.

**As published in Thygesen et al. 2011**

- **What was validated:** The positive predictive value of the ICD-10 codes for each Charlson condition as the first-listed diagnosis. The diagnosis was checked against the discharge physician's description, not against diagnostic criteria. Sensitivity and negative predictive value could not be estimated.
- **Data searched:** LPR, which the paper calls the Danish National Registry of Patients (NRP). Diagnoses were sampled from it for hospitals in the North Jutland Region.
- **Population:** All hospital contacts in the North Jutland Region with a Charlson condition as the first-listed diagnosis, which in Danish practice is the main reason for the contact. Five contacts were sampled at random per condition per year, 950 in all, with no age limit. Outpatient contacts include emergency room visits.
- **Period:** 1998 to 2007 (LPR2)
- **Diagnosis types:** `A` (action diagnosis)
- **Contact types:** inpatient, outpatient, emergency
- **Lookback for earlier events:** not stated
- **Reference standard:** The discharge summary, or the medical record where the summary did not settle it, reviewed by one physician, with a second physician where in doubt. A diagnosis counted as confirmed if the record described it or another diagnosis within the same Charlson condition.

| Codes | Measure | Result | Count | From the paper |
| --- | --- | --- | --- | --- |
| All codes | PPV | 98.0% (95% CI 96.9 to 98.8) | 931/950 | Table 1 |
| All codes, inpatients | PPV | 98.6% (95% CI 97.3 to 99.4) |  | Results, text after Table 1 |
| All codes, outpatients | PPV | 97.0% (95% CI 94.6 to 98.5) |  | Results, text after Table 1 |
| Myocardial infarction | PPV | 98.0% (95% CI 89.4 to 99.9) | 49/50 | Table 1 |
| Congestive heart failure | PPV | 100% (one-sided 97.5% CI 92.9 to 100) | 50/50 | Table 1 |
| Peripheral vascular disease | PPV | 100% (one-sided 97.5% CI 92.9 to 100) | 50/50 | Table 1 |
| Cerebrovascular disease | PPV | 94.0% (95% CI 83.5 to 98.7) | 47/50 | Table 1 |
| Dementia | PPV | 98.0% (95% CI 89.4 to 99.9) | 49/50 | Table 1 |
| Chronic pulmonary disease | PPV | 100% (one-sided 97.5% CI 92.9 to 100) | 50/50 | Table 1 |
| Connective tissue disease | PPV | 98.0% (95% CI 89.4 to 99.9) | 49/50 | Table 1 |
| Ulcer disease | PPV | 98.0% (95% CI 89.4 to 99.9) | 49/50 | Table 1 |
| Mild liver disease | PPV | 100% (one-sided 97.5% CI 92.9 to 100) | 50/50 | Table 1 |
| Diabetes mellitus | PPV | 96.0% (95% CI 86.3 to 99.5) | 48/50 | Table 1 |
| Hemiplegia | PPV | 100% (one-sided 97.5% CI 92.9 to 100) | 50/50 | Table 1 |
| Moderate/severe renal disease | PPV | 100% (one-sided 97.5% CI 92.9 to 100) | 50/50 | Table 1 |
| Diabetes mellitus with chronic complications | PPV | 82.0% (95% CI 68.6 to 91.4) | 41/50 | Table 1 |
| Any tumour | PPV | 98.0% (95% CI 89.4 to 99.9) | 49/50 | Table 1 |
| Leukaemia | PPV | 100% (one-sided 97.5% CI 92.9 to 100) | 50/50 | Table 1 |
| Lymphoma | PPV | 100% (one-sided 97.5% CI 92.9 to 100) | 50/50 | Table 1 |
| Moderate/severe liver disease | PPV | 100% (one-sided 97.5% CI 92.9 to 100) | 50/50 | Table 1 |
| Metastatic solid tumour | PPV | 100% (one-sided 97.5% CI 92.9 to 100) | 50/50 | Table 1 |
| AIDS | PPV | 100% (one-sided 97.5% CI 92.9 to 100) | 50/50 | Table 1 |

*Confidence intervals are Clopper-Pearson intervals. Where the PPV is 100%, the paper gives a one-sided 97.5% interval.*

**How to cite:** Thygesen SK, Christiansen CF, Christensen S, Lash TL, Sørensen HT. The predictive value of ICD-10 diagnostic coding used to assess Charlson comorbidity index conditions in the population-based Danish National Registry of Patients. BMC Med Res Methodol. 2011;11:83. doi:10.1186/1471-2288-11-83

**Used in this guide:** [Comorbidity](comorbidity.qmd#charlson).

### Heart failure {#heart-failure}

Version 1. [Download the codes as CSV](assets/case-definitions/heart-failure.csv).

As published in [Sundbøll et al. 2016](https://doi.org/10.1136/bmjopen-2016-012832), *BMJ Open*: ICD-10 heart failure codes, including hypertensive heart disease with heart failure and cardiomyopathy codes, as a primary or secondary diagnosis on an inpatient contact, as validated for a first-time admission for heart failure in three hospitals in the Central Denmark Region in 2010 to 2012.

| Code list | System | Codes | As printed |
| --- | --- | --- | --- |
| Heart failure | ICD-10 | `I500`, `I501`, `I502`, `I503`, `I508`, `I509`, `I110`, `I130`, `I132`, `I420`, `I426`, `I427`, `I428`, `I429` | I500, I501, I502, I503, I508, I509, I110, I130, I132, I420, I426, I427, I428, I429 |
| Heart failure, ICD-8 (earlier events only) | ICD-8 | `42709`, `42710`, `42711`, `42719`, `42899`, `78249` | 42709, 42710, 42711, 42719, 42899, 78249 |

Every code also covers its sub-codes. In LPR an ICD-10 code has a D in front (`S720` is `DS720`).

Lists marked *earlier events only* were used to decide whether an event was the first, not to find the event itself.

**Where these codes are at DST:** [`lpr_adm`](registers/lpr_adm.qmd) and [`lpr_diag`](registers/lpr_diag.qmd) (LPR2), [`lpr_a_kontakt`](registers/lpr_a_kontakt.qmd) and [`lpr_a_diagnose`](registers/lpr_a_diagnose.qmd) (LPR3). [Extract from LPR](extract-from-lpr.qmd#fetch-diagnoses-from-lpr) reads them together. What the study itself searched is under *Data searched* below.

**LPR2 and LPR3:** The study covers 2010 to 2012, which is LPR2 only. It says nothing about the same codes in LPR3. The ICD-8 codes matter only when you look back before 1994 for an earlier event. To use the codes in LPR3, the guide shows [how to read the LPR3 tables](extract-from-lpr.qmd#part-2-lpr3), [which diagnosis types LPR3 has](understand-lpr-codes.qmd#diagtype), [how to tell an admission from other contacts, which LPR3 has no field for](understand-lpr-patient-type.qmd#patienttype) and [how to check your counts across 2019](understand-lpr-transition.qmd#lpr3-spike). None of these steps was part of the validation, so say in your methods how you carried the definition into LPR3.

**As published in Sundbøll et al. 2016**

- **What was validated:** The positive predictive value of a first-time admission for heart failure, and of the first readmission for heart failure. Sensitivity could not be estimated, because patients were sampled on the codes.
- **Data searched:** LPR, which the paper calls the Danish National Patient Registry (DNPR). Diagnoses were sampled from it for the three hospitals.
- **Population:** Up to 100 randomly sampled patients per diagnosis, discharged with a first-time primary or secondary diagnosis from departments of cardiology, internal medicine, acute medicine and neurology at Aarhus University Hospital and the regional hospitals of Randers and Herning. For heart failure only inpatient diagnoses were sampled.
- **Period:** 2010 to 2012 (LPR2)
- **Diagnosis types:** `A` (action diagnosis), `B` (secondary diagnosis)
- **Contact types:** inpatient
- **Lookback for earlier events:** Not given as a number of years. ICD-8 codes were used to identify first-time and recurrent ICD-10 diagnoses (Supplementary Table 1, footnote a).
- **Reference standard:** The discharge summary, or the full medical record where the summary did not settle it, reviewed by one of three physicians, with a second review where in doubt. Descriptions of ECGs and other tests were used, not the recordings themselves.

| Codes | Measure | Result | Count | From the paper |
| --- | --- | --- | --- | --- |
| Heart failure, first-time admission | PPV | 76% (95% CI 66 to 83) | 72/95 | Figure 1 |
| Heart failure, first-time, primary diagnosis | PPV | 79% (95% CI 64 to 89) | 31/39 | Table 4 |
| Heart failure, first-time, secondary diagnosis | PPV | 73% (95% CI 60 to 83) | 41/56 | Table 4 |
| Heart failure, readmission, the first after the initial diagnosis | PPV | 76% (95% CI 67 to 83) | 73/96 | Figure 1 |

*A readmission counted only if it was for a worsening of heart failure and the patient had been discharged for more than 24 hours. Confidence intervals are Wilson score intervals.*

**How to cite:** Sundbøll J, Adelborg K, Munch T, Frøslev T, Sørensen HT, Bøtker HE, Schmidt M. Positive predictive value of cardiovascular diagnoses in the Danish National Patient Registry: a validation study. BMJ Open. 2016;6(11):e012832. doi:10.1136/bmjopen-2016-012832

### Hip fracture {#hip-fracture}

Version 1. [Download the codes as CSV](assets/case-definitions/hip-fracture.csv).

As published in [Hjelholt et al. 2020](https://doi.org/10.2147/CLEP.S238722), *Clin Epidemiol*: ICD-10 S72.0 (neck of femur), S72.1 (trochanteric) and S72.2 (subtrochanteric), as validated among patients over 65 who had surgery for a hip fracture and were recorded in the Danish Multidisciplinary Hip Fracture Registry, which takes its diagnoses from LPR.

| Code list | System | Codes | As printed |
| --- | --- | --- | --- |
| Fracture of the neck of femur | ICD-10 | `S720` | DS720 |
| Trochanteric fracture | ICD-10 | `S721` | DS721 |
| Subtrochanteric fracture | ICD-10 | `S722` | DS722 |

Every code also covers its sub-codes. In LPR an ICD-10 code has a D in front (`S720` is `DS720`).

**Where these codes are at DST:** [`lpr_adm`](registers/lpr_adm.qmd) and [`lpr_diag`](registers/lpr_diag.qmd) (LPR2), [`lpr_a_kontakt`](registers/lpr_a_kontakt.qmd) and [`lpr_a_diagnose`](registers/lpr_a_diagnose.qmd) (LPR3). [Extract from LPR](extract-from-lpr.qmd#fetch-diagnoses-from-lpr) reads them together. What the study itself searched is under *Data searched* below.

**LPR2 and LPR3:** The study covers 2014 to 2017, which is LPR2 only. It says nothing about the same codes in LPR3. To use the codes in LPR3, the guide shows [how to read the LPR3 tables](extract-from-lpr.qmd#part-2-lpr3), [which diagnosis types LPR3 has](understand-lpr-codes.qmd#diagtype) and [how to check your counts across 2019](understand-lpr-transition.qmd#lpr3-spike). None of these steps was part of the validation, so say in your methods how you carried the definition into LPR3.

**As published in Hjelholt et al. 2020**

- **What was validated:** The positive predictive value of each of the three diagnosis codes, and of five groups of surgical procedure codes (NOMESCO KNFB and KNFJ), as recorded in the Danish Multidisciplinary Hip Fracture Registry. The registry takes both from LPR. Sensitivity, specificity and negative predictive value were not studied.
- **Data searched:** The Danish Multidisciplinary Hip Fracture Registry (DMHFR), a clinical quality database of patients aged 65 or over operated for a hip fracture. Since 2010 it takes its diagnosis and procedure codes from LPR, which the paper calls the Danish National Patient Registry (DNPR).
- **Population:** A random sample of 750 patients over 65 years of age who were surgically treated for a hip fracture: 150 from each of five hospitals in the Central Denmark and North Denmark Regions, with 50 per diagnosis code at each hospital.
- **Period:** 2014 to 2017 (LPR2)
- **Diagnosis types:** not stated
- **Contact types:** not stated
- **Lookback for earlier events:** not stated
- **Also required:** Surgery. The hip fracture registry only includes patients recorded in LPR with both a diagnosis code and a procedure code, so every sampled patient had a procedure code for hip fracture surgery.
- **Reference standard:** The operating surgeon's description of the procedure in the medical record, written on the day of surgery, giving the indication, the diagnosis and the procedure. Reviewers did not see the registry data.

| Codes | Measure | Result | Count | From the paper |
| --- | --- | --- | --- | --- |
| All codes | PPV | 100% | 750/750 | Results, first paragraph |
| Fracture of the neck of femur | PPV | 90% (95% CI 86 to 93) | 225/250 | Table 2 |
| Trochanteric fracture | PPV | 92% (95% CI 87 to 95) | 229/250 | Table 2 |
| Subtrochanteric fracture | PPV | 83% (95% CI 78 to 88) | 208/250 | Table 2 |
| Trochanteric fracture + Subtrochanteric fracture | PPV | 97% (95% CI 95 to 98) | 483/500 | Table 2 |

*The 100% for all codes means that every sampled patient had a hip fracture of some kind and had surgery on the date in the registry. The lower figures per code are for the type of fracture.*

**How to cite:** Hjelholt TJ, Edwards NM, Vesterager JD, Kristensen PK, Pedersen AB. The positive predictive value of hip fracture diagnoses and surgical procedure codes in the Danish Multidisciplinary Hip Fracture Registry and the Danish National Patient Registry. Clin Epidemiol. 2020;12:123-131. doi:10.2147/CLEP.S238722

**Used in this guide:** [Target trial and time zero](plan-your-study-target-trial.qmd#hip-fracture-codes).

### Venous thromboembolism {#venous-thromboembolism}

Version 1. [Download the codes as CSV](assets/case-definitions/venous-thromboembolism.csv).

As published in [Sundbøll et al. 2016](https://doi.org/10.1136/bmjopen-2016-012832), *BMJ Open*: ICD-10 I80.1-I80.3 (deep venous thrombosis) and I26 (pulmonary embolism) as a primary or secondary diagnosis on an inpatient or outpatient contact, as validated for first-time venous thromboembolism in three hospitals in the Central Denmark Region in 2010 to 2012.

| Code list | System | Codes | As printed |
| --- | --- | --- | --- |
| Deep venous thrombosis | ICD-10 | `I801-I803` | I801-I803 |
| Pulmonary embolism | ICD-10 | `I26` | I26 |
| Deep venous thrombosis, ICD-8 (earlier events only) | ICD-8 | `45100`, `45108`, `45109` | 45100, 45108, 45109 |
| Pulmonary embolism, ICD-8 (earlier events only) | ICD-8 | `45099` | 45099 |

Every code also covers its sub-codes. In LPR an ICD-10 code has a D in front (`S720` is `DS720`).

Lists marked *earlier events only* were used to decide whether an event was the first, not to find the event itself.

**Where these codes are at DST:** [`lpr_adm`](registers/lpr_adm.qmd) and [`lpr_diag`](registers/lpr_diag.qmd) (LPR2), [`lpr_a_kontakt`](registers/lpr_a_kontakt.qmd) and [`lpr_a_diagnose`](registers/lpr_a_diagnose.qmd) (LPR3). [Extract from LPR](extract-from-lpr.qmd#fetch-diagnoses-from-lpr) reads them together. What the study itself searched is under *Data searched* below.

**LPR2 and LPR3:** The study covers 2010 to 2012, which is LPR2 only. It says nothing about the same codes in LPR3. The ICD-8 codes matter only when you look back before 1994 for an earlier event. To use the codes in LPR3, the guide shows [how to read the LPR3 tables](extract-from-lpr.qmd#part-2-lpr3), [which diagnosis types LPR3 has](understand-lpr-codes.qmd#diagtype), [how to tell an admission from other contacts, which LPR3 has no field for](understand-lpr-patient-type.qmd#patienttype) and [how to check your counts across 2019](understand-lpr-transition.qmd#lpr3-spike). None of these steps was part of the validation, so say in your methods how you carried the definition into LPR3.

**As published in Sundbøll et al. 2016**

- **What was validated:** The positive predictive value of a first-time diagnosis of venous thromboembolism, of deep venous thrombosis and pulmonary embolism separately, and of recurrent events. Sensitivity could not be estimated, because patients were sampled on the codes.
- **Data searched:** LPR, which the paper calls the Danish National Patient Registry (DNPR). Diagnoses were sampled from it for the three hospitals.
- **Population:** Up to 100 randomly sampled patients per diagnosis, discharged with a first-time primary or secondary diagnosis from departments of cardiology, internal medicine, acute medicine and neurology at Aarhus University Hospital and the regional hospitals of Randers and Herning. For a first-time event both inpatient and outpatient diagnoses were sampled.
- **Period:** 2010 to 2012 (LPR2)
- **Diagnosis types:** `A` (action diagnosis), `B` (secondary diagnosis)
- **Contact types:** inpatient, outpatient
- **Lookback for earlier events:** Not given as a number of years. ICD-8 codes were used to identify first-time and recurrent ICD-10 diagnoses (Supplementary Table 1, footnote a).
- **Reference standard:** The discharge summary, or the full medical record where the summary did not settle it, reviewed by one of three physicians, with a second review where in doubt. Descriptions of ECGs and other tests were used, not the recordings themselves.

| Codes | Measure | Result | Count | From the paper |
| --- | --- | --- | --- | --- |
| Deep venous thrombosis + Pulmonary embolism, first-time | PPV | 88% (95% CI 80 to 93) | 87/99 | Figure 1 |
| Deep venous thrombosis, first-time | PPV | 86% (95% CI 74 to 93) | 43/50 | Figure 1 |
| Pulmonary embolism, first-time | PPV | 90% (95% CI 78 to 96) | 44/49 | Figure 1 |
| Deep venous thrombosis + Pulmonary embolism, first-time, with an ultrasound or CT scan recorded during the admission | PPV | 91% (95% CI 82 to 96) | 70/77 | Table 1 |
| Deep venous thrombosis + Pulmonary embolism, recurrent, inpatient, more than 3 months after the first | PPV | 72% (95% CI 62 to 80) | 67/93 | Figure 1 |

*The scans were found by the procedure codes UXCA (CT) and UXUG (ultrasound) in LPR. Confidence intervals are Wilson score intervals.*

**How to cite:** Sundbøll J, Adelborg K, Munch T, Frøslev T, Sørensen HT, Bøtker HE, Schmidt M. Positive predictive value of cardiovascular diagnoses in the Danish National Patient Registry: a validation study. BMJ Open. 2016;6(11):e012832. doi:10.1136/bmjopen-2016-012832
