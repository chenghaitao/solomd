import assert from 'node:assert/strict';
import { test } from 'node:test';
import {
  layoutNoteMindmap,
  parseNoteMindmap,
  renderNoteMindmapSvg,
} from './note-mindmap.ts';
import {
  buildGlobalTasksMindmapTree,
  layoutTaskMindmap,
} from './tasks-mindmap.ts';
import { MARKMAP_THEMES, markmapThemeById } from './markmap-render.ts';
import { en } from '../i18n/en.ts';
import { zh } from '../i18n/zh.ts';

test('#935: note mindmap supports right/balanced/org layouts and markmap themes', () => {
  const md = [
    '# Root',
    '## Branch A',
    '### Leaf A1',
    '### Leaf A2',
    '## Branch B',
    '### Leaf B1',
    '## Branch C',
    '### Leaf C1',
    '## Branch D',
    '### Leaf D1',
  ].join('\n');
  const tree = parseNoteMindmap(md);

  const right = layoutNoteMindmap(tree.root, new Set(), { layout: 'right', theme: 'default' });
  const balanced = layoutNoteMindmap(tree.root, new Set(), { layout: 'balanced', theme: 'default' });
  const org = layoutNoteMindmap(tree.root, new Set(), { layout: 'org', theme: 'default' });
  assert.equal(right.layout.mode, 'right');
  assert.equal(balanced.layout.mode, 'balanced');
  assert.equal(org.layout.mode, 'org');

  // Balanced splits level-1 branches left & right around the root.
  const rootItem = balanced.items.find((it) => it.path.length === 0);
  const level1 = balanced.items.filter((it) => it.path.length === 1);
  assert.ok(rootItem);
  assert.ok(level1.some((it) => it.layout.x + it.layout.width <= rootItem.layout.x));
  assert.ok(level1.some((it) => it.layout.x >= rootItem.layout.x + rootItem.layout.width));

  // Org chart stacks levels vertically (children below their parent).
  const orgRoot = org.items.find((it) => it.path.length === 0);
  const orgChild = org.items.find((it) => it.path.length === 1);
  assert.ok(orgRoot && orgChild);
  assert.ok(orgChild.layout.y > orgRoot.layout.y + orgRoot.layout.height - 1);

  // Theme palette controls node colors (default root is #2563eb, forest is #047857).
  const forest = layoutNoteMindmap(tree.root, new Set(), { layout: 'right', theme: 'forest' });
  assert.equal(right.items[0].layout.color, markmapThemeById('default').rootColor);
  assert.equal(forest.items[0].layout.color, '#047857');

  const svg = renderNoteMindmapSvg(tree.root, new Set(), {
    layout: 'balanced',
    theme: 'ocean',
    dark: false,
  });
  assert.match(svg, /^<svg\b[\s\S]*<\/svg>$/);
  assert.ok(svg.includes('#1d4ed8'), 'exported SVG uses the selected theme root color');
  assert.ok(MARKMAP_THEMES.length >= 5);
});

test('#935: global tasks mindmap supports org layout and theme colors', () => {
  const tree = buildGlobalTasksMindmapTree([
    {
      path: '/ws/a.md',
      fileName: 'a.md',
      content: ['# Project', '## Phase', '- [ ] Task one', '  - [x] Subtask'].join('\n'),
    },
    {
      path: '/ws/b.md',
      fileName: 'b.md',
      content: ['- [ ] Standalone task'].join('\n'),
    },
  ]);
  const org = layoutTaskMindmap(tree, 'org', new Set(), 'sunset');
  const root = org.nodes.find((n) => n.depth === 0);
  const depth1 = org.nodes.filter((n) => n.depth === 1);
  assert.ok(root && depth1.length >= 2);
  // In top-down org mode every depth-1 branch sits below the root.
  assert.ok(depth1.every((n) => n.y > root.y + root.height - 1));
  const palette = markmapThemeById('sunset');
  assert.equal(root.color, palette.rootColor);
  assert.ok(depth1.some((n) => palette.branches.includes(n.color)));

  // Right & balanced modes still honor the selected theme palette.
  const right = layoutTaskMindmap(tree, 'right', new Set(), 'forest');
  assert.equal(right.nodes[0].color, markmapThemeById('forest').rootColor);
});

test('#937: preview heading fold arrow labels exist in en/zh', () => {
  assert.ok(en.settings.previewHeadingFold.length > 0);
  assert.ok(en.settings.previewHeadingFoldHint.length > 0);
  assert.ok(zh.settings.previewHeadingFold.length > 0);
  assert.ok(zh.settings.previewHeadingFoldHint.length > 0);
});
