//
//  BadgeView.swift
//  Pawcket Badge
//
//  Created by Ethan John Lagera on 12/31/26.
//

import SwiftUI
import VariableBlur

struct BadgeView: View {
    @State private var navigationBarVisibility: Visibility = .hidden
    
    var body: some View {
        var topPadding: CGFloat = navigationBarVisibility == .hidden ? 48 : 88
        
        NavigationView {
            VStack {
                Text("Krash")
                    .font(.system(size: 102, weight: .heavy, design: .rounded))
                    .foregroundStyle(.white)
                    .animation(.smooth(duration: 0.4), value: navigationBarVisibility)
                
                Spacer()
                    .animation(.smooth(duration: 0.4), value: navigationBarVisibility)
            }
            .safeAreaPadding(.top, topPadding)
            .background(
                Image("KrashBG")
                    .resizable()
                    .scaledToFill()
                    .overlay(alignment: .top) {
                        VariableBlurView(maxBlurRadius: 12, direction: .blurredTopClearBottom)
                            .frame(height: 128 + topPadding)
                    }
            )
            .ignoresSafeArea(.all)
            .toolbar(navigationBarVisibility, for: .navigationBar)
            .toolbar() {
                Button("Lock Screen", systemImage: "lock", action: {
                    
                })
            }
            .animation(.smooth, value: navigationBarVisibility)
            .onTapGesture(count: 2, perform: {
                withAnimation(.smooth) {
                    navigationBarVisibility = navigationBarVisibility == .hidden ? .visible : .hidden
                }
            })
        }
    }
}

#Preview {
    BadgeView()
}
