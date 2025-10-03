import Foundation


struct Chapter: Identifiable
{
    var id = UUID()
    
    let animeName: String
    let numberChapter: Int
    let titleChapter: String
    let description: String
    let miniatureCover: String?
    var isChecked: Bool
    let publicationDate: Date?
}


struct ChapterList
{
    static let sampleChapters: [Chapter] = [
        Chapter(
            animeName: "Attack on Titan",
            numberChapter: 1,
            titleChapter: "To You, in 2000 Years",
            description: "Eren and Mikasa witness the horrors of the Titans as Wall Maria is breached.",
            miniatureCover: "aot-miniature",
            isChecked: false,
            publicationDate: Calendar.current.date(from: DateComponents(year: 2013, month: 4, day: 7))
        ),
        Chapter(
            animeName: "Attack on Titan",
            numberChapter: 2,
            titleChapter: "That Day",
            description: "The aftermath of the Titan attack changes Eren's life forever.",
            miniatureCover: "aot-miniature",
            isChecked: false,
            publicationDate: Calendar.current.date(from: DateComponents(year: 2013, month: 4, day: 14))
        ),
        Chapter(
            animeName: "Demon Slayer",
            numberChapter: 1,
            titleChapter: "Cruelty",
            description: "Tanjiro returns home to a tragedy and meets Giyu Tomioka.",
            miniatureCover: "ds-ch1",
            isChecked: false,
            publicationDate: Calendar.current.date(from: DateComponents(year: 2019, month: 4, day: 6))
        ),
        Chapter(
            animeName: "Demon Slayer",
            numberChapter: 2,
            titleChapter: "Trainer Sakonji Urokodaki",
            description: "Tanjiro begins his training under Sakonji Urokodaki.",
            miniatureCover: "ds-ch2",
            isChecked: false,
            publicationDate: Calendar.current.date(from: DateComponents(year: 2019, month: 4, day: 13))
        ),
        Chapter(
            animeName: "Your Name",
            numberChapter: 1,
            titleChapter: "Mitsuha's Dream",
            description: "Mitsuha dreams of living as a boy in Tokyo.",
            miniatureCover: "yn-ch1",
            isChecked: false,
            publicationDate: Calendar.current.date(from: DateComponents(year: 2016, month: 8, day: 26))
        ),
        Chapter(
               animeName: "Ousama Ranking",
               numberChapter: 1,
               titleChapter: "El niño mudo y el gigante",
               description: "Bojji, un príncipe sordo, sueña con ser el mejor rey.",
               miniatureCover: "ousama_miniature",
               isChecked: true,
               publicationDate: Calendar.current.date(from: DateComponents(year: 2021, month: 10, day: 15))
           ),
           Chapter(
               animeName: "Ousama Ranking",
               numberChapter: 2,
               titleChapter: "El príncipe y la sombra",
               description: "Bojji conoce a Kage, una sombra misteriosa.",
               miniatureCover: "ousama_miniature",
               isChecked: true,
               publicationDate: Calendar.current.date(from: DateComponents(year: 2021, month: 10, day: 22) )
           ),
        Chapter(
            animeName: "Ousama Ranking:  Yuuki no Takarabako",
            numberChapter: 1,
            titleChapter: "El cofre misterioso",
            description: "Bojji y Kage encuentran un cofre lleno de misterios.",
            miniatureCover: "ousamaS2_miniature",
            isChecked: true,
            publicationDate: Calendar.current.date(from: DateComponents(year: 2023, month: 4, day: 14))
        ),
        // Capítulos emitidos
        Chapter(
            animeName: "Ousama Ranking:  Yuuki no Takarabako",
            numberChapter: 10,
            titleChapter: "El desafío final",
            description: "Bojji enfrenta su mayor reto.",
            miniatureCover: "ousamaS2_miniature",
            isChecked: false,
            publicationDate: Calendar.current.date(from: DateComponents(year: 2025, month: 6, day: 13))
        ),
        // Capítulos futuros
        Chapter(
            animeName: "Ousama Ranking:  Yuuki no Takarabako",
            numberChapter: 11,
            titleChapter: "El regreso del rey",
            description: "Un nuevo enemigo aparece.",
            miniatureCover: "ousamaS2_miniature",
            isChecked: false,
            publicationDate: Calendar.current.date(byAdding: .day, value: 7, to: Date())
        ),
        Chapter(
            animeName: "Ousama Ranking:  Yuuki no Takarabako",
            numberChapter: 12,
            titleChapter: "El futuro de Bojji",
            description: "El destino de Bojji se decide.",
            miniatureCover: "ousamaS2_miniature",
            isChecked: false,
            publicationDate: Calendar.current.date(byAdding: .day, value: 14, to: Date())
        )

    ]
}
