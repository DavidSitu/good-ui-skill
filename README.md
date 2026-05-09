# UI Auditor Skill Suite

This is a Codex skill suite for evidence-led UI design, critique, motion planning, and shipping QA. It is useful for websites, web apps, mobile apps, desktop apps, dashboards, kiosks, embedded screens, games/tools UI, and product demos.

The suite is not a visual-inspiration scrapbook. It pushes Codex to define the user task, inspect evidence, separate facts from inferences, and validate whether the UI is understandable, usable, accessible, cohesive, responsive, performant, and worth shipping.

## Skills

- `$ui-auditor`: final critique and shipping QA gate. Use for reviews, blockers, fixes, accessibility/responsive checks, and ship/no-ship judgment.
- `$ui-workflow`: end-to-end coordinator. Use for brief-to-UI plans, implementation sequence, motion plan, performance strategy, and QA gates.
- `$ui-visual-direction`: product-to-visual direction. Use for hierarchy, first visible state, layout, typography, spacing, color roles, evidence, and anti-generic design rules.
- `$ui-motion-assets`: generated image/video/3D-style asset planning. Use for render prompts, exploded views, opening motion, shot specs, and acceptance criteria.
- `$ui-scroll-performance`: motion integration and optimization. Use for scroll/gesture/timeline-linked animation, frame sequences, WebP compression, preloading, reduced-motion fallback, and runtime checks.

## Example Prompts

```text
Use $ui-workflow to plan a premium dashboard UI for an AI sales assistant. Include visual direction, motion ideas, implementation sequence, and QA gates.
```

```text
Use $ui-visual-direction to turn this product brief into concrete UI direction for a mobile onboarding flow.
```

```text
Use $ui-motion-assets to plan a 3D-style product reveal animation for this landing page. Include prompt, shot spec, and acceptance criteria.
```

```text
Use $ui-scroll-performance to decide whether this hero video should become a frame sequence and how to optimize it.
```

```text
Use $ui-auditor to review this screen as a shipping gate. Separate facts, inferences, recommendations, and missing checks.
```

## Workflow

Recommended full workflow:

```text
brief
-> $ui-workflow
-> $ui-visual-direction
-> $ui-motion-assets, if motion/assets are useful
-> implementation
-> $ui-scroll-performance, if animated media is used
-> $ui-auditor final gate
```

Use `$ui-auditor` at the end even if the UI looks polished. The suite treats unclear action, weak hierarchy, inaccessible controls, broken mobile layout, or motion that blocks comprehension as product failures.

## References

- `references/ui-workflow-sop.md`: broad UI workflow for visual direction, generated assets, interaction, performance, and QA.
- `references/prompt-templates.md`: prompt templates for visual direction, base images, motion renders, opening/hero integration, motion sequences, and QA.
- `references/qa-checklist.md`: formal checklist for attention, comprehension, action, cohesion, accessibility, responsive behavior, motion, and performance.

## Scripts

Use these only when media optimization is needed:

```bash
scripts/extract-video-frames.sh --input input.mp4 --output frames --fps 12 --max-width 1440
scripts/compress-frames-webp.sh --input frames --output frames-webp --quality 78 --max-width 1440
```

Requirements:

- `ffmpeg` for frame extraction.
- `cwebp` for WebP compression.
- `ffprobe` when resizing compressed frames by width.

## Installation Notes

Install the whole `ui-auditor-skill` folder as one skill suite if you want the nested micro-skills to keep working with the shared `references/` and `scripts/` paths.

Do not install the nested folders in `skills/` individually unless you first vendor their shared references and scripts into each folder or rewrite their relative paths.

## Limits

- The suite does not automatically browse design reference sites.
- It does not generate images or videos unless the runtime has those tools.
- It does not prove production readiness without real screenshot, browser, accessibility, responsive, and performance checks.
- It should translate references into original direction, not copy layouts, assets, or brand-specific trade dress.
