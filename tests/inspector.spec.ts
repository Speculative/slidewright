// End-to-end tests for the inspector — hierarchy tree + selection
// sync. The property panel is a placeholder until v0.3 stage 3.
//
// The inspector lives in App's bottom strip (next to the standalone's
// EditorPane), so it's only visible when bottomExtra is provided —
// that's the case under /canvas.html which renders the standalone
// wrapper.

import { test, expect } from '@playwright/test';
import { getEditorSelection, getEditorSource, setHostSource } from './editor-helpers';

test('hierarchy panel renders the active slide shapes', async ({ page }) => {
  await page.goto('/canvas.html?fixture=two-boxes');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="Box"]').first(),
  ).toBeVisible();
  // Two Box shapes on slide 1 → two tree rows.
  const rows = page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]');
  await expect(rows).toHaveCount(2);
  await expect(rows.nth(0)).toContainText('Box');
  await expect(rows.nth(1)).toContainText('Box');
});

test('hierarchy shows the Freeform row even when it has no shape children', async ({ page }) => {
  // Freeform is itself a selectable layout in the hierarchy, so an
  // empty-freeform fixture renders exactly one tree row (the
  // Freeform) and no shape rows. The "empty" placeholder text only
  // shows when there are zero tree rows at all (a Slide with no
  // content fill).
  await page.goto('/canvas.html?fixture=empty-freeform');
  await expect(page.locator('.sw-hierarchy-panel')).toBeVisible();
  await expect(page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]')).toHaveCount(0);
  await expect(
    page.locator('.sw-hierarchy-node[data-sw-component="Freeform"]'),
  ).toHaveCount(1);
});

test('clicking a tree row selects the shape on the canvas', async ({ page }) => {
  await page.goto('/canvas.html?fixture=two-boxes');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="Box"]').first(),
  ).toBeVisible();
  await expect(page.locator('.sw-selection-outline')).toHaveCount(0);
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').first().click();
  // Selection outline appears for the selected shape.
  await expect(page.locator('.sw-selection-outline')).toHaveCount(1);
});

test('shift-clicking a tree row toggles selection', async ({ page }) => {
  await page.goto('/canvas.html?fixture=two-boxes');
  await expect(page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]')).toHaveCount(2);
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').nth(0).click();
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').nth(1).click({ modifiers: ['Shift'] });
  // Two shapes selected → two outlines + a group bbox.
  await expect(page.locator('.sw-selection-outline')).toHaveCount(2);
  // Shift-click the second again removes it.
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').nth(1).click({ modifiers: ['Shift'] });
  await expect(page.locator('.sw-selection-outline')).toHaveCount(1);
});

test('canvas selection highlights the corresponding tree row', async ({ page }) => {
  await page.goto('/canvas.html?fixture=two-boxes');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="Box"]').first(),
  ).toBeVisible();
  // Click the first Box on the canvas. The matching tree row should
  // pick up the selected class.
  await page
    .locator('.sw-canvas-stage [data-sw-component="Box"] > div')
    .nth(0)
    .click();
  const firstRow = page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').nth(0);
  await expect(firstRow).toHaveClass(/selected/);
  await expect(page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"].selected')).toHaveCount(1);
});

test('Ctrl-clicking a tree row moves the editor caret to the source span', async ({ page }) => {
  await page.goto('/canvas.html?fixture=single-box');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="Box"]'),
  ).toBeVisible();
  // Pull the expected span from the tree row's data attrs (matches
  // the wrapper attrs used by the canvas Ctrl-click test).
  const span = await page.evaluate(() => {
    const row = document.querySelector('.sw-hierarchy-node[data-sw-adapter-kind="shape"]');
    if (!row) throw new Error('hierarchy node not found');
    return {
      start: parseInt(row.getAttribute('data-sw-span-start') ?? '', 10),
      end: parseInt(row.getAttribute('data-sw-span-end') ?? '', 10),
    };
  });
  await page
    .locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]')
    .first()
    .click({ modifiers: ['ControlOrMeta'] });
  const sel = await getEditorSelection(page);
  expect(sel.start).toBe(span.start);
  expect(sel.end).toBe(span.end);
});

// ─── Property panel ──────────────────────────────────────────────

test('property panel shows the slide when nothing else is selected', async ({ page }) => {
  // No-selection state falls through to the active slide — the
  // panel shows the slide's rows (label / content; notes is
  // inspector-hidden) so the user has somewhere to land by default.
  await page.goto('/canvas.html?fixture=single-box');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="Box"]'),
  ).toBeVisible();
  await expect(
    page.locator('.sw-properties-panel .sw-inspector-panel-header'),
  ).toContainText('Slide');
  await expect(
    page.locator('.sw-property-row', { hasText: /^label/ }),
  ).toHaveCount(1);
});

test('hierarchy shows the active slide as the first row, distinct from shape rows', async ({ page }) => {
  await page.goto('/canvas.html?fixture=single-box');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="Box"]'),
  ).toBeVisible();
  const slideRow = page.locator('.sw-hierarchy-slide-row');
  await expect(slideRow).toHaveCount(1);
  await expect(slideRow).toContainText('Slide');
  // Slide row is NOT also counted as a shape row.
  await expect(page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]')).toHaveCount(1);
});

test('clicking the slide row selects the slide without drawing a canvas outline', async ({ page }) => {
  await page.goto('/canvas.html?fixture=single-box');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="Box"]'),
  ).toBeVisible();
  const slideRow = page.locator('.sw-hierarchy-slide-row');
  await slideRow.click();
  // Slide row picks up `.selected` class.
  await expect(slideRow).toHaveClass(/selected/);
  // Property panel switches to slide header.
  await expect(
    page.locator('.sw-properties-panel .sw-inspector-panel-header'),
  ).toContainText('Slide');
  // No outline drawn on the canvas — slide is the container itself.
  await expect(page.locator('.sw-selection-outline')).toHaveCount(0);
});

test('editing the slide label commits to source', async ({ page }) => {
  await page.goto('/canvas.html?fixture=single-box');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="Box"]'),
  ).toBeVisible();
  await page.locator('.sw-hierarchy-slide-row').click();
  const labelRow = page.locator('.sw-property-row', { hasText: /^label/ }).first();
  const labelInput = labelRow.locator('input.sw-property-value');
  await labelInput.fill('"Renamed"');
  await labelInput.press('Enter');
  const src = await getEditorSource(page);
  expect(src).toMatch(/label:\s*"Renamed"/);
  await labelInput.fill('   ');
  await labelInput.press('Enter');
  await expect(page.getByLabel('label (default)', { exact: true })).toBeVisible();
  expect(await getEditorSource(page)).not.toMatch(/\blabel:/);
});

test('property panel renders rows for the selected shape', async ({ page }) => {
  await page.goto('/canvas.html?fixture=single-box');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="Box"]'),
  ).toBeVisible();
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').first().click();
  // Five authored values plus borderWidth, borderColor, and radius defaults.
  await expect(page.locator('.sw-property-row')).toHaveCount(8);
  await expect(page.locator('.sw-property-row').nth(0)).toContainText('x');
});

test('editing a numeric param and pressing Enter commits to source', async ({ page }) => {
  await page.goto('/canvas.html?fixture=single-box');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="Box"]'),
  ).toBeVisible();
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').first().click();
  const xRow = page.locator('.sw-property-row', { hasText: /^x/ }).first();
  const xInput = xRow.locator('input.sw-property-value');
  const before = await getEditorSource(page);
  for (const invalid of ['"unterminated', '500, y: 900']) {
    await xInput.fill(invalid);
    await xInput.press('Enter');
    await expect(xInput).toHaveValue('400');
    expect(await getEditorSource(page)).toBe(before);
  }
  await xInput.fill('500');
  await xInput.press('Enter');
  const src = await getEditorSource(page);
  expect(src).toMatch(/x:\s*500/);
});

test('Escape cancels the edit without committing', async ({ page }) => {
  await page.goto('/canvas.html?fixture=single-box');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="Box"]'),
  ).toBeVisible();
  const before = await getEditorSource(page);
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').first().click();
  const xRow = page.locator('.sw-property-row', { hasText: /^x/ }).first();
  const xInput = xRow.locator('input.sw-property-value');
  await xInput.fill('999');
  await xInput.press('Escape');
  const after = await getEditorSource(page);
  expect(after).toBe(before);
});

test('editing a name_ref param commits the new name', async ({ page }) => {
  await page.goto('/canvas.html?fixture=single-box');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="Box"]'),
  ).toBeVisible();
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').first().click();
  const fillRow = page.locator('.sw-property-row', { hasText: /^fill/ }).first();
  const fillInput = fillRow.locator('input.sw-property-value');
  await fillInput.fill('cyan');
  await fillInput.press('Enter');
  const src = await getEditorSource(page);
  expect(src).toMatch(/fill:\s*cyan/);
});

test('editing a color preserves an adjacent property in compact source', async ({ page }) => {
  await page.goto('/canvas.html?fixture=single-box');
  const source = await getEditorSource(page);
  await setHostSource(page, source.replace('fill: accent', 'fill: "#00ffff"opacity: 0.5'));
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').first().click();
  const fillInput = page.locator('.sw-property-row', { hasText: /^fill/ }).first().locator('input.sw-property-value');
  await expect(fillInput).toHaveValue('"#00ffff"');
  await fillInput.fill('accent');
  await fillInput.press('Enter');
  expect(await getEditorSource(page)).toContain('fill: accent opacity: 0.5');
});

test('property edits preserve selection on the same shape', async ({ page }) => {
  await page.goto('/canvas.html?fixture=single-box');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="Box"]'),
  ).toBeVisible();
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').first().click();
  await expect(page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"].selected')).toHaveCount(1);
  const xRow = page.locator('.sw-property-row', { hasText: /^x/ }).first();
  const xInput = xRow.locator('input.sw-property-value');
  await xInput.fill('500');
  await xInput.press('Enter');
  // Selection should still highlight the same Box (the property
  // panel passes the post-edit shape range as newSelections so the
  // subscribe handler doesn't fall through to the empty path).
  await expect(page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"].selected')).toHaveCount(1);
  await expect(page.locator('.sw-selection-outline')).toHaveCount(1);
});

test('property edits enter the undo stack', async ({ page }) => {
  await page.goto('/canvas.html?fixture=single-box');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="Box"]'),
  ).toBeVisible();
  const before = await getEditorSource(page);
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').first().click();
  const xRow = page.locator('.sw-property-row', { hasText: /^x/ }).first();
  const xInput = xRow.locator('input.sw-property-value');
  await xInput.fill('500');
  await xInput.press('Enter');
  // Move focus to the canvas so Cmd-Z routes to the canvas handler.
  await page.locator('.sw-canvas-stage .presentation').click({ position: { x: 5, y: 5 } });
  await page.keyboard.press('ControlOrMeta+Z');
  const after = await getEditorSource(page);
  expect(after).toBe(before);
});

test('omit toggle marks a renderable slot as intentionally empty and disables its input', async ({ page }) => {
  // ContentSlide retains generic text-slot authoring in the inspector.
  await page.goto('/canvas.html?fixture=content-slide');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="ContentSlide"]'),
  ).toBeVisible();
  await page.locator('.sw-hierarchy-slide-row').click();
  const contentRow = page.locator('.sw-property-row', { hasText: /^eyebrow/ }).first();
  const toggle = contentRow.locator('.sw-property-omit-toggle');
  await expect(toggle).toHaveAttribute('aria-pressed', 'false');
  await toggle.click();
  // Source picks up the keyword.
  const src = await getEditorSource(page);
  expect(src).toMatch(/eyebrow:\s*omit/);
  // Row's input is now disabled and shows the keyword.
  const input = contentRow.locator('input.sw-property-value');
  await expect(input).toBeDisabled();
  await expect(input).toHaveValue('omit');
  await expect(toggle).toHaveAttribute('aria-pressed', 'true');
});

test('omit toggle re-enables editing when flipped off', async ({ page }) => {
  await page.goto('/canvas.html?fixture=content-slide');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="ContentSlide"]'),
  ).toBeVisible();
  await page.locator('.sw-hierarchy-slide-row').click();
  const contentRow = page.locator('.sw-property-row', { hasText: /^eyebrow/ }).first();
  const toggle = contentRow.locator('.sw-property-omit-toggle');
  await toggle.click();
  await expect(toggle).toHaveAttribute('aria-pressed', 'true');
  await toggle.click();
  // Source replaces the omit keyword with an empty string.
  const src = await getEditorSource(page);
  expect(src).toMatch(/eyebrow:\s*""/);
  await expect(contentRow.locator('input.sw-property-value')).toBeEnabled();
  await expect(toggle).toHaveAttribute('aria-pressed', 'false');
});

test('omit toggle entries enter the undo stack', async ({ page }) => {
  await page.goto('/canvas.html?fixture=content-slide');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="ContentSlide"]'),
  ).toBeVisible();
  const before = await getEditorSource(page);
  await page.locator('.sw-hierarchy-slide-row').click();
  const contentRow = page.locator('.sw-property-row', { hasText: /^eyebrow/ }).first();
  await contentRow.locator('.sw-property-omit-toggle').click();
  // Move focus to canvas so Cmd-Z routes to the canvas undo handler.
  await page.locator('.sw-canvas-stage .presentation').click({ position: { x: 5, y: 5 } });
  await page.keyboard.press('ControlOrMeta+Z');
  const after = await getEditorSource(page);
  expect(after).toBe(before);
});

test('omit causes ContentSlide to drop the slot wrapper; missing keeps it (slotsState contract)', async ({ page }) => {
  // The fixture has eyebrow filled, intro missing, body omit. The
  // component reads `slotsState` and drops the wrapper for omit'd
  // slots while keeping it for missing slots (so the placeholder
  // has somewhere to render).
  await page.goto('/canvas.html?fixture=content-slide');
  // eyebrow filled → `.eyebrow` div present + contains real text.
  const eyebrowRow = page.locator('.sw-canvas-stage .eyebrow');
  await expect(eyebrowRow).toHaveCount(1);
  await expect(eyebrowRow).toContainText('EYEBROW TEXT');
  // intro missing → `intro`'s wrapper still rendered, with the
  // loader's placeholder visible inside it.
  await expect(page.locator('.sw-canvas-stage [data-sw-slot-empty="true"]'))
    .toHaveCount(1);
  // body omit → no slot placeholder rendered (omit suppresses it).
  // The body's wrapper isn't a standalone selector, but we can
  // assert the slide doesn't carry a body-related empty-slot
  // placeholder.
  await expect(
    page.locator('.sw-canvas-stage [data-sw-slot-empty="true"][data-sw-slot-name="body"]'),
  ).toHaveCount(0);
});

test('slide-content components (produces:slide) fold into the slide row, no canvas outline', async ({ page }) => {
  // ContentSlide unifies with the Slide row: no hierarchy row of
  // its own, and selecting it via the canvas drill chain highlights
  // the slide row and lands on the unified panel. No outline — it
  // spans the whole slide, so a border would just trace the slide
  // chrome the user already sees.
  await page.goto('/canvas.html?fixture=content-slide');
  await expect(
    page.locator('.sw-hierarchy-node', { hasText: 'ContentSlide' }),
  ).toHaveCount(0);
  // First canvas click on slide content selects ContentSlide.
  await page.locator('.sw-canvas-stage .eyebrow').click();
  await expect(page.locator('.sw-hierarchy-slide-row')).toHaveClass(/selected/);
  await expect(
    page.locator('.sw-properties-panel .sw-inspector-panel-header'),
  ).toContainText('ContentSlide');
  await expect(page.locator('.sw-selection-outline')).toHaveCount(0);
});

test('toggling omit on a ContentSlide slot collapses or restores its wrapper', async ({ page }) => {
  await page.goto('/canvas.html?fixture=content-slide');
  // ContentSlide's rows live in the unified Slide panel — select
  // the slide row to bring them up.
  await page.locator('.sw-hierarchy-slide-row').click();
  // Toggle omit on the eyebrow row.
  const eyebrowRow = page.locator('.sw-property-row', { hasText: /^eyebrow/ }).first();
  await eyebrowRow.locator('.sw-property-omit-toggle').click();
  // After commit, the `.eyebrow` wrapper should disappear.
  await expect(page.locator('.sw-canvas-stage .eyebrow')).toHaveCount(0);
  // Toggle off — eyebrow row materializes "" so wrapper returns.
  await eyebrowRow.locator('.sw-property-omit-toggle').click();
  await expect(page.locator('.sw-canvas-stage .eyebrow')).toHaveCount(1);
});

test('drag-to-scrub on a numeric key commits a single new value', async ({ page }) => {
  await page.goto('/canvas.html?fixture=single-box');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="Box"]'),
  ).toBeVisible();
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').first().click();
  const xRow = page.locator('.sw-property-row', { hasText: /^x/ }).first();
  const xKey = xRow.locator('.sw-property-key');
  // Cursor cue is present.
  await expect(xKey).toHaveClass(/sw-property-key-scrub/);
  // Drag 50px to the right — x was 400 in the fixture, so we expect ~450.
  const box = await xKey.boundingBox();
  expect(box).not.toBeNull();
  const startX = box!.x + box!.width / 2;
  const startY = box!.y + box!.height / 2;
  await page.mouse.move(startX, startY);
  await page.mouse.down();
  // Steps make the drag fire intermediate pointermoves like a real
  // user drag — exercises the per-move setScrub path.
  await page.mouse.move(startX + 50, startY, { steps: 10 });
  await page.mouse.up();
  const src = await getEditorSource(page);
  expect(src).toMatch(/x:\s*450/);
});

test('drag-to-scrub shows live canvas feedback mid-drag (not only on release)', async ({ page }) => {
  // Each pointermove pushes a preview source to the host without
  // touching the undo stack; the canvas re-renders so the shape
  // moves continuously. Drag and inspect the Box's CSS `left` to
  // confirm.
  await page.goto('/canvas.html?fixture=single-box');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="Box"]'),
  ).toBeVisible();
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').first().click();
  const xKey = page.locator('.sw-property-row', { hasText: /^x/ }).first()
    .locator('.sw-property-key');
  const box = await xKey.boundingBox();
  expect(box).not.toBeNull();
  const startX = box!.x + box!.width / 2;
  const startY = box!.y + box!.height / 2;
  await page.mouse.move(startX, startY);
  await page.mouse.down();
  // Halfway through the drag.
  await page.mouse.move(startX + 25, startY, { steps: 5 });
  const midSrc = await getEditorSource(page);
  expect(midSrc).toMatch(/x:\s*425/);
  // Continue to the end.
  await page.mouse.move(startX + 50, startY, { steps: 5 });
  await page.mouse.up();
  const finalSrc = await getEditorSource(page);
  expect(finalSrc).toMatch(/x:\s*450/);
});

test('drag-to-scrub click without movement does not commit', async ({ page }) => {
  await page.goto('/canvas.html?fixture=single-box');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="Box"]'),
  ).toBeVisible();
  const before = await getEditorSource(page);
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').first().click();
  const xKey = page.locator('.sw-property-row', { hasText: /^x/ }).first()
    .locator('.sw-property-key');
  const box = await xKey.boundingBox();
  expect(box).not.toBeNull();
  await page.mouse.move(box!.x + box!.width / 2, box!.y + box!.height / 2);
  await page.mouse.down();
  await page.mouse.up();
  const after = await getEditorSource(page);
  expect(after).toBe(before);
});

test('drag-to-scrub commits a single undo entry per session', async ({ page }) => {
  await page.goto('/canvas.html?fixture=single-box');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="Box"]'),
  ).toBeVisible();
  const before = await getEditorSource(page);
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').first().click();
  const xKey = page.locator('.sw-property-row', { hasText: /^x/ }).first()
    .locator('.sw-property-key');
  const box = await xKey.boundingBox();
  expect(box).not.toBeNull();
  const startX = box!.x + box!.width / 2;
  const startY = box!.y + box!.height / 2;
  await page.mouse.move(startX, startY);
  await page.mouse.down();
  await page.mouse.move(startX + 50, startY, { steps: 10 });
  await page.mouse.up();
  // Move focus to canvas so Cmd-Z routes to the canvas handler.
  await page.locator('.sw-canvas-stage .presentation').click({ position: { x: 5, y: 5 } });
  await page.keyboard.press('ControlOrMeta+Z');
  // ONE undo should fully restore — confirming the 10 previews
  // didn't pollute the stack.
  const after = await getEditorSource(page);
  expect(after).toBe(before);
});

test('drag-to-scrub freezes hierarchy interactivity for the duration of the drag', async ({ page }) => {
  // While a scrub is in progress, the body gets `sw-scrubbing`,
  // which hides the cursor and disables pointer events on
  // hierarchy rows so the cursor traveling over them can't switch
  // selection mid-drag. On release the class is removed and rows
  // are clickable again.
  await page.goto('/canvas.html?fixture=two-boxes');
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').nth(0).click();
  const xKey = page.locator('.sw-property-row', { hasText: /^x/ }).first()
    .locator('.sw-property-key');
  const box = await xKey.boundingBox();
  expect(box).not.toBeNull();
  await page.mouse.move(box!.x + box!.width / 2, box!.y + box!.height / 2);
  await page.mouse.down();
  await page.mouse.move(box!.x + 20, box!.y, { steps: 3 });
  // Mid-drag: body carries the scrubbing class.
  await expect(page.locator('body.sw-scrubbing')).toHaveCount(1);
  // Hierarchy rows have pointer-events: none, so the cursor can't
  // hit them. CSS computed-style check.
  const hierarchyPointerEvents = await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').first()
    .evaluate((el) => getComputedStyle(el).pointerEvents);
  expect(hierarchyPointerEvents).toBe('none');
  await page.mouse.up();
  // Post-release the class is gone and rows are interactive again.
  await expect(page.locator('body.sw-scrubbing')).toHaveCount(0);
  const after = await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').first()
    .evaluate((el) => getComputedStyle(el).pointerEvents);
  expect(after).not.toBe('none');
});

test('drag-to-scrub does not apply to non-numeric rows', async ({ page }) => {
  await page.goto('/canvas.html?fixture=single-box');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="Box"]'),
  ).toBeVisible();
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').first().click();
  // `fill` is a color-token name_ref, not number — no scrub cursor.
  const fillKey = page.locator('.sw-property-row', { hasText: /^fill/ }).first()
    .locator('.sw-property-key');
  await expect(fillKey).not.toHaveClass(/sw-property-key-scrub/);
});

test('un-omit picks a type-shaped default per slot', async ({ page }) => {
  // ContentSlide.body is `block` → un-omit should materialize a
  // stub Component invocation (`Box { }`), not an empty string.
  await page.goto('/canvas.html?fixture=content-slide');
  await page.locator('.sw-hierarchy-slide-row').click();
  const bodyRow = page.locator('.sw-property-row', { hasText: /^body/ }).first();
  // Body starts omit per the fixture; toggle OFF should splice
  // `Box { }`, not `""`.
  await bodyRow.locator('.sw-property-omit-toggle').click();
  const src = await getEditorSource(page);
  expect(src).toMatch(/body:\s*Box\s*\{\s*\}/);
});

test('omit toggle is hidden on param and non-renderable-slot rows', async ({ page }) => {
  // single-box: authored geometry/fill and default border/radius rows are params.
  // None should have the omit toggle.
  await page.goto('/canvas.html?fixture=single-box');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="Box"]'),
  ).toBeVisible();
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').first().click();
  await expect(page.locator('.sw-property-row')).toHaveCount(8);
  await expect(page.locator('.sw-property-omit-toggle')).toHaveCount(0);

  // TextBox exposes only geometry; content uses dedicated text controls.
  await page.goto('/canvas.html?fixture=single-textbox');
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="TextBox"]'),
  ).toBeVisible();
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').first().click();
  await expect(page.locator('.sw-property-omit-toggle')).toHaveCount(0);
  const xRow = page.locator('.sw-property-row', { hasText: /^x/ }).first();
  await expect(xRow.locator('.sw-property-omit-toggle')).toHaveCount(0);
});

test('multi-selection keeps component properties scoped to one element', async ({ page }) => {
  await page.goto('/canvas.html?fixture=two-boxes');
  await expect(page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]')).toHaveCount(2);
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').nth(0).click();
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').nth(1).click({ modifiers: ['Shift'] });
  await expect(
    page.locator('.sw-properties-panel .sw-inspector-panel-empty'),
  ).toContainText('Select one element to edit its properties.');
});

test('slide-level VStack (no Freeform ancestor) is selectable + inspectable', async ({ page }) => {
  await page.goto('/canvas.html?fixture=slide-level-vstack');
  // VStack rendered inside the slide content directly, no Freeform.
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="VStack"]'),
  ).toBeAttached();
  await expect(
    page.locator('.sw-canvas-stage [data-sw-component="Freeform"]'),
  ).toHaveCount(0);
  // Click the VStack via the hierarchy tree (avoids any
  // child-drag-intercept that a direct canvas click would trigger).
  // Filter by component name since the hierarchy now also includes
  // CardRow (became selectable in the click-into-named-slots cut).
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="layout"]', { hasText: 'VStack' }).click();
  // Selection outline must render — verifies the slide-stage portal
  // fallback in useSelectionPortal is wired through.
  await expect(page.locator('.sw-selection-outline')).toHaveCount(1);
  // Properties panel shows the VStack's spacing param.
  await expect(
    page.locator('.sw-property-row').filter({ hasText: 'spacing' }),
  ).toHaveCount(1);
});

test('clicking inside a CardRow drills through the selectable chain', async ({ page }) => {
  // Multi-click drilling: each click on the same chain drills one
  // level inward through the alternating component / slot chain.
  // First click selects outermost (VStack), then VStack.children
  // slot, then CardRow, then CardRow.body slot.
  await page.goto('/canvas.html?fixture=slide-level-vstack');
  const bodyText = page.locator('.sw-canvas-stage').getByText('Top card content.');

  // 1st click: outermost — VStack.
  await bodyText.click();
  await expect(
    page.locator('.sw-properties-panel .sw-inspector-panel-header'),
  ).toContainText('VStack');
  // Component outline (not slot).
  await expect(page.locator('.sw-selection-outline.sw-selection-slot')).toHaveCount(0);

  // 2nd click: drill to VStack.children slot.
  await bodyText.click();
  await expect(page.locator('.sw-selection-slot-label')).toContainText('children');
  await expect(
    page.locator('.sw-properties-panel .sw-inspector-panel-header'),
  ).toContainText('Slot: children');

  // 3rd click: drill to CardRow.
  await bodyText.click();
  await expect(
    page.locator('.sw-properties-panel .sw-inspector-panel-header'),
  ).toContainText('CardRow');
  // Outline returns to component (not slot).
  await expect(page.locator('.sw-selection-slot-label')).toHaveCount(0);

  // 4th click: drill to CardRow.body slot.
  await bodyText.click();
  await expect(page.locator('.sw-selection-slot-label')).toContainText('body');
  await expect(
    page.locator('.sw-properties-panel .sw-inspector-panel-header'),
  ).toContainText('Slot: body');
});

test('selection outline can be reselected after slide nav away and back', async ({ page }) => {
  // Bug fix verification: SelectionLayer + GestureOverlayLayer key
  // on activeIdx so their hook state (ResizeObserver subscriptions,
  // cached portal targets, cached bounds) resets on slide nav. The
  // standalone canvas only mounts the active slide; without the
  // remount, observers stayed subscribed to detached DOM after
  // nav-back and bounds never re-measured.
  await page.goto('/canvas.html?fixture=two-slides');
  // Select the shape on slide 1 via the hierarchy panel.
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').first().click();
  await expect(page.locator('.sw-selection-outline')).toHaveCount(1);
  // Navigating to another slide clears object selection.
  await page.locator('.sw-thumb').nth(1).click();
  await expect(page.locator('.sw-thumb').nth(1)).toHaveClass(/active/);
  await expect(page.locator('.sw-selection-outline')).toHaveCount(0);
  // Navigate back and select again. The remount must provide fresh
  // DOM lookups and measurements for the new selection outline.
  await page.locator('.sw-thumb').nth(0).click();
  await expect(page.locator('.sw-thumb').nth(0)).toHaveClass(/active/);
  await expect(page.locator('.sw-selection-outline')).toHaveCount(0);
  await page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]').first().click();
  await expect(page.locator('.sw-selection-outline')).toHaveCount(1);
});

test('switching slides updates the hierarchy tree', async ({ page }) => {
  await page.goto('/canvas.html?fixture=two-slides');
  await expect(page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]')).toHaveCount(1);
  // Switch to slide 2 — it has its own Box, so the tree should still
  // have one row but for a different span.
  const span1 = await page
    .locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]')
    .first()
    .getAttribute('data-sw-span-start');
  await page.locator('.sw-thumb').nth(1).click();
  await expect(page.locator('.sw-thumb').nth(1)).toHaveClass(/active/);
  await expect(page.locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]')).toHaveCount(1);
  const span2 = await page
    .locator('.sw-hierarchy-node[data-sw-adapter-kind="shape"]')
    .first()
    .getAttribute('data-sw-span-start');
  expect(span2).not.toBe(span1);
});
