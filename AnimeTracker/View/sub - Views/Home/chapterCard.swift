import SwiftUI

struct chapterCard: View
{
    @Binding var isChecked: Bool
    let chapter: Chapter
    
    var body: some View
    {
        imageCard
            .frame(width: 200, height: 120)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay(alignment: .bottomLeading,
                     content: {
                                VStack
                                {
                                    Text(chapter.titleChapter)
                                        .font(.subheadline)
                                        .fontWeight(.semibold)
                                        .foregroundColor(.primary)
                                        .lineLimit(1)
                                        
                                    Text(chapter.animeName)
                                        .font(.caption)
                                        .foregroundColor(.primary.opacity(0.7))
                                        .lineLimit(1)
                                }
                                .padding(.vertical,5)
                                .padding(.horizontal)
                                .background (.ultraThinMaterial)
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                                .frame(maxWidth: 130)
                                .offset(x: -10, y:10)
                             
                            } )
            .overlay(alignment: .bottomTrailing,
                     content:
                        {
                            Button
                            {
                                isChecked.toggle()
                            } label:
                                {
                                    Image(systemName: isChecked ? "checkmark.circle.fill" : "checkmark.circle")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(height: 30)
                                        .font(.largeTitle)
                                        .foregroundStyle(isChecked ? Color.green : Color.gray)
                                }
                           
                            .buttonStyle(.plain)
                            .background(.ultraThinMaterial)
                            .clipShape(Circle())
                            .offset(x: 10, y:10)
                        } )
            .padding()
        }

}

#Preview {
    struct PreviewWrapper: View
    {
        @State var isChecked = ChapterList.sampleChapters[0].isChecked
        var body: some View {
            chapterCard(isChecked: $isChecked, chapter: ChapterList.sampleChapters[0])
        }
    }
    return PreviewWrapper()
}

extension chapterCard
{
    var imageCard: some View
    {
        if let name = chapter.miniatureCover,
                   let uiImage = UIImage(named: name) {
                    // Si existe la imagen en el bundle, la muestra
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFit()
                      
                } else {
                    // Si no existe, muestra el SF Symbol
                    Image(systemName: "photo.artframe")
                        .resizable()
                        .scaledToFit()
                       
                }


    }
    
   
}
