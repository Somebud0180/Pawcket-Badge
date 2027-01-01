//
//  EditView.swift
//  Pawcket Badge
//
//  Created by Ethan John Lagera on 1/1/27.
//

import SwiftUI

struct EditView: View {
    var body: some View {
        NavigationStack {
            VStack {
                NavigationLink(destination: GridBadgeView(), label: {
                    Image("KrashBG")
                        .resizable()
                        .scaledToFill()
                        .blur(radius: 12, opaque: true)
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                        .overlay(
                            Text("Preview")
                                .foregroundStyle(.black)
                                .padding()
                                .padding(.horizontal)
                                .background(
                                    Capsule(style: .continuous)
                                        .foregroundStyle(.ultraThinMaterial)
                                )
                        )
                })
                .aspectRatio(9/16, contentMode: .fit)
                .frame(height: 300)
                
                Form {
                    Toggle("Test", isOn: .constant(false))
                }
            }
        }
    }
}

#Preview {
    EditView()
}
