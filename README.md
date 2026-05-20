# UI Auditor Skill

Evidence-led UI/UX audit and shipping QA for Codex. This skill pushes Codex to inspect the available artifact, identify the user's real task, separate facts from inference, and judge whether a UI is understandable, usable, accessible, responsive, performant, and worth shipping.

Use it for landing pages, SaaS apps, dashboards, mobile screens, desktop apps, checkout and onboarding flows, product demos, visual systems, scroll-linked motion, and final frontend QA.

## What This Skill Does

- Reviews UI work by attention, comprehension, action, cohesion, accessibility, responsive behavior, motion, and performance.
- Calls out shipping blockers first instead of giving a cosmetic page tour.
- Treats weak hierarchy, hidden primary actions, inaccessible controls, broken mobile layouts, low-contrast critical text, and comprehension-blocking motion as product failures.
- Gives specific fixes and validation steps when the user asks for implementation or release readiness.
- Routes broader design and motion work to focused companion skills when needed.

## Skill Suite

This repository is a source package for a small UI skill suite:

- `$ui-auditor`: critique, QA, accessibility/responsive review, and ship/no-ship judgment.
- `$ui-workflow`: end-to-end UI planning across direction, assets, implementation, performance, and QA.
- `$ui-visual-direction`: concrete layout, hierarchy, visual system, evidence, and anti-generic design direction.
- `$ui-motion-assets`: generated image, video, product render, 3D-style asset, and shot-spec planning.
- `$ui-scroll-performance`: scroll-linked or gesture-linked motion integration, frame sequences, media weight, preload strategy, and reduced-motion fallback.

The root `$ui-auditor` skill is the final gate. Use the companion skills when the request is about planning, direction, asset generation prompts, or motion runtime strategy before audit.

## Repository Layout

```text
.
├── SKILL.md
├── agents/openai.yaml
├── references/
│   ├── qa-checklist.md
│   ├── prompt-templates.md
│   └── ui-workflow-sop.md
├── scripts/
│   ├── compress-frames-webp.sh
│   └── extract-video-frames.sh
└── skills/
    ├── ui-motion-assets/
    ├── ui-scroll-performance/
    ├── ui-visual-direction/
    └── ui-workflow/
```

## Example Prompts

```text
Use $ui-auditor to review this checkout screen as a shipping gate. Separate facts, inferences, recommendations, and missing checks.
```

```text
Use $ui-workflow to plan a dashboard UI for an AI sales assistant. Include visual direction, motion ideas, implementation sequence, and QA gates.
```

```text
Use $ui-visual-direction to turn this product brief into concrete UI hierarchy, layout, typography, spacing, color roles, and anti-generic constraints.
```

```text
Use $ui-motion-assets to plan a 3D-style product reveal for this landing page. Include the generation prompt, shot spec, acceptance criteria, and fallback.
```

```text
Use $ui-scroll-performance to decide whether this hero video should become a frame sequence and how to optimize it for desktop and mobile.
```

## Recommended Workflow

```text
brief
-> $ui-workflow
-> $ui-visual-direction
-> $ui-motion-assets, if assets or motion materially help
-> implementation
-> $ui-scroll-performance, if animated media is used
-> $ui-auditor final gate
```

Do not skip the final audit because the UI looks polished. The audit exists to catch cases where the surface looks expensive but the task, hierarchy, accessibility, responsive behavior, or runtime performance fails.

## References

- `references/qa-checklist.md`: formal shipping QA checklist for attention, comprehension, action, cohesion, accessibility, responsive behavior, motion, and performance.
- `references/ui-workflow-sop.md`: broad UI workflow covering visual direction, motion assets, integration, performance, responsive behavior, and QA.
- `references/prompt-templates.md`: reusable prompt templates for visual direction, generated images, motion renders, hero integration, scroll sequences, and QA.

## Motion Scripts

Use the scripts only when media optimization is part of the task.

```bash
scripts/extract-video-frames.sh --input input.mp4 --output frames --fps 12 --max-width 1440
scripts/compress-frames-webp.sh --input frames --output frames-webp --quality 78 --max-width 1440
```

Requirements:

- `ffmpeg` for frame extraction.
- `cwebp` for WebP compression.
- `ffprobe` when resizing compressed frames by width.

## Installation

Install the whole `ui-auditor-skill` folder as one suite. The nested skills currently depend on shared paths under `references/` and `scripts/`.

Do not install folders under `skills/` individually unless their shared references and scripts are vendored into each nested skill or their relative paths are rewritten.

## Limits

- The skill does not prove production readiness without real evidence: screenshots, browser checks, accessibility checks, responsive checks, performance measurements, or source inspection.
- It does not automatically generate images, videos, or 3D assets unless the active runtime provides those tools.
- It does not browse current provider pricing or capabilities unless Codex is explicitly asked to verify them.
- It should translate references into original UI direction, not copy layouts, assets, or brand-specific trade dress.
