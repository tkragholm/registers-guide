**Dødsårssagsregistret.** One row per deceased person, with the **cause** of
death. It carries a death date too, in `d_dodsdto`, which is why it is so often
used for censoring - but its coverage **stops on 31 December 2001**. Use it for
causes of death up to 2001, and use [DOD](dod.qmd) for the date.

::: {.callout-important}
**Censoring on `dodsaars` silently treats everyone who died after 2001 as
alive.** No error, no warning: they simply stay in your risk set to the end of
follow-up, so survival looks better than it is and rates come out too low. The
full version of this is [pitfall 1 - four death
registers](../dst-pitfalls.qmd#death-registers).
:::

### The three cause-of-death registers {#cause-of-death-chain}

**Every register in the chain renames the same thing.** The cause columns are
`c_dod1` to `c_dod4` here, `c_dod_1a` to `c_dod_1d` in **DODSAASG** from 2002,
and `doedsaarsag_kode_1` and so on in **DODSAARSAGER** from 2022. The date column
goes `d_dodsdto`, `d_dodsdato`, `doedsdato` - one letter between the first two.

Code written for one part of the chain will not run against another, and a
mistyped column name fails as a missing column rather than a wrong answer.

::: {.callout-warning}
**Cause of death is split across three registers, by period.** `dodsaars` runs to
2001, **`dodsaasg`** covers 2002-2022, and **`dodsaarsager`** covers 2022-2024.
Both `dodsaasg` and `dodsaarsager` include 2022. A study spanning more than one of
those windows needs all the registers that overlap its period, chained together.
A single one gives you a silently incomplete picture: causes simply stop
appearing after its last year.

None of the three is the source for the **date** of death. For that, use
[DOD](dod.qmd) with the column `doddato`. The cause coding itself is documented by
the Danish Health Data Authority: [Dødsårsagsregisteret →](https://sundhedsdatastyrelsen.dk/data-og-registre/nationale-sundhedsregistre/doedsaarsagsregisteret).
:::
