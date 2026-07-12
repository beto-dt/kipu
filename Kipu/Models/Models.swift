import Foundation
import SwiftData

@Model
final class Account {
    var name: String
    var last4: String
    var balance: Decimal
    var order: Int
    
    init(name: String, last4: String, balance: Decimal, order: Int) {
        self.name = name
        self.last4 = last4
        self.balance = balance
        self.order = order
    }
}

// "Transaction" chocaría con el tipo de SwiftUI — Movement es más bancario igual.

@Model
final class Movement {
    var title: String
    var category: String
    var amount: Decimal
    var date: Date
    var account: Account?
    
    init(title: String, category: MovementCategory, amount: Decimal, date: Date, account: Account? = nil) {
        self.title = title
        self.category = category.rawValue
        self.amount = amount
        self.date = date
        self.account = account
    }
}

enum MovementCategory: String, CaseIterable {
     case comida = "Comida"
     case transporte = "Transporte"
     case hogar = "Hogar"
     case ocio = "Ocio"
     case salud = "Salud"
     case ingreso = "Ingreso"
     case transferencia = "Transferencia"
    
    var icon: String {
         switch self {
         case .comida: "fork.knife"
         case .transporte: "car.fill"
         case .hogar: "house.fill"
         case .ocio: "gamecontroller.fill"
         case .salud: "heart.fill"
         case .ingreso: "arrow.down.circle.fill"
         case .transferencia: "arrow.left.arrow.right"
         }
     }
}
