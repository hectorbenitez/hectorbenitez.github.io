# hectorbenitez.com

Personal résumé site. Plain HTML and CSS, no build step, served by GitHub Pages from `master` (custom domain in `CNAME`).

- `index.html`: English (default). `es/index.html`: Spanish. Keep both in step.
- Design system: Modernist, accent Rojo Feria (the default). `css/modernist.vars.css` and `css/modernist.components.css` are copied unchanged from the design system; page layout lives in `css/site.css`.
- Résumé PDFs: `hector-benitez-resume.pdf` and `es/hector-benitez-cv.pdf` (the "Download PDF" button) are rendered from the print styles in `css/site.css`. Printing the page (Cmd+P) gives the same layout.
- `projects/bitcoinbot/tos.html` is the terms page for an old Messenger bot; kept so its link keeps working.

Preview locally:

```sh
python3 -m http.server 8000
```

## After every content or style change: rebuild the PDFs

The PDFs are committed files, not generated on the server, so they go stale silently. After changing `index.html`, `es/index.html` or `css/site.css`:

```sh
scripts/build-pdf.sh   # needs Google Chrome
```

Open both PDFs and check they still fit on three pages with no heading stranded at a page foot, then commit the PDFs in the same commit as the change.
