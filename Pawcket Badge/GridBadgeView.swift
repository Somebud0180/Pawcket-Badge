//
//  BadgeView.swift
//  Pawcket Badge
//
//  Created by Ethan John Lagera on 12/31/26.
//

import SwiftUI
import VariableBlur

struct GridBadgeView: View {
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
                
                Image("KrashBG")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 300, height: 300)
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                
                Group {
                    Text("Fun Fact here!")
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .foregroundStyle(.white)
                        )
                    
                    Text("Info box\n hai :3")
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .foregroundStyle(.white)
                        )
                }
                .multilineTextAlignment(.center)
                
                Spacer()
            }
            .safeAreaPadding(.top, topPadding)
            .padding(.horizontal)
            .background(
                Image("KrashBG")
                    .resizable()
                    .scaledToFill()
                    .blur(radius: 44, opaque: true)
                    .ignoresSafeArea(.all)
            )
            .ignoresSafeArea(.all, edges: .top)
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
    GridBadgeView()
}
