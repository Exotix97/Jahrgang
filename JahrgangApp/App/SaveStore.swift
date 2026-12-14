import Foundation

/// Zweite Sicherung des Spielstands als Datei im Dokumente-Ordner der App.
/// Die Datei ist in der Dateien-App unter "Auf meinem iPhone > Jahrgang" sichtbar
/// und wird beim Start zurückgespielt, falls der Speicher des Spiels einmal leer ist.
final class SaveStore {
    private let fileURL: URL = {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return docs.appendingPathComponent("Jahrgang-Spielstand.json")
    }()
    private let queue = DispatchQueue(label: "de.jahrgang.savestore")

    /// Speichert alle Schlüssel des Spiels (Spielstand, Speicherplätze, Einstellungen).
    func save(_ values: [String: Any]) {
        var clean: [String: String] = [:]
        for (key, value) in values {
            if let text = value as? String { clean[key] = text }
        }
        guard !clean.isEmpty, let data = try? JSONSerialization.data(withJSONObject: clean, options: []) else { return }
        let url = fileURL
        queue.async {
            try? data.write(to: url, options: .atomic)
        }
    }

    /// JavaScript, das fehlende Einträge im Speicher des Spiels aus der Sicherung ergänzt.
    func restoreScript() -> String? {
        guard let data = try? Data(contentsOf: fileURL),
              let object = try? JSONSerialization.jsonObject(with: data, options: []),
              object is [String: Any],
              let json = String(data: data, encoding: .utf8) else { return nil }
        return """
        (function(){try{var d=\(json);for(var k in d){if(typeof d[k]==='string'&&localStorage.getItem(k)===null){localStorage.setItem(k,d[k]);}}}catch(e){}})();
        """
    }
}
