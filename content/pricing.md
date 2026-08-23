---
title: "Pricing"
description: "Same platform. Pick your operator."
layout: bare
---

<style>
/* Pricing cards — first iteration. Move to assets/css/ when stable.
   The .pricing-grid is allowed to break out of the narrow .page-layout
   (760px) so three cards have room to sit side-by-side on wide
   viewports, while collapsing cleanly on small ones. */
.pricing-grid {
  position: relative;
  left: 50%;
  transform: translateX(-50%);
  width: min(1200px, calc(100vw - 32px));
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
  gap: 16px;
  margin: 32px 0 48px;
  padding: 0;
  list-style: none;
}
.pricing-card {
  position: relative;
  display: flex;
  flex-direction: column;
  gap: 16px;
  padding: 24px;
  border: 1px solid var(--iron-600);
  background: linear-gradient(180deg, var(--iron-800), var(--iron-900));
  border-radius: 6px;
}
.pricing-card.is-agentic {
  border-width: 4px;
  border-color: oklch(var(--forge-lch) / 0.5);
  box-shadow: 0 0 24px oklch(var(--forge-lch) / 0.08) inset;
}
/* Card art (e.g. rabbit-approves on the Agentic card). Specificity
   bumped to .chapter-body img.pricing-card-art so it overrides the
   site-wide standalone-page image breakout rule in site.css.
   Negative offsets pull the image past the card's padding so it
   pokes out of the upper-right corner. */
.chapter-body img.pricing-card-art {
  position: absolute;
  top: -24px;
  right: -24px;
  width: 120px;
  max-width: 120px;
  height: auto;
  margin: 0;
  left: auto;
  transform: none;
  pointer-events: none;
  z-index: 1;
}
.pricing-card h2 {
  margin: 0;
  font-size: 1.4rem;
  color: var(--iron-100);
  border: 0;
  padding: 0;
}
.pricing-price {
  margin: 0;
  font-size: 1.05rem;
  color: var(--furnace);
  font-variant-numeric: tabular-nums;
}
.pricing-price small {
  display: block;
  margin-top: 4px;
  color: var(--iron-400);
  font-size: 0.85rem;
}
.pricing-tagline {
  margin: 0;
  color: var(--iron-300);
  font-size: 0.95rem;
}
.pricing-features {
  list-style: none;
  padding: 0;
  margin: 0;
  display: flex;
  flex-direction: column;
  gap: 8px;
  font-size: 0.93rem;
  color: var(--iron-200);
  flex: 1;
}
.pricing-features li {
  padding-left: 18px;
  position: relative;
  line-height: 1.5;
}
.pricing-features li::before {
  content: "❯";
  position: absolute;
  left: 0;
  color: var(--furnace);
  font-size: 0.8rem;
  top: 2px;
}
.pricing-cta {
  display: inline-block;
  text-align: center;
  padding: 10px 16px;
  border: 1px solid var(--furnace);
  border-radius: 4px;
  color: var(--furnace);
  text-decoration: none;
  font-size: 0.95rem;
  margin-top: auto;
  transition: background 0.15s, color 0.15s;
}
.pricing-cta:hover {
  background: oklch(var(--forge-lch) / 0.15);
  text-decoration: none;
}
</style>

## Same platform. Pick your operator.

Every Jōkamachi cluster runs the same open-source software. What changes
between plans is **who watches the cluster** — your operators, our
operators, KAOS -- and **who has tenancy**.

<div class="pricing-grid">

<article class="pricing-card">
  <header>
    <h2>Open Source</h2>
    <p class="pricing-price">€0<small>self-hosted, free forever</small></p>
    <p class="pricing-tagline">Run by you.</p>
  </header>
  <ul class="pricing-features">
    <li>Bootstrap, Helm charts, kubenix management, operator manuals</li>
    <li>Public <a href="https://git.jokamachi.systems/">bug tracker</a> — file issues without a support contract</li>
    <li>Read/write access to <a href="https://discourse.jokamachi.systems">community forum</a></li>
  </ul>
  <a class="pricing-cta" href="/booklets/setup/">Get started</a>
</article>

<article class="pricing-card">
  <header>
    <h2>Managed</h2>
    <p class="pricing-price">+10% of running costs</p>
    <p class="pricing-price">+10% of running costs</p>
    <p class="pricing-tagline">Run by you and/or us.</p>
  </header>
  <ul class="pricing-features">
    <li>Automated provisioning, backups</li>
    <li>Cloud-hosted dashboard: curated metrics and live cost overview</li>
    <li>Updates and security patches of nodes and service mesh under consultation, per SLA tier</li>
  </ul>
  <a class="pricing-cta" href="/signup/?plan=managed">Sign up</a>
</article>

<article class="pricing-card is-agentic">
  <img class="pricing-card-art" src="/img/rabbit-approves-alpha.png" alt="">
  <header>
    <h2>Agentic</h2>
    <p class="pricing-price">+10% of running costs<small>+ KAOS tokens at pass-through</small><small>subscription tier required (see below)</small></p>
    <p class="pricing-tagline">Run by <a href="/booklets/kaos">KAOS</a>, humans in the loop.</p>
  </header>
  <ul class="pricing-features">
    <li>Everything in Managed</li>
    <li>KAOS attached to your cluster</li>
    <li>Semi-automated updates and security patches of nodes and service mesh</li>
    <!--
    <li>Guardrails configured per incident class</li>
    <li>Tokens replace operator hours where the playbook is mature</li>
    <li>Decision log streamed to the dashboard</li>
    <li>Token spend visible live, capped on request</li>
    -->
  </ul>
  <a class="pricing-cta" href="/signup/?plan=agentic">Pilot KAOS</a>
</article>


</div>

### Subscription tiers {#sla-tiers}

Pricing is **per server, per month**. The tier sets your coverage
window, response-time SLA, and what's included.

| Plan      | Price    | Coverage         | Response target      | Includes                         |
|-----------|----------|------------------|----------------------|----------------------------------|
| Basic     | €29/mo   | —                | request only, no SLA | Discounted consultation rates    |
| Bronze    | €129/mo  | Business hours   | 1 business day       | Backup/recovery, free consultation |
| Silver    | €165/mo  | Business hours   | 4 business hours     | Backup/recovery, free consultation |
| Gold      | €199/mo  | 24×7             | 2 hours              | Backup/recovery, free consultation |
| Platinum  | €265/mo  | 24×7             | 1 hour               | Backup/recovery, free consultation |

Every tier includes operation support, in-depth monitoring,
automated alerts, and live-chat / ticket support. Details and
[consultation rates](#consultation-rates) below.

## Managed {#managed}

Managed has **three pricing components**.

1. **+10% of running costs — shared assets and custom components.**
   Covers continued maintenance of the assets we share across all
   Jōkamachi clusters (Helm charts, kubenix modules, operator
   manuals) and ongoing development of our custom components — the
   dashboard and KAOS. It does **not** cover CVE patching, incident
   response, or any work specific to your cluster.
2. **Per-server subscription — your operator retainer.** A flat
   monthly fee per server that sets your coverage window, response
   SLA, and the size of your free consultation bucket. Operation
   support, in-depth monitoring, automated alerts, and live-chat /
   ticket support are included on every tier. Bronze and above add
   backup/recovery, free consultation hours, and a response-time
   SLA. See [Subscription plans](#sla-tiers).
3. **Consultation hours — for everything else.** Advice, operations
   support, CVE patching, incident response, migrations, and custom
   engineering are billed under consultation. Your tier's free
   consultation hours are drawn down first; any remainder is added
   to your monthly invoice at the [hourly rate](#consultation-rates)
   appropriate to the consultant level. Time is tracked per minute,
   per task, with a 15-minute minimum.

Automation reduces consultation hours, but does not eliminate them.
Provisioning, upgrades, monitoring, alerting, and backups are
automated by the open-source platform — but a human still authors,
reviews, and operates them, and that work is billed under
consultation. The closest you get to "free automation" is the
**Agentic** plan, where KAOS resolves a class of work for the cost
of its tokens.

You also get, on top of the Free plan:

- **Cloud-hosted dashboard** with curated cluster metrics, a live cost
  overview, audit log, and incident history. The Free platform ships
  the same raw metrics — Managed turns them into views your on-call
  can read under pressure, not a wall of Prometheus.
- **Write access** to the community forums, alongside Jōkamachi
  operators and other customers.

### Tenancy: yours or ours

Managed Kubernetes runs on either your Hetzner account or ours. Pick
whichever fits your billing and procurement reality.

**Your tenancy**

- You own the Hetzner account and pay Hetzner directly.
- +10% management fee attaches to your invoice.
- You provision additional Hetzner resources when the cluster needs
  more headroom — we tell you exactly what to add.

**Jōkamachi tenancy**

- We own the Hetzner account and run the cluster on it.
- The Hetzner invoice passes through to you with our +10% applied.
- We provision more resources when the cluster needs them, without
  waiting on you.

Either way, the +10% is the same and is calculated on the same
running cost. The choice is about **who pays the hosting bill** and
**who lifts a finger when limits are reached** — not about price.

> **Agentic is jōkamachi-tenancy only.** KAOS is closed-source and
> lives on infrastructure we control.

## Agentic {#agentic}

**+10% of your running costs, plus token cost at pass-through.** KAOS
runs the cluster; humans stay in the loop.

- Everything in **Managed**, plus —
- The **K**ubernetes **A**gentic **O**perator **S**ubstrate (KAOS)
  attached to your cluster, observing metrics and events.
- **Guardrails you control:** KAOS can be advisory-only, scoped to
  specific namespaces, or granted apply rights with a human approval
  step. As the playbook for a class of incidents matures, you can
  promote KAOS from *propose* to *approve* to *act* on that class —
  keeping humans in the loop where the playbook is still settling, and
  out of the loop where the same incident has been resolved a hundred
  times the same way. The [KAOS booklet](/booklets/kaos/) covers the
  maturity tiers in detail.
- **Tokens replace hours.** Where Managed bills operator hours for
  manual interventions, Agentic resolves the same class of work in
  tokens — typically far cheaper, and visible live in the dashboard.
- Decision log streamed to the dashboard — every action KAOS proposes
  or takes, with the reasoning that led to it.

### How tokens are billed

We bill the underlying model provider's invoice through to you with no
markup. A typical small cluster spends in the range of **$X–$Y per
month** on KAOS tokens; the dashboard shows live spend and lets you
cap it. Stub — replace `$X–$Y` once we have real numbers from
production clusters.

## Subscription plans

See the [tier table above](#sla-tiers) for prices, coverage, and
response targets.

**Every tier** includes operation support, in-depth monitoring,
automated alerts, support via live chat and ticket, and the +10%
shared-asset and custom-component baseline (dashboard, audit log,
cost overview, KAOS development).

**Bronze and above** additionally include:

- Backup and recovery.
- A monthly bucket of free consultation hours.
- An explicit response-time SLA at the tier's coverage window.

**Basic** is the no-SLA tier — operation support and monitoring,
discounted consultation rates, request-driven access.

> **Business hours** are 08:00–17:00 in the customer's primary
> time zone, on business days. Outside that window falls under the
> [outside-business-hours rate](#consultation-rates) for tiers
> whose coverage window is "business hours."

### Consultation rates {#consultation-rates}

Advice, operations support, CVE patching, incident response,
migrations, and bespoke engineering are billed under consultation.
Free consultation hours included in your tier are drawn down first;
any remainder is added to the monthly invoice. Time is tracked
**per minute, per task, with a 15-minute minimum**. All
consultation is remote.

| Level                       | Rate     | Profile                                            |
|-----------------------------|----------|----------------------------------------------------|
| Level 1 consultant          | €49/hr   | Programmer / SRE, 0–2 years' experience            |
| Level 2 consultant          | €99/hr   | Programmer / SRE, 2–10 years' experience           |
| Level 3 consultant          | €129/hr  | Senior SysAdmin, 10+ years' experience             |
| Outside business hours      | €198/hr  | Any level, outside the standard coverage window    |

Our specialists carry up to 25 years of operational experience.

**Subscription required.** Consultation hours must be related to a
server or cluster covered by an active subscription. Non-subscriber
slots are scheduled subject to consultant availability and have no
SLA.

### Consultation engagements

Typical work that consultation hours are spent on:

| Engagement type            | Description                                       |
|----------------------------|---------------------------------------------------|
| Architecture review        | Cluster topology, multi-tenancy, scaling          |
| Migration assistance       | Onboarding from EKS / GKE / AKS or self-hosted    |
| Custom engineering         | Bespoke operators, integrations, automations      |
| KAOS playbook authoring    | Codifying incident classes for the Agentic plan   |

## What "running costs" means

Your cloud provider's invoice for the compute, storage, and network
attached to the cluster — not your whole AWS/GCP/Azure account. We
will either bill on top of an invoice you forward us, or run the
cluster in an account we own and pass the invoice through. Either way
the **+10%** is on cluster-attributable spend, not on your unrelated
workloads.

## Always included

- The open-source platform: automated provisioning, upgrades,
  monitoring, and backups. Authoring and operating the automation
  is consultation work — but the platform itself is yours to run.
- A copy of every booklet, kept in sync with the platform you're on.
- The right to take your cluster and run it yourself at any time —
  there is nothing in Managed or Agentic that isn't also in Free.
