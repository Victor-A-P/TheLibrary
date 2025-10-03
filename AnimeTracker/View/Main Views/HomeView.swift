import SwiftUI

struct HomeView: View
{

    
    let columns:[GridItem] =
    [
        GridItem(.flexible(),spacing: 3, alignment: nil),
       
    ]
    
    var body: some View
    {
       ScrollView
        {
            VStack
            {
                Text("Continua con ...")
                    .font(.title)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .leading)
              chaptersByWeekView()
                
                Text("Explora otros géneros")
                    .font(.title)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                LazyVGrid(columns: columns,
                          alignment: .center,
                          spacing: 3,
                          pinnedViews: [.sectionHeaders],
                          content:
                                {
                                    sectionGenreRecomendation()
                                } )
                .padding(.bottom, 150)
            }
        }
        .scrollIndicators(.hidden)
        .padding(.top, 70)
        .padding(.horizontal)
        .ignoresSafeArea()
        
    }
}

#Preview
{
    HomeView()
}
