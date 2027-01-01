//
//  BadgeView.swift
//  Pawcket Badge
//
//  Created by Ethan John Lagera on 12/31/26.
//

import SwiftUI
import VariableBlur
import SFGiant

struct ImmersiveBadgeView: View {
    @State private var navigationBarVisibility: Visibility = .visible
    
    var body: some View {
        var topPadding: CGFloat = navigationBarVisibility == .hidden ? 48 : 88
        
        NavigationView {
            GeometryReader { proxy in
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
                    
                    HStack {
                        Group {
                            VStack {
                                SFGiant(.figure._2.left.holdinghands)
                                Text("Hugs")
                            }
                        }
                        .foregroundStyle(.white)
                        .padding(12)
                        .background(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .foregroundStyle(.green)
                        )
                        
                        Group {
                            VStack {
                                SFGiant(.figure.seated.side.right.air.distribution.upper)
                                Text("Uppies")
                            }
                        }
                        .foregroundStyle(.white)
                        .padding(12)
                        .background(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .foregroundStyle(.orange)
                        )
                    }
                    .padding(6)
                    .padding(.horizontal, 6)
                    .frame(maxWidth: .infinity)
                    .background(
                        Capsule(style: .continuous)
                            .foregroundStyle(.thinMaterial)
                    )
                }
                .safeAreaPadding(.top, topPadding)
                .safeAreaPadding(.bottom, proxy.safeAreaInsets.bottom + 16)
                .padding(.horizontal)
            }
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
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Lock Screen", systemImage: "lock", action: {
                        
                    })
                }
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
