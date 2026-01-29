//
//  LoginView.swift
//  Gauth
//
//  Created by Ricky Vishwas on 27/01/26.
//

import SwiftUI
import FirebaseAuth
import GoogleSignIn
import FirebaseCore

struct LoginView: View {

    @State private var loading = false
    @State private var errorMessage: String?

    var body: some View {
        ZStack {
            Color.colorDarkGray.ignoresSafeArea()

            VStack {

                // Logo
                VStack {
                    Image("note")
                        .resizable()
                        .scaledToFit()

                    Text("Notes")
                        .font(.title.bold())
                        .foregroundColor(.gray)

                    Text("Simple notes. Everywhere.")
                        .font(.subheadline)
                        .foregroundColor(.gray.opacity(0.7))
                }

                // Sign-in Card
                VStack(spacing: 16) {
                    Button {
                        signIn()
                    } label: {
                        HStack(spacing: 12) {
                            if loading {
                                ProgressView()
                            } else {
                                Image("google") // 👈 add Google logo asset
                                    .resizable()
                                    .frame(width: 20, height: 20)

                                Text("Sign in with Google")
                                    .font(.headline)
                            }
                        }
                        .frame(maxWidth: .infinity, minHeight: 52)
                    }
                    .disabled(loading)
                    .background(Color.colorLightGray)
                    .cornerRadius(12)
                    .foregroundColor(.white)

                    if let errorMessage {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .font(.caption)
                    }
                }
                .padding()
                .cornerRadius(16)
                .padding(.horizontal)
            }
        }
    }

    // MARK: - Google Sign In
    func signIn() {
        loading = true
        errorMessage = nil

        guard let clientID = FirebaseApp.app()?.options.clientID else {
            errorMessage = "Missing Firebase client ID"
            loading = false
            return
        }

        let config = GIDConfiguration(clientID: clientID)
        GIDSignIn.sharedInstance.configuration = config

        guard let rootVC = UIApplication.shared
            .connectedScenes
            .compactMap({ ($0 as? UIWindowScene)?.keyWindow?.rootViewController })
            .first else {
                loading = false
                return
            }

        GIDSignIn.sharedInstance.signIn(withPresenting: rootVC) { result, error in
            if let error = error {
                errorMessage = error.localizedDescription
                loading = false
                return
            }

            guard
                let user = result?.user,
                let idToken = user.idToken?.tokenString
            else {
                loading = false
                return
            }

            let credential = GoogleAuthProvider.credential(
                withIDToken: idToken,
                accessToken: user.accessToken.tokenString
            )

            Auth.auth().signIn(with: credential) { _, error in
                loading = false
                if let error = error {
                    errorMessage = error.localizedDescription
                }
            }
        }
    }
}
