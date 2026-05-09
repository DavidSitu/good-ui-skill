---
name: ui-scroll-performance
description: Integrate and optimize motion-linked UI media performance across web, mobile, desktop, dashboard, kiosk, embedded, game/tool, and product-demo surfaces. Use when Codex needs scroll-controlled, gesture-controlled, timeline-linked, or state-driven animation, frame sequences, video-to-image extraction, WebP compression, media preloading, poster frames, reduced-motion fallback, hero/opening video masking, responsive/adaptive motion behavior, animation smoothness, asset weight reduction, or performance QA for animated interfaces.
---

# UI Scroll Performance

Use this skill when motion is part of the UI runtime. The goal is smooth, comprehensible interaction, not maximum animation complexity.

## Reference Map

- Read `../../references/ui-workflow-sop.md` for the integration and optimization pipeline.
- Read `../../references/prompt-templates.md` for hero and scroll sequence implementation prompts.
- Read `../../references/qa-checklist.md` for motion and performance QA.
- Use `../../scripts/extract-video-frames.sh` when converting video to frames.
- Use `../../scripts/compress-frames-webp.sh` when compressing extracted frames.

## Integration Workflow

1. **Decide the Runtime Form**
   - Use normal video for passive loops.
   - Use a frame sequence for scroll or gesture scrubbing, deterministic frame control, or laggy video playback.
   - Use real 3D only when the interaction needs dynamic camera, lighting, or object state.

2. **Map Interaction**
   - Map scroll, gesture, timeline, or state progress to timeline progress or frame index.
   - Keep behavior reversible and predictable.
   - Avoid requiring scroll motion to understand critical content.

3. **Optimize Assets**
   - Extract only the needed frame rate or step count.
   - Compress frames to WebP when browser support and project policy allow it.
   - Use a poster frame and progressive/preload strategy instead of blocking page load on the full sequence.

4. **Responsive Behavior**
   - Tune each target surface separately.
   - On mobile, use fewer frames, shorter pinned sections, key-frame storytelling, or a static fallback when needed.
   - Respect `prefers-reduced-motion`.

5. **Verify**
   - Check desktop and mobile screenshots.
   - Check animation smoothness and layout stability.
   - Check asset sizes and network behavior where possible.
   - Run accessibility checks for focus, semantics, contrast, and reduced-motion behavior.

## Script Usage

Extract frames:

```bash
../../scripts/extract-video-frames.sh --input input.mp4 --output frames --fps 12 --max-width 1440
```

Compress frames:

```bash
../../scripts/compress-frames-webp.sh --input frames --output frames-webp --quality 78 --max-width 1440
```

## Output Shape

Return:

- chosen runtime form
- scroll mapping strategy
- asset extraction/compression settings
- preload and fallback behavior
- responsive behavior
- verification run and remaining risks

## Failure Conditions

- Motion hides or delays the primary action.
- Video scrubbing is laggy but left as video.
- The sequence has no poster or reduced-motion fallback.
- Mobile behavior is assumed instead of checked.
- Performance claims are made without file-size or runtime evidence.
