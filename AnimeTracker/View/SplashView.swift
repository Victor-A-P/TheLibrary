import SwiftUI

struct SplashView: View
{
    
    @State private var isActive = false
    
    @State private var currentImageIndex = 0
    let images = ["splash1", "splash2", "splash3", "splash4"]
    
    var body: some View
    {
        if isActive
        {
            ContentView() // Tu vista principal
        } else
        {
            ZStack
            {
                LinearGradient(colors: [Color(#colorLiteral(red: 0.5787474513, green: 0.3215198815, blue: 0, alpha: 1)),.red],
                               startPoint: .topLeading,
                               endPoint: .bottomTrailing)
                .ignoresSafeArea()
                
                
                VStack
                {
                    Image(images[currentImageIndex]) // Tu logo o imagen de bienvenida
                        .resizable()
                        .scaledToFit()
                        .frame(height: 350)
                    
                    Text("Anime Tracker")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .onAppear
                {
                        // 12. Ejecuta el código cuando la vista aparece
                    Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { timer in
                            // 13. Crea un temporizador que se repite cada 1.5 segundos
                        currentImageIndex = (currentImageIndex + 1) % images.count
                            // 14. Cambia el índice de la imagen, vuelve a 0 cuando llega al final
                            // Espera 2.5 segundos antes de mostrar la vista principal
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.25)
                        {
                            withAnimation(.easeOut)
                            {
                                isActive = true
                            }
                        }
                    }
                }
            }
        }
    }
}

#Preview
{
    SplashView()
}
