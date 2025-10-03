import SwiftUI

struct profileImages: View
{
    var body: some View
    {
        Image("miles&gwen")
            .resizable()
            .scaledToFill()
            .frame( height: 250)
            .overlay( alignment: .bottomLeading,
                      content:
                        {
                            Image("perfil")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 100, height: 100)
                                .clipShape(Circle() )
                                .background(
                                    Circle()
                                        .stroke(Color.white, lineWidth: 7)
                                )
                                .padding(.leading)
                                .offset(x: 0, y: 10)
                        } )
        
            .overlay( alignment: .bottom,
                      content:
                        {
                           Text("@UserName")
                                .font(.title2)
                                .lineLimit(1)
                                .minimumScaleFactor(0.75)
                                .padding(.vertical,6)
                                .padding(.horizontal,3)
                                .background(.ultraThinMaterial)
                                .clipShape(RoundedRectangle(cornerRadius: 7))
                        } )
    }
}

#Preview {
    profileImages()
}
