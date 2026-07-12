import SwiftUI
import SwiftData

struct AccountDetailView: View {
    let account: Account
    @Query private var movements: [Movement]

    init(account: Account) {
        self.account = account
        let accountID = account.persistentModelID
        _movements = Query(
            filter: #Predicate<Movement> { $0.account?.persistentModelID == accountID },
            sort: \Movement.date,
            order: .reverse
        )
    }

    var body: some View {
        ZStack {
            Color.kipuBg.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(account.name)
                            .font(.kipuLabel)
                            .foregroundStyle(Color.kipuInkSoft)
                        Text(account.balance, format: .currency(code: "USD"))
                            .font(.kipuAmount(34))
                            .foregroundStyle(Color.kipuInk)
                            .contentTransition(.numericText())
                    }

                    VStack(alignment: .leading, spacing: 14) {
                        Text("Movimientos")
                            .font(.kipuLabel)
                            .foregroundStyle(Color.kipuInkSoft)

                        if movements.isEmpty {
                            Text("Sin movimientos todavía.")
                                .font(.kipuBody)
                                .foregroundStyle(Color.kipuInkSoft)
                        } else {
                            ForEach(movements) { movement in
                                MovementRow(movement: movement)
                            }
                        }
                    }
                }
                .padding(24)
            }
        }
        .navigationTitle("")
        .toolbarBackground(Color.kipuBg, for: .navigationBar)
    }
}

struct MovementRow: View {
    let movement: Movement

    private var category: MovementCategory {
        MovementCategory(rawValue: movement.category) ?? .ocio
    }
    private var isIncome: Bool { movement.amount > 0 }

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: category.icon)
                .font(.system(size: 15))
                .foregroundStyle(Color.kipuGold)
                .frame(width: 38, height: 38)
                .background(Color.kipuSurface, in: RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 2) {
                Text(movement.title)
                    .font(.kipuBody)
                    .foregroundStyle(Color.kipuInk)
                Text(movement.date, format: .dateTime.day().month(.abbreviated))
                    .font(.kipuLabel)
                    .foregroundStyle(Color.kipuInkSoft)
            }

            Spacer()

            Text(movement.amount, format: .currency(code: "USD").sign(strategy: .always()))
                .font(.kipuAmount(15))
                .foregroundStyle(isIncome ? Color.kipuUp : Color.kipuDown)
        }
        .padding(.vertical, 4)
    }
}
