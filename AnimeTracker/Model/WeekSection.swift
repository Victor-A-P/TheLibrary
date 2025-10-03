import Foundation

struct WeekSection: Identifiable
{
    let id = UUID()
    let weekStart: Date
    var chapters: [Chapter] 
}

let dummyWeekSection = WeekSection(
    weekStart: Date(),
    chapters: [ChapterList.sampleChapters[0], ChapterList.sampleChapters[1] ]
)

