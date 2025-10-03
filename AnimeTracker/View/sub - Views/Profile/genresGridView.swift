
import SwiftUI

struct genresGridView: View
{
    let genres: [Genre]
    let itemsPerRow: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 4)
        {
            ForEach(genres.chunked(into: itemsPerRow), id: \.self)
            { row in
                HStack(spacing: 6)
                {
                    ForEach(row, id: \.self)
                    { genre in
                        Text(genre.rawValue)
                            .font(.caption)
                            .fontWeight(.light)
                            .foregroundColor(.white)
                            .padding(.vertical, 3)
                            .padding(.horizontal, 2)
                            .frame(maxWidth: 60)
                            .background(
                                Color(genre.color)
                                    .opacity(0.8)
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 5))
                    }
                }
            }
        }
    }
}

#Preview {
    genresGridView(genres: Genre.allCases, itemsPerRow: 4)
}
