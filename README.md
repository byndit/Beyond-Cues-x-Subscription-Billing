# Subscription Billing Meets Real-Time KPIs: Extending Business Central with BeyondCues

**Author:** Daniel Gorski | **Date:** March 2026 | EN

---

Microsoft's Subscription Billing module brought recurring revenue management into Business Central. But here's the thing: having subscription data and actually *seeing* what that data tells you are two very different things.

MRR buried in contract lines. Churn hiding in expired subscriptions. Revenue trends that require manual queries to uncover. If you're running a subscription-based business on Business Central, you know the feeling — the data is there, but the insights aren't surfacing where you need them.

That's exactly why we built **BeyondCues Sub. Billing**.

---

## The Problem: Subscription Data Without Visibility

Subscription Billing in Business Central does what it's designed to do — manage contracts, billing cycles, and subscription lines. It's solid infrastructure. But when your CEO asks "What's our MRR?" or your finance team needs churn figures for the quarterly review, someone has to dig through contract lines, filter by date ranges, and calculate manually.

That's not a workflow. That's a workaround.

Role Centers in Business Central are supposed to give users the numbers that matter at a glance. But out of the box, there's no way to surface subscription KPIs as cue tiles without writing custom AL code — code that needs to be maintained, tested, and updated with every release cycle.

---

## The Solution: Four KPIs, Zero Code, One Dashboard

**BeyondCues Sub. Billing** is a bridge extension that connects Microsoft's Subscription Billing module with the BeyondCues framework. It delivers four essential subscription metrics directly to your Role Center — fully configurable, no development required:

**Monthly Recurring Revenue (MRR)** — Aggregated from all active customer subscription lines, automatically normalized across billing periods. A quarterly contract at €900? That's €300/month MRR. An annual contract at €1,200? €100/month. Discount lines are subtracted automatically.

**Annual Recurring Revenue (ARR)** — Your MRR, annualized. The number your investors and board want to see. Always current, always accurate.

**Average Revenue Per User (ARPU)** — MRR divided by distinct active customers. Know exactly what each customer relationship is worth, updated in real time.

**Churn Rate** — The percentage of subscription lines that have ended. The metric nobody wants to look at, but everyone needs to track. Displayed as a percentage, calculated from actual contract end dates.

---

## Why This Matters

Subscription businesses live and die by these four numbers. They determine pricing strategy, forecast accuracy, investor confidence, and customer success priorities. Having them buried in transaction tables instead of visible on your dashboard isn't just inconvenient — it's a blind spot.

With BeyondCues Sub. Billing, these KPIs appear as cue tiles on your Role Center. Click any tile and drill down directly into the underlying customer subscription contract lines. No context switching, no report generation, no waiting.

**Configure once, monitor always.**

---

## How It Works

The setup takes minutes, not days:

1. Install BeyondCues and the Sub. Billing bridge from AppSource
2. Open BeyondCues configuration and create a new cue
3. Select the calculation type "Function"
4. Choose your KPI — Sub. Billing MRR, ARR, ARPU, or Churn Rate
5. Assign it to the roles, teams, or users who need it

That's it. No AL development. No custom reports. No consultants needed for a three-day workshop.

Each KPI can be styled with custom colors, icons, and thresholds. Want MRR in green when it's above target and red when it drops? Done. Want Churn Rate visible only to the leadership team? Configure it per role.

---

## Built on the BeyondCues Ecosystem

BeyondCues Sub. Billing follows our bridge extension pattern — a modular approach where each data source gets its own lightweight connector. The core BeyondCues framework handles the dashboard, the tile rendering, the role-based visibility, and the configuration UI. The bridge extension handles the domain-specific calculations.

This means you get the full power of BeyondCues — multi-company support, 11+ calculation types, user-level customization — combined with subscription-specific intelligence. And because it's modular, adding Sub. Billing doesn't affect your existing cue setup.

It's exactly how we think ERP extensions should work: small, focused, composable. No monoliths. No compromises.

---

## Who Is This For?

- **SaaS companies** running subscription management through Business Central
- **Finance teams** that need recurring revenue visibility without custom development
- **Executives** who want dashboard-level KPIs, not spreadsheet exports
- **Business Central partners** looking to deliver immediate value to subscription-based clients

---

## Get Started

BeyondCues Sub. Billing is available on Microsoft AppSource. It requires BeyondCues (our core cue management framework) and Microsoft's Subscription Billing module.

Install it, configure your first KPI tile, and see your subscription health in real time — right where you work.

**Let's go BEYONDIT!**
