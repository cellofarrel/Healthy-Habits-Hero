import SwiftUI
import ARKit
import RealityKit

struct AchievementsView: View {
    let backgroundColor = Color(red: 162/255, green: 214/255, blue: 249/255)
    let trophies = [
        ("Sleep Hero Trophy", "Collectable by completing the sleep quest", "🏆"),
        ("Food Hero Trophy", "Collectable by completing the food quest", "🏆"),
        ("Exercise Hero Trophy", "Collectable by completing the exercise quest", "🏆"),
        ("Healthy Hero Trophy", "Collectable by completing the Challenge", "🏆")
    ]
    
    @State private var showARView = false
    
    var body: some View {
        ZStack {
            backgroundColor.ignoresSafeArea()
            Image("Menu")
                .resizable()
                .scaledToFit()
                .frame(width: 800, height: 800)
                .position(x: 380, y: 400)
            
            VStack {
                ZStack(alignment: .top) {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.white.opacity(0.6))
                        .frame(width: UIScreen.main.bounds.width * 0.9, height: UIScreen.main.bounds.height * 0.8)
                    
                    VStack {
                        Text("My Trophies")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .padding(.top, 15)
                        
                        HStack(spacing: 20) {
                            LazyVGrid(columns: [GridItem(), GridItem()], spacing: 30) {
                                ForEach(trophies, id: \.0) { trophy in
                                    TrophyCard(title: trophy.0, description: trophy.1, emoji: trophy.2)
                                }
                            }
                            .frame(maxWidth: UIScreen.main.bounds.width * 0.48)
                            
                            CertificateCard(showARView: $showARView)
                                .frame(maxWidth: UIScreen.main.bounds.width * 0.28)
                        }
                        .padding(.horizontal, 10)
                        .padding(.bottom, 20)
                    }
                    .padding(.top, 10)
                }
                .padding(.top, 20)
            }
        }
        .fullScreenCover(isPresented: $showARView) {
            ARViewContainer(showARView: $showARView)
                .edgesIgnoringSafeArea(.all)
        }
    }
}

struct TrophyCard: View {
    let title: String
    let description: String
    let emoji: String
    
    var body: some View {
        VStack(spacing: 10) {
            Text(emoji)
                .font(.system(size: 40))
            Text(title)
                .font(.headline)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .minimumScaleFactor(0.8)
            Text(description)
                .font(.subheadline)
                .multilineTextAlignment(.center)
                .foregroundColor(.gray)
        }
        .padding()
        .frame(width: 250, height: 240)
        .background(RoundedRectangle(cornerRadius: 15).fill(Color.white.opacity(0.8)))
        .shadow(radius: 5)
    }
}

struct CertificateCard: View {
    @Binding var showARView: Bool
    
    var body: some View {
        VStack(alignment: .center, spacing: 10) {
            Image("Certificate")
                .resizable()
                .scaledToFit()
                .frame(height: 321)
            
            Text("Healthy Habits Hero Certificate")
                .font(.headline)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)
            
            Text("Collectable by finishing all of the quests and challenges. You can celebrate and share this certificate with your friends!")
                .font(.subheadline)
                .multilineTextAlignment(.center)
                .foregroundColor(.gray)
                .padding(.horizontal)
            
            Button(action: {
                showARView.toggle()
            }) {
                Image(systemName: "arkit")
                    .foregroundColor(.black)
                    .padding()
                    .background(Circle().fill(Color.yellow))
            }
        }
        .padding()
        .frame(minWidth: 140, minHeight: 256)
        .background(RoundedRectangle(cornerRadius: 15).fill(Color.white.opacity(0.8)))
        .shadow(radius: 5)
    }
}

struct ARViewContainer: UIViewRepresentable {
    @Binding var showARView: Bool
    
    func makeUIView(context: Context) -> ARView {
        let arView = ARView(frame: .zero)
        
        let configuration = ARFaceTrackingConfiguration()
        configuration.isLightEstimationEnabled = true
        arView.session.run(configuration)
        
        if let realityFileURL = Bundle.main.url(forResource: "Certificate", withExtension: "reality") {
            do {
                let realityScene = try Entity.load(contentsOf: realityFileURL)
                let faceAnchor = AnchorEntity(.face)
                faceAnchor.addChild(realityScene)
                arView.scene.anchors.append(faceAnchor)
            } catch {
                print("Error loading Reality file: \(error)")
            }
        }
        
        let closeButton = UIButton(type: .system)
        closeButton.setTitle("Close", for: .normal)
        closeButton.backgroundColor = UIColor.black.withAlphaComponent(0.6)
        closeButton.setTitleColor(.white, for: .normal)
        closeButton.layer.cornerRadius = 10
        closeButton.addTarget(context.coordinator, action: #selector(Coordinator.closeARView), for: .touchUpInside)
        
        closeButton.translatesAutoresizingMaskIntoConstraints = false
        arView.addSubview(closeButton)
        NSLayoutConstraint.activate([
            closeButton.topAnchor.constraint(equalTo: arView.topAnchor, constant: 40),
            closeButton.leadingAnchor.constraint(equalTo: arView.leadingAnchor, constant: 20),
            closeButton.widthAnchor.constraint(equalToConstant: 80),
            closeButton.heightAnchor.constraint(equalToConstant: 40)
        ])
        
        return arView
    }
    
    func updateUIView(_ uiView: ARView, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator {
        var parent: ARViewContainer
        
        init(_ parent: ARViewContainer) {
            self.parent = parent
        }
        
        @objc func closeARView() {
            DispatchQueue.main.async {
                self.parent.showARView = false
            }
        }
    }
}
