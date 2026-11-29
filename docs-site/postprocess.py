#!/usr/bin/env python3
"""Finish a static DocC site for publishing.

Run after `docc process-archive transform-for-static-hosting`:

    python3 docs-site/postprocess.py <site folder>

It does two things the renderer has no setting for:
1. Adds docs-site/site.css and the Inter typeface to every page.
2. Trims the sidebar data to groups and pages. Entries nested under a page (type
   properties, initializers, enum cases) stay reachable from the page itself. The
   "Extended Modules" group is left out too.
"""
import json, pathlib, re, sys

here = pathlib.Path(__file__).parent
site = pathlib.Path(sys.argv[1])
css = (here / 'site.css').read_text()
block = ('<!--prism-style--><link rel="preconnect" href="https://fonts.googleapis.com">'
         '<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap">'
         '<style>' + css + '</style><!--/prism-style-->')

pages = 0
for page in site.rglob('index.html'):
    html = page.read_text()
    html = re.sub(r'<!--prism-style-->.*?<!--/prism-style-->', '', html, flags=re.S)
    if '</head>' in html:
        page.write_text(html.replace('</head>', block + '</head>', 1))
        pages += 1
print(f'styles added to {pages} pages')


def size(node):
    return 1 + sum(size(child) for child in node.get('children', []))

index = site / 'index' / 'index.json'
data = json.loads(index.read_text())
dropped = 0
for roots in data['interfaceLanguages'].values():
    for root in roots:
        # "Extended Modules" is a group the tool adds for extensions to SwiftUI types.
        # Its page stays reachable from the home page.
        kept, skipping = [], False
        for page in root.get('children', []):
            if page.get('type') == 'groupMarker':
                skipping = page.get('title') == 'Extended Modules'
            if skipping:
                dropped += size(page)
            else:
                kept.append(page)
        root['children'] = kept
        for page in root.get('children', []):
            if 'children' in page:
                dropped += size(page) - 1
                del page['children']
index.write_text(json.dumps(data, separators=(',', ':')))
print(f'sidebar: removed {dropped} nested entries')
