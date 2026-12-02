<!-- Generated from schema/definitions/ by tools/build-schema-tables.R. Do not edit by hand. -->

| Condition | Codes | Validated in | Version |
| --- | --- | --- | --- |
| [Atrial fibrillation or flutter](#atrial-fibrillation) | ICD-10 | [Sundbøll et al. 2016](https://doi.org/10.1136/bmjopen-2016-012832) | 1 |
| [Heart failure](#heart-failure) | ICD-10 | [Sundbøll et al. 2016](https://doi.org/10.1136/bmjopen-2016-012832) | 1 |
| [Hip fracture](#hip-fracture) | ICD-10 | [Hjelholt et al. 2020](https://doi.org/10.2147/CLEP.S238722) | 1 |
| [Acute myocardial infarction](#myocardial-infarction) | ICD-10 | [Sundbøll et al. 2016](https://doi.org/10.1136/bmjopen-2016-012832) | 1 |
| [Venous thromboembolism](#venous-thromboembolism) | ICD-10 | [Sundbøll et al. 2016](https://doi.org/10.1136/bmjopen-2016-012832) | 1 |

## Atrial fibrillation or flutter {#atrial-fibrillation}

Version 1. [Download the codes as CSV](assets/case-definitions/atrial-fibrillation.csv).

As published in [Sundbøll et al. 2016](https://doi.org/10.1136/bmjopen-2016-012832), *BMJ Open*: ICD-10 I48 as a primary or secondary diagnosis on an inpatient or outpatient contact, as validated in three hospitals in the Central Denmark Region in 2010 to 2012.

| Code list | System | Codes | As printed |
| --- | --- | --- | --- |
| Atrial fibrillation or flutter | ICD-10 | `I48` | I48 |
| Atrial fibrillation or flutter, ICD-8 (earlier events only) | ICD-8 | `42793`, `42794` | 42793, 42794 |

Every code also covers its sub-codes. In LPR an ICD-10 code has a D in front (`S720` is `DS720`).

Lists marked *earlier events only* were used to decide whether an event was the first, not to find the event itself.

**Registers the study searched:** `lpr_adm`, `lpr_diag`.

**LPR2 and LPR3:** The study covers 2010 to 2012, which is LPR2 only. It says nothing about the same codes in LPR3, where they are found in `lpr_a_diagnose`. The ICD-8 codes matter only when you look back before 1994 for an earlier event.

**As published in Sundbøll et al. 2016**

- **What was validated:** The positive predictive value of a first-time diagnosis of atrial fibrillation or flutter. Sensitivity could not be estimated, because patients were sampled on the codes.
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

## Heart failure {#heart-failure}

Version 1. [Download the codes as CSV](assets/case-definitions/heart-failure.csv).

As published in [Sundbøll et al. 2016](https://doi.org/10.1136/bmjopen-2016-012832), *BMJ Open*: ICD-10 heart failure codes, including hypertensive heart disease with heart failure and cardiomyopathy codes, as a primary or secondary diagnosis on an inpatient contact, as validated for a first-time admission for heart failure in three hospitals in the Central Denmark Region in 2010 to 2012.

| Code list | System | Codes | As printed |
| --- | --- | --- | --- |
| Heart failure | ICD-10 | `I500`, `I501`, `I502`, `I503`, `I508`, `I509`, `I110`, `I130`, `I132`, `I420`, `I426`, `I427`, `I428`, `I429` | I500, I501, I502, I503, I508, I509, I110, I130, I132, I420, I426, I427, I428, I429 |
| Heart failure, ICD-8 (earlier events only) | ICD-8 | `42709`, `42710`, `42711`, `42719`, `42899`, `78249` | 42709, 42710, 42711, 42719, 42899, 78249 |

Every code also covers its sub-codes. In LPR an ICD-10 code has a D in front (`S720` is `DS720`).

Lists marked *earlier events only* were used to decide whether an event was the first, not to find the event itself.

**Registers the study searched:** `lpr_adm`, `lpr_diag`.

**LPR2 and LPR3:** The study covers 2010 to 2012, which is LPR2 only. It says nothing about the same codes in LPR3, where they are found in `lpr_a_diagnose`. The ICD-8 codes matter only when you look back before 1994 for an earlier event.

**As published in Sundbøll et al. 2016**

- **What was validated:** The positive predictive value of a first-time admission for heart failure, and of the first readmission for heart failure. Sensitivity could not be estimated, because patients were sampled on the codes.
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

## Hip fracture {#hip-fracture}

Version 1. [Download the codes as CSV](assets/case-definitions/hip-fracture.csv).

As published in [Hjelholt et al. 2020](https://doi.org/10.2147/CLEP.S238722), *Clin Epidemiol*: ICD-10 S72.0 (neck of femur), S72.1 (trochanteric) and S72.2 (subtrochanteric), as validated among patients over 65 who had surgery for a hip fracture and were recorded in the Danish Multidisciplinary Hip Fracture Registry, which takes its diagnoses from LPR.

| Code list | System | Codes | As printed |
| --- | --- | --- | --- |
| Fracture of the neck of femur | ICD-10 | `S720` | DS720 |
| Trochanteric fracture | ICD-10 | `S721` | DS721 |
| Subtrochanteric fracture | ICD-10 | `S722` | DS722 |

Every code also covers its sub-codes. In LPR an ICD-10 code has a D in front (`S720` is `DS720`).

**Registers the study searched:** `lpr_adm`, `lpr_diag`.

**LPR2 and LPR3:** The study covers 2014 to 2017, which is LPR2 only. It says nothing about the same codes in LPR3, where they are found in `lpr_a_diagnose`.

**As published in Hjelholt et al. 2020**

- **What was validated:** The positive predictive value of each of the three diagnosis codes, and of five groups of surgical procedure codes (NOMESCO KNFB and KNFJ), as recorded in the Danish Multidisciplinary Hip Fracture Registry. The registry takes both from LPR. Sensitivity, specificity and negative predictive value were not studied.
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

**Used in this guide:** [Plan your study](plan-your-study.qmd#hip-fracture-codes).

## Acute myocardial infarction {#myocardial-infarction}

Version 1. [Download the codes as CSV](assets/case-definitions/myocardial-infarction.csv).

As published in [Sundbøll et al. 2016](https://doi.org/10.1136/bmjopen-2016-012832), *BMJ Open*: ICD-10 I21 as a primary or secondary diagnosis on an inpatient contact, as validated for first-time myocardial infarction in three hospitals in the Central Denmark Region in 2010 to 2012.

| Code list | System | Codes | As printed |
| --- | --- | --- | --- |
| Acute myocardial infarction | ICD-10 | `I21` | I21 |
| Acute myocardial infarction, ICD-8 (earlier events only) | ICD-8 | `410` | 410 |

Every code also covers its sub-codes. In LPR an ICD-10 code has a D in front (`S720` is `DS720`).

Lists marked *earlier events only* were used to decide whether an event was the first, not to find the event itself.

**Registers the study searched:** `lpr_adm`, `lpr_diag`.

**LPR2 and LPR3:** The study covers 2010 to 2012, which is LPR2 only. It says nothing about the same codes in LPR3, where they are found in `lpr_a_diagnose`. The ICD-8 code matters only when you look back before 1994 for an earlier infarction.

**As published in Sundbøll et al. 2016**

- **What was validated:** The positive predictive value of a first-time diagnosis of myocardial infarction, and of a recurrent one. The study validated other cardiovascular diagnoses in the same way. Sensitivity could not be estimated, because patients were sampled on the codes.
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

## Venous thromboembolism {#venous-thromboembolism}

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

**Registers the study searched:** `lpr_adm`, `lpr_diag`.

**LPR2 and LPR3:** The study covers 2010 to 2012, which is LPR2 only. It says nothing about the same codes in LPR3, where they are found in `lpr_a_diagnose`. The ICD-8 codes matter only when you look back before 1994 for an earlier event.

**As published in Sundbøll et al. 2016**

- **What was validated:** The positive predictive value of a first-time diagnosis of venous thromboembolism, of deep venous thrombosis and pulmonary embolism separately, and of recurrent events. Sensitivity could not be estimated, because patients were sampled on the codes.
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
