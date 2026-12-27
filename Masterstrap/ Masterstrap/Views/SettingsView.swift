import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var vm: AppViewModel
    @State private var showReset = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Dữ liệu") {
                    HStack {
                        Text("Tổng số mục")
                        Spacer()
                        Text("\(vm.items.count)").foregroundStyle(.secondary)
                    }
                    Button("Xoá toàn bộ dữ liệu", role: .destructive) {
                        showReset = true
                    }
                }
                Section("Về app") {
                    HStack {
                        Text("Phiên bản")
                        Spacer()
                        Text("1.0.0").foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("Cài đặt")
            .confirmationDialog("Xoá toàn bộ dữ liệu?", isPresented: $showReset) {
                Button("Xoá", role: .destructive) { vm.reset() }
                Button("Huỷ", role: .cancel) {}
            }
        }
    }
}
