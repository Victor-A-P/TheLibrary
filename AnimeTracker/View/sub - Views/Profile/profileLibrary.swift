import SwiftUI

struct profileLibrary: View
{
    @State private var selectedStatus: Estatus = .watching
   // @State private var selectedStatus: Estatus = .toSee
    
    var filteredAnimes: [AnimeTitle]
    {
        switch selectedStatus
        {
          case .all:
              return AnimeList.sampleAnimes.filter { $0.isBookmarked }
          case .favorites:
              return AnimeList.sampleAnimes.filter { $0.isFavorite }
          default:
              return AnimeList.sampleAnimes.filter { $0.status == selectedStatus }
          }
    }
    
    var body: some View
    {
        VStack
        {
            ScrollViewReader
            { proxy in
                ScrollView(.horizontal, showsIndicators: false)
                {
                    statusBars(proxy: proxy)
                }
                .onAppear
                {
                    // proxy.scrollTo mueve el scroll al botón con el id del estatus seleccionado `.center` lo centra en la pantalla
                    proxy.scrollTo(selectedStatus.id, anchor: .center)
                }
            }
            .frame(height: 60)
            
            List(filteredAnimes)
            { anime in
                
                HStack
                {
                    Image(anime.coverImage)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 50, height: 70)
                        .clipShape(RoundedRectangle(cornerRadius: 7))
                        .padding(5)
                        
                    VStack(alignment: .leading)
                    {
                        Text(anime.title)
                            .fontWeight(.semibold)
                        
                        genresGridView(genres: anime.genres, itemsPerRow: 3)
                    }
                    
                    
                }
                .onTapGesture
                {
                    
                }
                
                .listRowBackground(Color.gray.opacity(0.35))
            }
            .listRowSpacing(10)
            .scrollContentBackground(.hidden)
        }
        .padding()
    }
}

#Preview
{
    profileLibrary()
}

extension profileLibrary
{
    func statusBars(proxy: ScrollViewProxy) -> some View
    {
        HStack
        {
            ForEach(Estatus.allCases)
            { estatus in
                Button(action: {
                    selectedStatus = estatus
                    withAnimation
                    {
                        proxy.scrollTo(estatus.id, anchor: .center)
                    }
                }) {
                    Text(estatus.rawValue)
                        .padding(.vertical, 8)
                        .padding(.horizontal, 16)
                        .background(
                            selectedStatus == estatus ? estatus.color.opacity(0.3) : Color.clear
                        )
                        .foregroundColor(selectedStatus == estatus ? .primary : .secondary)
                        .cornerRadius(10)
                }
                .id(estatus.id)
                .buttonStyle(.plain)
            }
            .padding(.horizontal,5)
        }
    }
}
