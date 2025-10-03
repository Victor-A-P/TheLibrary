import SwiftUI

struct ProfileView: View
{
    var body: some View
    {
        NavigationStack
        {
            
                VStack
                {
                    profileImages()
                    
                    profileLibrary()
                   

                }
                
            
            .ignoresSafeArea()
        }
        .toolbar
        {
            ToolbarItem(placement: .topBarTrailing)
            {
                Button
                {
                    
                } label:
                    {
                        Image(systemName: "gear")
                            .tint(.black)
                            .background(
                                Circle().fill(.ultraThinMaterial).frame(width: 40, height: 40)
                            )
                    }
                  
            }
        }
    }
}


#Preview
{
    ProfileView()
}

