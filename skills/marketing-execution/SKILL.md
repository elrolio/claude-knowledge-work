---
name: marketing-execution
description: Route a marketing task to the right specialized skill based on work context. Use when the user describes marketing work but has not named which framework or method to apply.
---

# Marketing Execution — Tactical Skills Router

**Purpose**: Intelligent routing to specialized marketing execution skills based on work context. Use when the user's work touches activation optimization, scaled content, paid media, or tools-as-marketing.

## When This Skill Activates

This is a **conditional orchestrator** — it doesn't run by default. It activates when you detect these work patterns:

### Activation Signals

**Signup/Activation Optimization**:
- User mentions: "signup flow", "activation rate", "onboarding", "trial conversion", "sign-up optimization", "registration flow", "account creation"
- Context: Working on conversion funnels, PLG activation, trial-to-paid optimization
- Routes to: **signup-flow-cro** subsection

**Scaled Content Production**:
- User mentions: "programmatic SEO", "template-based pages", "scale content", "generate pages", "[category] in [location]", "directory", "comparison pages at scale"
- Context: Planning to create 50+ pages from templates and data
- Routes to: **programmatic-seo** subsection

**Paid Media Planning**:
- User mentions: "Google Ads", "Meta ads", "LinkedIn ads", "paid acquisition", "ad campaign", "creative testing", "CAC", "ROAS", "retargeting"
- Context: Planning or optimizing paid advertising
- Routes to: **paid-ads** subsection

**Tools-as-Marketing**:
- User mentions: "free tool", "calculator", "generator", "engineering as marketing", "lead magnet tool", "interactive tool"
- Context: Evaluating or building a free tool for lead generation
- Routes to: **free-tool-strategy** subsection

**Copywriting**:
- User mentions: "copywriting", "write landing page", "homepage copy", "headline help", "CTA copy", "write copy for", "marketing copy", "rewrite this page"
- Context: Writing new marketing copy from scratch (not editing existing)
- Routes to: **copywriting** subsection

**Experiment Design**:
- User mentions: "design A/B test", "plan experiment", "test this hypothesis", "experiment design", "should we test", "how do we measure", "set up test", "testing plan"
- Context: Designing experiments to validate hypotheses (complements statistical-analysis which analyzes results)
- Routes to: **experiment-design** subsection

---

## Routing Logic

When activated, follow this decision tree:

```
1. Identify work type from user's request
2. Route to appropriate subsection below
3. Apply that subsection's full methodology
4. Cross-reference with the project's strategic frameworks
5. Deliver using the project's output formats (one-pager, strategic brief, etc.)
```

If multiple signals match (e.g., "paid ads for our free tool"), route to the primary work type and reference the secondary skill in recommendations.

---

## SUBSECTION 1: Signup Flow Optimization

**From**: coreyhaines31/marketingskills/signup-flow-cro (5/5 depth)

### Core Methodology

**Progressive Commitment Pattern**: Ask for less upfront, build commitment over time
- Minimal initial ask → Early value delivery → Progressive information gathering → Full commitment

**Field-Level Cost-Benefit Analysis**: Every field costs 10-25% conversion
- Measure: Conversion rate with N fields vs. N+1 fields
- Justify: Each field must provide value worth the conversion cost
- Optimize: Remove fields, delay non-essential fields, explain why you're asking

### The 7-Layer Signup Optimization Framework

1. **Pre-Signup (Landing → Form)**: Value prop clarity, trust signals, friction reduction
2. **Form Design**: Field count, order, labels, inline validation, social proof near submit
3. **Information Architecture**: One-step vs. multi-step, what to ask when
4. **Psychological Friction**: Anxiety reducers (privacy, security, no CC required)
5. **Technical Friction**: Page load, mobile UX, autofill compatibility, error handling
6. **Post-Submit (Activation)**: Email verification, onboarding sequence, empty state design
7. **Recovery Flows**: Abandoned signup, incomplete profile, stalled activation

### Field Prioritization Framework

**Essential Fields** (required for account creation):
- Email + Password (standard)
- Validate: Can we get this after signup? If yes, move it.

**Value-Add Fields** (improve experience but not required):
- Name (for personalization)
- Company (for segmentation)
- Use case (for onboarding customization)
- Validate: Progressive disclosure — ask after they see value

**Sales Qualification Fields** (for lead scoring):
- Company size, role, budget, timeline
- Validate: Never ask before signup. Gather in-product or via enrichment.

### Skill Integration

- Cross-reference: `elena-verna-plg` for PLG activation patterns and time-to-value metrics
- Output format: Use one-pager format from the strategic documents rules for signup optimization briefs
- Analysis depth: If proposing changes to product signup, use `finance-ready` to quantify conversion impact in Finance-reviewable format

---

## SUBSECTION 2: Programmatic SEO

**From**: coreyhaines31/marketingskills/programmatic-seo (5/5 depth)

### Core Methodology

Build SEO-optimized pages at scale using templates and data. Goal: pages that rank, provide value, and avoid thin content penalties.

**Core Principles**:
1. **Unique Value Per Page** — Every page must provide value specific to that page, not just swapped variables
2. **Proprietary Data Wins** — The more unique your data source, the stronger your moat
3. **Clean URL Structure** — Always subfolders, not subdomains (authority consolidation)
4. **Genuine Search Intent Match** — Pages must actually answer what people are searching for
5. **Quality Over Quantity** — Better to have 100 great pages than 10,000 thin ones
6. **Avoid Google Penalties** — No doorway pages, keyword stuffing, duplicate content

### The 12 Playbooks

Modular patterns for scaling content:

| Playbook | Pattern | Example | Best When |
|----------|---------|---------|-----------|
| **Templates** | "How to [action] with [tool]" | "How to manage sprints with Asana" | You have process expertise |
| **Curation** | "Best [tools] for [use case]" | "Best video editors for podcasters" | You evaluate alternatives |
| **Conversions** | "[input] to [output] converter" | "MP4 to WAV converter" | Technical utility product |
| **Comparisons** | "[Tool A] vs [Tool B]" | "Webflow vs WordPress" | Competitive landscape |
| **Examples** | "[Category] examples" | "Landing page examples" | Design/creative product |
| **Locations** | "Best [service] in [city]" | "Dentists in Austin" | Local business presence |
| **Personas** | "[Tool] for [persona]" | "CRM for real estate" | Multi-segment audience |
| **Integrations** | "[Tool A] + [Tool B] integration" | "Slack Asana integration" | Product has integrations |
| **Glossary** | "What is [term]" | "What is pSEO" | Content/expertise domain |
| **Translations** | Same content, different languages | Localized content | International expansion |
| **Directory** | "[category] directory" | "AI copywriting tools" | Proprietary data available |
| **Profiles** | Individual entity pages | "Stripe CEO" | Entity database |

You can layer multiple playbooks (e.g., "Best coworking spaces in San Diego" = Curation + Locations).

### Data Defensibility Hierarchy

Quality determines moat strength. Prioritize:

1. **Proprietary** (strongest) — Data only you have (customer results, product analytics)
2. **Product-Derived** — Generated from your product (user-generated templates, workflow examples)
3. **User-Generated** — Community contributions (reviews, testimonials, shared content)
4. **Licensed** — Purchased data sets (industry reports, commercial APIs)
5. **Public** (weakest) — Scraped or freely available data (commodity, easy to copy)

### The Differentiation Test

Every programmatic page must pass: **"Does this page provide unique value beyond variable-swapped templates?"**

If the only difference between "[Product] for podcasters" and "[Product] for educators" is swapping the word "podcaster" → "educator", that's thin content and will get penalized. Each page needs unique insights, examples, or data specific to that segment.

### Implementation Framework

**Step 1: Keyword Pattern Research**
- Identify the repeating structure (what are the variables?)
- How many unique combinations exist?
- Validate demand: aggregate search volume, volume distribution (head vs. long tail), trend direction

**Step 2: Data Requirements**
- What data populates each page?
- Is it first-party, scraped, licensed, public?
- How is it updated?

**Step 3: Template Design**

Page structure:
- Header with target keyword
- Unique intro (not just variables swapped)
- Data-driven sections
- Related pages / internal links
- CTAs appropriate to intent

Ensuring uniqueness:
- Each page needs unique value
- Conditional content based on data
- Original insights/analysis per page

**Step 4: Internal Linking Architecture**

Hub and spoke model:
- Hub: Main category page
- Spokes: Individual programmatic pages
- Cross-links between related spokes

Avoid orphan pages:
- Every page reachable from main site
- XML sitemap for all pages
- Breadcrumbs with structured data

**Step 5: Indexation Strategy**
- Prioritize high-volume patterns
- Noindex very thin variations
- Manage crawl budget thoughtfully
- Separate sitemaps by page type

### Technical Architecture

**URL Structure**: Always `yoursite.com/category/page`, never subdomains
- Good: `yourproduct.com/use-cases/podcasting`
- Bad: `podcasting.yourproduct.com`
- Why: Authority consolidates in the main domain

**Internal Linking**: Hub-and-spoke model prevents orphan pages
- Category hub → individual pages
- Individual pages → related pages (cross-link by similarity)
- Breadcrumbs enforce hierarchy

**Indexation**:
- Sitemap all pages (even if 10,000+)
- Robots.txt allows all (unless spam/duplicate concerns)
- Monitor Google Search Console for crawl issues

### Quality Checks

**Pre-Launch Checklist**:

Content quality:
- [ ] Each page provides unique value
- [ ] Answers search intent
- [ ] Readable and useful

Technical SEO:
- [ ] Unique titles and meta descriptions
- [ ] Proper heading structure
- [ ] Schema markup implemented
- [ ] Page speed acceptable

Internal linking:
- [ ] Connected to site architecture
- [ ] Related pages linked
- [ ] No orphan pages

Indexation:
- [ ] In XML sitemap
- [ ] Crawlable
- [ ] No conflicting noindex

**Post-Launch Monitoring**:

Track: Indexation rate, Rankings, Traffic, Engagement, Conversion

Watch for: Thin content warnings, Ranking drops, Manual actions, Crawl errors

### Common Mistakes

- **Thin content**: Just swapping city names in identical content
- **Keyword cannibalization**: Multiple pages targeting same keyword
- **Over-generation**: Creating pages with no search demand
- **Poor data quality**: Outdated or incorrect information
- **Ignoring UX**: Pages exist for Google, not users

### Skill Integration

- Cross-reference: `competitor-alternatives` for competitive comparison pages (Playbook 4)
- Cross-reference: `content-strategy` for topic cluster planning before scaling
- Analysis: Use `market-health-check` to validate search demand before building 1,000 pages
- Output: If proposing programmatic SEO strategy, deliver as one-pager with playbook selection, data source assessment, differentiation strategy, and resource requirements

---

## SUBSECTION 3: Paid Ads Strategy

**From**: coreyhaines31/marketingskills/paid-ads (5/5 depth)

### Core Methodology

Expert performance marketing for efficient customer acquisition through paid channels.

**Before Starting**: Gather this context:

1. **Campaign Goals** — Primary objective (awareness, traffic, leads, sales, app installs), target CPA or ROAS, monthly/weekly budget, constraints (brand guidelines, compliance, geographic)

2. **Product & Offer** — What you're promoting (product, free trial, lead magnet, demo), landing page URL, compelling offer element

3. **Audience** — Ideal customer profile, problem your product solves, what they search for or are interested in, existing customer data for lookalikes

4. **Current State** — Previous ad experience (what worked/didn't), existing pixel/conversion data, current funnel conversion rate

### Platform Selection Matrix

Match platform strengths to targeting needs:

| Platform | Best For | Targeting Signal | Min Budget | Avg CPA Range |
|----------|----------|------------------|------------|---------------|
| **Google Ads** | High-intent search traffic | Search keywords, buyer intent | $3K-5K/mo | $50-200 |
| **Meta** (FB/IG) | Demand generation, visual products, awareness | Engagement patterns, interests, behaviors | $2K-3K/mo | $30-100 |
| **LinkedIn** | B2B, job title/company targeting, high ACV | Professional identity, company data | $5K-10K/mo | $100-300 |
| **Twitter/X** | Tech audiences, thought leadership | Interest targeting, conversation topics | $2K-5K/mo | $50-150 |
| **TikTok** | 18-34 demo, video-first products | Demographics, video engagement | $2K-5K/mo | $20-80 |

**Platform-Signal Alignment Principle**: Choose platform based on what targeting signal matters most, not where you personally spend time.

### Campaign Structure Best Practices

**Account Organization**:
```
Account
├── Campaign 1: [Objective] - [Audience/Product]
│   ├── Ad Set 1: [Targeting variation]
│   │   ├── Ad 1: [Creative variation A]
│   │   ├── Ad 2: [Creative variation B]
│   │   └── Ad 3: [Creative variation C]
│   └── Ad Set 2: [Targeting variation]
└── Campaign 2...
```

**Naming Conventions**:
```
[Platform]_[Objective]_[Audience]_[Offer]_[Date]

Examples:
META_Conv_Lookalike-Customers_FreeTrial_2024Q1
GOOG_Search_Brand_Demo_Ongoing
LI_LeadGen_CMOs-SaaS_Whitepaper_Mar24
```

### Budget Allocation Discipline

**Testing Phase** (first 2-4 weeks):
- 70% proven winners
- 30% testing new concepts
- Don't kill tests before 50+ conversions or statistical significance

**Scaling Phase**:
- Consolidate budget into winning combinations
- Increase budget 20-30% at a time
- Wait 3-5 days between increases (respect learning phases)

### Ad Copy Frameworks

**Problem-Agitate-Solve (PAS)**:
> [Problem] → [Agitate the pain] → [Introduce solution] → [CTA]

**Before-After-Bridge (BAB)**:
> [Current painful state] → [Desired future state] → [Your product as bridge]

**Social Proof Lead**:
> [Impressive stat or testimonial] → [What you do] → [CTA]

### Audience Targeting Strategy

**Platform Strengths**:

| Platform | Key Targeting | Best Signals |
|----------|---------------|--------------|
| Google | Keywords, search intent | What they're searching |
| Meta | Interests, behaviors, lookalikes | Engagement patterns |
| LinkedIn | Job titles, companies, industries | Professional identity |

**Key Concepts**:
- **Lookalikes**: Base on best customers (by LTV), not all customers
- **Retargeting**: Segment by funnel stage (visitors vs. cart abandoners)
- **Exclusions**: Always exclude existing customers and recent converters

### Creative Testing Hierarchy

Test in this order (biggest impact first):

1. **Concept/Angle** (50-70% of performance variance) — Problem focus vs. solution focus, outcome vs. process, fear vs. aspiration
2. **Hook/Headline** (20-30%) — First 3 seconds, scroll-stopper, pattern interrupt
3. **Visual Style** (10-20%) — Screenshot vs. illustration, product vs. lifestyle, static vs. video
4. **Body Copy** (5-10%) — Benefit order, proof points, CTA framing
5. **CTA Copy** (2-5%) — Button text variations

Don't test button color until you've validated concept and hook.

### Creative Best Practices

**Image Ads**:
- Clear product screenshots showing UI
- Before/after comparisons
- Stats and numbers as focal point
- Human faces (real, not stock)
- Bold, readable text overlay (keep under 20%)

**Video Ads Structure** (15-30 sec):
1. Hook (0-3 sec): Pattern interrupt, question, or bold statement
2. Problem (3-8 sec): Relatable pain point
3. Solution (8-20 sec): Show product/benefit
4. CTA (20-30 sec): Clear next step

**Production tips**:
- Captions always (85% watch without sound)
- Vertical for Stories/Reels, square for feed
- Native feel outperforms polished
- First 3 seconds determine if they watch

### Campaign Optimization

**Key Metrics by Objective**:

| Objective | Primary Metrics |
|-----------|-----------------|
| Awareness | CPM, Reach, Video view rate |
| Consideration | CTR, CPC, Time on site |
| Conversion | CPA, ROAS, Conversion rate |

**Optimization Levers**:

If CPA is too high:
1. Check landing page (is the problem post-click?)
2. Tighten audience targeting
3. Test new creative angles
4. Improve ad relevance/quality score
5. Adjust bid strategy

If CTR is low:
- Creative isn't resonating → test new hooks/angles
- Audience mismatch → refine targeting
- Ad fatigue → refresh creative

If CPM is high:
- Audience too narrow → expand targeting
- High competition → try different placements
- Low relevance score → improve creative fit

**Bid Strategy Progression**:
1. Start with manual or cost caps
2. Gather conversion data (50+ conversions)
3. Switch to automated with targets based on historical data
4. Monitor and adjust targets based on results

### Retargeting Segmentation

Segment by funnel stage with different messaging and windows:

| Segment | Message Type | Window | Frequency Cap |
|---------|--------------|--------|---------------|
| **Top of Funnel** | Educational content, problem awareness | 30-60 days | 2-3x/week |
| **Middle** | Case studies, feature demos, comparison | 14-30 days | 3-5x/week |
| **Bottom** | Urgency, objection handling, trial offers | 7-14 days | 5-7x/week |

**Exclusion Rules**: Customers, recent trial signups, converted users (prevent waste)

### Attribution Reality Check

Platform-reported attribution is inflated. Use blended metrics:

- **Blended CAC**: Total marketing spend ÷ total new customers
- **Platform CPA**: What platform reports (useful for relative performance, not absolute)
- **Incrementality Testing**: Turn channel off, measure total signup drop (reveals true contribution)

Truth: If your Google Ads CPA is $100 and Meta CPA is $80, but turning off Meta only drops signups 15%, Meta's real CPA is much higher than reported. Platforms take credit for customers who would have converted anyway.

### Reporting & Analysis

**Weekly Review**:
- Spend vs. budget pacing
- CPA/ROAS vs. targets
- Top and bottom performing ads
- Audience performance breakdown
- Frequency check (fatigue risk)
- Landing page conversion rate

**Attribution Considerations**:
- Platform attribution is inflated
- Use UTM parameters consistently
- Compare platform data to GA4
- Look at blended CAC, not just platform CPA

### Universal Pre-Launch Checklist

- [ ] Conversion tracking tested with real conversion
- [ ] Landing page loads fast (<3 sec)
- [ ] Landing page mobile-friendly
- [ ] UTM parameters working
- [ ] Budget set correctly
- [ ] Targeting matches intended audience

### Common Mistakes to Avoid

**Strategy**:
- Launching without conversion tracking
- Too many campaigns (fragmenting budget)
- Not giving algorithms enough learning time
- Optimizing for wrong metric

**Targeting**:
- Audiences too narrow or too broad
- Not excluding existing customers
- Overlapping audiences competing

**Creative**:
- Only one ad per ad set
- Not refreshing creative (fatigue)
- Mismatch between ad and landing page

**Budget**:
- Spreading too thin across campaigns
- Making big budget changes (disrupts learning)
- Stopping campaigns during learning phase

### Skill Integration

- Cross-reference: `marketing-psychology` for ad psychology principles underlying persuasion
- Cross-reference: `elena-verna-plg` for PLG growth model context and activation optimization
- Cross-reference: `content-strategy` for aligning ad messaging to content pillars
- Cross-reference: `competitor-alternatives` for retargeting competitive researchers
- Output: If proposing paid strategy, use one-pager format with platform rationale, budget allocation, creative testing plan, measurement framework

---

## SUBSECTION 4: Free Tool Strategy

**From**: coreyhaines31/marketingskills/free-tool-strategy (4/5 depth)

### Core Methodology

Engineering-as-marketing strategy: free tools that generate leads, attract organic traffic, and build brand awareness.

**Before Starting**: Understand:

1. **Business Context** — What's the core product? Who is the target audience? What problems do they have?

2. **Goals** — Lead generation? SEO/traffic? Brand awareness? Product education?

3. **Resources** — Technical capacity to build? Ongoing maintenance bandwidth? Budget for promotion?

### Core Principles

**1. Solve a Real Problem**
- Tool must provide genuine value
- Solves a problem your audience actually has
- Useful even without your main product

**2. Adjacent to Core Product**
- Related to what you sell
- Natural path from tool to product
- Educates on problem you solve

**3. Simple and Focused**
- Does one thing well
- Low friction to use
- Immediate value

**4. Worth the Investment**
- Lead value × expected leads > build cost + maintenance

### Engineering-as-Marketing ROI Equation

**(Lead Value × Expected Leads) > (Build Cost + Annual Maintenance)**

If this doesn't hold, don't build the tool.

### Tool Types Overview

| Type | Examples | Best For |
|------|----------|----------|
| **Calculators** | ROI, savings, pricing estimators | Decisions involving numbers |
| **Generators** | Templates, policies, names | Creating something quickly |
| **Analyzers** | Website graders, SEO auditors | Evaluating existing work |
| **Testers** | Meta tag preview, speed tests | Checking if something works |
| **Libraries** | Icon sets, templates, snippets | Reference material |
| **Interactive** | Tutorials, playgrounds, quizzes | Learning/understanding |

### Ideation Framework

**Start with Pain Points**:

1. **What problems does your audience Google?** — Search query research, common questions

2. **What manual processes are tedious?** — Spreadsheet tasks, repetitive calculations

3. **What do they need before buying your product?** — Assessments, planning, comparisons

4. **What information do they wish they had?** — Data they can't easily access, benchmarks

**Validate the Idea**:
- **Search demand**: Is there search volume? How competitive?
- **Uniqueness**: What exists? How can you be 10x better?
- **Lead quality**: Does this audience match buyers?
- **Build feasibility**: How complex? Can you scope an MVP?

### 8-Factor Evaluation Scorecard

Rate each potential tool idea 1-5 on these dimensions:

1. **Search Demand** — Volume for "[outcome] calculator" or "[process] generator"
2. **Audience Match** — Do your ideal customers need this tool?
3. **Uniqueness** — Are existing tools weak/incomplete/expensive?
4. **Product Path** — Clear connection from tool → your core product?
5. **Build Feasibility** — Can you ship MVP in 2-4 weeks?
6. **Maintenance Burden** — Low ongoing effort to keep functional?
7. **Link-Building Potential** — Will people naturally link to this?
8. **Shareability** — Will users share it without prompting?

**Total Score Interpretation**:
- 32-40: Strong candidate, prioritize
- 24-31: Solid idea, evaluate against alternatives
- 16-23: Marginal, probably skip
- <16: Don't build

### Lead Capture Spectrum

| Approach | Conversion Rate | Lead Quality | Best For |
|----------|----------------|--------------|----------|
| **Fully Gated** | 5-15% | High | High-value tools, enterprise audience |
| **Partially Gated** | 15-30% | Medium-High | Results require email, preview is free |
| **Ungated + Optional** | 30-50% | Medium | Encourage signup for save/share features |
| **Ungated Entirely** | N/A | Low | Pure SEO/brand play, link building |

**The Strategy**: Start ungated to build traffic and links, add gating once the tool proves valuable. Easier to add friction later than remove it.

### Lead Capture Best Practices

- Value exchange clear: "Get your full report"
- Minimal friction: Email only
- Show preview of what they'll get
- Optional: Segment by asking one qualifying question

### SEO Considerations

**Keyword Strategy**:
- Tool landing page: "[thing] calculator", "[thing] generator", "free [tool type]"
- Supporting content: "How to [use case]", "What is [concept]"

**Link Building**:
Free tools attract links because:
- Genuinely useful (people reference them)
- Unique (can't link to just any page)
- Shareable (social amplification)

### Build vs. Buy Decision Tree

1. **Custom Build**: Unique functionality, core to brand, ongoing iteration
   - When: Unique concept, core to brand, high strategic value, have dev capacity

2. **No-Code Tools**: Standard calculators, converters (Typeform, Tally, Airtable, Outgrow, Involve.me, Bubble, Webflow)
   - When: Speed to market, limited dev resources, testing concept

3. **Embed Existing**: Open-source tools you can white-label and host
   - When: Something good exists, white-label available, not core differentiator

### MVP Scope

**Minimum Viable Tool**:
1. Core functionality only — does the one thing, works reliably
2. Essential UX — clear input, obvious output, mobile works
3. Basic lead capture — email collection, leads go somewhere useful

**What to Skip Initially**:
Account creation, saving results, advanced features, perfect design, every edge case

### Tool Examples by Type

**Calculators**:
- HubSpot Website Grader (SEO analysis)
- Stripe's Fee Calculator (pricing transparency)
- Salary calculator (HR/recruiting)

**Generators**:
- Remove.bg (background removal)
- Canva template generator
- Policy generator tools

**Analyzers**:
- Moz Domain Authority checker
- GTmetrix page speed
- Email subject line tester

**Libraries**:
- Unsplash (photos)
- Font Awesome (icons)
- Code snippet collections

### Skill Integration

- Cross-reference: `elena-verna-plg` for understanding when tools fit PLG growth engines (UGC, virality, natural loops)
- Cross-reference: `content-strategy` for SEO keyword strategy around the tool landing page and supporting content
- Cross-reference: `pricing-strategy` for tool → product conversion pathways and value metric thinking
- Analysis: Use `market-health-check` to size the tool's potential reach and validate search demand
- Output: Use one-pager format for tool proposals with scorecard, ROI model, MVP scope, lead capture strategy

---

## SUBSECTION 5: Copywriting

**From**: coreyhaines31/marketingskills/copywriting (1.0.0)

### Core Methodology

Expert conversion copywriting for marketing pages. Goal: write copy that is clear, compelling, and drives action.

**Core Principles**:
1. **Clarity Over Cleverness** — If you have to choose between clear and creative, choose clear
2. **Benefits Over Features** — Features = what it does. Benefits = what that means for the customer
3. **Specificity Over Vagueness** — "Cut weekly reporting from 4 hours to 15 minutes" not "Save time"
4. **Customer Language Over Company Language** — Use words your customers use
5. **One Idea Per Section** — Each section should advance one argument

### Writing Style Rules

1. **Simple over complex** — "Use" not "utilize," "help" not "facilitate"
2. **Specific over vague** — Avoid "streamline," "optimize," "innovative"
3. **Active over passive** — "We generate reports" not "Reports are generated"
4. **Confident over qualified** — Remove "almost," "very," "really"
5. **Show over tell** — Describe the outcome instead of using adverbs
6. **Honest over sensational** — Never fabricate statistics or testimonials

**Quick Quality Check**:
- Jargon that could confuse outsiders?
- Sentences trying to do too much?
- Passive voice constructions?
- Exclamation points? (remove them)
- Marketing buzzwords without substance?

### Page Structure Framework

**Above the Fold**:

**Headline** — Your single most important message
- Communicate core value proposition
- Specific over generic

Example formulas:
- "{Achieve outcome} without {pain point}"
- "The {category} for {audience}"
- "Never {unpleasant event} again"
- "{Question highlighting main pain point}"

**Subheadline** — Expands on headline
- Adds specificity
- 1-2 sentences max

**Primary CTA** — Action-oriented button text
- Communicate what they get: "Start Free Trial" over "Sign Up"

**Core Sections**:

| Section | Purpose |
|---------|---------|
| Social Proof | Build credibility (logos, stats, testimonials) |
| Problem/Pain | Show you understand their situation |
| Solution/Benefits | Connect to outcomes (3-5 key benefits) |
| How It Works | Reduce perceived complexity (3-4 steps) |
| Objection Handling | FAQ, comparisons, guarantees |
| Final CTA | Recap value, repeat CTA, risk reversal |

### Headline Formulas

**Outcome-Focused**:
- "{Achieve outcome} without {pain point}"
- "The {category} for {audience}"
- "Never {unpleasant event} again"

**Question-Based**:
- "{Question highlighting main pain point}"
- "What if you could {desired outcome}?"

**Specificity-Driven**:
- "Cut {metric} from {before} to {after}"
- "{Number} ways to {outcome}"

### CTA Copy Guidelines

**Weak CTAs** (avoid):
- Submit, Sign Up, Learn More, Click Here, Get Started

**Strong CTAs** (use):
- Start Free Trial
- Get [Specific Thing]
- See [Product] in Action
- Create Your First [Thing]
- Download the Guide

**Formula**: [Action Verb] + [What They Get] + [Qualifier if needed]

Examples:
- "Start My Free Trial"
- "Get the Complete Checklist"
- "See Pricing for My Team"

### Page-Specific Guidance

**Homepage**:
- Serve multiple audiences without being generic
- Lead with broadest value proposition
- Provide clear paths for different visitor intents

**Landing Page**:
- Single message, single CTA
- Match headline to ad/traffic source
- Complete argument on one page

**Pricing Page**:
- Help visitors choose the right plan
- Address "which is right for me?" anxiety
- Make recommended plan obvious

**Feature Page**:
- Connect feature → benefit → outcome
- Show use cases and examples
- Clear path to try or buy

**About Page**:
- Tell the story of why you exist
- Connect mission to customer benefit
- Still include a CTA

### Best Practices

**Be Direct** — Get to the point. Don't bury the value in qualifications.

Bad: "Slack lets you share files instantly, from documents to images, directly in your conversations"

Good: "Need to share a screenshot? Send as many documents, images, and audio files as your heart desires."

**Use Rhetorical Questions** — Questions engage readers and make them think about their own situation.
- "Hate returning stuff to Amazon?"
- "Tired of chasing approvals?"

**Use Analogies When Helpful** — Analogies make abstract concepts concrete and memorable.

**Pepper in Humor (When Appropriate)** — Puns and wit make copy memorable—but only if it fits the brand and doesn't undermine clarity.

### Voice and Tone

Before writing, establish:

**Formality level**:
- Casual/conversational
- Professional but friendly
- Formal/enterprise

**Brand personality**:
- Playful or serious?
- Bold or understated?
- Technical or accessible?

Maintain consistency, but adjust intensity:
- Headlines can be bolder
- Body copy should be clearer
- CTAs should be action-oriented

### Output Format

When writing copy, provide:

**Page Copy** — Organized by section:
- Headline, Subheadline, CTA
- Section headers and body copy
- Secondary CTAs

**Annotations** — For key elements, explain:
- Why you made this choice
- What principle it applies

**Alternatives** — For headlines and CTAs, provide 2-3 options:
- Option A: [copy] — [rationale]
- Option B: [copy] — [rationale]

**Meta Content** (if relevant):
- Page title (for SEO)
- Meta description

### Skill Integration

- Cross-reference: `clarity-editing` for editing after draft (use Marketing Sweeps mode)
- Cross-reference: `creative-ideation` for headline variations and concept exploration
- Cross-reference: `marketing-psychology` for persuasion principles underlying copy choices
- Output: Deliver copy in structured format with alternatives and annotations

---

## SUBSECTION 6: Experiment Design

**From**: coreyhaines31/marketingskills/ab-test-setup (1.0.0)

### Core Methodology

Expert experimentation and A/B testing. Goal: design tests that produce statistically valid, actionable results.

**Note**: Complements `statistical-analysis` skill — use this to design experiments, use statistical-analysis to interpret results.

**Core Principles**:
1. **Start with a Hypothesis** — Not just "let's see what happens." Specific prediction based on reasoning or data
2. **Test One Thing** — Single variable per test. Otherwise you don't know what worked
3. **Statistical Rigor** — Pre-determine sample size. Don't peek and stop early. Commit to methodology
4. **Measure What Matters** — Primary metric tied to business value. Secondary metrics for context. Guardrail metrics to prevent harm

### Hypothesis Framework

**Structure**:
```
Because [observation/data],
we believe [change]
will cause [expected outcome]
for [audience].
We'll know this is true when [metrics].
```

**Example**:

Weak: "Changing the button color might increase clicks."

Strong: "Because users report difficulty finding the CTA (per heatmaps and feedback), we believe making the button larger and using contrasting color will increase CTA clicks by 15%+ for new visitors. We'll measure click-through rate from page view to signup start."

### Test Types

| Type | Description | Traffic Needed |
|------|-------------|----------------|
| A/B | Two versions, single change | Moderate |
| A/B/n | Multiple variants | Higher |
| MVT | Multiple changes in combinations | Very high |
| Split URL | Different URLs for variants | Moderate |

### Sample Size Quick Reference

| Baseline | 10% Lift | 20% Lift | 50% Lift |
|----------|----------|----------|----------|
| 1% | 150k/variant | 39k/variant | 6k/variant |
| 3% | 47k/variant | 12k/variant | 2k/variant |
| 5% | 27k/variant | 7k/variant | 1.2k/variant |
| 10% | 12k/variant | 3k/variant | 550/variant |

Use online calculators:
- Evan Miller's: https://www.evanmiller.org/ab-testing/sample-size.html
- Optimizely's: https://www.optimizely.com/sample-size-calculator/

### Metrics Hierarchy

**Primary Metric**:
- Single metric that matters most
- Directly tied to hypothesis
- What you'll use to call the test

**Secondary Metrics**:
- Support primary metric interpretation
- Explain why/how the change worked

**Guardrail Metrics**:
- Things that shouldn't get worse
- Stop test if significantly negative

**Example: Pricing Page Test**:
- Primary: Plan selection rate
- Secondary: Time on page, plan distribution
- Guardrail: Support tickets, refund rate

### Designing Variants

**What to Vary**:

| Category | Examples |
|----------|----------|
| Headlines/Copy | Message angle, value prop, specificity, tone |
| Visual Design | Layout, color, images, hierarchy |
| CTA | Button copy, size, placement, number |
| Content | Information included, order, amount, social proof |

**Best Practices**:
- Single, meaningful change
- Bold enough to make a difference
- True to the hypothesis

### Traffic Allocation

| Approach | Split | When to Use |
|----------|-------|-------------|
| Standard | 50/50 | Default for A/B |
| Conservative | 90/10, 80/20 | Limit risk of bad variant |
| Ramping | Start small, increase | Technical risk mitigation |

**Considerations**:
- Consistency: Users see same variant on return
- Balanced exposure across time of day/week

### Implementation

**Client-Side**:
- JavaScript modifies page after load
- Quick to implement, can cause flicker
- Tools: PostHog, Optimizely, VWO

**Server-Side**:
- Variant determined before render
- No flicker, requires dev work
- Tools: PostHog, LaunchDarkly, Split

### Running the Test

**Pre-Launch Checklist**:
- [ ] Hypothesis documented
- [ ] Primary metric defined
- [ ] Sample size calculated
- [ ] Variants implemented correctly
- [ ] Tracking verified
- [ ] QA completed on all variants

**During the Test**:

DO:
- Monitor for technical issues
- Check segment quality
- Document external factors

DON'T:
- Peek at results and stop early
- Make changes to variants
- Add traffic from new sources

**The Peeking Problem**: Looking at results before reaching sample size and stopping early leads to false positives and wrong decisions. Pre-commit to sample size and trust the process.

### Analyzing Results

**Statistical Significance**:
- 95% confidence = p-value < 0.05
- Means <5% chance result is random
- Not a guarantee—just a threshold

**Analysis Checklist**:

1. **Reach sample size?** If not, result is preliminary
2. **Statistically significant?** Check confidence intervals
3. **Effect size meaningful?** Compare to MDE, project impact
4. **Secondary metrics consistent?** Support the primary?
5. **Guardrail concerns?** Anything get worse?
6. **Segment differences?** Mobile vs. desktop? New vs. returning?

**Interpreting Results**:

| Result | Conclusion |
|--------|------------|
| Significant winner | Implement variant |
| Significant loser | Keep control, learn why |
| No significant difference | Need more traffic or bolder test |
| Mixed signals | Dig deeper, maybe segment |

### Documentation

Document every test with:
- Hypothesis
- Variants (with screenshots)
- Results (sample, metrics, significance)
- Decision and learnings

### Common Mistakes

**Test Design**:
- Testing too small a change (undetectable)
- Testing too many things (can't isolate)
- No clear hypothesis

**Execution**:
- Stopping early
- Changing things mid-test
- Not checking implementation

**Analysis**:
- Ignoring confidence intervals
- Cherry-picking segments
- Over-interpreting inconclusive results

### Skill Integration

- Cross-reference: `statistical-analysis` for interpreting results (this skill designs experiments, statistical-analysis analyzes results — use both together)
- Cross-reference: `marketing-psychology` for test psychology principles underlying variant design
- Output: Use structured hypothesis format with metrics hierarchy, sample size calculation, and pre-launch checklist

---


## How to Use This Skill

### Step 1: Detect Work Type

When you see activation signals in the user's request, identify which subsection applies:
- Signup/activation work → signup-flow-cro
- Scaled content planning → programmatic-seo
- Paid media strategy → paid-ads
- Tool exploration → free-tool-strategy
- Copywriting work → copywriting
- Experiment/test design → experiment-design

### Step 2: Route to Subsection

Load the appropriate methodology and apply it fully. Don't just summarize — use the complete framework from that subsection.

### Step 3: Integrate with Vault

Every subsection includes Skill Integration guidance. Always:
- Cross-reference the listed related skills
- Use vault output formats (one-pager, strategic brief)
- Apply strategic frameworks (April Dunford, Elena Verna, etc.) to inform tactical execution

### Step 4: Document Conditionally Used Skills

If you route to a subsection, note it in your response:
"Routing to **programmatic-seo** methodology for this scaled content strategy..."

This makes it clear which framework you're applying.

---

## When NOT to Use This Skill

**Skip if**:
- Strategic work already covered by core related skills (positioning, pricing research, launch planning, content strategy, competitive analysis, psychology) — use those directly
- Simple questions or quick tasks — don't over-engineer
- Work type doesn't match any of the 6 subsections

**This skill is a safety net** — it ensures tactical execution frameworks are available when you need them, without cluttering the everyday skill set.

---

## Cross-Skill Synthesis

These 6 skills share common patterns worth noting:

**Data Quality Determines Moat**:
- programmatic-seo: Proprietary > Product-derived > User-generated > Public
- free-tool-strategy: Unique data sources create defensibility
- paid-ads: Attribution quality determines optimization capability

**Progressive Value Delivery**:
- signup-flow-cro: Minimal ask → Early value → Progressive gathering
- free-tool-strategy: Ungated initially → Add gating once proven
- paid-ads: Awareness → Consideration → Decision retargeting progression

**Evidence-Based Optimization**:
- signup-flow-cro: A/B test field removals, measure conversion lift
- paid-ads: Creative testing hierarchy, statistical discipline
- free-tool-strategy: Scorecard evaluation before building

---

## Related Vault Skills

**Strategic Foundations** (use these first):
- `marketing-psychology` — Mental models underlying all tactical execution
- `pricing-strategy` — Value metrics inform both signup flows and tool monetization paths
- `content-strategy` — Topic planning before programmatic scaling
- `launch-strategy` — ORB framework for distributing free tools or paid campaigns
- `competitor-alternatives` — Competitive content often uses programmatic SEO

**Analysis & Measurement**:
- `statistical-analysis` — Experiment design, incrementality testing
- `elena-verna-plg` — Growth model context for activation and viral loops
- `market-health-check` — Size opportunities before building tools or scaling content
- `finance-ready` — Present ROI models to Finance stakeholders

**Execution Support**:
- `clarity-editing` — Edit landing pages, tool pages, ad copy (Marketing Sweeps mode)
- `website-positioning` — Ensure tactical pages align with overall positioning
