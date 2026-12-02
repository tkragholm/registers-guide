<!-- Generated from schema/definitions/ by tools/build-schema-tables.R. Do not edit by hand. -->

| Condition | Codes | Validated in | Version |
| --- | --- | --- | --- |
| [Hip fracture](#hip-fracture) | ICD-10 | [Hjelholt et al. 2020](https://doi.org/10.2147/CLEP.S238722) | 1 |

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
