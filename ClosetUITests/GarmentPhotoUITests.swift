#if DEBUG
import XCTest

final class GarmentPhotoUITests: XCTestCase {
    @MainActor
    func testPhotoActionsAndLibraryFallback() throws {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchArguments = ["-garmentTestStore", UUID().uuidString]
        app.launch()

        let add = app.buttons["closet.add"]
        XCTAssertTrue(add.waitForExistence(timeout: 8))
        add.tap()
        app.buttons["garment.category"].tap()
        app.buttons["Shirt"].tap()
        let name = app.textFields["garment.name"]
        name.tap()
        name.typeText("Sample")
        app.buttons["garment.save"].tap()

        let card = app.buttons.matching(NSPredicate(
            format: "identifier BEGINSWITH 'closet.garment.'"
        )).firstMatch
        XCTAssertTrue(card.waitForExistence(timeout: 5))
        card.tap()
        let library = app.buttons["garment.photo.library"]
        let camera = app.buttons["garment.photo.camera"]
        XCTAssertTrue(library.waitForExistence(timeout: 5))
        XCTAssertTrue(library.isHittable)
        XCTAssertTrue(camera.isHittable)
        XCTAssertTrue(app.staticTexts["garment.photo.notice"].exists)
        XCTAssertFalse(app.images["garment.photo.preview"].exists)

        #if targetEnvironment(simulator)
        camera.tap()
        let system = XCUIApplication(bundleIdentifier: "com.apple.springboard")
        if system.alerts.firstMatch.waitForExistence(timeout: 3) {
            let deny = system.alerts.buttons.matching(NSPredicate(format: "label BEGINSWITH %@", "Don")).firstMatch
            XCTAssertTrue(deny.exists)
            deny.tap()
        }
        // Some simulator runtimes expose a virtual camera.
        let dismiss = app.buttons["DismissButton"]
        if dismiss.waitForExistence(timeout: 8) {
            dismiss.tap()
            XCTAssertTrue(dismiss.waitForNonExistence(timeout: 8))
        } else {
            XCTAssertTrue(app.staticTexts["garment.photo.error"].waitForExistence(timeout: 8))
        }
        XCTAssertTrue(library.isHittable)
        XCTAssertFalse(app.images["garment.photo.preview"].exists)
        #endif
        library.tap()
        let cancel = app.buttons.matching(NSPredicate(
            format: "label IN %@", ["Cancel", "Close", "Dismiss"]
        )).firstMatch
        XCTAssertTrue(cancel.waitForExistence(timeout: 8))
        cancel.tap()
        XCTAssertTrue(cancel.waitForNonExistence(timeout: 5))
        XCTAssertTrue(camera.isHittable)
        XCTAssertFalse(app.images["garment.photo.preview"].exists)
        try app.performAccessibilityAudit(for: [.sufficientElementDescription, .textClipped, .hitRegion])
    }
}
#endif
