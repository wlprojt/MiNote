//
//  NotesViewModel.swift
//  Gauth
//
//  Created by Ricky Vishwas on 27/01/26.
//

import Foundation
import Combine
import FirebaseAuth

import Foundation
import FirebaseAuth

class NotesViewModel: ObservableObject {

    @Published var notes: [Note] = []
    @Published var loading = false

    private let baseURL = "http://192.168.29.136:3000" // 🔥 your backend

    // 📥 FETCH NOTES
    func fetchNotes(email: String) {
        loading = true

        guard let url = URL(string: "\(baseURL)/api/get_note") else { return }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body: [String: String] = [
            "email": email
        ]

        request.httpBody = try? JSONEncoder().encode(body)

        URLSession.shared.dataTask(with: request) { data, _, error in
            DispatchQueue.main.async {
                self.loading = false
            }

            if let error = error {
                print("❌ Fetch notes error:", error.localizedDescription)
                return
            }

            guard let data = data else {
                print("❌ No data received")
                return
            }

            do {
                let decoded = try JSONDecoder().decode([Note].self, from: data)
                DispatchQueue.main.async {
                    self.notes = decoded
                }
            } catch {
                print("❌ Decoding error:", error.localizedDescription)
            }
        }.resume()
    }

    // ➕ ADD NOTE
    func addNote(email: String, text: String) {
        guard let url = URL(string: "\(baseURL)/api/save_note") else { return }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body: [String: String] = [
            "email": email,
            "note": text
        ]

        request.httpBody = try? JSONEncoder().encode(body)

        URLSession.shared.dataTask(with: request) { _, _, _ in
            DispatchQueue.main.async {
                self.fetchNotes(email: email)
            }
        }.resume()
    }

    // ✏️ UPDATE NOTE
    func updateNote(id: String, text: String, email: String) {
        guard let url = URL(string: "\(baseURL)/api/edit_note") else { return }

        var request = URLRequest(url: url)
        request.httpMethod = "PUT"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body: [String: String] = [
            "id": id,
            "note": text
        ]

        request.httpBody = try? JSONEncoder().encode(body)

        URLSession.shared.dataTask(with: request) { _, _, _ in
            DispatchQueue.main.async {
                self.fetchNotes(email: email)
            }
        }.resume()
    }

    // 🗑 DELETE NOTE
    func deleteNote(id: String, email: String) {
        guard let url = URL(string: "\(baseURL)/api/delete_note") else { return }

        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body: [String: String] = ["id": id]
        request.httpBody = try? JSONEncoder().encode(body)

        URLSession.shared.dataTask(with: request) { _, _, _ in
            DispatchQueue.main.async {
                self.fetchNotes(email: email)
            }
        }.resume()
    }

    // 🚪 SIGN OUT
    func signOut() {
        try? Auth.auth().signOut()
    }
}
