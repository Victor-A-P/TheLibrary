import SwiftUI

enum Genre: String, CaseIterable
{
    case Kodomo = "Niños"
    case Shonen = "Shonen"
    case Shojo = "Shojo"
    case Seinen = "Seinen"
    case Josei = "Josei"
    case Action = "Acción"
    case Aventure = "Aventura"
    case Comedy = "Comedia"
    case Drama = "Drama"
    case Fantasy = "Fantasía"
    case CF = "Sci Fi"
    case Terror = "Terror"
    case Romance = "Romance"
    case Sports = "Deportes"
    case SliceOfLife = "SofL"
    case Mecha = "Mecha"
    case Hentai = "Hentai"
    
    
    var color: UIColor
    {
        switch self
        {
            case .Kodomo:       // Colores suaves y amigables para niños
                return UIColor.systemYellow
            case .Shonen:       // Rojo vibrante, representa energía y acción
                return UIColor.systemRed
            case .Shojo:        // Rosa, asociado a historias románticas y femeninas
                return UIColor.systemPink
            case .Seinen:       // Azul oscuro, madurez y seriedad
                return UIColor.systemBlue
            case .Josei:        // Morado, sofisticación y temas adultos femeninos
                return UIColor.systemPurple
            case .Action:       // Naranja, dinamismo y movimiento
                return UIColor.systemOrange
            case .Aventure:     // Verde, exploración y naturaleza
                return UIColor.systemGreen
            case .Comedy:       // Amarillo claro, alegría y diversión
                return UIColor.systemTeal
            case .Drama:        // Gris, emociones profundas y seriedad
                return UIColor.systemGray
            case .Fantasy:      // Azul claro, magia y mundos imaginarios
                return UIColor.systemIndigo
            case .CF:           // Cian, tecnología y futuro
                return UIColor.cyan
            case .Terror:       // Negro, miedo y oscuridad
                return UIColor.black
            case .Romance:      // Rojo claro, amor y pasión
                return UIColor.red
            case .Sports:       // Verde brillante, energía y vitalidad
                return UIColor.systemMint
            case .SliceOfLife:  // Beige, cotidiano y realista
                return UIColor.brown
            case .Mecha:        // Gris metálico, robots y tecnología
                return UIColor.darkGray
            case .Hentai:       // Magenta, color llamativo y adulto
                return UIColor.magenta
            }
        }
}
