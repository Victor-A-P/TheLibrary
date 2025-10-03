import SwiftUI

struct ContentView: View
{
    var body: some View
    {
       
        TabView
        {
            NavigationStack
            {
                HomeView()
            }
            .tabItem{
                        Image(systemName: "house.fill")
                        Text("Inicio")
                    }
            
            NavigationStack
            {
                CalendarView()
            }
            .tabItem{
                        Image(systemName: "calendar")
                        Text("Calendario")
                    }
            
            NavigationStack
            {
                ProfileView()
            }
            .tabItem{
                        Image(systemName: "person.crop.circle")
                        Text("Perfil")
                    }
        }

    }
}

#Preview
{
    ContentView()
}

