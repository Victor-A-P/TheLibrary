import SwiftUI

struct CalendarView: View
{
    @State var fecha: Date = Date()
    @State var isBookmarked : Bool = false
    
    var body: some View
    {
        VStack
        {
            DatePicker("fecha", selection: $fecha, displayedComponents: .date)
                .datePickerStyle(.graphical)
                .labelsHidden()
                .padding()
            
            
            List
            {
                ForEach(0 ..< 20, id: \.self)
                {item in
                    listItem
                }
            }
        }
    }
}

#Preview {
    CalendarView()
}


extension CalendarView
{
    var listItem: some View
    {
        HStack
        {
            RoundedRectangle(cornerRadius: 10)
                .fill(.gray)
                .frame(width: 80, height: 100)
            
            Spacer().frame(width: 20)
            
            VStack
            {
                Text("Name Anime")
                    .font(.title2)
                    
                
                tags
            }
            
            Spacer()
            
            Toggle(isOn: $isBookmarked)
            {
                Image(systemName: isBookmarked ? "bookmark.fill" : "bookmark")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 30)
                    .font(.largeTitle)
                    .foregroundStyle(isBookmarked ? Color.yellow : Color.gray)
                
            }
            .toggleStyle(.button)
            .buttonStyle(.plain)
        }
    }
    
    
    var tags: some View
    {
        Text("Isekai")
            .font(.subheadline)
            .padding(3)
            .padding(.horizontal,7)
            .background(Color.green)
            .clipShape(RoundedRectangle(cornerRadius: 5))
    }
}
