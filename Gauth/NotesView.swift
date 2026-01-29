//
//  NotesView.swift
//  Gauth
//
//  Created by Ricky Vishwas on 27/01/26.
//

import SwiftUI

struct NotesView: View {

    @EnvironmentObject var authVM: AuthViewModel
    @StateObject private var vm = NotesViewModel()

//    @State private var showPopup = false
    @State private var editNote: Note?

    let email: String

    var body: some View {
        ZStack {
            Color.colorDarkGray.ignoresSafeArea()
            
            VStack(spacing: 0) {
                
                // 🔝 TopBar ALWAYS at top
                NotesTopBar {
                    authVM.signOut()
                }
                
                // 📦 Content takes full space
                Group {
                    if vm.loading {
                        Spacer()
                        ProgressView("Loading notes...")
                            .foregroundColor(.gray)
                        Spacer()
                    } else if vm.notes.isEmpty {
                        Spacer()
                        VStack(spacing: 8) {
                            Image(systemName: "note.text")
                                .font(.system(size: 42))
                                .foregroundColor(.gray.opacity(0.6))
                            
                            Text("No notes yet")
                                .foregroundColor(.gray)
                        }
                        Spacer()
                    } else {
                        ScrollView {
                            LazyVGrid(
                                columns: [GridItem(.adaptive(minimum: 160), spacing: 12)],
                                spacing: 12
                            ) {
                                ForEach(vm.notes) { note in
                                    NoteCard(note: note)
                                        .onTapGesture {
                                            editNote = note
                                        }
                                }
                            }
                            .padding()
                        }
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity) // 🔑 KEY LINE
            }
            
            // ➕ Floating Button stays bottom-right
            Button {
                editNote = Note(id: UUID().uuidString, note: "")
            } label: {
                Image(systemName: "plus")
                    .font(.system(size: 28, weight: .medium))
                    .frame(width: 56, height: 56)
                    .background(Color.colorLightGray)
                    .clipShape(Circle())
                    .shadow(radius: 6)
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
        }
        .onAppear {
            vm.fetchNotes(email: email)
        }
        .sheet(item: $editNote) { note in
            NotePopup(
                email: email,
                existingNote: note.note.isEmpty ? nil : note,
                onSave: { vm.fetchNotes(email: email) },
                vm: vm
            )
            .presentationBackground(Color.colorLightGray)
            .presentationDragIndicator(.visible)
            .presentationDetents([.medium, .large])
        }
    }
}
