//
//  BadgeView.swift
//  Pawcket Badge
//
//  Created by Ethan John Lagera on 12/31/26.
//

import SwiftUI
import VariableBlur
import SFGiant

struct GridBadgeView: View {
    @Environment(\.colorScheme) var colorScheme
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
                                    .foregroundStyle(.regularMaterial)
                            )
                        
                        Text("Info box\n hai :3")
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .foregroundStyle(.regularMaterial)
                            )
                        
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
                        .frame(maxWidth: .infinity)
                        .background(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .foregroundStyle(.regularMaterial)
                        )
                    }
                    .multilineTextAlignment(.center)
                    
                    Spacer()
                }
                .safeAreaPadding(.top, topPadding)
                .padding(.horizontal)
                .background(
                    background
                )
                .ignoresSafeArea(.all, edges: .top)
            }
            .toolbar(navigationBarVisibility, for: .navigationBar)
            .toolbar {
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
    
    @ContentBuilder var background: some View {
        if colorScheme == .light {
            Image("KrashBG")
                .resizable()
                .scaledToFill()
                .blur(radius: 44, opaque: true)
                .ignoresSafeArea(.all)
        } else {
            ZStack {
                Color(.black)
                
                Image("KrashBG")
                    .resizable()
                    .scaledToFill()
                    .opacity(0.8)
                    .blur(radius: 44, opaque: false)
            }
            .ignoresSafeArea(.all)
        }
    }
}

#Preview {
    GridBadgeView()
}
