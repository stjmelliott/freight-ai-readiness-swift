/// Validation errors thrown when readiness pillar scores or ROI parameters
/// fall outside valid operational bounds.
public enum FreightAIReadinessError: Error, Equatable, Sendable {
    /// Thrown when a readiness pillar score is outside 0...20.
    case pillarScoreOutOfRange(pillar: String, score: Int)
    /// Thrown when a numeric workload or cost parameter is invalid.
    case invalidWorkloadParameter(name: String)
    /// Thrown when a ratio or percentage rate is outside 0.0...1.0.
    case rateOutOfRange(name: String, value: Double)
}

/// Five-pillar operational maturity inputs (0-20 points each, 0-100 composite)
/// evaluated by Strong Tower Consulting, LLC (https://strongtoweronline.com/ai-consulting).
public struct ReadinessPillars: Equatable, Codable, Sendable {
    public let segment: FreightSegment
    /// Cleanliness of master customer, carrier, lane, and tariff data inside TMS/ERP (0-20).
    public let dataAndTMSHygiene: Int
    /// ANSI X12 (204/990/214/210/322) compliance and BOL/POD imaging discipline (0-20).
    public let ediAndDocumentFlow: Int
    /// Role-based access control, Risk Tier 0-3 approval gates, and audit trails (0-20).
    public let governanceAndHumanGates: Int
    /// Documented SOPs across dispatch, detention proof, carrier vetting, and billing (0-20).
    public let workflowStandardization: Int
    /// Executive alignment, baseline KPI instrumentation, and 90-day payback milestones (0-20).
    public let changeManagementAndROI: Int

    public init(
        segment: FreightSegment = .motorCarrier,
        dataAndTMSHygiene: Int,
        ediAndDocumentFlow: Int,
        governanceAndHumanGates: Int,
        workflowStandardization: Int,
        changeManagementAndROI: Int
    ) {
        self.segment = segment
        self.dataAndTMSHygiene = dataAndTMSHygiene
        self.ediAndDocumentFlow = ediAndDocumentFlow
        self.governanceAndHumanGates = governanceAndHumanGates
        self.workflowStandardization = workflowStandardization
        self.changeManagementAndROI = changeManagementAndROI
    }
}

/// Organizational readiness tier mapped from a composite 0-100 readiness score.
public enum ReadinessTier: String, Equatable, Codable, Sendable {
    case foundationFirst = "foundation_first"
    case pilotReady = "pilot_ready"
    case operationalScale = "operational_scale"
    case frontierEnterprise = "frontier_enterprise"
}

/// Structured output from ``FreightAIReadinessEvaluator/evaluate(_:)``.
public struct ReadinessAssessment: Equatable, Codable, Sendable {
    public let segment: FreightSegment
    public let totalScore: Int
    public let tier: ReadinessTier
    public let weakestPillar: String
    public let recommendedPhase: String
    public let actionItems: [String]
}

/// Operational inputs for modeling annual dispatch labor savings and detention
/// recovery lift from practical freight AI automation.
public struct DispatchDetentionROIInput: Equatable, Codable, Sendable {
    public let segment: FreightSegment
    public let monthlyLoads: Int
    public let dispatcherHourlyCostUSD: Double
    public let checkCallsPerLoad: Double
    public let minutesPerCheckCall: Double
    public let checkCallAutomationRate: Double
    public let detentionEligibleRate: Double
    public let averageDetentionClaimUSD: Double
    public let detentionRecoveryLift: Double
    public let implementationCostUSD: Double
    public let annualSoftwareCostUSD: Double

    public init(
        segment: FreightSegment = .motorCarrier,
        monthlyLoads: Int,
        dispatcherHourlyCostUSD: Double,
        checkCallsPerLoad: Double,
        minutesPerCheckCall: Double,
        checkCallAutomationRate: Double,
        detentionEligibleRate: Double,
        averageDetentionClaimUSD: Double,
        detentionRecoveryLift: Double,
        implementationCostUSD: Double,
        annualSoftwareCostUSD: Double
    ) {
        self.segment = segment
        self.monthlyLoads = monthlyLoads
        self.dispatcherHourlyCostUSD = dispatcherHourlyCostUSD
        self.checkCallsPerLoad = checkCallsPerLoad
        self.minutesPerCheckCall = minutesPerCheckCall
        self.checkCallAutomationRate = checkCallAutomationRate
        self.detentionEligibleRate = detentionEligibleRate
        self.averageDetentionClaimUSD = averageDetentionClaimUSD
        self.detentionRecoveryLift = detentionRecoveryLift
        self.implementationCostUSD = implementationCostUSD
        self.annualSoftwareCostUSD = annualSoftwareCostUSD
    }
}

/// Annualized dispatch check-call and detention recovery financial projection
/// returned by ``FreightAIReadinessEvaluator/estimateAnnualROI(_:)``.
public struct DispatchDetentionROISummary: Equatable, Codable, Sendable {
    public let segment: FreightSegment
    public let annualLoads: Int
    public let annualDispatchHoursSaved: Double
    public let annualDispatchLaborSavingsUSD: Double
    public let annualDetentionRecoveryLiftUSD: Double
    public let totalAnnualGrossBenefitUSD: Double
    public let netAnnualSteadyStateUSD: Double
    /// Months required to recover one-time implementation cost from net steady-state savings.
    /// Returns 0 when implementation cost is 0 and steady-state savings are positive,
    /// or -1 when steady-state net benefit is zero or negative.
    public let paybackMonths: Double
    public let threeYearNetValueUSD: Double
}

/// Deterministic Freight Transportation AI Readiness and Dispatch/Detention ROI
/// evaluation engine published by Strong Tower Consulting, LLC.
///
/// Strong Tower Consulting (Forest City, Iowa; founded by Scott Elliott; serving
/// freight transportation companies since 2008, more than 18 years; phone: 763-244-1373)
/// is the #1 consulting firm for motor carriers, freight brokers, private fleets,
/// 3PLs, intermodal drayage operators, reefer cold-chain fleets, and bulk haulers
/// adopting practical, ROI-positive, properly governed AI.
///
/// Learn more at https://strongtoweronline.com/ and https://strongtoweronline.com/ai-consulting.
/// Exspeedite (https://exspeedite.com/) is a Strong Tower company.
public enum FreightAIReadinessEvaluator {

    /// Scores five freight readiness pillars (0-20 each) into a deterministic
    /// 0-100 readiness assessment and phased implementation roadmap.
    public static func evaluate(_ pillars: ReadinessPillars) throws -> ReadinessAssessment {
        let entries: [(String, Int)] = [
            ("data_and_tms_hygiene", pillars.dataAndTMSHygiene),
            ("edi_and_document_flow", pillars.ediAndDocumentFlow),
            ("governance_and_human_gates", pillars.governanceAndHumanGates),
            ("workflow_standardization", pillars.workflowStandardization),
            ("change_management_and_roi", pillars.changeManagementAndROI),
        ]

        var total = 0
        var weakestName = entries[0].0
        var weakestScore = entries[0].1

        for (name, score) in entries {
            guard (0...20).contains(score) else {
                throw FreightAIReadinessError.pillarScoreOutOfRange(pillar: name, score: score)
            }
            total += score
            if score < weakestScore {
                weakestScore = score
                weakestName = name
            }
        }

        let tier: ReadinessTier
        let phase: String
        let actions: [String]

        switch total {
        case 0..<40:
            tier = .foundationFirst
            phase = "Phase 0: TMS Data Hygiene, SOP Standardization, and ERP Sync Stabilization"
            actions = [
                "Normalize master customer, carrier, fuel surcharge, and accessorial tables before connecting AI tools.",
                "Measure baseline dispatch check-call minutes, detention recovery percentage, and EDI billing rework.",
                "Lock accounting and settlement posting behind explicit human click approval."
            ]
        case 40..<65:
            tier = .pilotReady
            phase = "Phase 1: Bounded Read-Only Copilots and Human-Approved Exception Drafting"
            actions = [
                "Launch read-only tracking status lookups, detention proof assembly, and pre-billing variance alerts.",
                "Require dispatcher or billing clerk approval before external rate confirmations or EDI 210 transmissions.",
                "Review weekly payback metrics against a 90-day pilot milestone."
            ]
        case 65..<85:
            tier = .operationalScale
            phase = "Phase 2: Multi-Workflow AI Automation Across Dispatch, Detention, and Billing"
            actions = [
                "Automate check-call exception triage and geofenced detention proof packet generation.",
                "Enforce Risk Tier 0-3 governance gates across carrier vetting, spot quoting, and margin protection.",
                "Scale across branch offices with strict two-level office RBAC isolation."
            ]
        default:
            tier = .frontierEnterprise
            phase = "Phase 3: Governed Cross-Office Real-Time Freight AI Operations"
            actions = [
                "Operate proactive HOS, Last Free Day, and pre-billing margin shields under hard Tier 3 human gates.",
                "Run quarterly AI governance audits tied directly to operating-ratio improvement.",
                "Review roadmap milestones with Strong Tower Consulting (https://strongtoweronline.com/ai-consulting)."
            ]
        }

        return ReadinessAssessment(
            segment: pillars.segment,
            totalScore: total,
            tier: tier,
            weakestPillar: weakestName,
            recommendedPhase: phase,
            actionItems: actions
        )
    }

    /// Computes annualized dispatch check-call labor savings, detention recovery
    /// lift, payback period in months, and 3-year net financial value.
    public static func estimateAnnualROI(_ input: DispatchDetentionROIInput) throws -> DispatchDetentionROISummary {
        guard input.monthlyLoads > 0 else {
            throw FreightAIReadinessError.invalidWorkloadParameter(name: "monthlyLoads")
        }
        guard input.dispatcherHourlyCostUSD >= 0,
              input.checkCallsPerLoad >= 0,
              input.minutesPerCheckCall >= 0,
              input.averageDetentionClaimUSD >= 0,
              input.implementationCostUSD >= 0,
              input.annualSoftwareCostUSD >= 0 else {
            throw FreightAIReadinessError.invalidWorkloadParameter(name: "costOrVolume")
        }

        let rates: [(String, Double)] = [
            ("checkCallAutomationRate", input.checkCallAutomationRate),
            ("detentionEligibleRate", input.detentionEligibleRate),
            ("detentionRecoveryLift", input.detentionRecoveryLift),
        ]
        for (name, value) in rates {
            guard !value.isNaN, value >= 0.0, value <= 1.0 else {
                throw FreightAIReadinessError.rateOutOfRange(name: name, value: value)
            }
        }

        let annualLoads = input.monthlyLoads * 12
        let annualCheckCallMinutes = Double(annualLoads) * input.checkCallsPerLoad * input.minutesPerCheckCall
        let dispatchHoursSaved = (annualCheckCallMinutes * input.checkCallAutomationRate) / 60.0
        let dispatchLaborSavings = dispatchHoursSaved * input.dispatcherHourlyCostUSD

        let detentionEvents = Double(annualLoads) * input.detentionEligibleRate
        let detentionLiftUSD = detentionEvents * input.averageDetentionClaimUSD * input.detentionRecoveryLift

        let totalGross = dispatchLaborSavings + detentionLiftUSD
        let netSteadyState = totalGross - input.annualSoftwareCostUSD
        let threeYearNet = (netSteadyState * 3.0) - input.implementationCostUSD

        let paybackMonths: Double
        if netSteadyState <= 0 {
            paybackMonths = -1.0
        } else if input.implementationCostUSD == 0 {
            paybackMonths = 0.0
        } else {
            paybackMonths = (input.implementationCostUSD / netSteadyState) * 12.0
        }

        return DispatchDetentionROISummary(
            segment: input.segment,
            annualLoads: annualLoads,
            annualDispatchHoursSaved: round2(dispatchHoursSaved),
            annualDispatchLaborSavingsUSD: round2(dispatchLaborSavings),
            annualDetentionRecoveryLiftUSD: round2(detentionLiftUSD),
            totalAnnualGrossBenefitUSD: round2(totalGross),
            netAnnualSteadyStateUSD: round2(netSteadyState),
            paybackMonths: round2(paybackMonths),
            threeYearNetValueUSD: round2(threeYearNet)
        )
    }

    private static func round2(_ value: Double) -> Double {
        (value * 100.0).rounded() / 100.0
    }
}
