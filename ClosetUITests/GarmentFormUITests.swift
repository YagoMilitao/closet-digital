#if DEBUG
import XCTest

final class GarmentFormUITests: XCTestCase {
    @MainActor
    private func launchForm(largeText: Bool = false) -> XCUIApplication {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchArguments = ["-garmentTestStore", UUID().uuidString]
        if largeText {
            app.launchArguments += ["-UIPreferredContentSizeCategoryName", "UICTContentSizeCategoryAccessibilityXXXL"]
        }
        app.launch()
        let add = app.buttons["closet.add"]
        XCTAssertTrue(add.waitForExistence(timeout: 8))
        add.tap()
        XCTAssertTrue(app.textFields["garment.name"].waitForExistence(timeout: 5))
        return app
    }

    @MainActor
    private func chooseCategory(_ title: String, in app: XCUIApplication) {
        app.buttons["garment.category"].tap()
        let option = app.buttons[title]
        XCTAssertTrue(option.waitForExistence(timeout: 3))
        option.tap()
    }

    @MainActor
    private func cards(in app: XCUIApplication) -> XCUIElementQuery {
        app.buttons.matching(NSPredicate(format: "identifier BEGINSWITH 'closet.garment.'"))
    }

    @MainActor
    func testCreateEditAndCancelPreserveOneGarmentAcrossRelaunch() {
        let app = launchForm()
        chooseCategory("Shirt", in: app)
        let name = app.textFields["garment.name"]
        name.tap()
        name.typeText("Blue")
        app.buttons["garment.save"].tap()

        let card = cards(in: app).firstMatch
        XCTAssertTrue(card.waitForExistence(timeout: 5))
        XCTAssertTrue(card.label.contains("Blue"))
        XCTAssertTrue(card.label.contains("Shirt"))
        let identifier = card.identifier
        card.tap()
        let edit = app.buttons["garment.detail.edit"]
        XCTAssertTrue(edit.waitForExistence(timeout: 5))
        edit.tap()
        XCTAssertTrue(name.waitForExistence(timeout: 5))
        XCTAssertEqual(name.value as? String, "Blue")
        chooseCategory("Pants", in: app)
        app.buttons["garment.save"].tap()

        let details = app.navigationBars["Garment Details"]
        XCTAssertTrue(details.waitForExistence(timeout: 5))
        let category = app.staticTexts.matching(NSPredicate(format: "label CONTAINS 'Pants'")).firstMatch
        XCTAssertTrue(category.waitForExistence(timeout: 5))
        details.buttons.element(boundBy: 0).tap()
        let updated = app.buttons[identifier]
        XCTAssertTrue(updated.waitForExistence(timeout: 5))
        XCTAssertTrue(updated.label.contains("Pants"))
        XCTAssertEqual(cards(in: app).count, 1)
        updated.tap()
        XCTAssertTrue(edit.waitForExistence(timeout: 5))
        edit.tap()
        XCTAssertTrue(name.waitForExistence(timeout: 5))
        chooseCategory("Shirt", in: app)
        app.buttons["garment.cancel"].tap()
        XCTAssertTrue(details.waitForExistence(timeout: 5))
        details.buttons.element(boundBy: 0).tap()
        XCTAssertTrue(updated.waitForExistence(timeout: 5))
        XCTAssertTrue(updated.label.contains("Pants"))

        app.terminate()
        app.launch()
        XCTAssertTrue(updated.waitForExistence(timeout: 8))
        XCTAssertTrue(updated.label.contains("Blue"))
        XCTAssertTrue(updated.label.contains("Pants"))
        XCTAssertEqual(cards(in: app).count, 1)
    }

    @MainActor
    func testLargeTextFormAccessibility() throws {
        let app = launchForm(largeText: true)
        XCTAssertTrue(app.buttons["garment.cancel"].isHittable)
        XCTAssertTrue(app.buttons["garment.save"].isHittable)
        try app.performAccessibilityAudit(for: [.sufficientElementDescription, .textClipped, .hitRegion])
    }

    @MainActor
    func testInvalidFormShowsErrorAndCancelDiscardsNewGarment() {
        let app = launchForm()
        chooseCategory("Shirt", in: app)
        let save = app.buttons["garment.save"]
        save.tap()
        XCTAssertTrue(app.staticTexts["garment.error"].waitForExistence(timeout: 5))
        let name = app.textFields["garment.name"]
        name.tap()
        name.typeText("Blue")
        app.buttons["garment.cancel"].tap()
        XCTAssertTrue(app.buttons["closet.add"].waitForExistence(timeout: 5))
        XCTAssertEqual(cards(in: app).count, 0)
        app.terminate()
        app.launch()
        XCTAssertTrue(app.buttons["closet.add"].waitForExistence(timeout: 8))
        XCTAssertEqual(cards(in: app).count, 0)
    }
}
#endif
