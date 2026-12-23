import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var store: BorrowStore
    @Binding var selectedTab: Int

    @State private var searchText: String = ""
    @State private var selectedCategory: ItemCategory? = nil

    private var displayedItems: [BorrowItem] {
        store.filteredItems(searchText: searchText, category: selectedCategory, availableOnly: true)
    }

    private let gridColumns = [
        GridItem(.flexible(), spacing: 14),
        GridItem(.flexible(), spacing: 14)
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    headerBanner
                    SearchBarView(text: $searchText)
                    categoriesSection
                    availableItemsSection
                }
                .padding()
            }
            .background(Color.white)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    HStack(spacing: 8) {
                        Image(systemName: "hands.sparkles.fill")
                            .foregroundStyle(BorrowTheme.primaryPurple)
                        Text("BorrowBuddy")
                            .font(.title3.weight(.bold))
                            .foregroundStyle(BorrowTheme.primaryPurple)
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        selectedTab = 2
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title3)
                            .foregroundStyle(BorrowTheme.primaryPurple)
                    }
                }
            }
        }
    }

    private var headerBanner: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Welcome back, \(store.profile.name.components(separatedBy: " ").first ?? store.profile.name)!")
                .font(.title2.weight(.bold))
                .foregroundStyle(.primary)

            Text("Borrow everyday essentials or lend items you aren't using today.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(BorrowTheme.softPurple)
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }

    private var categoriesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Categories")
                    .font(.headline)
                Spacer()
                if selectedCategory != nil {
                    Button("Show All") {
                        selectedCategory = nil
                    }
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(BorrowTheme.primaryPurple)
                }
            }

            LazyVGrid(columns: gridColumns, spacing: 12) {
                ForEach(ItemCategory.allCases) { category in
                    let isSelected = selectedCategory == category
                    Button {
                        selectedCategory = isSelected ? nil : category
                    } label: {
                        HStack(spacing: 10) {
                            Image(systemName: category.iconName)
                                .font(.title3)
                                .frame(width: 36, height: 36)
                                .foregroundStyle(isSelected ? BorrowTheme.primaryPurple : .white)
                                .background(isSelected ? Color.white : BorrowTheme.primaryPurple)
                                .clipShape(RoundedRectangle(cornerRadius: 10))

                            Text(category.rawValue)
                                .font(.subheadline.weight(.semibold))
                                .foregroundStyle(isSelected ? .white : .primary)

                            Spacer()
                        }
                        .padding(10)
                        .background(isSelected ? BorrowTheme.primaryPurple : Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(BorrowTheme.primaryPurple.opacity(0.18), lineWidth: 1)
                        )
                        .shadow(color: Color.black.opacity(0.03), radius: 5, x: 0, y: 2)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private var availableItemsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(selectedCategory == nil ? "Available Items" : "\(selectedCategory!.rawValue) Available")
                    .font(.headline)
                Spacer()
                Button("See All") {
                    selectedTab = 1
                }
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(BorrowTheme.primaryPurple)
            }

            if displayedItems.isEmpty {
                VStack(spacing: 10) {
                    Image(systemName: "tray")
                        .font(.largeTitle)
                        .foregroundStyle(BorrowTheme.primaryPurple.opacity(0.6))
                    Text("No available items match your search.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 30)
                .background(BorrowTheme.softPurple.opacity(0.45))
                .clipShape(RoundedRectangle(cornerRadius: 16))
            } else {
                LazyVGrid(columns: gridColumns, spacing: 14) {
                    ForEach(displayedItems) { item in
                        NavigationLink {
                            ItemDetailView(item: item)
                        } label: {
                            ItemCardView(item: item)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }
}

#Preview {
    HomeView(selectedTab: .constant(0))
        .environmentObject(BorrowStore())
}
