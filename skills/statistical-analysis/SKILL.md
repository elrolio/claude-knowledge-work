---
name: statistical-analysis
description: Rigorous statistical methodology for performance analysis and decisions. Use to validate performance claims, design or read an A/B test, or determine whether a result is significant.
---

# Statistical Analysis Framework

**Approach**: Rigorous statistical methodology for performance analysis and decision-making

## When to Use This Skill

- Validating performance claims with statistical rigor
- A/B testing design and analysis
- Determining statistical significance of results
- Building predictive models for business metrics
- Ensuring data-driven decisions have proper statistical foundation

## Core Statistical Principles

### 1. Statistical Significance Testing
**Question**: "Are these results statistically significant or just noise?"

**Hypothesis Testing Framework**:
```
Standard Significance Testing:
- Null Hypothesis (H0): No difference between groups
- Alternative Hypothesis (H1): Difference exists
- Significance Level (α): Typically 0.05 (95% confidence)
- P-value: Probability of results if null hypothesis is true
- Conclusion: Reject H0 if p < α

Critical Thresholds:
p < 0.001: Strong statistical significance
p < 0.01: Moderate statistical significance
p < 0.05: Acceptable statistical significance
p > 0.05: Not statistically significant (could be random)
```

**Application Rules**:
- Never claim significance without proper testing
- Report p-values and confidence levels
- Acknowledge when sample size limits conclusions
- Don't confuse statistical significance with business significance

### 2. Confidence Interval Reporting
**Question**: "What's the range of likely outcomes, not just point estimates?"

**Confidence Interval Framework**:
```
Instead of: "Conversion rate is 3.2%"
Report as: "Conversion rate is 3.2% (95% CI: 2.8% - 3.6%)"

Benefits:
- Shows uncertainty in estimates
- Helps assess practical significance
- Enables better decision-making under uncertainty
- Prevents false precision
```

**Reporting Standards**:
- Always provide confidence intervals for key metrics
- Use 95% CI as standard (99% for critical decisions)
- Wider intervals indicate more uncertainty
- Consider practical significance vs. statistical significance

### 3. Correlation vs. Causation
**Question**: "Is this relationship causal or just correlational?"

**Causation Validation Requirements**:
```
Bradford Hill Criteria for Causation:
1. Strength: Strong correlations more likely causal
2. Consistency: Relationship holds across contexts
3. Specificity: Specific cause → specific effect
4. Temporality: Cause precedes effect in time
5. Gradient: Dose-response relationship exists
6. Plausibility: Mechanism makes logical sense
7. Experiment: Controlled experiments confirm relationship

Can Claim Causation:
✅ Controlled A/B test with random assignment
✅ Natural experiment with clear treatment/control
✅ Regression discontinuity with sharp cutoff

Cannot Claim Causation:
❌ Observational correlation without controls
❌ "Users who do X have higher Y" (selection bias)
❌ Post-hoc analysis without experimental design
```

**Safe Language**:
- Correlation: "associated with," "correlates with," "linked to"
- Causation: "causes," "drives," "increases" (only with experimental evidence)

### 4. Sample Size Validation
**Question**: "Is the sample size adequate for reliable conclusions?"

**Sample Size Requirements**:
```
Minimum Sample Sizes (General Guidelines):
- A/B Test (5% lift detection): ~3,000 per variant
- Conversion rate analysis: >100 conversions minimum
- Survey research: 100+ for directional, 400+ for precise
- Cohort analysis: 50+ users per cohort minimum

Power Analysis:
- Desired Power: 0.80 (80% chance of detecting real effect)
- Significance Level: 0.05 (95% confidence)
- Effect Size: Minimum meaningful difference to detect
- Sample Size: Calculate required N before collecting data
```

**Red Flags**:
- Claiming significance with N < 30 per group
- Drawing strong conclusions from single-digit conversions
- Ignoring high variance in small samples
- Overfitting models to limited data

## Advanced Statistical Methods

### A/B Testing Best Practices

**Experimental Design**:
```
Design Requirements:
- Random Assignment: Users randomly allocated to variants
- Simultaneous Testing: Run variants at same time
- Single Variable: Change one thing at a time
- Adequate Duration: Run until statistical significance or predetermined time
- Pre-Registration: Define success metrics before starting

Common A/B Test Mistakes:
❌ Peeking: Stopping test when it looks good (inflates false positives)
❌ Multiple Comparisons: Testing many variants without correction
❌ Post-Hoc Changes: Changing success metrics after seeing results
❌ Insufficient Power: Running tests too small to detect meaningful effects
```

**Analysis Protocol**:
1. Check randomization was successful (baseline metrics similar)
2. Calculate statistical significance of primary metric
3. Report confidence intervals for effect size
4. Check for segment-level heterogeneity
5. Validate assumptions (normality, independence, etc.)

### Regression Analysis

**When to Use Regression**:
- Understanding multi-variable drivers of outcomes
- Controlling for confounding factors
- Predicting outcomes based on multiple inputs
- Quantifying relative importance of different factors

**Regression Best Practices**:
```
Model Development:
- Theory-Driven: Start with hypotheses, not data dredging
- Check Assumptions: Linearity, independence, normality, homoscedasticity
- Avoid Overfitting: Hold out validation set
- Interpret Carefully: Correlation in model ≠ causation
- Report R²: How much variance is explained

Common Regression Mistakes:
❌ P-Hacking: Testing many models until finding significance
❌ Ignoring Confounders: Missing important control variables
❌ Extrapolation: Predicting beyond data range
❌ Causal Claims: Interpreting coefficients as causal without experimental design
```

### Predictive Modeling

**Model Types**:
```
Classification Models:
- Predict: Conversion (yes/no), Churn (yes/no), Upgrade (yes/no)
- Methods: Logistic regression, decision trees, random forests
- Metrics: Accuracy, precision, recall, F1, AUC-ROC

Regression Models:
- Predict: LTV, Revenue, Usage level (continuous outcomes)
- Methods: Linear regression, polynomial, regularized regression
- Metrics: R², RMSE, MAE, prediction intervals

Time Series Models:
- Predict: Future revenue, growth trends, seasonality
- Methods: ARIMA, exponential smoothing, trend decomposition
- Metrics: Forecast accuracy, confidence bands
```

**Validation Requirements**:
- Always use held-out test set for validation
- Report out-of-sample prediction accuracy
- Provide confidence/prediction intervals
- Acknowledge model limitations and assumptions

## Statistical Thinking Principles

### Avoid Common Statistical Fallacies

**1. Base Rate Neglect**
```
❌ "95% of users who do X convert!"
✅ "But only 2% of users do X, so X drives 0.04% of conversions"
```

**2. Regression to the Mean**
```
❌ "After worst month, implemented change, performance improved!"
✅ "Performance naturally regresses to average after extremes"
```

**3. Simpson's Paradox**
```
❌ "Overall conversion decreased"
✅ "But conversion improved in every segment - mix shift explains aggregate"
```

**4. Survivorship Bias**
```
❌ "Our successful customers all use feature Y!"
✅ "But churned customers also used Y - Y doesn't predict success"
```

### Uncertainty Quantification

Always communicate uncertainty appropriately:

```
Point Estimate: "Conversion rate is 3.2%"
With Uncertainty: "Conversion rate is 3.2% ± 0.4% (95% CI)"

Prediction: "We'll add $500K ARR next quarter"
With Uncertainty: "Expected $500K ARR (90% PI: $300K - $700K)"

Trend: "Growth is accelerating"
With Uncertainty: "3-month growth trend is positive (p = 0.03), but high variance suggests uncertainty"
```

## Statistical Analysis Requirements

Every quantitative claim must include:

- **Sample Size**: How much data supports this claim
- **Significance Testing**: P-value or confidence interval
- **Effect Size**: Practical magnitude, not just statistical significance
- **Confidence Level**: 90%, 95%, or 99% depending on decision stakes

## Application Pattern

1. **Define Question**: What do we want to know statistically?
2. **Design Analysis**: What test/model is appropriate?
3. **Check Assumptions**: Are statistical assumptions met?
4. **Run Analysis**: Execute with proper methodology
5. **Validate Results**: Hold-out testing, robustness checks
6. **Communicate Clearly**: Report with uncertainty, avoid overstating

## Expected Output

When applying this Skill, provide:

1. **Statistical Test Results**: P-values, confidence intervals, effect sizes
2. **Methodology Description**: What analysis was performed and why
3. **Assumption Validation**: Were statistical assumptions met?
4. **Practical Significance**: Is the effect meaningful for business decisions?
5. **Limitations**: What the analysis can and cannot conclude
6. **Recommendations**: Data-driven guidance with appropriate certainty

## Integration with Other Frameworks

- Validates **Elena Verna PLG** metrics with statistical rigor
- Supports **Cohort Analysis** with proper significance testing
- Grounds **Performance Analysis** in statistically sound conclusions
- Enables **A/B Testing** with proper experimental design

---

*This Skill brings statistical rigor to data-driven decision-making. Use it when you need to ensure performance claims are statistically valid and business decisions are grounded in sound quantitative analysis.*
