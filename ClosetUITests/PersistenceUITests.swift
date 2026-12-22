#if DEBUG
import XCTest

final class PersistenceUITests: XCTestCase {
    @MainActor
    func testInvalidStoreDoesNotOfferInsertion() {
        let app = XCUIApplication()
        app.launchArguments = ["-persistenceProof", "invalid"]
        app.launch()
        XCTAssertTrue(app.staticTexts["Could not open the sample store."].waitForExistence(timeout: 8))
        XCTAssertFalse(app.buttons["proof.add"].exists)
    }

    @MainActor
    func testSampleSurvivesRelaunch() throws {
        let app = XCUIApplication()
        app.launchArguments = [
            "-persistenceProof", UUID().uuidString,
            "-UIPreferredContentSizeCategoryName", "UICTContentSizeCategoryAccessibilityXXXL"
        ]
        app.launch()
        let add = app.buttons["proof.add"]
        guard add.waitForExistence(timeout: 8) else {
            XCTFail("Expected an empty proof store")
            return
        }
        add.tap()
        let rows = app.staticTexts.matching(NSPredicate(format: "identifier BEGINSWITH 'proof.row.'"))
        let row = rows.firstMatch
        XCTAssertTrue(row.waitForExistence(timeout: 5))
        let identifier = row.identifier
        XCTAssertEqual(row.label, "Blue T-Shirt")

        app.terminate()
        app.launch()
        XCTAssertTrue(app.staticTexts[identifier].waitForExistence(timeout: 8))
        XCTAssertEqual(rows.count, 1)
        XCTAssertEqual(row.label, "Blue T-Shirt")
        XCTAssertFalse(add.exists)
    }
}
#endif
