# UI Workflow SOP

Use this reference when a user wants a high-value web UI workflow with visual direction, generated motion assets, scroll interaction, performance optimization, and final QA. Treat named tools as examples, not requirements. Do not repeat unsupported claims about guaranteed cost, speed, quality, or production readiness.

## Core Pipeline

1. **Brief and Intent**
   - Identify the product/category, target user, core task, trust barrier, and desired first action.
   - Define what the first viewport must communicate: product/category, value, proof, and next action.
   - Reject vague goals such as "make it luxury" until they are translated into concrete hierarchy, content, interaction, and proof.

2. **Visual Direction**
   - Establish the layout system, typography scale, spacing rhythm, color roles, imagery rules, and one controlled signature move.
   - Prefer product-specific evidence over decorative polish: interface screenshots, real objects, workflow states, metrics, material detail, or domain-specific diagrams.
   - Avoid generic AI UI patterns: symmetric card stacks, abstract gradients, decorative blobs, oversized vague copy, and unearned "premium" styling.

3. **Motion Asset Plan**
   - Define the asset's job before generating it: explain product mechanics, reveal interior structure, create orientation, add trust, or support a transition.
   - Specify subject, camera, background, duration, aspect ratio, motion path, composition bounds, lighting, no-text constraint, and acceptance criteria.
   - Use base imagery when the subject must stay consistent across motion attempts.
   - Keep provider names swappable. Examples can include image-generation and image-to-video systems, but the workflow must not depend on one vendor.

4. **Integration**
   - Integrate assets only where they advance attention, comprehension, or action.
   - For hero motion, blend edges with masks or gradients only when the asset background and page background make seams visible.
   - For scroll-linked motion, map scroll progress to a deterministic frame index or animation timeline. The interaction must remain smooth, reversible, and understandable.

5. **Performance Optimization**
   - Do not assume an MP4 is the right runtime format for scroll control. If playback stutters or scrubbing is required, extract frames and use an optimized image sequence.
   - Preload only the frames needed for a smooth first interaction. Avoid blocking the whole page on a full sequence.
   - Provide a reduced-motion fallback and a static poster frame.
   - Measure asset weight and runtime behavior instead of claiming optimization from file format alone.

6. **Responsive and QA Pass**
   - Check desktop and mobile separately. Mobile cannot be treated as a scaled-down desktop composition.
   - Validate hierarchy, CTA visibility, text fit, overlap, focus states, contrast, semantic controls, and reduced-motion behavior.
   - Use `$ui-auditor` as the final gate. The work is not ready if the page looks impressive but users cannot understand or act.

## Tool-Agnostic Provider Policy

- Say "image generator", "video generator", "3D tool", "hosting provider", or "CDN" unless the user explicitly names a provider.
- If mentioning concrete providers, label them as examples and verify current pricing or capabilities before relying on them.
- Do not encode volatile pricing, credit costs, free-tier limits, or release names as stable skill instructions.
- Do not claim a site is production-ready until real checks were run and the results are reported.

## Output Standard

For planning output, provide:

- Goal and first action.
- Visual direction.
- Required assets and prompts.
- Integration plan.
- Performance plan.
- QA gates.

For implementation output, provide:

- Files changed.
- Asset handling decisions.
- Responsive and accessibility checks run.
- Performance checks run.
- Known limits and next validation step.
