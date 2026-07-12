import SwiftUI
import SwiftData

struct TransferView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    @Query(sort: \Account.order) private var accounts: [Account]

    @State private var fromAccount: Account?
    @State private var toAccount: Account?
    @State private var amountText = ""
    @State private var error: String?
    @State private var done = false

    private var amount: Decimal? {
        Decimal(string: amountText.replacingOccurrences(of: ",", with: "."))
    }
    private var canTransfer: Bool {
        guard let from = fromAccount, let to = toAccount, let amount, amount > 0 else { return false }
        return from !== to && amount <= from.balance
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.kipuBg.ignoresSafeArea()

                if done {
                    successView
                } else {
                    formView
                }
            }
            .navigationTitle("Transferir")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Color.kipuBg, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cerrar") { dismiss() }
                        .foregroundStyle(Color.kipuInkSoft)
                }
            }
        }
        .preferredColorScheme(.dark)
    }

    private var formView: some View {
        VStack(alignment: .leading, spacing: 22) {
            accountPicker(title: "Desde", selection: $fromAccount)
            accountPicker(title: "Hacia", selection: $toAccount)

            VStack(alignment: .leading, spacing: 8) {
                Text("Monto")
                    .font(.kipuLabel)
                    .foregroundStyle(Color.kipuInkSoft)
                TextField("0.00", text: $amountText)
                    .keyboardType(.decimalPad)
                    .font(.kipuAmount(32))
                    .foregroundStyle(Color.kipuInk)
                    .padding(16)
                    .background(Color.kipuSurface, in: RoundedRectangle(cornerRadius: 14))
            }

            if let error {
                Text(error)
                    .font(.kipuBody)
                    .foregroundStyle(Color.kipuDown)
            }

            Spacer()

            Button(action: transfer) {
                Text("Confirmar transferencia")
                    .font(.kipuBody.weight(.semibold))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(canTransfer ? Color.kipuGold : Color.kipuSurface)
                    .foregroundStyle(canTransfer ? Color.kipuBg : Color.kipuInkSoft)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
            }
            .disabled(!canTransfer)
        }
        .padding(24)
    }

    private var successView: some View {
        VStack(spacing: 16) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 64))
                .foregroundStyle(Color.kipuUp)
            Text("Transferencia realizada")
                .font(.kipuTitle)
                .foregroundStyle(Color.kipuInk)
            Button("Listo") { dismiss() }
                .font(.kipuBody.weight(.semibold))
                .foregroundStyle(Color.kipuGold)
        }
    }

    private func accountPicker(title: String, selection: Binding<Account?>) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.kipuLabel)
                .foregroundStyle(Color.kipuInkSoft)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(accounts) { account in
                        let isSelected = selection.wrappedValue === account
                        Button {
                            selection.wrappedValue = account
                        } label: {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(account.name)
                                    .font(.kipuLabel)
                                Text(account.balance, format: .currency(code: "USD"))
                                    .font(.kipuAmount(15))
                            }
                            .padding(.horizontal, 14)
                            .padding(.vertical, 10)
                            .background(isSelected ? Color.kipuGold.opacity(0.18) : Color.kipuSurface)
                            .foregroundStyle(isSelected ? Color.kipuGold : Color.kipuInk)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .strokeBorder(isSelected ? Color.kipuGold : Color.kipuLine, lineWidth: 1)
                            )
                        }
                    }
                }
            }
        }
    }

    private func transfer() {
        guard let from = fromAccount, let to = toAccount, let amount else { return }
        guard amount <= from.balance else {
            error = "Fondos insuficientes."
            return
        }
        withAnimation {
            from.balance -= amount
            to.balance += amount
            context.insert(Movement(
                title: "Transferencia a \(to.name)",
                category: .transferencia, amount: -amount, date: .now, account: from
            ))
            context.insert(Movement(
                title: "Transferencia desde \(from.name)",
                category: .transferencia, amount: amount, date: .now, account: to
            ))
            done = true
        }
    }
}
