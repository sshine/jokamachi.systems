---
title: "Kubenix: stronger primitives for cluster definitions"
description: "Why we use Kubernetes for the runtime, Kubenix for the spec, and what property testing buys you on top."
volume: "VOL · 05"
weight: 50
---

> Stub. The chapters that exist are stubs too.

Kubernetes is the right tool for running production workloads
because the world doesn't stand still. Kubenix is the right tool
for *describing what you want Kubernetes to run*, because hand-
stitching Helm charts loses the relationships between services that
make a cluster more than the sum of its parts.

The booklet covers both halves of that argument and what they
unlock together.

Reading order:

1. **[Why Kubernetes?](/chapters/kubenix-why-kubernetes/)** Why
   prescriptive infrastructure tools (Terraform and friends) fray
   under dynamic systems, and why reconciliation loops don't.
2. **[Why Kubenix?](/chapters/kubenix-why/)** The case for typed
   primitives over Helm-chart string-stitching — and the headline
   payoff: horizontal property testing across services.
3. **[Property testing Kubenix](/chapters/kubenix-property-testing/).**
   Cluster-wide invariants checked at compile time, not after a deploy.
