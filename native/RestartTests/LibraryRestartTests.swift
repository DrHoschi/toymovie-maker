import XCTest

final class LibraryRestartTests: XCTestCase {
    func testSavedFilmReopensAfterProcessRestart() throws {
        let app = XCUIApplication()
        let title = "Mein LEGO-Film " + String(UUID().uuidString.prefix(8))
        app.launch()
        let createButton = app.buttons["Neues Projekt"]
        XCTAssertTrue(createButton.waitForExistence(timeout: 20))
        let ready = XCTNSPredicateExpectation(predicate: NSPredicate(format: "enabled == true"), object: createButton)
        XCTAssertEqual(XCTWaiter.wait(for: [ready], timeout: 10), .completed)
        createButton.tap()
        let field = app.textFields["Projektname"]
        XCTAssertTrue(field.waitForExistence(timeout: 10))
        field.tap()
        field.typeText(title)
        app.buttons["Anlegen"].tap()
        XCTAssertTrue(app.buttons[title].waitForExistence(timeout: 10))
        app.terminate()
        app.launch()
        let film = app.buttons[title]
        XCTAssertTrue(film.waitForExistence(timeout: 20))
        XCTAssertEqual(app.buttons.matching(identifier: title).count, 1)
        film.tap()
        XCTAssertTrue(app.navigationBars[title].waitForExistence(timeout: 10))
        let format = app.descendants(matching: .any)["project.format"]
        XCTAssertTrue(format.waitForExistence(timeout: 10))
        XCTAssertEqual(format.value as? String, "Querformat")
        let evidence = XCTAttachment(screenshot: app.screenshot())
        evidence.name = "Reopened film"
        evidence.lifetime = .keepAlways
        add(evidence)
    }
}
