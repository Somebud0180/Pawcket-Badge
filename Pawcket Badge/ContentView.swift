import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                Text("Nya!")
                    .font(.title)
                    .fontWeight(.semibold)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                Spacer()
                
                ScrollView(.horizontal) {
                    HStack {
                        Group {
                            Button(action: {
                                
                            }, label: {
                                VStack {
                                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                                        .foregroundStyle(Color.accentColor)
                                        .overlay(
                                            Image("KrashBG")
                                                .resizable()
                                                .scaledToFill()
                                                .frame(width: 156, height: 156)
                                                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous)),
                                            alignment: .center
                                        )
                                        .frame(width: 172, height: 172)
                                        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                                    
                                    Text("Krash")
                                        .font(.headline)
                                }
                            })
                            
                            Button(action: {
                                
                            }, label: {
                                RoundedRectangle(cornerRadius: 16, style: .continuous)
                                    .foregroundStyle(.secondary)
                                    .overlay(
                                        Image(systemName: "plus")
                                            .font(.system(size: 96, weight: .bold, design: .rounded))
                                            .foregroundStyle(.thinMaterial)
                                    )
                                    .frame(width: 156, height: 156)
                            })
                            .padding(.bottom, 24)
                        }
                        .containerRelativeFrame(.horizontal, count: 2, span: 2, spacing: 0, alignment: .center)
                    }
                }
                .scrollTargetBehavior(.paging)
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 64)
                .scrollClipDisabled()
                .scrollIndicators(.hidden)
                
                Button(action: {
                    
                }, label: {
                    Text("Open Badge")
                        .font(.title)
                        .fontWeight(.heavy)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, minHeight: 128)
                        .background(
                            RoundedRectangle(cornerRadius: 24, style: .continuous)
                                .foregroundStyle(.blue)
                        )
                })
                .buttonStyle(.plain)
                
                Button(action: {
                    
                }, label: {
                    Text("Edit Badge")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, minHeight: 128)
                        .background(
                            RoundedRectangle(cornerRadius: 24, style: .continuous)
                                .foregroundStyle(.orange)
                        )
                })
                .buttonStyle(.plain)
                
                Spacer()
                
                Text("Meow meow 🐾")
                    .frame(maxWidth: .infinity, alignment: .center)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .symbolRenderingMode(.monochrome)
            }
            .padding(.horizontal)
            .navigationTitle("Pawcket Badge")
        }
    }
}

#Preview {
    ContentView()
}

