# UI Workflow Prompt Templates

Use these as starting points. Replace bracketed fields with concrete product details. Do not keep placeholders in final prompts.

## Visual Direction Brief

```text
Design direction for [product/category] serving [target user].

Primary user task: [task].
First viewport must communicate: [product/category], [specific value], [proof], and [next action].
Trust barrier: [risk, price concern, complexity, safety concern, unfamiliarity].
Visual character: [one controlled signature move], not generic SaaS polish.
Avoid: [known cliches or brand-inappropriate patterns].
Required product evidence: [screenshots, object details, workflow states, metrics, diagrams].
Responsive requirement: mobile and desktop must preserve the same primary action and hierarchy.
```

## Base Image Prompt

```text
Create a high-fidelity base image of [subject] for a UI motion asset.
Composition: [centered/off-center/full-bleed/product close-up].
Camera: [angle, lens feel, distance].
Lighting/material: [specific lighting and surface qualities].
Background: [solid white/transparent-looking/simple studio/background color matching page].
Constraints: no text, no logos unless provided, no extra objects, subject fully inside frame.
Purpose: this image will be used as the stable reference for [motion/hero/scroll sequence].
```

## Motion Render Prompt

```text
Generate a [duration] [aspect ratio] motion asset of [subject].
Motion: [rotation/exploded view/assembly/reveal/pass-through/orbit].
Camera behavior: [locked camera/slow push/orbit/pan].
Background: [solid white/simple studio/surface-matched color] for clean UI integration.
Bounds: keep every component inside the frame for the full sequence.
Constraints: no text, no captions, no watermark, no extra objects.
Acceptance criteria: [what must stay consistent], [what must be readable], [what must not happen].
```

## Exploded View Motion

```text
Generate a high-quality exploded-view animation of [subject] that reveals internal components.
The subject starts assembled, separates smoothly in multiple directions, and remains fully inside the frame.
Use a clean [background] background for UI compositing.
No text, labels, watermark, extra objects, or cut-off components.
The motion should clarify how the product is built, not feel like random debris.
```

## Hero Integration Prompt

```text
Set [asset] as the opening motion/background asset for [screen/page/section/state].
Center the subject around the first-viewport focal point.
Blend the asset edges into the UI background with a soft mask or gradient only where seams are visible.
Keep the primary headline, proof, and CTA higher in visual priority than the animation.
Add a poster/static fallback and respect prefers-reduced-motion.
```

## Scroll Sequence Prompt

```text
Create a scroll-linked, gesture-linked, or timeline-linked sequence for [screen/page/section/state].
Map user progress to frames from [frame directory] using deterministic frame indexing.
Preload the poster and the first interaction range before loading the full sequence.
Keep the sequence reversible, smooth, and non-blocking.
On smaller or lower-powered surfaces, preserve the core explanation even if motion is reduced or replaced by key frames.
Respect prefers-reduced-motion with a static poster or short non-scroll animation.
```

## QA Prompt

```text
Audit this UI as a shipping gate.
Inspect attention, comprehension, action, cohesion, accessibility, responsive behavior, motion behavior, and performance.
Separate facts, inferences, and recommendations.
List the highest-impact blockers first.
State exactly which checks were run and which were not run.
```
