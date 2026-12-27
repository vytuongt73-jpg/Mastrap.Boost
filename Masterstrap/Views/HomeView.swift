import SwiftUI

struct HomeView: View {
    @EnvironmentObject var vm: AppViewModel
    @State private var showAdd = false

    var body: some View {
        NavigationStack {
            List {
                if vm.filtered.isEmpty {
                    ContentUnavailableView(
                        "Chưa có mục nào",
                        systemImage: "tray",
                        description: Text("Nhấn + để thêm mục đầu tiên")
                    )
                } else {
                    ForEach(vm.filtered) { item in
                        NavigationLink(value: item) {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(item.title).font(.headline)
                                    if !item.detail.isEmpty {
                                        Text(item.detail)
                                            .font(.subheadline)
                                            .foregroundStyle(.secondary)
                                            .lineLimit(1)
                                    }
                                }
                                Spacer()
                                if item.isFavorite {
                                    Image(systemName: "star.fill")
                                        .foregroundStyle(.yellow)
                                }
                            }
                        }
                        .swipeActions {
                            Button(role: .destructive) {
                                if let idx = vm.items.firstIndex(where: { $0.id == item.id }) {
                                    vm.delete(at: IndexSet(integer: idx), in: vm.items)
                                }
                            } label: {
                                Label("Xoá", systemImage: "trash")
                            }
                            Button {
                                vm.toggleFavorite(item)
                            } label: {
                                Label("Yêu thích", systemImage: "star")
                            }
                            .tint(.yellow)
                        }
                    }
                }
            }
            .searchable(text: $vm.query, prompt: "Tìm kiếm")
            .navigationTitle("Masterstrap")
            .navigationDestination(for: Item.self) { item in
                DetailView(item: item)
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAdd = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAdd) {
                AddItemView()
            }
        }
    }
}

struct AddItemView: View {
    @EnvironmentObject var vm: AppViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var title = ""
    @State private var detail = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Tiêu đề") {
                    TextField("Nhập tiêu đề...", text: $title)
                }
                Section("Chi tiết") {
                    TextField("Nhập chi tiết...", text: $detail, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("Thêm mục mới")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Huỷ") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Lưu") {
                        vm.add(title: title, detail: detail)
                        dismiss()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }
}
