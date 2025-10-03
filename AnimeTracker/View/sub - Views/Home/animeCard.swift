import SwiftUI

struct animeCard: View
{
    @ObservedObject var anime: AnimeTitle

    var body: some View
    {
           Image(anime.coverImage)
               .resizable()
               .scaledToFill()
               .frame(width: 180, height: 250)
               .clipShape(RoundedRectangle(cornerRadius: 10))
               .overlay(alignment: .top)
                {
                   Text(anime.title)
                       .font(.headline)
                       .fontWeight(.bold)
                       .foregroundColor(.white)
                       .padding(.top)
               }
               .overlay(alignment: .bottomTrailing)
                {
                   Toggle(isOn: $anime.isBookmarked)
                    {
                       Image(systemName: "bookmark.fill")
                           .resizable()
                           .scaledToFit()
                           .frame(height: 30)
                           .font(.largeTitle)
                           .foregroundStyle(anime.isBookmarked ? Color.yellow : Color.gray)
                   }
                   .toggleStyle(.button)
                   .buttonStyle(.plain)
                   .offset(x: -10, y: -10)
               }
       }
   }

#Preview {
    animeCard(anime: AnimeList.sampleAnimes[0])
}
