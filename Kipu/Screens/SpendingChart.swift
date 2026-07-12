import SwiftUI
import SwiftData
import Charts

struct CategorySpend: Identifiable {
    let category: MovementCategory
    let total: Decimal
    var id: String { category.rawValue }

    // Fixed color per category — identity never depends on order.
    var color: Color {
        switch category {
        case .comida: Color.kipuGold
        case .transporte: Color(hex: 0x7C8CF8)
        case .hogar: Color(hex: 0x45B3D3)
        case .ocio: Color.kipuDown
        case .salud: Color.kipuUp
        case .ingreso, .transferencia: Color.kipuInkSoft
        }
    }
}

struct SpendingChart: View {
    @Query private var movements: [Movement]

    private var spending: [CategorySpend] {
        let expenses = movements.filter {
            $0.amount < 0 && $0.category != MovementCategory.transferencia.rawValue
        }
        let grouped = Dictionary(grouping: expenses) { $0.category }
        return grouped.compactMap { key, items in
            guard let category = MovementCategory(rawValue: key) else { return nil }
            return CategorySpend(category: category, total: items.reduce(0) { $0 + abs($1.amount) })
        }
        .sorted { $0.total > $1.total }
    }

    private var totalSpent: Decimal {
        spending.reduce(0) { $0 + $1.total }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Gastos por categoría")
                .font(.kipuLabel)
                .foregroundStyle(Color.kipuInkSoft)

            HStack(spacing: 24) {
                Chart(spending) { item in
                    SectorMark(
                        angle: .value("Monto", NSDecimalNumber(decimal: item.total).doubleValue),
                        innerRadius: .ratio(0.62),
                        angularInset: 1.5
                    )
                    .cornerRadius(3)
                    .foregroundStyle(item.color)
                }
                .frame(width: 130, height: 130)
                .overlay {
                    VStack(spacing: 0) {
                        Text("Total")
                            .font(.kipuLabel)
                            .foregroundStyle(Color.kipuInkSoft)
                        Text(totalSpent, format: .currency(code: "USD").precision(.fractionLength(0)))
                            .font(.kipuAmount(16))
                            .foregroundStyle(Color.kipuInk)
                    }
                }

                VStack(alignment: .leading, spacing: 8) {
                    ForEach(spending) { item in
                        HStack(spacing: 8) {
                            Circle()
                                .fill(item.color)
                                .frame(width: 8, height: 8)
                            Text(item.category.rawValue)
                                .font(.kipuLabel)
                                .foregroundStyle(Color.kipuInk)
                            Spacer()
                            Text(item.total, format: .currency(code: "USD").precision(.fractionLength(0)))
                                .font(.kipuAmount(12))
                                .foregroundStyle(Color.kipuInkSoft)
                        }
                    }
                }
            }
        }
        .padding(20)
        .background(Color.kipuSurface.opacity(0.55), in: RoundedRectangle(cornerRadius: 22))
        .overlay(
            RoundedRectangle(cornerRadius: 22)
                .strokeBorder(Color.kipuLine, lineWidth: 1)
        )
    }
}
