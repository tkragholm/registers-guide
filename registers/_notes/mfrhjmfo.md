Supplementary clinical detail for the home-birth subset of `mfr`, joined via
`FK_MFR` - **not** a separate population: `mfr` already includes home
births, flagged via its own `FOEDESTED` and `MARKOER_HJEMMEFOEDSEL_BEREGNET`
columns. This is the DST-native counterpart to a data-management convention
of splitting the 1997-2018 era into "home" and "not-home" deliveries.

**DST's page gives no Danish label at all for any column here**, not even
the partial labelling `ftbarn`/`ftforael`/`ftnaevn` have - the thinnest
documentation of any register in this schema. Every reader_note on this
register's columns is an informed guess from the variable name alone
(Danish administrative/clinical vocabulary), not a sourced fact.
