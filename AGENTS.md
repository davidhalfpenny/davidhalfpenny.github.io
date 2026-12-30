# Maintaining David Halfpenny’s archive

Read README.md first. Use a review branch unless David directs otherwise. Confirm the work is intended for publication. Never commit private drafts, invented facts, test articles or placeholders. GitHub branches are public. A future date does not delay publication.

Keep Subversive Management as a link to its own publication; do not add its individual articles to this archive.

## Choose one source per work

- Original on davidhalfpenny.com — run `ruby script/new.rb short-stable-slug` or copy `script/original.md` to `writing/short-stable-slug/index.md`. Replace every placeholder. Keep layout original, a quoted ISO date, category, medium and a plain-text excerpt. Use the approved text, preserving voice, spelling and paragraph breaks. Do not repeat the title or excerpt in the body. Start subsections at level two. Never also add the article to _data/works.yml.
- External work — add one record in _data/works.yml. Verify its HTTPS destination and check for duplicate URLs. Keep distinct adaptations such as an article and its short film separate.
- Corrections — edit the existing record or article in place. Preserve the permanent folder name and original date unless David requests a change.

Use existing category and medium spellings when appropriate. Verify the title, date, attribution and rights. Ask about missing facts. Use assets/works/ with exact filename case, meaningful alt text and any required credit. Omit image fields for a text-only original. Prefer descriptive video titles and include a direct fallback link.

## Check before publishing

Run ruby script/check.rb and bundle exec jekyll build using the README instructions for the installed Ruby version. Verify the generated homepage, /archive/, /comedy/, /other-work/ and feed.xml. For originals check the article URL, canonical link, headings, mobile layout, adjacent articles, related work, Source filter and absolute feed link. Each article must appear once. Test drafts and examples outside the working tree.

Do not commit _site, caches or lockfiles. Preserve CNAME. When authorised to deploy, verify the matching GitHub Pages run and live site after merging.
