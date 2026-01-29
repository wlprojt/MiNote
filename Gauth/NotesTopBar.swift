//
//  NotesTopBar.swift
//  Gauth
//
//  Created by Ricky Vishwas on 28/01/26.
//

import SwiftUI
import FirebaseAuth

struct NotesTopBar: View {

    @EnvironmentObject var authVM: AuthViewModel

    var onLogout: () -> Void

    var body: some View {
        HStack {
            Text("Notes")
                .font(.title2.bold())
                .foregroundColor(.gray)

            Spacer()
            
            Button("Sign Out", action: onLogout)
                .foregroundColor(.gray)
                .padding(.horizontal)

            if let photoURL = authVM.user?.photoURL {
                AsyncImage(url: photoURL) { image in
                    image.resizable()
                } placeholder: {
                    ProgressView()
                }
                .frame(width: 36, height: 36)
                .clipShape(Circle())
            }
        }
        .padding()
        .background(Color.colorLightGray)
    }
}
