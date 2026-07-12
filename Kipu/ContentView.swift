//
//  ContentView.swift
//  Kipu
//
//  Created by Alberto De La Torre on 11/7/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Query(sort: \Account.order) private var accounts: [Account]
    @State private var showTransfer = false

    private var totalBalance: Decimal {
        accounts.reduce(0) { $0 + $1.balance }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.kipuBg.ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Kipu")
                                .font(.kipuTitle)
                                .foregroundStyle(Color.kipuInk)
                            Text("tu dinero, anudado")
                                .font(.kipuLabel)
                                .foregroundStyle(Color.kipuInkSoft)
                        }

                        VStack(alignment: .leading, spacing: 4) {
                            Text("Balance total")
                                .font(.kipuLabel)
                                .foregroundStyle(Color.kipuInkSoft)
                            Text(totalBalance, format: .currency(code: "USD"))
                                .font(.kipuAmount(40))
                                .foregroundStyle(Color.kipuInk)
                                .contentTransition(.numericText())
                        }

                        ForEach(accounts) { account in
                            NavigationLink(value: account) {
                                AccountCard(account: account)
                            }
                            .buttonStyle(.plain)
                        }

                        Button {
                            showTransfer = true
                        } label: {
                            Label("Transferir", systemImage: "arrow.left.arrow.right")
                                .font(.kipuBody.weight(.semibold))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(Color.kipuGold)
                                .foregroundStyle(Color.kipuBg)
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                        SpendingChart()
                    }
                    .padding(24)
                }
            }
            .navigationBarHidden(true)
            .navigationDestination(for: Account.self) { account in
                AccountDetailView(account: account)
            }
            .sheet(isPresented: $showTransfer) {
                TransferView()
            }
        }
        .preferredColorScheme(.dark)
    }
}

struct AccountCard: View {
    let account: Account

    var body: some View {
        RoundedRectangle(cornerRadius: 22)
            .fill(
                LinearGradient(
                    colors: [Color(hex: 0x2A2F5C), Color(hex: 0x181B33)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 22)
                    .strokeBorder(Color.kipuLine, lineWidth: 1)
            )
            .overlay(alignment: .topLeading) {
                VStack(alignment: .leading, spacing: 6) {
                    Text(account.name)
                        .font(.kipuLabel)
                        .foregroundStyle(Color.kipuInkSoft)
                    Text(account.balance, format: .currency(code: "USD"))
                        .font(.kipuAmount(24))
                        .foregroundStyle(Color.kipuInk)
                }
                .padding(20)
            }
            .overlay(alignment: .bottomTrailing) {
                Text("•••• \(account.last4)")
                    .font(.kipuLabel)
                    .foregroundStyle(Color.kipuGold)
                    .padding(20)
            }
            .frame(height: 150)
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [Account.self, Movement.self], inMemory: true)
}
