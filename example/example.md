---
title: MystMD NIST Tech Pubs Example
exports:
  - format: tex
    template: ../
authors:
  - name: Andrew Regenscheid
    orcid: 0000-0002-7859-8394
    affiliation: CSD
  - name : Ryan Galluzzo
    orcid: 0000-0003-0304-4239
    affiliation: ACD
affiliations:
  - id: CSD
    institution: "National Institute of Standards and Technology"
    department: "Computer Security Division, Information Technology Lab"
    city: "Gaithersburg"
    state: "MD"
    country: "USA"
  - id: ACD
    institution: "National Institute of Standards and Technology"
    department: "Applied Cybersecurity Division, Information Technology Lab"
    city: "Gaithersburg"
    state: "MD"
    country: "USA"
short_title: Tech Pubs Ex.
subtitle: A Prototype
doi: 10.6028/NIST.XXX.XXXX
options:
  publication_identifier: NIST SP 800-123
  publication_number: 800-123
keywords:
  - MyST Templates
  - NIST
numbering:
  title: false
  headings: true
bibliography:
  - refs.bib
  - references.bib
---

+++ {"part": "abstract"}

This is your abstract!

+++

## Introduction

Other content!

## This is Second Section

This is the beginning of the next section. We do interesting things in the {abbr}`CTG (Cryptographic Technology Group)`, like work on ML-KEM [@FIPS203] and ML-DSA [@FIPS204]. I don't know if it will automatically pick up other ones like CAC. Or CAPTCHA.

(subsection_target)=
### A Subsection

Here's an example of a subsection.

This section includes an example of a figure!  While images can be embedded using the basic markdown syntax, MyST has a figure directive that supports numbering, labels, and captions. That directive is used in [](#fig_proofing_process).

```{figure} graphics/ProofingProcess.pdf
:label: fig_proofing_process
:alt: Alternate text for the proofing process
:align: center

Proofing Process
```

Cross references to figures and other targets can be done in different ways.  The previous paragraph used Markdown-style syntax.  You can also reference @fig_proofing_process using shorthand. 

One new feature is the glossary, which can have terms like {term}`activation`. Or {term}`account recovery`.


### A Second Subsection

The figure directive shown in [](#subsection_target) isn't the only special feature.  You can do cross-references to other sections.  That's how the previous section was referred to. 

[@FIPS1402] contains requirements for cryptographic modules.

## Tables

You can include tables, too.

::::{table} A 20-60-20 Table
:label: tbl:test-table
:widths: "20 60% 20"

| Left     | Right    | Centered |
|:---------|---------:|:--------:|
| A1       | B1       | C1       |
| A2       | B2       | C2       |
| A3       | B3       | C3       |
| A4       | B4       | C4       |

::::


### Basic table directive with multipage

You can do long tables, too. Hopefully.

```{table} Periodic Table of Elements
:label: table-elements
:multipage: true

| Z  | Symbol | Element       | Group | Period | Block | Atomic Mass   |
|----|--------|---------------|-------|--------|-------|---------------|
| 1  | H      | Hydrogen      | 1     | 1      | s     | 1.008         |
| 2  | He     | Helium        | 18    | 1      | s     | 4.003         |
| 3  | Li     | Lithium       | 1     | 2      | s     | 6.941         |
| 4  | Be     | Beryllium     | 2     | 2      | s     | 9.012         |
| 5  | B      | Boron         | 13    | 2      | p     | 10.81         |
| 6  | C      | Carbon        | 14    | 2      | p     | 12.011        |
| 7  | N      | Nitrogen      | 15    | 2      | p     | 14.007        |
| 8  | O      | Oxygen        | 16    | 2      | p     | 15.999        |
| 9  | F      | Fluorine      | 17    | 2      | p     | 18.998        |
| 10 | Ne     | Neon          | 18    | 2      | p     | 20.180        |
| 11 | Na     | Sodium        | 1     | 3      | s     | 22.990        |
| 12 | Mg     | Magnesium     | 2     | 3      | s     | 24.305        |
| 13 | Al     | Aluminium     | 13    | 3      | p     | 26.982        |
| 14 | Si     | Silicon       | 14    | 3      | p     | 28.086        |
| 15 | P      | Phosphorus    | 15    | 3      | p     | 30.974        |
| 16 | S      | Sulfur        | 16    | 3      | p     | 32.06         |
| 17 | Cl     | Chlorine      | 17    | 3      | p     | 35.45         |
| 18 | Ar     | Argon         | 18    | 3      | p     | 39.948        |
| 19 | K      | Potassium     | 1     | 4      | s     | 39.098        |
| 20 | Ca     | Calcium       | 2     | 4      | s     | 40.078        |
| 21 | Sc     | Scandium      | 3     | 4      | d     | 44.956        |
| 22 | Ti     | Titanium      | 4     | 4      | d     | 47.867        |
| 23 | V      | Vanadium      | 5     | 4      | d     | 50.942        |
| 24 | Cr     | Chromium      | 6     | 4      | d     | 51.996        |
| 25 | Mn     | Manganese     | 7     | 4      | d     | 54.938        |
| 26 | Fe     | Iron          | 8     | 4      | d     | 55.845        |
| 27 | Co     | Cobalt        | 9     | 4      | d     | 58.933        |
| 28 | Ni     | Nickel        | 10    | 4      | d     | 58.693        |
| 29 | Cu     | Copper        | 11    | 4      | d     | 63.546        |
| 30 | Zn     | Zinc          | 12    | 4      | d     | 65.38         |
| 31 | Ga     | Gallium       | 13    | 4      | p     | 69.723        |
| 32 | Ge     | Germanium     | 14    | 4      | p     | 72.63         |
| 33 | As     | Arsenic       | 15    | 4      | p     | 74.922        |
| 34 | Se     | Selenium      | 16    | 4      | p     | 78.971        |
| 35 | Br     | Bromine       | 17    | 4      | p     | 79.904        |
| 36 | Kr     | Krypton       | 18    | 4      | p     | 83.798        |
| 37 | Rb     | Rubidium      | 1     | 5      | s     | 85.468        |
| 38 | Sr     | Strontium     | 2     | 5      | s     | 87.62         |
| 39 | Y      | Yttrium       | 3     | 5      | d     | 88.906        |
| 40 | Zr     | Zirconium     | 4     | 5      | d     | 91.224        |
| 41 | Nb     | Niobium       | 5     | 5      | d     | 92.906        |
| 42 | Mo     | Molybdenum    | 6     | 5      | d     | 95.95         |
| 43 | Tc     | Technetium    | 7     | 5      | d     | 98            |
| 44 | Ru     | Ruthenium     | 8     | 5      | d     | 101.07        |
| 45 | Rh     | Rhodium       | 9     | 5      | d     | 102.91        |
| 46 | Pd     | Palladium     | 10    | 5      | d     | 106.42        |
| 47 | Ag     | Silver        | 11    | 5      | d     | 107.87        |
| 48 | Cd     | Cadmium       | 12    | 5      | d     | 112.41        |
| 49 | In     | Indium        | 13    | 5      | p     | 114.82        |
| 50 | Sn     | Tin           | 14    | 5      | p     | 118.71        |
```

### List-table directive with multipage

```{list-table} World Countries by Population (Multipage)
:label: tbl-countries
:header-rows: 1
:multipage: true
:widths: 10 40 25 25

* - Rank
  - Country
  - Population
  - Continent
* - 1
  - China
  - 1,425,671,352
  - Asia
* - 2
  - India
  - 1,428,627,663
  - Asia
* - 3
  - United States
  - 339,996,563
  - North America
* - 4
  - Indonesia
  - 277,534,122
  - Asia
* - 5
  - Pakistan
  - 240,485,658
  - Asia
* - 6
  - Nigeria
  - 223,804,632
  - Africa
* - 7
  - Brazil
  - 216,422,446
  - South America
* - 8
  - Bangladesh
  - 172,954,319
  - Asia
* - 9
  - Russia
  - 144,236,933
  - Europe/Asia
* - 10
  - Mexico
  - 128,455,567
  - North America
* - 11
  - Ethiopia
  - 126,527,060
  - Africa
* - 12
  - Japan
  - 123,294,513
  - Asia
* - 13
  - Philippines
  - 117,337,368
  - Asia
* - 14
  - Egypt
  - 112,716,598
  - Africa
* - 15
  - DR Congo
  - 102,262,808
  - Africa
* - 16
  - Vietnam
  - 98,858,950
  - Asia
* - 17
  - Iran
  - 89,172,767
  - Asia
* - 18
  - Turkey
  - 85,816,199
  - Europe/Asia
* - 19
  - Germany
  - 83,294,633
  - Europe
* - 20
  - Thailand
  - 71,801,279
  - Asia
* - 21
  - United Kingdom
  - 67,736,802
  - Europe
* - 22
  - France
  - 64,756,584
  - Europe
* - 23
  - Tanzania
  - 65,497,748
  - Africa
* - 24
  - South Africa
  - 60,414,495
  - Africa
* - 25
  - Italy
  - 58,870,762
  - Europe
* - 26
  - Kenya
  - 55,100,586
  - Africa
* - 27
  - Myanmar
  - 54,179,306
  - Asia
* - 28
  - Colombia
  - 52,085,168
  - South America
* - 29
  - South Korea
  - 51,784,059
  - Asia
* - 30
  - Uganda
  - 48,582,334
  - Africa
```

### CSV-table directive with multipage

```{csv-table} Software Release History (Multipage)
:label: tbl-releases
:header-rows: 1
:multipage: true
:widths: 15 15 20 50

Version, Release Date, Type, Notes
1.0.0, 2020-01-15, Major, "Initial public release with core features"
1.0.1, 2020-02-01, Patch, "Bug fix for configuration file parsing"
1.0.2, 2020-02-20, Patch, "Fix memory leak in long-running processes"
1.1.0, 2020-03-10, Minor, "Added plugin system and basic API"
1.1.1, 2020-03-25, Patch, "Plugin loading order fix"
1.2.0, 2020-04-15, Minor, "New template engine and improved CLI"
1.2.1, 2020-05-01, Patch, "Template caching improvements"
1.2.2, 2020-05-20, Patch, "Fix Unicode handling in templates"
1.3.0, 2020-06-10, Minor, "Cross-reference system overhaul"
1.3.1, 2020-06-28, Patch, "Fix broken links in nested references"
2.0.0, 2020-08-01, Major, "Complete rewrite with new AST"
2.0.1, 2020-08-15, Patch, "AST serialization bug fixes"
2.1.0, 2020-09-10, Minor, "LaTeX export support"
2.1.1, 2020-09-25, Patch, "Fix table rendering in LaTeX"
2.2.0, 2020-10-15, Minor, "PDF export with customizable templates"
2.2.1, 2020-11-01, Patch, "Fix page numbering in PDF export"
2.3.0, 2020-12-01, Minor, "JATS XML export and citation improvements"
2.3.1, 2020-12-20, Patch, "Fix DOI resolution in citations"
3.0.0, 2021-02-01, Major, "New plugin architecture and config system"
3.0.1, 2021-02-15, Patch, "Fix backward compatibility for v2 plugins"
3.1.0, 2021-03-10, Minor, "Notebook execution support"
3.1.1, 2021-03-28, Patch, "Fix kernel connection timeout"
3.2.0, 2021-04-20, Minor, "Interactive widgets in HTML output"
3.2.1, 2021-05-05, Patch, "Widget state serialization fix"
3.3.0, 2021-06-15, Minor, "Multi-project workspace support"
3.3.1, 2021-07-01, Patch, "Fix workspace dependency resolution"
3.4.0, 2021-08-10, Minor, "Accessibility improvements and ARIA support"
3.4.1, 2021-08-25, Patch, "Screen reader compatibility fixes"
4.0.0, 2021-10-01, Major, "TypeScript rewrite with full type safety"
4.0.1, 2021-10-18, Patch, "Type definition corrections"
```

### Table directive with multipage and custom width

```{table} Amino Acids Reference (Multipage with Width)
:label: tbl-amino-acids
:multipage: true
:width: 90%
:widths: 20 10 10 15 45

| Amino Acid    | Code | Letter | Molecular Weight | Properties                                       |
|---------------|------|--------|------------------|--------------------------------------------------|
| Alanine       | Ala  | A      | 89.09            | Nonpolar, aliphatic                              |
| Arginine      | Arg  | R      | 174.20           | Positively charged, polar                        |
| Asparagine    | Asn  | N      | 132.12           | Polar, uncharged                                 |
| Aspartic acid | Asp  | D      | 133.10           | Negatively charged, polar                        |
| Cysteine      | Cys  | C      | 121.16           | Polar, uncharged, forms disulfide bonds          |
| Glutamic acid | Glu  | E      | 147.13           | Negatively charged, polar                        |
| Glutamine     | Gln  | Q      | 146.15           | Polar, uncharged                                 |
| Glycine       | Gly  | G      | 75.03            | Nonpolar, smallest amino acid                    |
| Histidine     | His  | H      | 155.16           | Positively charged at low pH, polar              |
| Isoleucine    | Ile  | I      | 131.17           | Nonpolar, aliphatic, branched chain              |
| Leucine       | Leu  | L      | 131.17           | Nonpolar, aliphatic, branched chain              |
| Lysine        | Lys  | K      | 146.19           | Positively charged, polar                        |
| Methionine    | Met  | M      | 149.21           | Nonpolar, contains sulfur                        |
| Phenylalanine | Phe  | F      | 165.19           | Nonpolar, aromatic                               |
| Proline       | Pro  | P      | 115.13           | Nonpolar, cyclic, introduces kinks               |
| Serine        | Ser  | S      | 105.09           | Polar, uncharged, hydroxyl group                 |
| Threonine     | Thr  | T      | 119.12           | Polar, uncharged, hydroxyl group                 |
| Tryptophan    | Trp  | W      | 204.23           | Nonpolar, aromatic, largest amino acid           |
| Tyrosine      | Tyr  | Y      | 181.19           | Polar, aromatic, hydroxyl group                  |
| Valine        | Val  | V      | 117.15           | Nonpolar, aliphatic, branched chain              |
```



[@FIPS1402] contains requirements for cryptographic modules.



## References {.nonumber}

:::{bibliography}
:::


## List of Symbols, Abbreviations, and Acronyms {.appendix}
list abbreviations:
:::{abbreviations}
ABAC
: Attribute-Based Access Control

AAL
: Authentication Assurance Level

API
: Application Programming Interface

ASCII 
: American Standard Code for Information Interchange

CAC 
: Common Access Card

CAPTCHA 
: Completely Automated Public Turing test to tell Computers and Humans Apart

CN 
: Common Name
:::

term
: definition

test
: test


## Glossary
list of glossary items:
:::{glossary}
account linking
: The association of multiple _federated identifiers_ with a single _RP subscriber account_ or the management of those associations.

account recovery
: The ability to regain ownership of a _subscriber account_ and its associated information and privileges.

account resolution
: The association of an _RP subscriber account_ with information already held by the _RP_ prior to the _federation transaction_ and outside of a _trust agreement_.

activation
: The process of inputting an _activation factor_ into a _multi-factor authenticator_ to enable its use for _authentication_.

activation factor
: An additional _authentication factor_ that is used to enable successful _authentication_ with a _multi-factor authenticator_.
:::