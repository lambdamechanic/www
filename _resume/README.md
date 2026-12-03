# Regenerate Mark Wotton’s résumé

Edit `_data/resume.yml`, the shared content for the Jekyll page and Typst PDF.
From the repository root, run this command with Typst CLI 0.14.2:

```sh
typst compile --root . --ignore-system-fonts _resume/mark-wotton.typ resume/mark-wotton.pdf
```

The template uses Libertinus Serif bundled with the official Typst CLI and needs no additional fonts or packages.
Review both pages for fit and check reading order with `pdftotext resume/mark-wotton.pdf -` after changing the content.
Commit the regenerated PDF with the source changes.
Jekyll copies the checked-in PDF directly, so GitHub Pages does not need Typst.
Use `bundle exec jekyll serve` to preview `/resume/` and its PDF download.
