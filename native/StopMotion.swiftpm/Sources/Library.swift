import Foundation
import SQLite3

enum FilmFormat: String, CaseIterable {
    case portrait, landscape, square

    var title: String {
        switch self {
        case .portrait: return "Hochformat"
        case .landscape: return "Querformat"
        case .square: return "Quadrat"
        }
    }
}

struct Film: Identifiable {
    let id: String
    let name: String
    let format: FilmFormat
}

struct LibraryError: LocalizedError {
    let message: String
    var errorDescription: String? { message }
}

final class Library {
    private var db: OpaquePointer?

    init(directory: URL) throws {
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        let path = directory.appendingPathComponent("library.sqlite").path
        guard sqlite3_open(path, &db) == SQLITE_OK else {
            let error = failure()
            sqlite3_close(db)
            db = nil
            throw error
        }
        sqlite3_busy_timeout(db, 5000)
        try execute("PRAGMA journal_mode=WAL")
        try execute("PRAGMA synchronous=FULL")
        guard try scalar("PRAGMA journal_mode") == "wal",
              try scalar("PRAGMA synchronous") == "2" else {
            throw LibraryError(message: "Sicheres Speichern konnte nicht aktiviert werden.")
        }
        #if SWIFT_PACKAGE
        let resources = Bundle.module
        #else
        let resources = Bundle.main
        #endif
        guard let schema = resources.url(forResource: "schema", withExtension: "sql") else {
            throw LibraryError(message: "Datenbankschema fehlt.")
        }
        try execute(String(contentsOf: schema, encoding: .utf8))
    }

    deinit { sqlite3_close(db) }

    private func failure() -> LibraryError {
        LibraryError(message: String(cString: sqlite3_errmsg(db)))
    }

    private func execute(_ sql: String) throws {
        guard sqlite3_exec(db, sql, nil, nil, nil) == SQLITE_OK else { throw failure() }
    }

    private func prepare(_ sql: String) throws -> OpaquePointer {
        var statement: OpaquePointer?
        guard sqlite3_prepare_v2(db, sql, -1, &statement, nil) == SQLITE_OK,
              let statement else { throw failure() }
        return statement
    }

    private func scalar(_ sql: String) throws -> String {
        let statement = try prepare(sql)
        defer { sqlite3_finalize(statement) }
        guard sqlite3_step(statement) == SQLITE_ROW,
              let value = sqlite3_column_text(statement, 0) else { throw failure() }
        return String(cString: value)
    }

    func create(name: String, format: FilmFormat) throws {
        let statement = try prepare("INSERT INTO project (id, name, format) VALUES (?, ?, ?)")
        defer { sqlite3_finalize(statement) }
        for (index, value) in [UUID().uuidString, name, format.rawValue].enumerated() {
            let copied = unsafeBitCast(-1, to: sqlite3_destructor_type.self)
            guard sqlite3_bind_text(statement, Int32(index + 1), value, -1, copied) == SQLITE_OK else { throw failure() }
        }
        guard sqlite3_step(statement) == SQLITE_DONE else { throw failure() }
    }

    func films() throws -> [Film] {
        let statement = try prepare("SELECT id, name, format FROM project ORDER BY rowid DESC")
        defer { sqlite3_finalize(statement) }
        var result: [Film] = []
        while true {
            switch sqlite3_step(statement) {
            case SQLITE_DONE: return result
            case SQLITE_ROW:
                guard let id = sqlite3_column_text(statement, 0),
                      let name = sqlite3_column_text(statement, 1),
                      let raw = sqlite3_column_text(statement, 2),
                      let format = FilmFormat(rawValue: String(cString: raw)) else {
                    throw LibraryError(message: "Ein Projekteintrag ist beschädigt.")
                }
                result.append(Film(id: String(cString: id), name: String(cString: name), format: format))
            default: throw failure()
            }
        }
    }
}
