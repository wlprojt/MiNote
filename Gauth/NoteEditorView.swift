//
//  NoteEditorView.swift
//  Gauth
//
//  Created by Ricky Vishwas on 27/01/26.
//

import SwiftUI

struct NoteEditorView: View {

    @Environment(\.dismiss) var dismiss

    @State private var text: String
    let isEditing: Bool
    let onSave: (String) -> Void
    let onDelete: (() -> Void)?

    init(
        text: String = "",
        isEditing: Bool = false,
        onSave: @escaping (String) -> Void,
        onDelete: (() -> Void)? = nil
    ) {
        _text = State(initialValue: text)
        self.isEditing = isEditing
        self.onSave = onSave
        self.onDelete = onDelete
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {

                TextEditor(text: $text)
                    .padding()
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.gray.opacity(0.3))
                    )

                Button {
                    onSave(text)
                    dismiss()
                } label: {
                    Text(isEditing ? "Update Note" : "Save Note")
                        .frame(maxWidth: .infinity, minHeight: 48)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }

                if let onDelete = onDelete {
                    Button(role: .destructive) {
                        onDelete()
                        dismiss()
                    } label: {
                        Text("Delete Note")
                            .frame(maxWidth: .infinity, minHeight: 48)
                    }
                }

                Spacer()
            }
            .padding()
            .navigationTitle(isEditing ? "Edit Note" : "New Note")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    NoteEditorView(
        text: "Sample note",
        isEditing: true,
        onSave: { _ in },
        onDelete: {}
    )
}
