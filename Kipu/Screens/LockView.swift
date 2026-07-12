import SwiftUI
import LocalAuthentication

struct LockView: View {
    let onUnlock: () -> Void
    @State private var failed = false

    var body: some View {
        ZStack {
            Color.kipuBg.ignoresSafeArea()

            VStack(spacing: 20) {
                Spacer()
                Image(systemName: "lock.circle.fill")
                    .font(.system(size: 72))
                    .foregroundStyle(Color.kipuGold)
                Text("Kipu")
                    .font(.kipuTitle)
                    .foregroundStyle(Color.kipuInk)
                Text("Tu dinero, protegido")
                    .font(.kipuBody)
                    .foregroundStyle(Color.kipuInkSoft)
                Spacer()

                if failed {
                    Button(action: authenticate) {
                        Label("Reintentar con Face ID", systemImage: "faceid")
                            .font(.kipuBody.weight(.semibold))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(Color.kipuGold)
                            .foregroundStyle(Color.kipuBg)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 24)
                }
            }
        }
        .preferredColorScheme(.dark)
        .onAppear(perform: authenticate)
    }

    private func authenticate() {
        failed = false
        let context = LAContext()
        context.localizedReason = "Desbloquea tu wallet"

        var policyError: NSError?
        // .deviceOwnerAuthentication = Face ID con fallback a código del equipo.
        guard context.canEvaluatePolicy(.deviceOwnerAuthentication, error: &policyError) else {
            // Simulador sin biometría configurada: no bloqueamos el demo.
            onUnlock()
            return
        }

        context.evaluatePolicy(.deviceOwnerAuthentication, localizedReason: "Desbloquea tu wallet") { success, _ in
            DispatchQueue.main.async {
                if success {
                    onUnlock()
                } else {
                    failed = true
                }
            }
        }
    }
}
