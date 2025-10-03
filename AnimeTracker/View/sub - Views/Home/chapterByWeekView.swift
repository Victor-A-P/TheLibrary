import SwiftUI

struct chaptersByWeekView : View
{
    @State private var animes: [AnimeTitle] = AnimeList.sampleAnimes

    var weekSections: [WeekSection]
    {
        groupChaptersByWeek(animes: animes)
    }
    
    var visibleWeekSections: [WeekSection]
    {
        weekSections.filter
        { weekSection in
                weekSection.chapters.contains
            { chapter in
                    if let animeIndex = animes.firstIndex(where: { $0.title == chapter.animeName } ),
                       let chapterIndex = animes[animeIndex].chapters.firstIndex(where: { $0.id == chapter.id })
                    {
                        return !animes[animeIndex].chapters[chapterIndex].isChecked
                    }
                    return false
                }
            }
        }

    var body: some View
    {
            ScrollView(.horizontal, showsIndicators: false)
            {
                HStack( spacing: 0)
                {
                    ForEach(visibleWeekSections)
                    { weekSection in
                        weekSectionView(animes: $animes, weekSection: weekSection)
                        if weekSection.id != weekSections.last?.id
                        {
                            Rectangle()
                                .frame(width: 4)
                                .cornerRadius(3)
                                .foregroundColor(.primary.opacity(0.25))
                                .padding(.horizontal)
                                .padding(.bottom,10)
                        }
                    }
                    .scrollTargetLayout()
                }
                .padding(.top)
                
                if visibleWeekSections.isEmpty
                {
                    Image("celebrationTime")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 200, height: 120)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .overlay(alignment: .bottomLeading,
                                 content: {
                                            Text("¡Yay!, Estas al corriente")
                                                .fontWeight(.semibold)
                                                .foregroundStyle(.primary)
                                                .padding(.vertical,5)
                                                .padding(.horizontal)
                                                .frame(maxWidth: 170)
                                                .background (.ultraThinMaterial)
                                                
                                                
                                                .clipShape(RoundedRectangle(cornerRadius: 10) )
                                                .offset(x: 10, y:20)
                                                
                                         
                                        } )
                        .padding(.leading,30)
                        .padding(.bottom,30)
                    
                   
                }
            }
            //.safeAreaPadding(.horizontal,12)
        
            .scrollTargetBehavior(.viewAligned)
            .frame(maxHeight: 220)
    }
}


#Preview
{
    chaptersByWeekView()
}

extension chaptersByWeekView
{
    func groupChaptersByWeek(animes: [AnimeTitle]) -> [WeekSection] {
        let calendar = Calendar.current
        let followedAnimes = animes.filter { $0.isBookmarked }
        let allChapters = followedAnimes.flatMap { $0.chapters }
        let chaptersByWeek = Dictionary(
            grouping: allChapters
        ) { chapter in
            guard let date = chapter.publicationDate else { return Date.distantPast }
            let components = calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: date)
            return calendar.date(from: components) ?? Date.distantPast
        }
        let sortedWeeks = chaptersByWeek.keys.sorted()
        return sortedWeeks.map { weekStart in
            WeekSection(weekStart: weekStart, chapters: chaptersByWeek[weekStart] ?? [])
        }
    }
}

