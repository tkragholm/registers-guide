<!-- Generated from schema/registers/ind.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of IND on one page](registers/ind.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role | Years |
| --- | --- | --- | --- | --- |
| **`pnr`** | Personal identifier | character | join key |  |
| `perindkialt_13` | Total personal income excluding imputed rent | numeric | value |  |
| `loenmv_13` | Total wage income | numeric | value |  |
| `erhvervsindk_13` | Earned income: wages and net profit from self-employment, including certain fees | numeric | value |  |
| `dispon_13` | Disposable income | numeric | value |  |
| `aekvivadisp_13` | Equivalised disposable income | numeric | value | 1987 to 2025 |
| `beskst13` | Main source of income | integer | code |  |
| `pre_socio` | Socioeconomic classification (preliminary version of socio13) | integer | code |  |
| `year` | Register year | integer | date |  |

<details>
<summary>All other columns (236)</summary>

| Column | Label | Type | Role | Years |
| --- | --- | --- | --- | --- |
| `adagp` | Sickness and maternity benefit paid by municipalities, excluding the self-employed | numeric | value |  |
| `adagpagn` | Sickness benefit paid by the employer | numeric | value | 2002 to 2025 |
| `afhform` | Gains and losses on disposal of assets and other unclassified capital income, excluding share income and business capital income | numeric | value | 1983 to 2025 |
| `aindk94` | Wages etc. (income liable to labour market contribution, with preliminary tax withheld before payment) | numeric | value | 1994 to 2025 |
| `akapskl` | Business capital income other than interest income, excluding foreign capital income | numeric | value | 2002 to 2025 |
| `akihubs` | Dividends from Danish shares with dividend tax withheld | numeric | value | 1997 to 2025 |
| `akiihubs` | Gains and losses on Danish shares and investment fund certificates, and dividends or distributions without dividend tax withheld | numeric | value | 1997 to 2025 |
| `aktieindk` | Dividends and gains or losses on shares and certain share-based investment fund certificates | numeric | value |  |
| `aktiudl` | Dividends from foreign shares and certain gains and losses on foreign shares | numeric | value | 1995 to 2025 |
| `aktkoeb` | Share option remuneration, taxable | numeric | value | 2002 to 2025 |
| `alder_ult_ink` | Age at 31 December of the income year | integer | value |  |
| `amtssk` | County tax | numeric | value | 1980 to 2006 |
| `andakas` | Other support from unemployment insurance funds | numeric | value | 1994 to 2025 |
| `andbistandyd` | Other benefits from municipalities and unemployment insurance funds | numeric | value | 1980 to 2013 |
| `andfrad` | Deductions in personal income | numeric | value | 2002 to 2025 |
| `andoverforsel` | Other transfers (student grants, housing benefit and child benefit) | numeric | value | 1984 to 2013 |
| `ankapper` | Other capital income than interest income, excluding business and certain foreign capital income | numeric | value | 2002 to 2025 |
| `anperind` | Other personal income | numeric | value | 1997 to 2025 |
| `anudlak` | Gains and losses on foreign shares not covered by a tax relief rule | numeric | value | 1997 to 2025 |
| `arbbidmvalm` | Labour market contribution and special pension contribution on earned income | numeric | value | 1994 to 2025 |
| `arbfors` | Unemployment insurance, union fees, and early retirement and flexible benefit contributions (box 52) | numeric | value | 1984 to 2025 |
| `arblhu` | Unemployment benefit | numeric | value |  |
| `arblhumv` | Unemployment benefit and training allowance | numeric | value |  |
| `askpli` | Other A-income not liable to labour market contribution | numeric | value | 2002 to 2025 |
| `atpabes` | ATP contributions at rate A for an employment, employee and employer share together | numeric | value | 1997 to 2025 |
| `atpbbes` | ATP contribution at rate B for an employment | numeric | value | 1997 to 2025 |
| `atpcbes` | ATP contribution at rate C for an employment | numeric | value | 1997 to 2025 |
| `atpdbes` | ATP contribution at rate D for an employment (from 2009) | numeric | value | 2006 to 2025 |
| `atpebes` | ATP contribution at rate E for an employment (from 2010) | numeric | value | 2010 to 2025 |
| `atpfbes` | ATP contribution at rate F for an employment (from 2011) | numeric | value | 2011 to 2025 |
| `atpsaml` | Total ATP contribution for the year | numeric | value | 1997 to 2025 |
| `bankakt` | Bank deposits at 31 December | numeric | value | 1995 to 2025 |
| `bankgaeld` | Debt to banks etc. at 31 December | numeric | value | 1987 to 2025 |
| `barnep` | Unemployment benefit paid during childcare leave | numeric | value | 1994 to 2013 |
| `bdagp` | Sickness and maternity benefit paid by municipalities to the self-employed | numeric | value |  |
| `befordr` | Declared commuting deduction | numeric | value | 1984 to 2025 |
| `beskst` | Employment status, 1980-2001 | integer | code | 1980 to 2001 |
| `beskst02` | Employment status, 2002-2013 | integer | code | 2002 to 2013 |
| `bosboern` | Housing benefit and child benefit | numeric | value | 2002 to 2025 |
| `brutto` | Taxable gross income before deductions (1980-2013) | numeric | value | 1980 to 2013 |
| `bunska` | Calculated basic state tax | numeric | value | 1994 to 2025 |
| `corfryns` | Taxable value of fringe benefits from employment | numeric | value | 1993 to 2025 |
| `corloen` | Cash wages from the tax authority's wage reporting registers | numeric | value | 2002 to 2025 |
| `cprtjek` | CPR check | character | code |  |
| `cprtype` | CPR type | character | code |  |
| `dagpenge_kontant_13` | Unemployment benefit and social assistance etc., total | numeric | value |  |
| `daktie` | Dividends and gains or losses on Danish shares and certain share-based investment fund certificates | numeric | value | 2002 to 2025 |
| `delpens` | Partial pension | numeric | value | 1988 to 2005 |
| `dispon_ny` | Disposable income, before the 2013 revision | numeric | value | 1980 to 2013 |
| `dspsum` | Special pension contribution | numeric | value | 1998 to 2008 |
| `eftlevhj` | Survivor's assistance | numeric | value | 2000 to 2025 |
| `eftloen` | Early retirement pay (including flexible benefit from 2009) | numeric | value |  |
| `ejd_skat_ejer_bolig` | Property tax (land tax) for home owners | numeric | value | 2010 to 2025 |
| `ejd_skat_lejer_bolig` | Property tax (land tax) for tenants | numeric | value | 2010 to 2025 |
| `ejendomsvurdering` | Cash value of property in Denmark owned at 31 December | numeric | value | 1994 to 2025 |
| `ejvskat` | Property value tax | numeric | value | 2000 to 2025 |
| `erhvervsindk` | Earned income, before the 2013 revision | numeric | value | 1994 to 2013 |
| `erhvervsindk_gl` | Earned income, old definition | numeric | value | 1980 to 2013 |
| `etabhui` | Deposits to establishment account (box 57) | numeric | value | 1984 to 2025 |
| `fagfkdb` | Union fees, deductible amount | numeric | value | 1993 to 2025 |
| `ferie_dagpenge` | Unemployment benefit paid to fund members on holiday | numeric | value | 2009 to 2025 |
| `flexlon_tilskud` | Flexible wage subsidy | numeric | value | 2013 to 2025 |
| `flexyd` | Flexible benefit | numeric | value | 2010 to 2025 |
| `folkefortid_13` | Old-age and disability pension etc. | numeric | value |  |
| `form` | Net wealth for tax purposes at year end, excluding pension wealth | numeric | value | 1980 to 1997 |
| `formrest_ny05` | Net residual wealth at year end, excluding pension wealth | numeric | value | 1997 to 2025 |
| `formueindk_brutto` | Interest income and realised gains or losses on securities, excluding imputed rent | numeric | value |  |
| `formueindk_ny` | Total capital income including imputed rent, before the 2013 revision | numeric | value | 1980 to 2013 |
| `fosfufrd` | Pension contributions to private instalment pension schemes, deductible part | numeric | value |  |
| `fradrag` | Total calculated deductions from taxable income | numeric | value |  |
| `fradragbes` | Employment deduction | numeric | value | 2007 to 2025 |
| `frdudl` | Tax deductions for income from abroad eligible for relief | numeric | value | 2002 to 2025 |
| `friofbef` | Indicator for free public transport card | numeric | code | 1996 to 2025 |
| `gaeld_til_off` | Interest-bearing arrears to the tax authority | numeric | value | 2013 to 2016 |
| `gevafkap` | Recaptured depreciation and capital income from certain gains and losses | numeric | value | 1996 to 2025 |
| `gron_check` | Green cheque, compensation for green taxes | numeric | value | 2010 to 2025 |
| `haedgavs` | Honorary gifts etc. without labour market contribution or preliminary tax | numeric | value | 1996 to 2025 |
| `honny` | Fee remuneration liable to labour market contribution | numeric | value | 1994 to 2025 |
| `indbeeft` | Payments into early retirement (early retirement contribution) | numeric | value | 1999 to 2025 |
| `indestpi` | Deposits in banks etc., market value of bonds and mortgage deeds in custody at 31 December | numeric | value | 1983 to 2025 |
| `indskib` | Net income from ship shares, including wind turbines covered by the share rules | numeric | value | 1986 to 2025 |
| `intgrayd` | Integration benefit for refugees, social assistance to foreigners | numeric | value | 1999 to 2025 |
| `invudl` | Distribution from investment funds with dividend tax withheld | numeric | value | 1991 to 2025 |
| `jubjub` | Anniversary bonus and severance pay excluding pension | numeric | value | 2002 to 2025 |
| `kapindkp` | Taxable capital income calculated by the tax authority | numeric | value | 1987 to 2025 |
| `kapitialt` | Total capital income excluding share income | numeric | value | 2002 to 2025 |
| `kapitpriv` | Total capital income excluding share income and business capital income | numeric | value | 2002 to 2025 |
| `kapitvirk` | Total business capital income | numeric | value | 2002 to 2025 |
| `kappens` | Deduction from personal income for private capital pension and capital insurance | numeric | value | 1987 to 2013 |
| `kapvaers` | Reserve fund distributions from credit associations and capital value increases of capital-type pension schemes | numeric | value | 1993 to 2025 |
| `khflygt` | Activation benefit, social assistance recipients | numeric | value | 1994 to 2025 |
| `kiskat` | Church tax for members of the national church | numeric | value |  |
| `kmskat` | Municipal tax | numeric | value |  |
| `koejd` | Cash value of property in Denmark owned at 31 December | numeric | value | 1983 to 2025 |
| `kom_res_forlob` | Municipal resource programme, resource programme benefit | numeric | value | 2013 to 2025 |
| `kontanthj_13` | Social assistance (maintenance) | numeric | value | 1994 to 2025 |
| `konthj` | Taxable social assistance (maintenance) | numeric | value | 1994 to 2025 |
| `kontskfri` | Tax-free social assistance | numeric | value | 2002 to 2025 |
| `kont_gl` | Social assistance 1980-1993 | numeric | value | 1980 to 1993 |
| `korstoett` | Housing support and housing benefit | numeric | value | 1984 to 2025 |
| `korydial` | Child benefit and family allowance paid, scaled to a full calendar year | numeric | value | 1984 to 2025 |
| `kursakt` | Market value of Danish shares and investment fund certificates in custody at 31 December | numeric | value | 1984 to 2025 |
| `kursgevinster` | Capital gains | numeric | value | 2019 to 2025 |
| `kursusg` | Allowance for courses and travel in labour market training and single subjects | numeric | value | 1994 to 2025 |
| `ledighedsydelse` | Benefit paid to unemployed people assigned to flexible jobs | numeric | value | 2005 to 2025 |
| `lejev_egen_bolig` | Imputed rent of own home | numeric | value |  |
| `lejindt` | Taxable net rental income from renting out a home part of the year, and summer house and room rental | numeric | value | 1993 to 2025 |
| `lignfrdp` | Assessment deductions | numeric | value | 1987 to 2025 |
| `loenmio` | Other employee expenses (box 58) | numeric | value | 1984 to 2025 |
| `loenmv` | Total wage income, before the 2013 revision | numeric | value | 1980 to 2013 |
| `loenskpl` | Taxable wage income including fringe benefits and taxable wages from abroad | numeric | value | 2002 to 2025 |
| `mllska` | Calculated middle-bracket state tax | numeric | value | 1994 to 2009 |
| `netovskud` | Net profit from self-employment, before capital income and expenses, before the 2013 revision | numeric | value | 1994 to 2013 |
| `netovskud_13` | Net profit from self-employment (from 1987 after capital income and expenses) | numeric | value |  |
| `netovskud_gl` | Net profit from self-employment, before capital income and expenses, old definition | numeric | value | 1980 to 2013 |
| `nystgr` | Occupational grouping, 1980-1995 | character | code | 1980 to 1995 |
| `oblakt` | Market value of bonds in custody (assets) at 31 December | numeric | value | 1995 to 2025 |
| `oblgaeld` | Market value of bond debt at 31 December | numeric | value | 1995 to 2025 |
| `offpens` | Old-age and disability pension | numeric | value |  |
| `offpens_efterlon_13` | Old-age and disability pension, heating aid, early retirement pay and flexible benefit | numeric | value |  |
| `off_overforsel_13` | Public transfers | numeric | value |  |
| `omfang` | Extent of tax liability | character | code |  |
| `omfskpl` | Code for the extent of tax liability, 1980-2001 | numeric | code | 1980 to 2001 |
| `overforsindk` | Transfer income including payments from pension funds, instalment pensions etc. | numeric | value | 1980 to 2013 |
| `overg` | Transitional benefit | numeric | value | 1994 to 2006 |
| `ovrig_dagpenge_akas_13` | All payments from unemployment insurance funds except early retirement, transitional benefit, unemployment benefit and similar | numeric | value |  |
| `ovrig_kontanthjalp_13` | Activation, unemployment and rehabilitation benefits etc. | numeric | value | 1983 to 2025 |
| `ovrig_overforsel_13` | Other transfers (student grants, housing benefit, green cheque and child benefit) | numeric | value | 1983 to 2025 |
| `ovskejd` | Imputed rent of own home (calculated by the tax authority) | numeric | value | 1980 to 1999 |
| `ovskejd02_ny` | Imputed rent of own home, 1984-2006 | numeric | value | 1984 to 2006 |
| `ovskejd07` | Imputed rent of own home, 2007-2013 | numeric | value | 2007 to 2013 |
| `pantakt` | Market value of mortgage deeds in custody (assets) at 31 December | numeric | value | 1995 to 2025 |
| `pantgaeld` | Mortgage deed debt at 31 December | numeric | value | 1987 to 2025 |
| `pasboern` | Benefits from municipalities other than social assistance, activation, rehabilitation, introduction benefit and survivor's assistance | numeric | value | 1994 to 2004 |
| `penbpa` | Pension payments liable to labour market contribution | numeric | value | 1994 to 2025 |
| `penbpb` | Pension payments from former employers, not liable to labour market contribution | numeric | value | 1994 to 2025 |
| `pensblb2` | Pension paid by an insurance company or bank | numeric | value | 1990 to 2025 |
| `pensblb7` | Pension from a pension fund | numeric | value | 1991 to 2025 |
| `perindkialt` | Total personal income excluding imputed rent, before deduction of interest expenses, before the 2013 revision | numeric | value | 1980 to 2013 |
| `perindkp` | Taxable personal income calculated by the tax authority | numeric | value | 1987 to 2025 |
| `peroevrigformue` | Share income, profit or loss from ship shares, summer house rental income etc., before the 2013 revision | numeric | value | 1980 to 2013 |
| `peroevrigformue_13` | Share income, profit or loss from ship shares, summer house rental income etc., 2013 definition | numeric | value |  |
| `persamlinknetrent_ny` | Total income including imputed rent less deductible interest expenses, before the 2013 revision | numeric | value | 1980 to 2013 |
| `personindk` | Total personal income without capital income, before deduction of labour market contribution and special pension contribution | numeric | value |  |
| `pfrdkm` | Personal allowance for municipality, county or health contribution, and church tax | numeric | value | 1983 to 2025 |
| `pfrdst` | Personal allowance for state tax | numeric | value |  |
| `privat_pension_13` | Private pensions paid out | numeric | value | 1991 to 2025 |
| `qaktie` | Value of share option remuneration | numeric | value | 2002 to 2025 |
| `qaktivf` | Total assets at year end excluding pension wealth | numeric | value | 1980 to 2005 |
| `qaktivf_ny05` | Assets at year end excluding pension wealth | numeric | value | 1995 to 2025 |
| `qaktska` | Tax on share income reported to the tax authority | numeric | value | 1994 to 2025 |
| `qanden` | Fees that are taxable but carry no labour market contribution or preliminary tax | numeric | value | 2002 to 2025 |
| `qandpens` | Payments from labour market pensions (excluding civil servant pensions) and private pensions | numeric | value | 1991 to 2025 |
| `qarblos` | Payments from unemployment insurance funds of unemployment benefit and similar | numeric | value | 2002 to 2025 |
| `qbistyd` | Social assistance, activation, rehabilitation, integration and unemployment benefits | numeric | value | 1994 to 2025 |
| `qbistyd2` | Taxable social assistance, activation and rehabilitation benefits | numeric | value | 1994 to 2025 |
| `qeftlon` | Early retirement pay, transitional benefit and (from 2008) flexible benefit | numeric | value |  |
| `qhvirksk` | Preliminary tax on amounts withdrawn from business schemes | numeric | value | 1988 to 2025 |
| `qivark` | Benefit paid by unemployment insurance funds to entrepreneurs | numeric | value | 1988 to 2001 |
| `qmidyd` | Temporary transfer income (social assistance, benefits including leave benefits) | numeric | value | 1980 to 2013 |
| `qorlov` | Benefit during childcare leave and sabbatical | numeric | value | 2002 to 2003 |
| `qorlov2` | Benefit paid by unemployment insurance funds during leave for childcare, education and sabbatical | numeric | value | 1994 to 2013 |
| `qpassiv` | Liabilities at year end for tax purposes | numeric | value | 1980 to 1996 |
| `qpassivn` | Liabilities at year end | numeric | value | 1995 to 2025 |
| `qpensialt` | All pension income | numeric | value | 1980 to 2013 |
| `qpensny` | Old-age and disability pension, partial pension and tax-free supplements to disability pensioners | numeric | value | 1980 to 2013 |
| `qpenspri` | Payments from labour market pensions (excluding civil servant pensions) and private pensions from Denmark | numeric | value | 1991 to 2025 |
| `qrentind` | Total taxable interest income from Denmark except interest income in self-employment | numeric | value |  |
| `qrentud2` | Total deductible interest expenses including business interest | numeric | value | 1980 to 2013 |
| `qsar` | A range of one-off incomes and profit on sale of property under certain conditions | numeric | value | 1980 to 1995 |
| `qskatfri` | Tax-free wages from police and judiciary in Greenland, DANIDA and others | numeric | value | 1994 to 2025 |
| `qsplindk` | Taxable income | numeric | value |  |
| `qtilpens` | Pensions paid by ATP (ATP, special and temporary pension) | numeric | value |  |
| `qtjpens` | Civil servant pension including pension to surviving spouses and children | numeric | value | 1991 to 2025 |
| `quddydl` | Training allowance to unemployed people | numeric | value | 1988 to 2025 |
| `qudink` | Personal income from abroad other than wages | numeric | value | 2002 to 2025 |
| `rentbank` | Interest income from bonds, mortgage deeds in custody and bank deposits in Denmark | numeric | value |  |
| `renteindk` | Total taxable interest income from Denmark | numeric | value | 1980 to 2013 |
| `rentpbed` | Interest income from mortgage deeds not in custody | numeric | value | 1993 to 2009 |
| `rentudgpr` | Deductible interest expenses, excluding interest expenses abroad and in self-employment | numeric | value |  |
| `rentudio` | Other interest expenses | numeric | value | 1984 to 2025 |
| `rentupri` | Interest expense on mortgage debt | numeric | value | 1984 to 2025 |
| `rentvirk` | Interest income related to business, including net interest income from abroad | numeric | value | 2002 to 2025 |
| `resuink` | Residual income including child maintenance, before the 2013 revision | numeric | value | 1994 to 2013 |
| `resuink_13` | Residual income including child maintenance | numeric | value |  |
| `resuink_gl` | Residual income including fee remuneration and child maintenance, old definition | numeric | value | 1980 to 2013 |
| `reval` | Rehabilitation benefit | numeric | value | 1994 to 2025 |
| `rntiovir` | Interest income from Denmark in business | numeric | value | 1987 to 2025 |
| `rntudiov` | Interest expenses in business | numeric | value | 1987 to 2025 |
| `rntudstu` | Interest expense on student loans | numeric | value | 1988 to 2025 |
| `rnt_udg_off_gaeld` | Interest expense on debt to the public sector | numeric | value | 2013 to 2019 |
| `rudgbank` | Interest expense to banks including mortgage deeds in custody | numeric | value | 1987 to 2025 |
| `samlink_ny` | Total income including imputed rent before deduction of interest expenses, before the 2013 revision | numeric | value | 1980 to 2013 |
| `samskat` | Code for whether a person is jointly taxed with another person | numeric | code |  |
| `sfrifond` | Tax-free distributions from foundations and associations | numeric | value | 1995 to 2025 |
| `skatfriyd` | Tax-free income | numeric | value |  |
| `skatmvialt_13` | Tax, labour market contribution and special pension in total, excluding church tax | numeric | value |  |
| `skatmvialt_ny` | Tax, labour market contribution and special pension in total, before the 2013 revision | numeric | value | 1980 to 2013 |
| `skattot_13` | Total personal final tax including foreign tax paid, excluding church tax | numeric | value |  |
| `skattot_ny` | Total personal final tax including foreign tax paid, before the 2013 revision | numeric | value | 1980 to 2013 |
| `skpldgan` | Number of taxable days in the year | numeric | value | 1980 to 2001 |
| `sluskat` | Total final tax | numeric | value |  |
| `slutbid` | Total labour market contribution | numeric | value | 1994 to 2025 |
| `slut_lignet` | Indicator for final assessment | numeric | code | 2014 to 2025 |
| `soemand` | Wage income from employment as a seaman | numeric | value | 1994 to 2025 |
| `st12pct` | 12 per cent state tax | numeric | value | 1987 to 1993 |
| `st22pct` | 22 per cent state tax | numeric | value | 1987 to 1993 |
| `st6pct` | 6 per cent state tax | numeric | value | 1987 to 1993 |
| `stip` | Student grants from the State Educational Grant and Loan Scheme (SU) | numeric | value | 1983 to 2025 |
| `stskat` | State tax | numeric | value |  |
| `sundhedsbidrag` | Health contribution | numeric | value | 2007 to 2018 |
| `syg_barsel_13` | Sickness benefit paid by municipalities | numeric | value |  |
| `tbkont` | Repaid social assistance and other deductions | numeric | value | 2002 to 2025 |
| `tbkonthj` | Repaid social assistance | numeric | value | 1997 to 2025 |
| `tilbtot` | Tax-free supplement to old-age and disability pensioners | numeric | value | 1984 to 2025 |
| `topska` | Calculated top-bracket state tax | numeric | value | 1994 to 2025 |
| `udbytter` | Dividends | numeric | value | 2019 to 2025 |
| `uddan` | Unemployment benefit paid during leave for education | numeric | value | 1994 to 2003 |
| `udd_yd` | Education benefit, unemployment benefit and labour market benefit for unemployed people who exhaust their benefit entitlement | numeric | value | 2013 to 2025 |
| `udkainvr` | Net interest in foreign business | numeric | value | 1987 to 2025 |
| `udlakt` | Foreign assets | numeric | value | 2002 to 2025 |
| `udlfakf` | Foreign capital income covered by a tax relief rule | numeric | value | 1986 to 2025 |
| `udlin2ka` | Foreign capital income exempt under a double taxation agreement (old exemption) | numeric | value | 1987 to 2025 |
| `udloen` | Wages for work abroad, the part identifiable separately from other foreign personal income | numeric | value | 2002 to 2025 |
| `udlpens` | Pensions from abroad | numeric | value | 1998 to 2025 |
| `udlskat` | Foreign tax paid on income abroad | numeric | value | 2002 to 2025 |
| `udprigael` | Debt to mortgage credit institutions, banks etc. abroad | numeric | value | 1997 to 2025 |
| `ulaktie` | Dividends from foreign shares and gains and losses on foreign shares etc. | numeric | value | 2002 to 2025 |
| `underhol` | Maintenance paid (deduction from taxable income) | numeric | value |  |
| `unhindk` | Maintenance and child maintenance received | numeric | value | 1997 to 2025 |
| `varmehjalp` | Heating aid for old-age pensioners | numeric | value | 2002 to 2025 |
| `version` | Module data version | numeric | code | 2004 to 2025 |
| `virkkod` | Code for whether tax is calculated within or outside the business scheme | numeric | code | 1987 to 2025 |
| `virkordind` | Net amount paid into the business schemes (special scheme for the self-employed and artists) | numeric | value | 1987 to 2025 |
| `virksk` | Preliminary tax on amounts transferred to the business scheme, the cyclical equalisation scheme and the artists' scheme | numeric | value | 1987 to 2025 |
| `virksomheds_praktik` | Unemployment benefit to people in work placements | numeric | value | 2009 to 2025 |

- **`adagp`:** The variable list gives no years for this variable.
- **`aktieindk`:** DST flags a data break within this variable.
- **`amtssk`:** DST flags a data break within this variable.
- **`andbistandyd`:** DST flags a data break both within this variable and across variables.
- **`andoverforsel`:** DST flags a data break both within this variable and across variables.
- **`arbbidmvalm`:** DST flags a data break within this variable.
- **`arbfors`:** DST flags a data break within this variable.
- **`arblhumv`:** DST flags a data break within this variable.
- **`bankgaeld`:** The variable list shows no data for 1994.
- **`befordr`:** DST flags a data break within this variable.
- **`brutto`:** DST flags a data break within this variable.
- **`corfryns`:** DST flags a data break both within this variable and across variables.
- **`delpens`:** DST flags a data break across variables. DST's variable list shows 1988 to 2005, but its documentation page gives validity from 1 January 1988 to 31 December 2006.
- **`dispon_ny`:** DST flags a data break within this variable. DST's page says the variable is replaced by dispon_13.
- **`eftloen`:** DST flags a data break within this variable.
- **`ejendomsvurdering`:** DST flags a data break both within this variable and across variables.
- **`erhvervsindk`:** DST flags a data break both within this variable and across variables. DST's page says the variable is replaced by erhvervsindk_13.
- **`erhvervsindk_gl`:** DST flags a data break both within this variable and across variables. DST's page says the variable is replaced by erhvervsindk_13.
- **`form`:** DST flags a data break both within this variable and across variables.
- **`formrest_ny05`:** DST flags a data break across variables.
- **`formueindk_brutto`:** DST flags a data break within this variable. A variable of the 2013 revision. DST's variable list shows it from 1980, but its documentation page gives validity from 1 January 1987, as for perindkialt_13. Use 1987 as the first year.
- **`formueindk_ny`:** DST flags a data break within this variable. DST's page says the variable is replaced by formueindk_brutto.
- **`fradrag`:** DST flags a data break within this variable.
- **`gaeld_til_off`:** DST's register history (https://www.dst.dk/extranet/ForskningVariabellister/Registerhistorik/IND.html) records on 23 August 2022 that IND was re-run for 2017 to 2020 because this variable had not been reset in those years and so carries no content. DST presumes the cause is the tax authority phasing out its EFI system. The variable list shows it for 2013 to 2016 only.
- **`koejd`:** DST flags a data break both within this variable and across variables.
- **`konthj`:** DST flags a data break both within this variable and across variables.
- **`kont_gl`:** DST flags a data break both within this variable and across variables.
- **`korstoett`:** DST flags a data break within this variable.
- **`korydial`:** DST flags a data break within this variable.
- **`lejev_egen_bolig`:** DST flags a data break within this variable. A variable of the 2013 revision. DST's variable list shows it from 1980, but its documentation page gives validity from 1 January 1987, as for perindkialt_13. Use 1987 as the first year.
- **`loenmv`:** DST flags a data break both within this variable and across variables. DST's page says the variable is replaced by loenmv_13.
- **`netovskud`:** DST flags a data break both within this variable and across variables. DST's page says the variable is replaced by netovskud_13. DST's variable list shows 1994 to 2013, but its documentation page gives validity from 1 January 1995 to 31 December 2013.
- **`netovskud_13`:** DST flags a data break both within this variable and across variables. A variable of the 2013 revision. DST's variable list shows it from 1980, but its documentation page gives validity from 1 January 1987, as for perindkialt_13. Use 1987 as the first year.
- **`netovskud_gl`:** DST flags a data break both within this variable and across variables. DST's page says the variable is replaced by netovskud_13.
- **`off_overforsel_13`:** DST flags a data break both within this variable and across variables. A variable of the 2013 revision. DST's variable list shows it from 1980, but its documentation page gives validity from 1 January 1987, as for perindkialt_13. Use 1987 as the first year.
- **`omfang`:** Code for the extent of tax liability. Code 1 is the group DST publishes on: at least 15 at the end of the year, fully taxable all year and resident in Denmark at the start and end of the year. DST flags a data break within this variable: before 2010 the set of values depends on who was in the tax authority's final assessment register that year. Code 5 (dead and not assessed) exists from 2002, and before that those people have code 2. DST's list shows the variable from 1980 and its page says the variable exists from 1980, but the page's validity field gives 1 January 1993.
- **`overforsindk`:** DST flags a data break both within this variable and across variables. DST's page says the variable is replaced by off_overforsel_13.
- **`overg`:** DST flags a data break across variables.
- **`ovrig_dagpenge_akas_13`:** DST's variable list shows 1980 to 2025, but its documentation page gives validity from 1 January 1983.
- **`ovrig_kontanthjalp_13`:** The variable list shows no data for 1991, 1992, 1993.
- **`ovskejd02_ny`:** DST flags a data break both within this variable and across variables. DST's page says the variable is replaced by ovskejd07. DST's variable list shows 1984 to 2006, but its documentation page gives validity from 1 January 1984 to 31 December 2007.
- **`ovskejd07`:** DST flags a data break across variables. DST's page says the variable is replaced by lejev_egen_bolig.
- **`pantgaeld`:** The variable list shows no data for 1994.
- **`perindkialt`:** DST flags a data break within this variable. DST's page says the variable is replaced by perindkialt_13.
- **`peroevrigformue`:** DST flags a data break both within this variable and across variables.
- **`persamlinknetrent_ny`:** DST flags a data break within this variable.
- **`personindk`:** Total personal income without capital income, before labour market contribution and special pension contribution. DST flags a data break both within this variable and across variables. The page's validity field says the variable ended on 31 December 2013, but its text gives a formula for 2014 onwards and the variable list shows it to 2025.
- **`qaktivf`:** DST flags a data break both within this variable and across variables. DST's variable list shows 1980 to 2005, but its documentation page gives validity from 1 January 1980 to 31 December 2006.
- **`qaktivf_ny05`:** DST flags a data break both within this variable and across variables.
- **`qandpens`:** DST flags a data break both within this variable and across variables.
- **`qivark`:** DST flags a data break within this variable.
- **`qmidyd`:** DST flags a data break both within this variable and across variables. DST's page says the variable is replaced by dagpenge_kontant_13.
- **`qorlov2`:** DST flags a data break both within this variable and across variables.
- **`qpassiv`:** DST flags a data break both within this variable and across variables.
- **`qpassivn`:** DST flags a data break across variables.
- **`qpensialt`:** DST flags a data break both within this variable and across variables.
- **`qpensny`:** DST flags a data break within this variable.
- **`qpenspri`:** DST flags a data break across variables.
- **`qrentud2`:** DST's page says this variable is replaced by rentudgpr.
- **`qsplindk`:** DST flags a data break within this variable.
- **`qtilpens`:** DST flags a data break within this variable.
- **`qtjpens`:** DST flags a data break across variables.
- **`renteindk`:** DST flags a data break both within this variable and across variables.
- **`rentudgpr`:** A variable of the 2013 revision. DST's variable list shows it from 1980, but its documentation page gives validity from 1 January 1987, as for perindkialt_13. Use 1987 as the first year.
- **`resuink`:** DST flags a data break both within this variable and across variables. DST's page says the variable is replaced by resuink_13.
- **`resuink_gl`:** DST flags a data break both within this variable and across variables. DST's page says the variable is replaced by resuink_13.
- **`rnt_udg_off_gaeld`:** Deductible interest on arrears to the public sector. DST's page says the variable exists from 2014 to 2020, the variable list shows 2013 to 2019, and the register history (https://www.dst.dk/extranet/ForskningVariabellister/Registerhistorik/IND.html) says on 1 December 2022 that it has been out of use since 2020 and was removed from the 2020 and 2021 versions of IND.
- **`samlink_ny`:** DST flags a data break within this variable.
- **`samskat`:** The variable list shows no data for 2003.
- **`skatfriyd`:** DST flags a data break both within this variable and across variables.
- **`skatmvialt_13`:** DST flags a data break within this variable. A variable of the 2013 revision. DST's variable list shows it from 1980, but its documentation page gives validity from 1 January 1987, as for perindkialt_13. Use 1987 as the first year.
- **`skatmvialt_ny`:** DST flags a data break within this variable. DST's page says the variable is replaced by skatmvialt_13.
- **`skattot_13`:** DST flags a data break within this variable. A variable of the 2013 revision. DST's variable list shows it from 1980, but its documentation page gives validity from 1 January 1987, as for perindkialt_13. Use 1987 as the first year.
- **`skattot_ny`:** DST flags a data break both within this variable and across variables. DST's page says the variable is replaced by skattot_13.
- **`stip`:** DST flags a data break both within this variable and across variables.
- **`sundhedsbidrag`:** The health contribution was introduced with the 2007 municipal reform at 8 per cent of taxable income. From 2012 it fell by one percentage point a year, was 1 per cent in 2018 and no longer exists from 2019. DST's register history (https://www.dst.dk/extranet/ForskningVariabellister/Registerhistorik/IND.html) records on 23 August 2022 that the variable for 2019 was deleted because it had no content.
- **`tilbtot`:** DST flags a data break within this variable.
- **`underhol`:** DST flags a data break within this variable.
- **`virkkod`:** The variable list shows no data for 1994.
- **`virkordind`:** DST flags a data break within this variable.

</details>

*DST publishes no labels for 2 of these columns. Where the Label column is filled in anyway, it is this guide's reading of the column name, not an official description.*

*No published source gives a data type for 244 of these 245 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `pnr`.

**Joins to other registers:**

- `pnr` joins to **BEF** (many-to-one).

<details>
<summary>Value sets for the coded columns (5)</summary>

<details class="rg-sys">
<summary><code>beskst02</code> Beskaeftigelsesstatus, 2002 onwards (AKM/Indkomst), 13 codes</summary>

::: {.rg-values}

`01`
:   Selvstændig

`02`
:   Medarbejdende ægtefælle

`03`
:   Lønmodtager og ejer af virksomhed

`04`
:   Lønmodtager

`05`
:   Lønmodtager med understøttelse

`06`
:   Pensionist og ejer af virksomhed

`07`
:   Pensionist

`08`
:   Øvrige

`09`
:   Efterlønsmodtager

`10`
:   Arbejdsløs mindst halvdelen af året (nettoledighed)

`11`
:   Modtager af dagpenge (aktivering og lign., sygdom, barsel og orlov)

`12`
:   Kontanthjælpsmodtager

`99`
:   Ikke i AKM

:::

</details>

<details class="rg-sys">
<summary><code>socio13</code> Socioøkonomisk klassifikation (SOCIO13), 31 codes</summary>

::: {.rg-values}

`11`
:   Selvstændige

`110`
:   Selvstændige

`111`
:   Selvstændige erhvervsdrivende med 10 eller flere ansatte

`112`
:   Selvstændige erhvervsdrivende med 5-9 ansatte

`113`
:   Selvstændige erhvervsdrivende med 1-4 ansatte

`114`
:   Selvstændige erhvervsdrivende uden ansatte

`12`
:   Medarbejdende ægtefælle

`120`
:   Medarbejdende ægtefælle

`13`
:   Lønmodtagere

`131`
:   Lønmodtagere med ledelsesarbejde

`132`
:   Lønmodtager i arbejde der forudsætter færdigheder på højeste niveau

`133`
:   Lønmodtager i arbejde der forudsætter færdigheder på mellemniveau

`134`
:   Lønmodtager i arbejde der forudsætter færdigheder på grundniveau

`135`
:   Andre lønmodtagere

`139`
:   Lønmodtager uden nærmere angivelse

`21`
:   Arbejdsløs mindst halvdelen af året

`210`
:   Arbejdsløse mindst halvdelen af året

`22`
:   Sygedagpenge, orlov mv.

`220`
:   Modtager af sygedagpenge, uddannelsesgodtgørelse, orlovsydelser mv.

`31`
:   Uddannelsessøgende

`310`
:   Under uddannelse, inkl. skoleelever på min. 15 år

`32`
:   Pensionist/efterløn

`321`
:   Førtidspensionister

`322`
:   Folkepensionister

`323`
:   Efterlønsmodtagere mv.

`33`
:   Kontanthjælp

`330`
:   Kontanthjælpsmodtagere

`41`
:   Andre

`410`
:   Andre

`42`
:   Børn

`420`
:   Børn under 15 år, ultimo året

:::

</details>

<details class="rg-sys">
<summary><code>beskst</code> Beskaeftigelsesstatus, 1976-2001 (AKM/Indkomst), 9 codes</summary>

::: {.rg-values}

`01`
:   Selvstændig

`02`
:   Medarbejd.

`03`
:   Lønmodt. m. virksom.

`04`
:   Lønmodtager

`05`
:   Lønmodtager med understøt.

`06`
:   Pensionist m. virksom.

`07`
:   Pensionist

`08`
:   Øvrige

`99`
:   Ikke i AKM

:::

</details>

<details class="rg-sys">
<summary><code>nystgr</code> Stillingsgruppering, 1980-1995 (AKM), not listed</summary>

Not listed here - see [DST's classification](https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/NYSTGR)

</details>

<details class="rg-sys">
<summary><code>omfang</code> Omfang af skattepligt (AKM/Indkomst), 7 codes</summary>

::: {.rg-values}

`0`
:   Børn under 15 år og uden indkomst og formue (1998-2001)

`1`
:   Fuldt skattepligtig og har bopæl både primo og ultimo året

`2`
:   Har ikke boet i Danmark hele året, eller er død i løbet af året

`3`
:   Findes i oplysningsseddelregisteret men ikke i slutligningsregisteret (fra 2002)

`4`
:   Personer under 15 år uden indkomst, samt personer der ikke er skattepligtige

`5`
:   Er død (bobehandlingskode) og ingen indkomst i slutligningsregisteret

`6`
:   Indkomst usandsynlig for mindst en person i familien, kan ikke rettes konsistent

:::

</details>

- **`beskst02`:** Not comparable with beskst (see beskst's own reader_note): DST states this directly, not just a difference of degree. Comparable with beskst13 with named exceptions: self-employment income is measured net of capital income in beskst13 rather than gross, and beskst13's amount thresholds are price-adjusted where beskst02's are not. A study spanning both should read DST's own change note before treating them as one continuous series.
- **`socio13`:** Two codes are easy to misread. `410` is **Andre** (other), not unemployed: the unemployed are `210`. And `420` is **children under 15**, a known category rather than a missing value, so it appearing in an adult cohort means the index date is wrong rather than the data being incomplete.
- **`beskst`:** Not comparable with beskst02, in DST's own words, not just a difference of degree: people with an unemployment share over 50 percent, and people on efterløn (early retirement pay), get their own codes under beskst02 that this code list does not have, and the rules for who counts as self-employed also changed. See beskst02's reader_note.
- **`nystgr`:** Retired in 1995 and replaced by DISCO. A code's meaning can shift within the window a study covers: DST's own page notes that code 5100 changed meaning in 1992 (the group it now names used code 5500 before that year), so a series spanning 1992 needs the year-by-year note on the source page, not just the current label.
- **`omfang`:** Code 2 changed meaning at the 2002 boundary: before 2002 (and again 2002-2009) it also absorbed children under 15 with no income or wealth, a group that codes 0 and 4 cover separately in other years. Code 5 (died, not settled) only exists from 2002; before that, a death with no settled income was coded 2 instead. DST does not publish exact boundary dates for this drift the way it does for codes 0 and 3 (see above), so treat "2002" as DST's own rounding, not a verified cutover date. DST's own publications and statistikbanktabeller are restricted to omfang=1: an analysis that does not filter on it silently includes partial-year residents, the newly dead, and unsettled records alongside ordinary full-year taxpayers.

Where these values come from:

- **`beskst02`:** [DST high-quality variable documentation: BESKST02](https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/BESKST02).
- **`socio13`:** [DST's SOCIO classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/socio) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/007fb11c-4b35-4c7a-ad2d-f0a2cb0155c0csv_da)).
- **`beskst`:** [DST high-quality variable documentation: BESKST](https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/BESKST).
- **`nystgr`:** [DST high-quality variable documentation: NYSTGR](https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/NYSTGR).
- **`omfang`:** [DST high-quality variable documentation: OMFANG](https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/personindkomster/omfang).

</details>

**How it is computed:**

**`perindkialt_13`**

```
PERINDKIALT_13 = ERHVERVSINDK_13 + OFF_OVERFORSEL_13 + PRIVAT_PENSION_13 + FORMUEINDK_BRUTTO + RESUINK_13
```
**`loenmv_13`**

```
LOENMV_13 = LOENSKPL + QSKATFRI (1994-) + JUBJUB (1995-) + QAKTIE (1999-) + ADAGPAGN (2002-2013) + ADAGPAG (1994-2001)
```
- `ERHVERVSINDK_13 = LOENMV_13 + HONNY + NETOVSKUD_13`
**`dispon_13`**

```
DISPON_13 = PERINDKIALT_13 + LEJEV_EGEN_BOLIG - RENTUDGPR - SKATMVIALT_13 - UNDERHOL
```
**`aekvivadisp_13`**

```
AEKVIVADISP_13 = family disposable income / (1 + 0.5 * (number of people over 14 in the family - 1) + 0.3 * number of people under 15)
```

**Worth knowing:**

- **`perindkialt_13`:** Total personal income before tax, labour market contribution and special pension contribution, excluding the imputed rent of an own home and without deducting interest expenses. For the self-employed it can be negative. Some incomes are not in it, for example employer-administered pension contributions, pensions withdrawn early, lottery winnings and tax-free health supplements to pensioners. DST flags a data break within this variable. Its page lists the changes over time: tax-free social assistance and heating aid are included from 2002, the green cheque from 2010, repaid social assistance is deducted from 1997, and from 2016 the data are extracted in early August after the income year instead of early November. This is a variable of the 2013 revision of the income statistics, which DST planned in December 2014 to carry back to 1987 "i det omfang, datagrundlaget er tilstrækkeligt" (Quitzau, Revision af indkomststatistikken, https://www.dst.dk/Site/Dst/SingleFiles/hojkvalbilagOmr.aspx?filename=908fbc98-9acb-4a4f-b065-c1dd40f15aacRevision_af_indkomststatistikken_v1). DST's variable list shows it from 1980, but its documentation page gives validity from 1 January 1987. Use 1987 as the first year. The older perindkialt, without _13, ends in 2013 and is defined differently, so a series across 2013 should use this variable throughout.
- **`loenmv_13`:** Total wage income: taxable wages including fringe benefits, tax-free wages, anniversary and severance pay, share option value and board fees. It is after employer-administered pension contributions and ATP, and before labour market contribution. It includes pay during sickness and maternity leave and employer-paid sickness benefit. Fees for consultancy and lectures are in honny, not here. DST flags a data break both within this variable and across variables. Its page lists the changes over time: wage is taken from the final assessment register from 1994, fringe benefits are included from 1994, anniversary and severance pay from 1995, share options from 1999, wages paid to non-taxable people without a personal identifier from 2011, a range of foreign incomes moved from resuink_13 into wages in 2012 (13,713 people that year), and from 2013 flexible-job wage subsidy is no longer in wages. A variable of the 2013 revision. DST's variable list shows it from 1980, but its documentation page gives validity from 1 January 1987, as for perindkialt_13. Use 1987 as the first year. The older loenmv ends in 2013.
- **`erhvervsindk_13`:** Earned income: wages, net profit from self-employment after capital income and interest in the business, and fees liable to labour market contribution. It is before labour market contribution and special pension contribution, and can be negative for the self-employed. DST's page spells the name ERHVERSINDK_13 in some of its formulas, but the variable list spells it erhvervsindk_13. DST flags a data break both within this variable and across variables. Its page lists the changes over time: capital income and interest expenses of a self-employed business can only enter from 1987, fringe benefits, foreign business profit and fee income are included from 1994, share options from 1999, and from 2007 sickness and maternity benefit sits under fee income instead of under profit from self-employment. A variable of the 2013 revision. DST's variable list shows it from 1980, but its documentation page gives validity from 1 January 1987, as for perindkialt_13. Use 1987 as the first year. The older erhvervsindk and erhvervsindk_gl end in 2013.
- **`dispon_13`:** Disposable income per person: income after tax and interest expenses, with the imputed rent of an own home added. It is not adjusted for family size, so use aekvivadisp_13 to compare people who live in families of different size. DST states that from the 2013 revision it replaced dispon_ny. Church tax is no longer counted as tax. DST's page lists no data break, but notes that the imputed rent is missing for about 20 per cent of people in 1980-1982, falling to 4 per cent in 1986, and that from 2016 the data are extracted in early August instead of early November, which raised disposable income by 0.2 per cent. DST's register history (https://www.dst.dk/extranet/ForskningVariabellister/Registerhistorik/IND.html) records that the first delivery for income years 2016, 2017 and 2018 lacked dispon_13 and aekvivadisp_13, among other variables, and that they followed in a later update.
- **`aekvivadisp_13`:** The family's disposable income divided by an equivalence factor, so that people in families of different size can be compared. Every member of the family gets the same value. The first adult counts 1, each further person over 14 counts 0.5 and each child under 15 counts 0.3, which is the OECD modified scale. A couple with two young children has a factor of 2.1, so a family income of 420,000 gives 200,000 for each of the four. A family is DST's e-family: people at the same address with certain relations, including children living at home under 25. DST flags no data break. Its page notes that for 2014 to 2016 data on tax-free social assistance were missing or wrong in some municipalities, and that an older version of the variable can differ slightly from DST's statistics. The register history (https://www.dst.dk/extranet/ForskningVariabellister/Registerhistorik/IND.html) records that the first delivery for income years 2016, 2017 and 2018 lacked this variable and that it followed in a later update.
- **`beskst13`:** Code for the person's main source of income in the income year, built in a fixed order of priority (early retirement, unemployed, other outside employment, social assistance, self-employed, and so on). It uses the same codes as beskst02, and is the basis of pre_socio and of socio13 in AKM. DST names two differences from beskst02: income of the self-employed is net of capital income and interest (about 8,000 people in 2012 change from self-employed to another category), and recipients of some benefits move from "other" to social assistance recipients. DST flags a data break within this variable. For 1980 to 1986 profit from self-employment is before interest expenses, which classifies more people as self-employed. From 2008 days on holiday benefit no longer count as unemployment, and working hours replace ATP as the measure of employment. From 2016 the data are extracted 7 to 8 months after the income year instead of 10 to 11 (11 months again for 2019 and 2020). DST's page for the variable, which is documented under AKM (https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/BESKST13), gives validity from 1 January 1991, while the IND list shows it from 1980. DST's register history (https://www.dst.dk/extranet/ForskningVariabellister/Registerhistorik/IND.html) records a correction on 27 January 2017: "I indkomstregistret er 15 til 35 tusinde personer fejlagtigt blevet placeret som efterlønsmodtagere i de nuværende data". Most of them became self-employed and the rest pensioners and wage earners. The error concerned the 2013 definitions for 1987 to 2014, which DST re-ran. It affected beskst13 and pre_socio.
- **`pre_socio`:** A preliminary version of socio13 in AKM, built from beskst13 and available a couple of months before it. DST recommends socio13 once AKM exists. It equals socio13 except that wage earners are not divided by occupation level, and it is built back to 1980 while socio13 starts in 1991. The self-employed are divided by number of employees from 1994. Students and young people in education who are wage earners in beskst13 and worked fewer than 950 hours in the year are coded 310 (student). DST flags a data break within this variable. DST's correction of 27 January 2017, described under beskst13, affected this variable for 1987 to 2014 in the 2013 definitions.
- **`year`:** Not a DST variable. It comes from fastreg's parquet conversion, which concatenates the yearly deliveries, so it exists in the data you read but not in DST's own documentation of this register.
