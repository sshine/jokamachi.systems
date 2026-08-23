---
title: "KAOS — the Kubernetes Agentic Operator Substrate"
description: "What goes into agentic cluster management — and why you don't need KAOS to start."
volume: "VOL · 03"
weight: 30
---

> Stub. The chapters that exist are stubs too.

KAOS is the **K**ubernetes **A**gentic **O**perator **Substrate** —
the layer agentic operators live in and act through, and the operator
that ships with the [Agentic pricing tier](/pricing/#agentic).

The booklet is structured as a progression from "you don't need KAOS"
to "you actually want KAOS, here's why", because that's the order in
which the value becomes apparent. KAOS is not a starting point; it's
a destination you reach after you've earned operational experience
with the cluster yourself.

Reading order:

1. **[You don't need KAOS!](/chapters/kaos-no-kaos/)** Run kubectl
   yourself; run an agentic CLI against the cluster yourself. That's
   how experience is earned. KAOS is what you reach for *after*
   you've done that and want to codify and share what you learned.
2. **[How far one prompt takes you](/chapters/kaos-one-prompt/).**
   A worked example: a single, generic prompt against an
   already-authenticated `kubectl` produces a competent first-line
   triage report. The bar a frontier model clears with no skill is
   already very high — and that's the bar everything else has to
   improve on.
3. **[How an agentic skill is formed](/chapters/kaos-skill-formation/).**
   The progression of questions an operator (human or model) walks
   through during incident handling — from "are there any incidents?"
   to "have I seen this before, and how was it fixed?" — and where
   each step gets harder.
4. **[Guardrails and incident maturity](/chapters/kaos-guardrails/).**
   How KAOS is promoted from advisory to autonomous, one incident
   class at a time, under per-tenant policy.

A persistent theme through the booklet is the parallel between
automating cluster operations and choosing strong GitOps primitives
underneath them. The [Kubenix booklet](/booklets/kubenix/) covers
that side of the story.

There's also an appendix-style chapter,
*[What KAOS sees, and what it doesn't](/chapters/kaos-privacy-boundary/)*,
covering the training loop and the privacy boundary. It's currently
a brainstorm parked in the booklet — most of it belongs in the
licence terms when those exist.
