import SwiftUI

@main
struct StopMotionApp: App {
    var body: some Scene {
        WindowGroup { ProjectLibrary() }
    }
}

struct ProjectLibrary: View {
    @State private var library: Library?
    @State private var films: [Film] = []
    @State private var adding = false
    @State private var name = ""
    @State private var format = FilmFormat.landscape
    @State private var error: String?

    var body: some View {
        NavigationStack {
            List(films) { film in
                NavigationLink {
                    Form {
                        LabeledContent("Projekt", value: film.name)
                        LabeledContent("Bildformat", value: film.format.title)
                            .accessibilityElement(children: .ignore)
                            .accessibilityLabel("Bildformat")
                            .accessibilityValue(Text(film.format.title))
                            .accessibilityIdentifier("project.format")
                    }
                    .navigationTitle(film.name)
                } label: {
                    Label(film.name, systemImage: "film")
                }
            }
            .overlay {
                if films.isEmpty && error == nil {
                    ContentUnavailableView("Noch keine Filme", systemImage: "film",
                        description: Text("Lege mit + dein erstes Projekt an."))
                }
            }
            .navigationTitle("Meine Filme")
            .toolbar {
                Button {
                    name = ""
                    format = .landscape
                    adding = true
                } label: { Label("Neues Projekt", systemImage: "plus") }
                .disabled(library == nil)
            }
            .sheet(isPresented: $adding) {
                NavigationStack {
                    Form {
                        TextField("Projektname", text: $name)
                        Picker("Bildformat", selection: $format) {
                            ForEach(FilmFormat.allCases, id: \.self) { Text($0.title).tag($0) }
                        }
                    }
                    .navigationTitle("Neuer Film")
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) { Button("Abbrechen") { adding = false } }
                        ToolbarItem(placement: .confirmationAction) {
                            Button("Anlegen", action: save)
                                .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                        }
                    }
                }
            }
            .task {
                do {
                    let root = try FileManager.default.url(for: .applicationSupportDirectory,
                        in: .userDomainMask, appropriateFor: nil, create: true)
                    let store = try Library(directory: root.appendingPathComponent("StopMotion"))
                    films = try store.films()
                    library = store
                } catch { self.error = error.localizedDescription }
            }
            .alert("Projektbibliothek", isPresented: Binding(get: { error != nil },
                set: { if !$0 { error = nil } })) { Button("OK") {} } message: { Text(error ?? "") }
        }
    }

    private func save() {
        guard let library else { return }
        do {
            try library.create(name: name.trimmingCharacters(in: .whitespacesAndNewlines), format: format)
            adding = false
            films = try library.films()
        } catch {
            adding = false
            self.error = error.localizedDescription
        }
    }
}
