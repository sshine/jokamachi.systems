---
title: "Sign up"
description: "Tell us about your cluster and which plan fits."
alpine: true
---

## Sign up

Pick a plan, pick a response SLA, and tell us about the workload. We
read every submission ourselves; expect a reply within one business day.

> Stub form — the submit endpoint is not yet live. You can fill the
> form in to see how it's structured; clicking *Submit* won't send
> anything yet. If you want to reach us in the meantime, email
> [nihao@jokamachi.systems](mailto:nihao@jokamachi.systems).

<form class="signup-form"
      action="#"
      method="post"
      x-data="{
        plan: '',
        tenancy: '',
        sla: '',
        kaos_modes: []
      }"
      x-init="
        plan = new URLSearchParams(window.location.search).get('plan') || '';
        if (plan === 'agentic') tenancy = 'jokamachi';
        $watch('plan', value => { if (value === 'agentic') tenancy = 'jokamachi'; });
      ">

  <fieldset class="signup-fieldset">
    <legend>Plan</legend>
    <label class="signup-option">
      <input type="radio" name="plan" value="managed" x-model="plan">
      <div class="signup-option-body">
        <span class="signup-option-title">Managed</span>
        <ul class="signup-option-points">
          <li>Our operators run the cluster</li>
          <li>+10% of running costs (automated platform operations)</li>
          <li>+ operator hours at your SLA tier's hourly rate</li>
        </ul>
      </div>
    </label>
    <label class="signup-option">
      <input type="radio" name="plan" value="agentic" x-model="plan">
      <div class="signup-option-body">
        <span class="signup-option-title">Agentic</span>
        <ul class="signup-option-points">
          <li>KAOS runs the cluster, humans stay in the loop</li>
          <li>Managed pricing</li>
          <li>+ KAOS tokens at pass-through</li>
        </ul>
      </div>
    </label>
  </fieldset>

  <fieldset class="signup-fieldset">
    <legend>Tenancy</legend>
    <label class="signup-option" :class="{ 'is-disabled': plan === 'agentic' }">
      <input type="radio" name="tenancy" value="own" x-model="tenancy" :disabled="plan === 'agentic'">
      <div class="signup-option-body">
        <span class="signup-option-title">Your tenancy</span>
        <ul class="signup-option-points">
          <li>You own the Hetzner account</li>
          <li>+10% attached to your invoice</li>
          <li>You provision additional resources when limits are reached</li>
        </ul>
      </div>
    </label>
    <label class="signup-option">
      <input type="radio" name="tenancy" value="jokamachi" x-model="tenancy">
      <div class="signup-option-body">
        <span class="signup-option-title">Jōkamachi tenancy</span>
        <ul class="signup-option-points">
          <li>We own the Hetzner account</li>
          <li>Invoice passes through with +10% applied</li>
          <li>We provision more resources without waiting on you</li>
        </ul>
      </div>
    </label>
    <p class="signup-note" x-show="plan === 'agentic'" x-cloak>
      Agentic requires Jōkamachi tenancy: KAOS is closed-source and
      lives on infrastructure we control.
    </p>
  </fieldset>

  <fieldset class="signup-fieldset">
    <legend>On-call &amp; response SLA</legend>
    <p class="signup-note">
      No monthly retainer — the tier sets your response SLA and the
      hourly rate that applies when humans actually intervene.
    </p>
    <label class="signup-option">
      <input type="radio" name="sla" value="basic" x-model="sla">
      <div class="signup-option-body">
        <span class="signup-option-title">Basic</span>
        <ul class="signup-option-points">
          <li>No SLA — request only</li>
          <li>Discounted hourly rate</li>
        </ul>
      </div>
    </label>
    <label class="signup-option">
      <input type="radio" name="sla" value="bronze" x-model="sla">
      <div class="signup-option-body">
        <span class="signup-option-title">Bronze</span>
        <ul class="signup-option-points">
          <li>Coverage: business hours</li>
          <li>Response: 1 business day</li>
          <li>Hourly rate: TBD</li>
        </ul>
      </div>
    </label>
    <label class="signup-option">
      <input type="radio" name="sla" value="silver" x-model="sla">
      <div class="signup-option-body">
        <span class="signup-option-title">Silver</span>
        <ul class="signup-option-points">
          <li>Coverage: business hours</li>
          <li>Response: 4 business hours</li>
          <li>Hourly rate: TBD</li>
        </ul>
      </div>
    </label>
    <label class="signup-option">
      <input type="radio" name="sla" value="gold" x-model="sla">
      <div class="signup-option-body">
        <span class="signup-option-title">Gold</span>
        <ul class="signup-option-points">
          <li>Coverage: 24×7</li>
          <li>Response: 2 hours</li>
          <li>Hourly rate: TBD</li>
        </ul>
      </div>
    </label>
    <label class="signup-option">
      <input type="radio" name="sla" value="platinum" x-model="sla">
      <div class="signup-option-body">
        <span class="signup-option-title">Platinum</span>
        <ul class="signup-option-points">
          <li>Coverage: 24×7</li>
          <li>Response: 1 hour</li>
          <li>Hourly rate: TBD</li>
        </ul>
      </div>
    </label>
  </fieldset>

  <fieldset class="signup-fieldset">
    <legend>About you</legend>
    <label class="signup-field">
      <span>Name</span>
      <input type="text" name="name" autocomplete="name" required>
    </label>
    <label class="signup-field">
      <span>Email</span>
      <input type="email" name="email" autocomplete="email" required>
    </label>
    <label class="signup-field">
      <span>Company (optional)</span>
      <input type="text" name="company" autocomplete="organization">
    </label>
    <label class="signup-field">
      <span>Cluster size, roughly</span>
      <input type="text" name="size" placeholder="e.g. 3 control + 8 worker nodes, 200 GB RAM">
    </label>
    <label class="signup-field">
      <span>Preferred availability zone(s)</span>
      <input type="text" name="zones" placeholder="e.g. Hetzner Falkenstein + Helsinki">
    </label>
  </fieldset>

  <fieldset class="signup-fieldset" x-show="plan === 'agentic'" x-cloak>
    <legend>What would you like KAOS to do?</legend>
    <p class="signup-note">Pick all that apply — the maturity of each is decided per incident class, not per cluster.</p>
    <label class="signup-option">
      <input type="checkbox" name="kaos_modes" value="advisory" x-model="kaos_modes">
      <div class="signup-option-body">
        <span class="signup-option-title">Advisory only</span>
        <ul class="signup-option-points">
          <li>KAOS proposes changes</li>
          <li>Humans apply them</li>
        </ul>
      </div>
    </label>
    <label class="signup-option">
      <input type="checkbox" name="kaos_modes" value="approve" x-model="kaos_modes">
      <div class="signup-option-body">
        <span class="signup-option-title">Approve flow</span>
        <ul class="signup-option-points">
          <li>KAOS proposes the change</li>
          <li>One-click approval, with optional dialogue, applies it</li>
        </ul>
      </div>
    </label>
    <label class="signup-option">
      <input type="checkbox" name="kaos_modes" value="codex" x-model="kaos_modes">
      <div class="signup-option-body">
        <span class="signup-option-title">Samurai codex</span>
        <ul class="signup-option-points">
          <li>Different incident classes get different automation levels — your policy, not ours</li>
          <li>History-informed: KAOS only acts on classes resolved enough times the same way; the rest escalate to a human</li>
          <li>Simulated before applied: candidate changes are dry-run against the cluster's current state, with the diff reviewable in the decision log</li>
          <li>Per-tenant policy configuration — every promotion (propose → approve → act) is yours to grant or withhold</li>
        </ul>
      </div>
    </label>
  </fieldset>

  <fieldset class="signup-fieldset">
    <legend>Anything else?</legend>
    <label class="signup-field">
      <span>Notes (optional)</span>
      <textarea name="notes" rows="5" placeholder="Constraints, deadlines, jurisdiction requirements, anything you'd like us to know."></textarea>
    </label>
  </fieldset>

  <div class="signup-submit">
    <button type="submit" disabled>Submit (endpoint not yet live)</button>
    <p class="signup-note">
      We'll reply within one business day. By submitting you agree we
      can email you about your enquiry — nothing else.
    </p>
  </div>
</form>

{{< bottom-cta >}}
