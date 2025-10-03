import Foundation

    // Extensión para dividir un array en subarrays de tamaño fijo
extension Array
{
    func chunked(into size: Int) -> [[Element]]
    {
        stride(from: 0, to: count, by: size).map
        {
            Array(self[$0..<Swift.min($0 + size, count)])
        }
    }
}
