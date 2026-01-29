//
//  NoteCard.swift
//  Gauth
//
//  Created by Ricky Vishwas on 27/01/26.
//

import SwiftUI

struct NoteCard: View {
    let note: Note

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {

            Text(note.note)
                .font(.body)
                .foregroundColor(.white)
                .lineLimit(6)
                .multilineTextAlignment(.leading)

            Spacer()
        }
        .padding(12)
        .frame(maxWidth: .infinity, minHeight: 120, alignment: .topLeading)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.colorLightGray)
        )
    }
}

