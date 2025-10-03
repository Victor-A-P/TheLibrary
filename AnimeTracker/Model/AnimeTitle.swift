import Foundation

class AnimeTitle: Identifiable, ObservableObject
{
    let id: UUID = UUID()
    let title: String
    var alternativeTitle: String?
    let coverImage: String
    var chapters: [Chapter]
    @Published var isBookmarked: Bool
    {
           didSet {
               // Si se marca como bookmark y no hay status, asigna .toSee
               if isBookmarked && status == nil {
                   status = .toSee
               }
               
               if !isBookmarked
               {
                   self.status = nil
               }
           }
       }
   @Published var isFavorite: Bool
    {
       didSet
        {
           // Si se marca como favorito, también se marca como bookmark
           if isFavorite && !isBookmarked
           {
               isBookmarked = true
           }
           // Si se desmarca como favorito, puedes decidir si quitar el bookmark o no
       }
   }
   @Published var status: Estatus?

    var premiereDate: Date?
    var rating: Ratings
    var genres: [Genre]
    var score: Double?
    var titlesRelated: [AnimeTitle]?
    
    
    init(
            title: String,
            alternativeTitle: String? = nil,
            coverImage: String,
            chapters: [Chapter],
            isBookmarked: Bool = false,
            isFavorite: Bool = false,
            status: Estatus? = nil,
            premiereDate: Date? = nil,
            rating: Ratings,
            genres: [Genre],
            score: Double? = nil
        ) {
            self.title = title
            self.alternativeTitle = alternativeTitle
            self.coverImage = coverImage
            self.chapters = chapters
            self.isBookmarked = isBookmarked
            self.isFavorite = isFavorite
            self.status = status
            self.premiereDate = premiereDate
            self.rating = rating
            self.genres = genres
            self.score = score
            
            // Lógica inicial: si es favorito, también es bookmark
            if isFavorite && !isBookmarked {
                self.isBookmarked = true
            }
            // Si es bookmark y no hay status, asigna .toSee
            if isBookmarked && status == nil {
                self.status = .toSee
            }
            
            if !isBookmarked
            {
                self.status = nil
            }
        }
}



struct AnimeList
{
    
    static let sampleAnimes: [AnimeTitle] = [
        AnimeTitle(
            title: "Attack on Titan",
            alternativeTitle: "Shingeki no Kyojin",
            coverImage: "aot-cover",
            chapters: ChapterList.sampleChapters.filter { $0.animeName == "Attack on Titan" },
            isBookmarked: true,
            isFavorite: false,
            status: .watching,
            premiereDate: Calendar.current.date(from: DateComponents(year: 2013, month: 4, day: 7)),
            rating: .B15,
            genres: [.Shonen, .Action, .Drama, .Fantasy, .Terror]
        ),
        AnimeTitle(
            title: "Demon Slayer",
            alternativeTitle: "Kimetsu no Yaiba",
            coverImage: "ds-cover",
            chapters: ChapterList.sampleChapters.filter { $0.animeName == "Demon Slayer" },
            isBookmarked: false,
            isFavorite: false,
            status: .watching,
            premiereDate: Calendar.current.date(from: DateComponents(year: 2019, month: 4, day: 6)),
            rating: .B,
            genres: [.Shonen, .Action, .Aventure, .Drama, .Fantasy]
        ),
        AnimeTitle(
            title: "Your Name",
            alternativeTitle: "Kimi no Na wa",
            coverImage: "yn-cover",
            chapters: ChapterList.sampleChapters.filter { $0.animeName == "Your Name" },
            isBookmarked: true,
            isFavorite: true,
            status: .finished,
            premiereDate: Calendar.current.date(from: DateComponents(year: 2016, month: 8, day: 26)),
            rating: .A,
            genres: [.Drama, .Romance, .Fantasy, .SliceOfLife]
        ),
        AnimeTitle( title: "Ousama Ranking",
                    alternativeTitle: "Ranking of Kings",
                    coverImage: "OR-cover",
                    chapters: ChapterList.sampleChapters.filter { $0.animeName == "Ousama Ranking" },
                    isBookmarked: true,
                    isFavorite: true,
                    status: .finished,
                    premiereDate: Calendar.current.date(from: DateComponents(year: 2021, month: 10, day: 15)),
                    rating: .A,
                    genres: [.Drama, .Romance, .Fantasy, .SliceOfLife]
                  ),
        AnimeTitle( title: "Ousama Ranking:  Yuuki no Takarabako",
                    alternativeTitle: "Ranking of Kings: The Treasure Chest of Courage",
                    coverImage: "OR-coverS2",
                    chapters: ChapterList.sampleChapters.filter { $0.animeName == "Ousama Ranking:  Yuuki no Takarabako" },
                    isBookmarked: true,
                    isFavorite: true,
                    status: .watching,
                    premiereDate: Calendar.current.date(from: DateComponents(year: 2025, month: 5, day: 15)),
                    rating: .A,
                    genres: [.Drama, .Romance, .Fantasy, .SliceOfLife]
                  )
    ]
}
