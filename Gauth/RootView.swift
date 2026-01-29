//
//  RootView.swift
//  Gauth
//
//  Created by Ricky Vishwas on 28/01/26.
//

import SwiftUI
import FirebaseAuth

struct RootView: View {

    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        if authVM.user == nil {
            LoginView()
        } else {
            NotesView(email: authVM.user?.email ?? "")
        }
    }
}
