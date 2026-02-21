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

This is the beginning of the next section. We do interesting things in the {abbr}`CTG (Cryptographic Technology Group)`, like work on ML-KEM [@fips203] and ML-DSA [@fips204]. I don't know if it will automatically pick up other ones like CAC. Or CAPTCHA.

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

### A Second Subsection

The figure directive shown in [](#subsection_target) isn't the only special feature.  You can do cross-references to other sections.  That's how the previous section was referred to. 

### Tables

You can include tables, too.

::::{table} 
:label: tbl:test-table
:widths: "20 60% 20"

| Column A | Column B | Column C |
|:---------|---------:|----------|
| A1       | B1       | C1       |
| A2       | B2       | C2       |
| A3       | B3       | C3       |
| A4       | B4       | C4       |

::::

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