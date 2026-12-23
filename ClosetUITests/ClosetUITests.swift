#if DEBUG
import XCTest

final class ClosetUITests: XCTestCase {
    @MainActor
    private func launchCloset() -> XCUIApplication {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchArguments = ["-garmentTestStore", UUID().uuidString]
        app.launch()
        return app
    }

    @MainActor
    private func create(_ name: String, category: String, in app: XCUIApplication) -> XCUIElement {
        let add = app.buttons["closet.add"]
        XCTAssertTrue(add.waitForExistence(timeout: 8))
        add.tap()
        let picker = app.buttons["garment.category"]
        XCTAssertTrue(picker.waitForExistence(timeout: 5))
        picker.tap()
        let option = app.buttons[category]
        XCTAssertTrue(option.waitForExistence(timeout: 3))
        option.tap()
        let field = app.textFields["garment.name"]
        field.tap()
        field.typeText(name)
        app.buttons["garment.save"].tap()
        let card = app.buttons.matching(NSPredicate(
            format: "identifier BEGINSWITH 'closet.garment.' AND label CONTAINS %@", name
        )).firstMatch
        XCTAssertTrue(card.waitForExistence(timeout: 5))
        XCTAssertTrue(card.label.contains(category))
        return app.buttons[card.identifier]
    }

    @MainActor
    func testCategoryAndSearchCombineAndClear() {
        let app = launchCloset()
        let shirt = create("Blue", category: "Shirt", in: app)
        let accessory = create("Sun", category: "Eyewear", in: app)
        app.buttons["closet.category"].tap()
        let eyewear = app.buttons["Eyewear"]
        XCTAssertTrue(eyewear.waitForExistence(timeout: 3))
        eyewear.tap()
        XCTAssertTrue(shirt.waitForNonExistence(timeout: 5))
        XCTAssertTrue(accessory.exists)

        let search = app.searchFields.firstMatch
        if !search.exists || !search.isHittable { app.swipeDown() }
        XCTAssertTrue(search.waitForExistence(timeout: 5))
        search.tap()
        search.typeText("Blue")
        let clear = app.buttons["closet.clearFilters"]
        XCTAssertTrue(clear.waitForExistence(timeout: 5))
        XCTAssertTrue(accessory.waitForNonExistence(timeout: 5))
        XCTAssertFalse(shirt.exists)
        clear.tap()
        XCTAssertTrue(shirt.waitForExistence(timeout: 5))
        XCTAssertTrue(accessory.waitForExistence(timeout: 5))
    }

    @MainActor
    func testLargeTextGridAndDetailAccessibility() throws {
        let app = launchCloset()
        let card = create("Sun", category: "Shirt", in: app)
        app.terminate()
        app.launchArguments += [
            "-UIPreferredContentSizeCategoryName", "UICTContentSizeCategoryAccessibilityXXXL"
        ]
        app.launch()
        XCTAssertTrue(card.waitForExistence(timeout: 8))
        app.buttons["closet.category"].tap()
        app.buttons["Shirt"].tap()
        XCTAssertTrue(app.buttons["closet.clearFilters"].waitForExistence(timeout: 5))
        try app.performAccessibilityAudit(for: [.sufficientElementDescription, .textClipped, .hitRegion])
        card.tap()
        XCTAssertTrue(app.buttons["garment.detail.edit"].waitForExistence(timeout: 5))
        try app.performAccessibilityAudit(for: [.sufficientElementDescription, .textClipped, .hitRegion])
    }

    @MainActor
    func testCancelThenConfirmArchiveAndDeleteAcrossRelaunch() {
        let app = launchCloset()
        let shirt = create("Blue", category: "Shirt", in: app)
        let pants = create("Denim", category: "Pants", in: app)
        for (card, action) in [(shirt, "Archive"), (pants, "Delete")] {
            card.tap()
            let button = app.buttons["garment.detail.\(action.lowercased())"]
            XCTAssertTrue(button.waitForExistence(timeout: 5))
            button.tap()
            let cancel = app.alerts.buttons["Cancel"]
            XCTAssertTrue(cancel.waitForExistence(timeout: 5))
            cancel.tap()
            XCTAssertTrue(app.alerts.firstMatch.waitForNonExistence(timeout: 5))
            XCTAssertTrue(button.isHittable)
            button.tap()
            let confirm = app.alerts.buttons[action]
            XCTAssertTrue(confirm.waitForExistence(timeout: 5))
            confirm.tap()
            XCTAssertTrue(app.buttons["closet.add"].waitForExistence(timeout: 5))
            XCTAssertFalse(card.exists)
        }
        let empty = app.staticTexts["No garments yet"]
        XCTAssertTrue(empty.waitForExistence(timeout: 5))
        app.terminate()
        app.launch()
        XCTAssertTrue(empty.waitForExistence(timeout: 8))
        XCTAssertFalse(shirt.exists)
        XCTAssertFalse(pants.exists)
    }
}
#endif
