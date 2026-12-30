# David Halfpenny

The Front Page is a static Jekyll site for davidhalfpenny.com on GitHub Pages.

## Add a work in GitHub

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

With Ruby and Bundler installed, run these commands from the repository root.

```sh
ruby script/check.rb
bundle install
bundle exec jekyll build
bundle exec jekyll serve
```

Open http://localhost:4000/ and /archive/. Try combining filters and resetting them. The local Gemfile uses Jekyll 4.4. GitHub Pages uses its managed build environment. The site uses standard Liquid templates and jekyll-sitemap.

## Site structure

- [_data/menu.yml](_data/menu.yml) controls primary navigation.
- [_includes/work.html](_includes/work.html) renders every work. [_layouts/archive.html](_layouts/archive.html) groups works by year.
- [assets/site.css](assets/site.css) sets the typography and responsive layout. [assets/archive.js](assets/archive.js) enhances the static archive with shareable filters.
- [_pages/about.md](_pages/about.md) holds the biography. The publication URL lives in _config.yml.
- [Atkinson Hyperlegible](assets/fonts/OFL.txt) is self-hosted under the SIL Open Font License.
- Keep CNAME unchanged. The former theme’s demonstration posts and pages are excluded from the build.
