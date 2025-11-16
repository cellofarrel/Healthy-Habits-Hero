import SwiftUI

struct CreditsView: View {
    let myBackgroundColor = Color(red: 162/255, green: 214/255, blue: 249/255)
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                
                myBackgroundColor.ignoresSafeArea()
                Image("Menu")
                    .resizable()
                    .scaledToFit()
                    .frame(width: geometry.size.width * 0.8,
                           height: geometry.size.width * 0.8)
                    .position(x: geometry.size.width / 2.8,
                              y: geometry.size.height / 2.13)
                
                VStack {
                    Spacer()
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.white.opacity(0.6))
                        .frame(width: geometry.size.width * 0.9,
                               height: geometry.size.height * 0.8)
                        .overlay(
                            VStack(alignment: .leading) {
                                Text("Credits")
                                    .font(.largeTitle)
                                    .fontWeight(.bold)
                                    .foregroundColor(.black)
                                    .padding(.bottom, 10)
                                
                                VStack(alignment: .leading, spacing: 5) {
                                    Text("**Illustrations:** Made by Freepik ,and Storset by Freepik")
                                    Text("**Music:** Bell Song Produced by Umbrtone Provided by Umbrtone-No copyright music")
                                    Text("**SFX:** Pop sfx is free to use without credits or attributtion")
                                    
                                }
                                .font(.title)
                                .foregroundColor(.black)
                                
                                Spacer()
                                
                                HStack {
                                    Spacer()
                                    Text("Made by **Cello Farrel Tanojo** as a submission for the **2025 Swift Student Challenge**")
                                        .font(.body)
                                        .multilineTextAlignment(.center)
                                        .padding(.top, 20)
                                        .foregroundColor(.black)
                                    Spacer()
                                }
                            }
                                .padding(30)
                        )
                    Spacer()
                }
            }
        }
    }
}
