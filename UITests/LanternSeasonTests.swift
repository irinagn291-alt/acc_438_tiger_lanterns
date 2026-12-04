import XCTest

final class LanternSeasonTests: XCTestCase {
    let app = XCUIApplication()
    func shot(_ name:String) {
        let a=XCTAttachment(screenshot:app.screenshot()); a.name=name; a.lifetime = .keepAlways; add(a)
    }
    func testCampaignDailyAndHonours() {
        continueAfterFailure=false
        app.launchArguments=["-ReviewScreen","-AppleLanguages","(en-GB)","-AppleLocale","en_GB"]
        app.launch()
        shot("TigerLanterns-Menu")
        app.buttons["continue"].tap()
        shot("TigerLanterns-Playing")
        app.buttons["lamp-4"].tap()
        XCTAssertTrue(app.staticTexts["Courtyard illuminated"].exists)
        app.buttons["Next courtyard"].tap()
        app.buttons["lamp-0"].tap()
        app.terminate();app.launch();app.buttons["continue"].tap()
        XCTAssertTrue(app.staticTexts["Moves 1"].exists)
        app.buttons["lamp-8"].tap()
        XCTAssertTrue(app.staticTexts["Courtyard illuminated"].exists)
        shot("TigerLanterns-Win")
        app.navigationBars.buttons.element(boundBy:0).tap()
        if !app.buttons["awards"].isHittable { app.swipeUp() }
        app.buttons["awards"].tap()
        XCTAssertTrue(app.staticTexts["2 / 24"].exists)
        shot("TigerLanterns-Honours")
        app.navigationBars.buttons.element(boundBy:0).tap()
        if !app.buttons["daily"].isHittable { app.swipeDown() }
        app.buttons["daily"].tap()
        XCTAssertFalse(app.buttons["Hint"].exists)
        app.navigationBars.buttons.element(boundBy:0).tap()
        app.buttons.containing(.staticText,identifier:"Lotus pond").firstMatch.tap()
        app.buttons.containing(.staticText,identifier:"Courtyard 17").firstMatch.tap()
        XCTAssertTrue(app.staticTexts.containing(NSPredicate(format:"label BEGINSWITH 'Diamond'")).firstMatch.exists)
        if app.frame.width > 700 {
            XCUIDevice.shared.orientation = .landscapeLeft
            let landscape = NSPredicate { _,_ in self.app.frame.width > self.app.frame.height }
            expectation(for:landscape,evaluatedWith:app)
            waitForExpectations(timeout:8)
            shot("TigerLanterns-Landscape")
            XCUIDevice.shared.orientation = .portrait
        }
    }
}
