# David Halfpenny

The Front Page is a static Jekyll site for davidhalfpenny.com on GitHub Pages.

## Publish an original article

Write one Markdown file. Its header supplies the homepage, archive, category pages and Atom feed. Do **not** add a second entry to `_data/works.yml`. For a piece hosted elsewhere, follow [Add an external link](#add-an-external-link).

### Using GitHub in a browser

1. Open the [article template](script/original.md), select **Raw** and copy the entire file, including both lines of three dashes.
2. Create a branch from master. At the repository root choose **Add file → Create new file**. Enter `writing/my-article-title/index.md`, replacing `my-article-title` with a short name using lowercase letters, digits and hyphens. GitHub creates the folders.
3. Paste the template and replace the title, date, category, medium, introduction and body. Keep `layout: original`. Quote the date as `"YYYY-MM-DD"`. The introduction appears above the body. Start the body with your first paragraph and use `##` for section headings.
4. For artwork, upload the file to [assets/works](assets/works) on the same branch. Remove the leading `# ` from the image and alt lines, then fill them in. Add a credit line if needed. With no image, the site creates a DH cover for the listing.
5. Commit to your branch and open a pull request. Review the rendered article and the archive. Merge when ready, then check the Pages deployment and public URL.

The example path becomes `https://davidhalfpenny.com/writing/my-article-title/`. Edit the same file to correct the article later. Keep the folder name stable to preserve incoming links. Use the original publication date for corrections.

**Publication is immediate on deployment.** Dates control ordering, not scheduling. Keep drafts outside the public repository. Even an unmerged branch on GitHub is public.

### Using the command line

From a review branch, run `ruby script/new.rb my-article-title` to create the same file. The command refuses to overwrite a file. Edit it, then follow [Local review](#local-review). The helper and validator work with Ruby alone.

### Images and embedded video

For an inline image, upload it to the same artwork folder and use `![Describe the image](/assets/works/filename.jpg)` on a separate line. Use a larger source for a feature image when available. Only use artwork you can publish.

For a responsive YouTube embed, replace both instances of VIDEO_ID and add a descriptive title. Leave a blank line before and after the iframe. Keep the direct link as a fallback.

```html
<iframe src="https://www.youtube-nocookie.com/embed/VIDEO_ID" title="Video title" loading="lazy" allowfullscreen></iframe>

[Watch on YouTube](https://youtu.be/VIDEO_ID)
```

### What updates automatically

The newest piece leads regardless of format. Readers can choose **Source → Original** in the archive once an original exists. Each article links to earlier and later originals when available, plus up to three other works from its category. The feed contains the latest 30 summaries and permanent links.

## Add an external link

1. Create a branch. Upload the thumbnail to [assets/works](assets/works) using a short lowercase filename. Use artwork you have permission to reproduce.
2. In [_data/works.yml](_data/works.yml), copy an existing block and replace the values. Put the dash at the far left and indent subsequent lines with two spaces. Quote dates and text. Keep only published work in this file, as every entry is visible on the next build.
3. Review your diff and open a pull request. Check the homepage, archive, original link and phone layout before merging.

```yaml
- title: "The Dream"
  publication: "YouTube"
  excerpt: "A cyclist’s fantasy, brought to life in a short illustrated comedy film."
  url: "https://youtu.be/dWg3RkcbL-4"
  date: "2026-09-27"
  category: "Comedy"
  medium: "Short film"
  image: "the-dream.png"
  alt: "Illustration from The Dream"
```

Use the original publication date. The newest date leads automatically. The next two entries appear in Also new and three more appear below. The archive, filters and Atom feed update from the same data.

Use existing category and medium names where possible. Comedy entries appear at /comedy/ and everything else at /other-work/. A new category or medium creates a new filter option. Use `credit` for the photographer and `poster: true` for portrait artwork that should fit inside archive thumbnails. Include meaningful alt text. Use `Short film` or `Video` for watch links.

## Local review

Use Ruby 3.3 and Bundler for the Pages dependency set. Run these commands from the repository root.

```sh
ruby script/check.rb
bundle install
bundle exec jekyll build
bundle exec jekyll serve
```

Open http://localhost:4000/ and /archive/. Try combining filters and resetting them. The github-pages gem selects the Jekyll and plugin versions for local builds. Keep it aligned with the [Pages dependency versions](https://pages.github.com/versions/). The site uses standard Liquid templates and jekyll-sitemap.

### Ruby 4 preview

The Pages 232 dependencies require Ruby below 4. For a visual preview on Ruby 4, use the separate Jekyll 4.4 Gemfile. In PowerShell, set the following variable before running the commands above. Use a new shell afterwards to restore the default Gemfile.

```powershell
$env:BUNDLE_GEMFILE = (Resolve-Path script/preview.gemfile).Path
```

The preview uses a different Jekyll version. Verify production compatibility in the GitHub Pages build log.

Before merging an article, check the permanent link, headings, image descriptions, credit, links and narrow-screen layout. Check that the archive shows the piece once, in the correct year and category, and that the feed links to the full article. GitHub’s Markdown preview alone does not render the site layout.

## Site structure

- [_includes/catalogue.html](_includes/catalogue.html) combines the original articles and external records, sorted by date.
- [_layouts/original.html](_layouts/original.html) renders an article, adjacent articles and related works.

- [_data/menu.yml](_data/menu.yml) controls primary navigation.
- [_includes/work.html](_includes/work.html) renders every work. [_layouts/archive.html](_layouts/archive.html) groups works by year.
- [assets/site.css](assets/site.css) sets the typography and responsive layout. [assets/archive.js](assets/archive.js) enhances the static archive with shareable filters.
- [_pages/about.md](_pages/about.md) holds the biography. The publication URL lives in _config.yml.
- [Atkinson Hyperlegible](assets/fonts/OFL.txt) is self-hosted under the SIL Open Font License.
- Keep CNAME unchanged. The former theme’s demonstration posts and pages are excluded from the build.
