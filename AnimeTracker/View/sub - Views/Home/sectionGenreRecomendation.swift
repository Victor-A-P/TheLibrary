import SwiftUI

struct sectionGenreRecomendation: View
{
    let allGenres: [Genre] = Genre.allCases.sorted { $0.rawValue < $1.rawValue }
   
    @State var animes: [AnimeTitle] = AnimeList.sampleAnimes

    // 2. Diccionario de animes agrupados por género
    // Agrupa los animes por género
    // crea un diccionario clave(genero) - valor(array de animes de ese genero)
    var animesByGenre: [Genre: [AnimeTitle]]
    {
        Dictionary(
                    grouping: animes.flatMap
                    { anime in
                        anime.genres.map { genre in (genre, anime) }
                    }
                ) { $0.0 }.mapValues { $0.map { $0.1 } }
    }

   
    var body: some View
    {
        ForEach(allGenres, id: \.self)
        { genre in
            Section(header: Text(genre.rawValue)
                .foregroundStyle(.primary)
                .font(.title)
                .fontWeight(.bold)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(RoundedRectangle(cornerRadius: 10).fill(.ultraThinMaterial))
            ) {
                ScrollView(.horizontal, showsIndicators: false)
                {
                    HStack
                    {
                        ForEach(animesByGenre[genre] ?? [])
                        { anime in
                          animeCard(anime: anime)
                        }
                    }
                    .padding(.horizontal)
                }
            }
        }    }
 
}

#Preview
{
    sectionGenreRecomendation()
}
