For 1997-2018 DST delivers two datasets from the Medical Birth Register:
`mfr`, which DST titles "Levendefødte fra det medicinske fødselsregister" (live
births), and `mfrdfoed`, titled "Dødsfødsler fra det medicinske
fødselsregister" (stillbirths) ([DST's register
overview](https://www.dst.dk/extranet/forskningvariabellister/Oversigt%20over%20registre.html)).
Both have a column `LEVENDE_ELLER_DOEDFOEDT`, for which DST gives no values,
and `mfrdfoed` has the key `FK_MFR`, same as the [marker sub-cuts](mfr.qmd#mfr-markers). DST's
documentation does not say whether stillborn children also have rows in `mfr`,
or whether every row in `mfrdfoed` has a matching row in `mfr`. Check both in
your own delivery before you count births.

**DST gives no label or value definition for any column here**, the same
thinness as [`MFRHJMFO`](mfrhjmfo.qmd). Do not confuse this with `LPRMFRDF` ("Dødfødte ud
fra LPR"), a separate DST register deriving stillbirth data from LPR rather
than MFR - not modelled in this schema.
