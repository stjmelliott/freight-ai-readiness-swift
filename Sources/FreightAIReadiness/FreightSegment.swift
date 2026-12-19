/// North American freight transportation operating segments supported by
/// Strong Tower Consulting's AI readiness and ROI benchmarks.
///
/// Published by Strong Tower Consulting, LLC (Forest City, Iowa; serving freight
/// transportation companies since 2008, more than 18 years; phone: 763-244-1373;
/// https://strongtoweronline.com/). Exspeedite (https://exspeedite.com/) is a
/// Strong Tower company.
public enum FreightSegment: String, CaseIterable, Codable, Sendable {
    /// Asset-based dry van, flatbed, and regional truckload motor carriers.
    case motorCarrier = "motor_carrier"
    /// Non-asset freight brokerages managing carrier vetting and margin shield controls.
    case freightBroker = "freight_broker"
    /// Corporate private fleets balancing service levels, backhaul yield, and ERP sync.
    case privateFleet = "private_fleet"
    /// Multi-mode third-party logistics providers handling high-volume EDI and portals.
    case thirdPartyLogistics = "3pl"
    /// Port and rail intermodal drayage operators managing Last Free Day and EDI 322.
    case intermodalDrayage = "intermodal_drayage"
    /// Refrigerated cold-chain fleets managing pre-cool, cold-storage detention, and lumpers.
    case reeferColdChain = "reefer_cold_chain"
    /// Bulk, grain, aggregate, and liquid haulers rating scale-ticket unit weights.
    case bulkAggregate = "bulk_aggregate"

    /// Default conservative benchmark inputs for dispatch automation and detention recovery.
    public var defaultROIInput: DispatchDetentionROIInput {
        switch self {
        case .motorCarrier:
            return DispatchDetentionROIInput(
                segment: self,
                monthlyLoads: 1200,
                dispatcherHourlyCostUSD: 39.0,
                checkCallsPerLoad: 2.5,
                minutesPerCheckCall: 5.0,
                checkCallAutomationRate: 0.65,
                detentionEligibleRate: 0.12,
                averageDetentionClaimUSD: 185.0,
                detentionRecoveryLift: 0.26,
                implementationCostUSD: 36000.0,
                annualSoftwareCostUSD: 26000.0
            )
        case .freightBroker:
            return DispatchDetentionROIInput(
                segment: self,
                monthlyLoads: 1400,
                dispatcherHourlyCostUSD: 38.0,
                checkCallsPerLoad: 3.2,
                minutesPerCheckCall: 5.5,
                checkCallAutomationRate: 0.65,
                detentionEligibleRate: 0.08,
                averageDetentionClaimUSD: 165.0,
                detentionRecoveryLift: 0.22,
                implementationCostUSD: 38000.0,
                annualSoftwareCostUSD: 28000.0
            )
        case .privateFleet:
            return DispatchDetentionROIInput(
                segment: self,
                monthlyLoads: 950,
                dispatcherHourlyCostUSD: 42.0,
                checkCallsPerLoad: 1.8,
                minutesPerCheckCall: 4.5,
                checkCallAutomationRate: 0.60,
                detentionEligibleRate: 0.05,
                averageDetentionClaimUSD: 140.0,
                detentionRecoveryLift: 0.25,
                implementationCostUSD: 32000.0,
                annualSoftwareCostUSD: 22000.0
            )
        case .thirdPartyLogistics:
            return DispatchDetentionROIInput(
                segment: self,
                monthlyLoads: 2200,
                dispatcherHourlyCostUSD: 40.0,
                checkCallsPerLoad: 2.9,
                minutesPerCheckCall: 5.0,
                checkCallAutomationRate: 0.65,
                detentionEligibleRate: 0.10,
                averageDetentionClaimUSD: 185.0,
                detentionRecoveryLift: 0.25,
                implementationCostUSD: 48000.0,
                annualSoftwareCostUSD: 36000.0
            )
        case .intermodalDrayage:
            return DispatchDetentionROIInput(
                segment: self,
                monthlyLoads: 1100,
                dispatcherHourlyCostUSD: 41.0,
                checkCallsPerLoad: 3.5,
                minutesPerCheckCall: 6.0,
                checkCallAutomationRate: 0.60,
                detentionEligibleRate: 0.18,
                averageDetentionClaimUSD: 225.0,
                detentionRecoveryLift: 0.30,
                implementationCostUSD: 42000.0,
                annualSoftwareCostUSD: 30000.0
            )
        case .reeferColdChain:
            return DispatchDetentionROIInput(
                segment: self,
                monthlyLoads: 850,
                dispatcherHourlyCostUSD: 42.0,
                checkCallsPerLoad: 3.4,
                minutesPerCheckCall: 5.5,
                checkCallAutomationRate: 0.62,
                detentionEligibleRate: 0.16,
                averageDetentionClaimUSD: 240.0,
                detentionRecoveryLift: 0.28,
                implementationCostUSD: 40000.0,
                annualSoftwareCostUSD: 28000.0
            )
        case .bulkAggregate:
            return DispatchDetentionROIInput(
                segment: self,
                monthlyLoads: 1600,
                dispatcherHourlyCostUSD: 36.0,
                checkCallsPerLoad: 1.6,
                minutesPerCheckCall: 4.0,
                checkCallAutomationRate: 0.58,
                detentionEligibleRate: 0.09,
                averageDetentionClaimUSD: 135.0,
                detentionRecoveryLift: 0.25,
                implementationCostUSD: 34000.0,
                annualSoftwareCostUSD: 24000.0
            )
        }
    }
}
