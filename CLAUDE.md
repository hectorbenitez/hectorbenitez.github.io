# hectorbenitez.com

Read README.md first: plain HTML/CSS résumé site, no build step, English `index.html` and Spanish `es/index.html` kept in step.

## Rebuild the résumé PDFs after every change

`hector-benitez-resume.pdf` and `es/hector-benitez-cv.pdf` are committed renders of the pages' print styles (`@media print` in `css/site.css`). Whenever you change `index.html`, `es/index.html` or `css/site.css` (content, print styles, or anything that could shift layout):

1. Run `scripts/build-pdf.sh`.
2. Check both PDFs: three US Letter pages, no section title or subhead stranded at the bottom of a page, no entry split awkwardly. Spanish runs longer than English, so check it especially.
3. Commit the regenerated PDFs in the same commit as the change.

Don't skip this for "small" text edits: the PDFs are what recruiters download, and a stale one silently contradicts the site.
