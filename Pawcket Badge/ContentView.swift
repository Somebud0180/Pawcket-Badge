import SwiftUI
import Playgrounds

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

