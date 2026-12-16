# NIST Technical Publications — MyST templates

MyST Markdown (jtex) LaTeX templates for NIST Technical Series publications,
built for the [mystmd fork](https://github.com/regenscheid/mystmd) (see its
`NystMD.md` for the extended table/glossary/bibliography hooks these
templates rely on).

This repository holds the **NIST SP 800** template at its root. The NIST IR and FIPS
templates live in their own repositories: a template has to sit at the root of what
mystmd downloads, so one in a subdirectory can only ever be used by local path.

| Template | Repository | Use for |
|---|---|---|
| **NIST SP 800** | this repo (`template.tex` / `template.yml`) | Special Publication 800 series |
| **NIST IR** | [myst-nist-ir](https://github.com/regenscheid/myst-nist-ir) | Internal / Interagency Reports |
| **NIST FIPS** | [myst-nist-fips](https://github.com/regenscheid/myst-nist-fips) | Federal Information Processing Standards |

`example/` is a minimal skeleton publication that exercises the template, the numbering
plugins, a requirement box and an appendix.

![](thumbnail.png)

## Engine and accessibility

The templates target **lualatex** and emit `\DocumentMetadata{pdfversion=2.0,
pdfstandard=ua-2, tagging=on}` by default, so the LaTeX kernel produces a
tagged, PDF/UA-2 accessible PDF 2.0 automatically — no manual tagging
anywhere in the templates. Set the template option `tagged_pdf: false` to
produce a classic untagged PDF (required for pdflatex).

Compile with `latexmk` (a `.latexmkrc` ships with every export: lualatex,
bibtex with the NIST `techpubs.bst` style, and `makeglossaries` for the
acronym list). On the github-runners CI images, `texbuild index.tex` does
all of this and auto-installs the TeX Live packages listed in the shipped
`texbuild-packages.txt`.

## Using a template

In your document frontmatter:

```yaml
exports:
  - format: tex
    template: https://github.com/regenscheid/myst-nist-tech-pubs.git   # SP 800
    # template: https://github.com/regenscheid/myst-nist-ir.git
    # template: https://github.com/regenscheid/myst-nist-fips.git
```

A local checkout works too, e.g. `template: ../path/to/myst-nist-tech-pubs`.

Key template options (see each `template.yml` for the full annotated list):

- `publication_identifier` (e.g. `NIST SP 800-78-5`), `publication_number`,
  `publication_month`, `publication_year`
- `draft` + `draft_stage` — public drafts get line numbers and the public
  comments block; finals get the crossmark logo
- `doi` (document frontmatter) — drives the cover DOI links and citation
- `supersedes` / `supersedes_doi`, `erb_approval_date`,
  `comment_period_start` / `_end`, `comments_email`
- `commerce_secretary`, `nist_director` — title-page signature block
  (defaults track the current administration; override as needed)
- `font_bundle` — `LMSCP` (default), `LM`, `FreeWord` (Carlito/TeX Gyre
  Termes/Libertinus, free lookalikes of the NIST Word fonts), `Gyre`
- `patent_disclosure` (SP 800 / NIST IR) — `call`, `claims-none`, `claims-some`
- FIPS only: `fips_category`, `fips_subcategory`, `publication_day`,
  `effective_date`, and a `parts.announcement` for the announcement items

Supported parts: `abstract` (required), `acknowledgments`,
`author_contributions`, `foreword`, `preface`, `note_to_reviewers`,
`note_to_readers` (+ `announcement` for FIPS).

## Layout conventions (per NIST pub style)

- Every top-level section — numbered, unnumbered (References), and
  appendices — starts on a new page.
- Section numbers carry a trailing dot (`3.`, `3.2.1.`); appendix headings
  render as `Appendix A. Title`.
- Tables use the NIST black header row with bold white text (via the
  mystmd fork's `\mystmdtableheaderrow` / `\mystmdtableheadercell` hooks).
- Captions render as `Table 1. Caption` (bold label, period).

## Maintainer notes

- jtex substitutes `[- -]` / `[# #]` even inside LaTeX comments, and any
  literal `[#` in LaTeX (e.g. `\pdfbookmark[#1]`) breaks rendering — write
  `[{#1}]` instead.
- Under `tagging=on`, the kernel typesets headings through template
  instances and bypasses `\@startsection` / `\@seccntformat` / the caption
  package; the templates carry a dual code path (`\EditInstance` keys vs.
  classic renewals). See the sectioning block in `template.tex`.
- `nistir/` and `fips/` are derived from the root template; when fixing
  the root template, port the fix to both (they differ only in series
  strings, cover/verso layout, and the FIPS announcement).
