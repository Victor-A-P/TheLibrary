
import SwiftUI
import CoreHaptics

struct generalButton: View
{
    @State private var engine: CHHapticEngine?
    
    let textoButton: String
    var color: Color
    var action: () -> Void
 
    
    
    var body: some View
    {
        Button
        {
            action()
        } label:
            {
                Text(textoButton)
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundStyle(.primary)
                    .padding()
                    .frame(minWidth: 150,maxWidth: .infinity)
                    .background(color)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    
            }
            .buttonStyle(.plain)
//            .simultaneousGesture(
//                                    DragGesture(minimumDistance: 0)
//                                        .onChanged
//                                        { _ in
//                                            playHapticDown()
//                                        }
//                                        .onEnded
//                                        { _ in
//                                            playHapticUp()
//                                        }  )
//            .onAppear(perform: prepareHaptics)

    }
}

#Preview {
    generalButton(textoButton: "Prueba",color: .yellow, action: {
        
    })
}



// MARK: FUNCTIONS
//extension generalButton
//{
//    func prepareHaptics()
//    {
//        guard CHHapticEngine.capabilitiesForHardware().supportsHaptics
//        else { return }
//        
//        do{
//            engine = try CHHapticEngine()
//            try engine?.start()
//        } catch
//            {
//                print("Error creando el motor de haptics: \(error.localizedDescription)")
//            }
//    }
//    
//    func playHaptic(events: [CHHapticEvent])
//    {
//        guard CHHapticEngine.capabilitiesForHardware().supportsHaptics
//        else { return }
//        
//        do {
//            let pattern = try CHHapticPattern(events: events, parameters: [])
//            let player = try engine?.makePlayer(with: pattern)
//            try player?.start(atTime: 0)
//        } catch {
//            print("Error reproduciendo haptic: \(error.localizedDescription)")
//        }
//    }
//    
//    
//    func playHapticDown()
//    {
//        // Haptic fuerte y nítido
//        let intensity = CHHapticEventParameter(parameterID: .hapticIntensity, value: 1)
//        let sharpness = CHHapticEventParameter(parameterID: .hapticSharpness, value: 1)
//        let event = CHHapticEvent(eventType: .hapticTransient, parameters: [intensity, sharpness], relativeTime: 0)
//        playHaptic(events: [event])
//    }
//
//    
//    func playHapticUp()
//    {
//        // Haptic más suave
//        let intensity = CHHapticEventParameter(parameterID: .hapticIntensity, value: 0.4)
//        let sharpness = CHHapticEventParameter(parameterID: .hapticSharpness, value: 0.2)
//        let event = CHHapticEvent(eventType: .hapticTransient, parameters: [intensity, sharpness], relativeTime: 0)
//        playHaptic(events: [event])
//    }
//
//}
//
