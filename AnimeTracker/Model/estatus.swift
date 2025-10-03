import SwiftUI

enum Estatus: String, CaseIterable, Identifiable
{
    var id: String { self.rawValue } // ->
  
    case favorites = "Favoritos"
    case all = "Todos"
    case watching = "Viendo"
    case toSee = "Por Ver"
    case paused = "Pausados"
    case finished = "Terminado"
    case droped = "Abandonado"
    
    
    
    var color: Color
    {
        switch self
        {
            case .all: return .gray
            case .favorites: return .yellow
            case .paused: return .orange
            case .toSee: return .blue
            case .watching: return .green
            case .finished: return .purple
            case .droped: return .red
        }
    }
    
   

}
