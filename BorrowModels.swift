import Foundation

enum ItemCategory: String, CaseIterable, Codable, Identifiable {
    case books = "Books"
    case electronics = "Electronics"
    case sports = "Sports"
    case others = "Others"

    var id: String { rawValue }

    var iconName: String {
        switch self {
        case .books:
            return "book.closed.fill"
        case .electronics:
            return "laptopcomputer"
        case .sports:
            return "sportscourt.fill"
        case .others:
            return "square.grid.2x2.fill"
        }
    }
}

struct BorrowItem: Identifiable, Codable, Equatable {
    var id: UUID = UUID()
    var name: String
    var description: String
    var pricePerDay: Double
    var category: ItemCategory
    var ownerName: String
    var iconName: String
    var imageData: Data?
    var isAvailable: Bool = true
    var isBorrowedByCurrentUser: Bool = false
}

enum RequestStatus: String, Codable, CaseIterable {
    case pending = "Pending"
    case accepted = "Accepted"
    case rejected = "Rejected"
}

struct BorrowRequest: Identifiable, Codable, Equatable {
    var id: UUID = UUID()
    var itemID: UUID
    var itemName: String
    var itemIconName: String
    var requesterName: String
    var ownerName: String
    var days: Int
    var note: String
    var status: RequestStatus
    var isIncoming: Bool
    var createdAt: Date = Date()
}

struct UserProfile: Codable, Equatable {
    var name: String
    var username: String
    var bio: String
    var location: String
}
