//
//  BadgeView.swift
//  Pawcket Badge
//
//  Created by Ethan John Lagera on 12/31/26.
//

import SwiftUI
import VariableBlur

struct ImmersiveBadgeView: View {
    @State private var navigationBarVisibility: Visibility = .visible
    
    var body: some View {
        var topPadding: CGFloat = navigationBarVisibility == .hidden ? 48 : 88
        
        NavigationView {
            VStack(spacing: 16) {
                VStack(spacing: -12) {
                    Text("Krash")
                        .font(.system(size: 102, weight: .heavy, design: .rounded))
                        .foregroundStyle(.white)
                    
                    Text("The Tiger Shark")
                        .font(.system(size: 32, weight: .semibold, design: .rounded))
                        .foregroundStyle(.white)
                }
                
                Spacer()
            }
            .safeAreaPadding(.top, topPadding)
            .background(
                Image("KrashBG")
                    .resizable()
                    .scaledToFill()
                    .overlay(alignment: .top) {
                        VariableBlurView(maxBlurRadius: 12, direction: .blurredTopClearBottom)
                            .frame(height: 172 + topPadding)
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
    ImmersiveBadgeView()
}
