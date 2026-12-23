import XCTest

final class NavigationUITests: XCTestCase {
    @MainActor
    func testTabNavigation() {
        let app = XCUIApplication()
        app.launchArguments = ["-garmentTestStore", UUID().uuidString]
        app.launch()
        XCTAssertTrue(app.navigationBars["Closet"].waitForExistence(timeout: 5))

        for title in ["Looks", "Seasons", "Events", "More", "Closet"] {
            let tab = app.tabBars.buttons[title]
            guard tab.waitForExistence(timeout: 3) else {
                XCTFail("Missing tab: \(title)")
                return
            }
            tab.tap()
            XCTAssertTrue(app.navigationBars[title].waitForExistence(timeout: 3))
            XCTAssertTrue(tab.isSelected)
        }
    }
}
