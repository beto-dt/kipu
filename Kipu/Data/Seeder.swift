import Foundation
import SwiftData

/// Seeds demo accounts and movements on first launch only.
enum Seeder {
    static func seedIfNeeded(context: ModelContext) {
        let existing = (try? context.fetchCount(FetchDescriptor<Account>())) ?? 0
        guard existing == 0 else { return }

        let principal = Account(name: "Cuenta principal", last4: "4821", balance: 3120.00, order: 0)
        let ahorros = Account(name: "Ahorros", last4: "7305", balance: 985.50, order: 1)
        let viajes = Account(name: "Fondo de viajes", last4: "1194", balance: 180.00, order: 2)
        [principal, ahorros, viajes].forEach { context.insert($0) }

        let day: TimeInterval = 86_400
        let seedMovements: [(String, MovementCategory, Decimal, Double, Account)] = [
            ("Sueldo", .ingreso, 1850.00, 12, principal),
            ("Supermercado La Favorita", .comida, -84.30, 11, principal),
            ("Uber al aeropuerto", .transporte, -12.50, 10, principal),
            ("Farmacia Fybeca", .salud, -23.75, 9, principal),
            ("Netflix", .ocio, -13.99, 8, principal),
            ("Arriendo", .hogar, -450.00, 7, principal),
            ("Café con cliente", .comida, -8.40, 6, principal),
            ("Gasolina", .transporte, -35.00, 5, principal),
            ("Cine multicines", .ocio, -16.00, 4, principal),
            ("Mercado orgánico", .comida, -42.15, 3, principal),
            ("Consulta médica", .salud, -60.00, 2, principal),
            ("Freelance diseño", .ingreso, 320.00, 1, principal),
            ("Ahorro mensual", .transferencia, 200.00, 6, ahorros),
            ("Interés ganado", .ingreso, 4.50, 3, ahorros),
            ("Aporte fondo", .transferencia, 60.00, 4, viajes),
        ]

        for (title, category, amount, daysAgo, account) in seedMovements {
            context.insert(Movement(
                title: title,
                category: category,
                amount: amount,
                date: Date(timeIntervalSinceNow: -daysAgo * day),
                account: account
            ))
        }
    }
}
