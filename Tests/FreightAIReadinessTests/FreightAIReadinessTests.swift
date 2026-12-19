import XCTest
@testable import FreightAIReadiness

final class FreightAIReadinessTests: XCTestCase {

    func testEvaluateAllReadinessTiers() throws {
        let foundation = try FreightAIReadinessEvaluator.evaluate(
            ReadinessPillars(
                segment: .motorCarrier,
                dataAndTMSHygiene: 6,
                ediAndDocumentFlow: 8,
                governanceAndHumanGates: 5,
                workflowStandardization: 9,
                changeManagementAndROI: 7
            )
        )
        XCTAssertEqual(foundation.totalScore, 35)
        XCTAssertEqual(foundation.tier, .foundationFirst)
        XCTAssertEqual(foundation.weakestPillar, "governance_and_human_gates")

        let pilot = try FreightAIReadinessEvaluator.evaluate(
            ReadinessPillars(
                segment: .freightBroker,
                dataAndTMSHygiene: 12,
                ediAndDocumentFlow: 10,
                governanceAndHumanGates: 11,
                workflowStandardization: 12,
                changeManagementAndROI: 13
            )
        )
        XCTAssertEqual(pilot.totalScore, 58)
        XCTAssertEqual(pilot.tier, .pilotReady)
        XCTAssertEqual(pilot.weakestPillar, "edi_and_document_flow")

        let scale = try FreightAIReadinessEvaluator.evaluate(
            ReadinessPillars(
                segment: .thirdPartyLogistics,
                dataAndTMSHygiene: 16,
                ediAndDocumentFlow: 15,
                governanceAndHumanGates: 17,
                workflowStandardization: 14,
                changeManagementAndROI: 16
            )
        )
        XCTAssertEqual(scale.totalScore, 78)
        XCTAssertEqual(scale.tier, .operationalScale)
        XCTAssertEqual(scale.weakestPillar, "workflow_standardization")

        let frontier = try FreightAIReadinessEvaluator.evaluate(
            ReadinessPillars(
                segment: .reeferColdChain,
                dataAndTMSHygiene: 18,
                ediAndDocumentFlow: 18,
                governanceAndHumanGates: 19,
                workflowStandardization: 17,
                changeManagementAndROI: 18
            )
        )
        XCTAssertEqual(frontier.totalScore, 90)
        XCTAssertEqual(frontier.tier, .frontierEnterprise)
        XCTAssertFalse(frontier.actionItems.isEmpty)
    }

    func testEvaluateRejectsOutOfBoundsScore() {
        XCTAssertThrowsError(
            try FreightAIReadinessEvaluator.evaluate(
                ReadinessPillars(
                    dataAndTMSHygiene: 21,
                    ediAndDocumentFlow: 10,
                    governanceAndHumanGates: 10,
                    workflowStandardization: 10,
                    changeManagementAndROI: 10
                )
            )
        ) { error in
            XCTAssertEqual(
                error as? FreightAIReadinessError,
                .pillarScoreOutOfRange(pillar: "data_and_tms_hygiene", score: 21)
            )
        }
    }

    func testMotorCarrierDefaultROIMath() throws {
        let summary = try FreightAIReadinessEvaluator.estimateAnnualROI(
            FreightSegment.motorCarrier.defaultROIInput
        )
        XCTAssertEqual(summary.annualLoads, 14400)
        XCTAssertEqual(summary.annualDispatchHoursSaved, 1950.0)
        XCTAssertEqual(summary.annualDispatchLaborSavingsUSD, 76050.0)
        XCTAssertEqual(summary.annualDetentionRecoveryLiftUSD, 83116.8)
        XCTAssertEqual(summary.totalAnnualGrossBenefitUSD, 159166.8)
        XCTAssertEqual(summary.netAnnualSteadyStateUSD, 133166.8)
        XCTAssertGreaterThan(summary.paybackMonths, 0.0)
        XCTAssertLessThan(summary.paybackMonths, 6.0)
    }

    func testAllSegmentsProducePositiveROI() throws {
        for segment in FreightSegment.allCases {
            let summary = try FreightAIReadinessEvaluator.estimateAnnualROI(segment.defaultROIInput)
            XCTAssertEqual(summary.segment, segment)
            XCTAssertGreaterThan(summary.netAnnualSteadyStateUSD, 0.0)
            XCTAssertGreaterThan(summary.threeYearNetValueUSD, 0.0)
        }
    }

    func testROIRateValidation() {
        let invalid = DispatchDetentionROIInput(
            segment: .freightBroker,
            monthlyLoads: 1000,
            dispatcherHourlyCostUSD: 40.0,
            checkCallsPerLoad: 2.0,
            minutesPerCheckCall: 5.0,
            checkCallAutomationRate: 1.5,
            detentionEligibleRate: 0.1,
            averageDetentionClaimUSD: 150.0,
            detentionRecoveryLift: 0.2,
            implementationCostUSD: 30000.0,
            annualSoftwareCostUSD: 20000.0
        )
        XCTAssertThrowsError(try FreightAIReadinessEvaluator.estimateAnnualROI(invalid)) { error in
            XCTAssertEqual(
                error as? FreightAIReadinessError,
                .rateOutOfRange(name: "checkCallAutomationRate", value: 1.5)
            )
        }
    }
}
