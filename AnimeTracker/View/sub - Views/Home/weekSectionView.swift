import SwiftUI

struct weekSectionView: View
{
    @Binding var animes: [AnimeTitle]
    let weekSection: WeekSection

    var body: some View
    {
        VStack(alignment: .leading)
        {
            Text(" \(weekSection.weekStart.formatted(date: .abbreviated, time: .omitted))")
                .font(.headline)
                .padding(.leading)
            
            ScrollView(.horizontal, showsIndicators: false)
            {
                HStack
                {
                    ForEach(weekSection.chapters.filter
                            { chapter in
                                if let animeIndex = animes.firstIndex(where: { $0.title == chapter.animeName } ),
                                   let chapterIndex = animes[animeIndex].chapters.firstIndex(where: { $0.id == chapter.id } )
                                {
                                    return !animes[animeIndex].chapters[chapterIndex].isChecked
                                }
                                return false
                            } )
                    { chapter in
                        if let animeIndex = animes.firstIndex(where: { $0.title == chapter.animeName }),
                           let chapterIndex = animes[animeIndex].chapters.firstIndex(where: { $0.id == chapter.id }) {
                            chapterCard(
                                isChecked: $animes[animeIndex].chapters[chapterIndex].isChecked,
                                chapter: chapter
                            )
                        }
                    }

                    
                  
                }
                .padding(.horizontal, 7)
            }
        }
    }
}


#Preview
{
    /*
//    struct PreviewWrapper: View
//    {
//        @State var animes = AnimeList.sampleAnimes
//        var body: some View
//        {
//            let dummyWeekSection = weekSectionView(animes: $animes, weekSection: dummyWeekSection)
//        }
//    }
//    return PreviewWrapper()*/
    @Previewable @State var animes = AnimeList.sampleAnimes
    weekSectionView(animes: $animes, weekSection: dummyWeekSection)
}
