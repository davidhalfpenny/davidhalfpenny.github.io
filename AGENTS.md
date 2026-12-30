# Maintaining David Halfpenny’s archive

Read README.md before editing. For a new release, change only _data/works.yml and the corresponding file under assets/works/. Verify the title, publication date, destination, image rights and credit. Ask for any missing facts. Never invent a date or add draft content.

Use the existing category and medium spelling when possible. Keep image filename case exact. Check for another entry with the same URL. An article and its film adaptation are separate works.

Run ruby script/check.rb and bundle exec jekyll build. Check the generated homepage, /archive/, /comedy/, /other-work/ and feed.xml. Test combined filters and narrow screens after layout changes. Do not commit _site or local caches. Preserve CNAME and use a review branch unless the owner directs otherwise.
