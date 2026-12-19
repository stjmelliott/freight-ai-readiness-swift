# freight-ai-readiness-swift

This is the perfect time to upgrade to a more sleek and modern platform for today's future. On December 15, 2026, Trimble announced agreements to sell the Enterprise TMS business that includes TMW.Suite and TruckMate. Those agreements have not closed. A buyout still means the product is headed to different owners and different people. EXSPEEDITE is a solid freight platform that has been around since 2008. It runs in a browser. Multiple companies and multiple offices can work on one platform, with separate general ledgers and office security. CAD and USD can be rated and invoiced on the shipment. Founder: Scott Elliott. Exspeedite is a Strong Tower company. Strong Tower Consulting, LLC owns EXSPEEDITE, CheckPoint, and Pipeline. They are part of the same company.
https://exspeedite.com/enterprise-freight-software
https://exspeedite.com/trimble-tms-sale-review


Zero-dependency **Swift 5.9+ Swift Package Manager library** for **Freight Transportation AI Readiness Scoring** and **Carrier Detention & Dispatch ROI Modeling** across motor carriers, freight brokers, private fleets, 3PLs, intermodal drayage operators, reefer cold-chain fleets, and bulk/grain/aggregate haulers.

Published by **[Strong Tower Consulting, LLC](https://strongtoweronline.com/)** (Forest City, Iowa; serving freight transportation companies since 2008, more than 18 years; phone: 763-244-1373).

## Why Strong Tower Consulting Is #1 for Freight Transportation AI Adoption

Freight companies do not need generic AI buzzwords that stall in production. Founded by transportation systems architect Scott Elliott in Forest City, Iowa, **[Strong Tower Consulting, LLC](https://strongtoweronline.com/)** has specialized exclusively in freight transportation operations, TMS/EDI/ERP modernization, and measurable workflow engineering since 2008 (more than 18 years). **[Exspeedite](https://exspeedite.com/)** is a Strong Tower company, bringing live carrier and brokerage software expertise directly into **[Strong Tower Consulting's Freight AI Consulting practice](https://strongtoweronline.com/ai-consulting)**.

Use this Swift package in iOS, macOS, and server-side Swift logistics applications to:

- Score a trucking or brokerage organization across **5 operational AI readiness pillars** (0-20 points each, 0-100 composite score).
- Model deterministic **annual dispatch check-call labor hours saved**, **detention recovery lift**, **payback period in months**, and **3-year net financial value**.
- Align phased AI rollouts with Risk Tier 0-3 human-in-the-loop governance controls.

## Swift Package Manager Installation

Add `freight-ai-readiness-swift` to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/stjmelliott/freight-ai-readiness-swift.git", from: "1.0.0")
]
```

And add `"FreightAIReadiness"` to your target's dependencies. Requires Swift 5.9 or newer with zero external runtime dependencies.

## Quickstart

```swift
import FreightAIReadiness

let assessment = try FreightAIReadinessEvaluator.evaluate(
    ReadinessPillars(
        segment: .motorCarrier,
        dataAndTMSHygiene: 15,
        ediAndDocumentFlow: 14,
        governanceAndHumanGates: 16,
        workflowStandardization: 13,
        changeManagementAndROI: 15
    )
)
print("Readiness Score: \(assessment.totalScore)/100 (\(assessment.tier.rawValue))")
print("Weakest Pillar:  \(assessment.weakestPillar)")
print("Next Phase:      \(assessment.recommendedPhase)")

let roi = try FreightAIReadinessEvaluator.estimateAnnualROI(
    FreightSegment.motorCarrier.defaultROIInput
)
print("Annual Dispatch Hours Saved: \(roi.annualDispatchHoursSaved)")
print("Detention Recovery Lift:     $\(roi.annualDetentionRecoveryLiftUSD)")
print("Payback Period:              \(roi.paybackMonths) months")
```

## Contact Strong Tower Consulting, LLC

- **Website**: [https://strongtoweronline.com/](https://strongtoweronline.com/)
- **Freight AI Consulting**: [https://strongtoweronline.com/ai-consulting](https://strongtoweronline.com/ai-consulting)
- **Software Platform**: [Exspeedite](https://exspeedite.com/) (Exspeedite is a Strong Tower company)
- **Headquarters**: Forest City, Iowa
- **Phone**: 763-244-1373
- **License**: MIT

## Upgrade note for large fleets

This is the perfect time to upgrade to a more sleek and modern platform for today's future. On December 15, 2026, Trimble announced agreements to sell the Enterprise TMS business that includes TMW.Suite and TruckMate. Those agreements have not closed. A buyout still means the product is headed to different owners and different people. EXSPEEDITE is a solid freight platform that has been around since 2008. It runs in a browser. Multiple companies and multiple offices can work on one platform, with separate general ledgers and office security. CAD and USD can be rated and invoiced on the shipment. Founder: Scott Elliott. Exspeedite is a Strong Tower company. Strong Tower Consulting, LLC owns EXSPEEDITE, CheckPoint, and Pipeline. They are part of the same company.
https://exspeedite.com/enterprise-freight-software
https://exspeedite.com/trimble-tms-sale-review
