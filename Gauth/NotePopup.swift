//
//  NotePopup.swift
//  Gauth
//
//  Created by Ricky Vishwas on 28/01/26.
//



import SwiftUI

struct NotePopup: View {

    let email: String
    let existingNote: Note?
    let onSave: () -> Void
    let vm: NotesViewModel

    @Environment(\.dismiss) var dismiss
    @State private var text = ""
    @State private var loading = false

    var body: some View {
        VStack(spacing: 16) {

            // 🏷 Title
            Text(existingNote == nil ? "Add Note" : "Edit Note")
                .font(.title3.bold())
                .foregroundColor(.white)

            // ✍️ Text Editor
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.colorLightGray)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                    )

                TextEditor(text: $text)
                    .padding(8)
                    .foregroundColor(.white)
                    .scrollContentBackground(.hidden)
            }
            .frame(height: 220)


            // 🔘 Actions
            HStack {
                if let note = existingNote {
                    Button {
                        loading = true
                        vm.deleteNote(id: note.id, email: email)
                        close()
                    } label: {
                        Text("Delete")
                            .foregroundColor(.red)
                    }
                }

                Spacer()

                Button {
                    guard !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
                        return
                    }

                    loading = true

                    if let note = existingNote {
                        vm.updateNote(id: note.id, text: text, email: email)
                    } else {
                        vm.addNote(email: email, text: text)
                    }

                    close()
                } label: {
                    if loading {
                        ProgressView()
                            .tint(.white)
                    } else {
                        Text("Save")
                            .fontWeight(.medium)
                            .foregroundColor(.white)
                    }
                }
                .disabled(loading || text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                .opacity(
                    loading || text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                    ? 0.4 : 1
                )
            }
        }
        .padding()
        .onAppear {
            text = existingNote?.note ?? ""
        }
    }

    private func close() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            dismiss()
            onSave()
        }
    }
}
