
import SwiftUI

// ======================================================
// MARK: - 1) Favorite Plants — Card & List
// ======================================================

import SwiftUI

struct FavoritePlantCard: View {
    let e: FavoritePlantEntry
    
    var body: some View {
        VStack(spacing: 0) {
            // Romantic header with love-themed gradient
            VStack(spacing: 12) {
                HStack {
                    VStack(alignment: .leading, spacing: 6) {
                        HStack(spacing: 8) {
                            Text(e.commonName)
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            
                            Image(systemName: "heart.fill")
                                .foregroundColor(.white)
                                .font(.title3)
                        }
                        
                        Text(e.scientificName)
                            .font(.subheadline)
                            .italic()
                            .foregroundColor(.white.opacity(0.95))
                    }
                    
                    Spacer()
                    
                    // Multiple hearts for extra romance
                    HStack(spacing: 4) {
                        Image(systemName: "heart.fill")
                            .foregroundColor(.white.opacity(0.8))
                            .font(.caption)
                        Image(systemName: "heart.fill")
                            .foregroundColor(.white.opacity(0.9))
                            .font(.subheadline)
                        Image(systemName: "heart.fill")
                            .foregroundColor(.white)
                            .font(.title3)
                    }
                }
                
                // Romantic care chips
                HStack(spacing: 10) {
                    LovelyChip(text: "💕 \(e.careLevel)", color: .white.opacity(0.25))
                    LovelyChip(text: "☀️ \(e.lightNeeds)", color: .white.opacity(0.25))
                    Spacer()
                }
            }
            .padding(20)
            .background(
                LinearGradient(
                    colors: [
                        Color(red: 0.95, green: 0.2, blue: 0.5),
                        Color(red: 0.85, green: 0.15, blue: 0.65),
                        Color(red: 0.75, green: 0.25, blue: 0.75)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            
            // Content section with romantic styling
            VStack(alignment: .leading, spacing: 16) {
                // Image if available with heart overlay
                if let data = e.imageData {
                    ZStack {
                        DataImageView(data: data)
                            .frame(height: 160)
                            .frame(maxWidth: .infinity)
                            .clipped()
                            .background(Color.pink.opacity(0.1))
                        
                        // Romantic overlay
                        VStack {
                            Spacer()
                            HStack {
                                Spacer()
                                Image(systemName: "heart.circle.fill")
                                    .foregroundColor(.white)
                                    .font(.title2)
                                    .background(
                                        Circle()
                                            .fill(Color(red: 0.9, green: 0.3, blue: 0.5))
                                            .frame(width: 36, height: 36)
                                    )
                                    .padding(.trailing, 12)
                                    .padding(.bottom, 12)
                            }
                        }
                    }
                }
                
                // Romantic details section
                VStack(alignment: .leading, spacing: 12) {
                    // Special romantic variety section
                    HStack(spacing: 12) {
                        Image(systemName: "sparkles")
                            .foregroundColor(.pink)
                            .font(.title3)
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text("My Special Variety")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(.pink)
                            Text(e.varietyOrCultivar)
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .foregroundColor(.primary)
                        }
                        Spacer()
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.pink.opacity(0.08))
                    )
                    
                    LovelyDetailRow(icon: "heart.text.square.fill", title: "What Makes My Heart Flutter", value: e.symbolism, color: Color(red: 0.9, green: 0.3, blue: 0.5))
                    
                    LovelyDetailRow(icon: "heart.circle.fill", title: "Why I Fell in Love", value: e.personalMeaning, color: .red)
                    
                    // Care info in romantic style
                    HStack(spacing: 20) {
                        VStack(alignment: .leading, spacing: 6) {
                            HStack(spacing: 6) {
                                Image(systemName: "drop.heart.fill")
                                    .foregroundColor(.blue)
                                    .font(.caption)
                                Text("Water Love")
                                    .font(.caption)
                                    .fontWeight(.medium)
                                    .foregroundColor(.blue)
                            }
                            Text(e.waterNeeds)
                                .font(.caption)
                                .foregroundColor(.primary)
                        }
                        
                        VStack(alignment: .leading, spacing: 6) {
                            HStack(spacing: 6) {
                                Image(systemName: "sun.and.horizon.fill")
                                    .foregroundColor(.orange)
                                    .font(.caption)
                                Text("Season of Love")
                                    .font(.caption)
                                    .fontWeight(.medium)
                                    .foregroundColor(.orange)
                            }
                            Text(e.seasonality)
                                .font(.caption)
                                .foregroundColor(.primary)
                        }
                        Spacer()
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.gray.opacity(0.05))
                    )
                    
                    LovelyDetailRow(icon: "paintpalette.fill", title: "Colors & Fragrance of Love", value: "\(e.preferredColors) • \(e.scentNotes)", color: .purple)
                    
                    LovelyDetailRow(icon: "location.heart.fill", title: "Where Our Love Grows", value: e.regionOrClimate, color: .green)
                    
                    // Tags in romantic bubble style
                    if !e.tags.isEmpty {
                        HStack(spacing: 8) {
                            Image(systemName: "heart.rectangle.fill")
                                .foregroundColor(.pink)
                                .font(.caption)
                            
                            Text("#\(e.tags.replacingOccurrences(of: ",", with: " #"))")
                                .font(.caption)
                                .fontWeight(.medium)
                                .foregroundColor(.white)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(
                                    Capsule()
                                        .fill(
                                            LinearGradient(
                                                colors: [Color.pink, Color(red: 0.9, green: 0.3, blue: 0.5)],
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            )
                                        )
                                )
                        }
                    }
                    
                    // Love notes section
                    if !e.notes.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            HStack(spacing: 6) {
                                Image(systemName: "heart.text.square")
                                    .foregroundColor(.pink)
                                    .font(.caption)
                                Text("Love Notes")
                                    .font(.caption)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.pink)
                            }
                            
                            Text(e.notes)
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .padding(12)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color.pink.opacity(0.08))
                                )
                        }
                    }
                }
                .padding(20)
            }
        }
        .background(Color(.systemBackground))
        .cornerRadius(20)
        .shadow(color: Color.pink.opacity(0.15), radius: 12, x: 0, y: 6)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(
                    LinearGradient(
                        colors: [Color.pink.opacity(0.3), Color.clear],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        )
    }
}

struct LovelyChip: View {
    let text: String
    let color: Color
    
    var body: some View {
        Text(text)
            .font(.caption)
            .fontWeight(.semibold)
            .foregroundColor(.white)
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(
                Capsule()
                    .fill(color)
                    .overlay(
                        Capsule()
                            .stroke(Color.white.opacity(0.3), lineWidth: 1)
                    )
            )
    }
}

struct LovelyDetailRow: View {
    let icon: String
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .foregroundColor(color)
                    .font(.subheadline)
                
                Text(title)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(color)
            }
            
            Text(value)
                .font(.subheadline)
                .foregroundColor(.primary)
                .padding(.leading, 24)
        }
    }
}

struct FavoritePlantListView: View {
    @EnvironmentObject var manager: FavoritePlantManager
    @State private var showingAdd = false
    @State private var selected: FavoritePlantEntry?

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 20) {
                ForEach(manager.items) { item in
                    // CHANGE: Use Button instead of NavigationLink
                    Button {
                        selected = item
                        showingAdd = true
                    } label: {
                        FavoritePlantCard(e: item)
                    }
                    .buttonStyle(PlainButtonStyle())
                    .contextMenu {
                        Button(role: .destructive) {
                            if let index = manager.items.firstIndex(where: { $0.id == item.id }) {
                                manager.deleteItem(at: IndexSet(integer: index))
                            }
                        } label: {
                            Label("Remove from Favorites", systemImage: "heart.slash.fill")
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 12)
        }
        .background(
            LinearGradient(
                colors: [
                    Color(red: 0.99, green: 0.96, blue: 0.98),
                    Color(red: 0.97, green: 0.93, blue: 0.97),
                    Color(red: 0.98, green: 0.94, blue: 0.96)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        )
        // Remove these lines:
        // .navigationTitle("💕 My Plant Loves")
        // .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    selected = nil  // Clear selected for new entry
                    showingAdd = true
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "heart.fill")
                        Text("Find New Love")
                    }
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(
                        Capsule()
                            .fill(
                                LinearGradient(
                                    colors: [
                                        Color(red: 0.95, green: 0.2, blue: 0.5),
                                        Color(red: 0.85, green: 0.15, blue: 0.65)
                                    ],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .shadow(color: Color.pink.opacity(0.4), radius: 8, x: 0, y: 4)
                    )
                }
            }
        }
        .sheet(isPresented: $showingAdd) {
            AddEditFavoritePlantView(entryToEdit: selected)
                .environmentObject(manager)
        }
        .tint(Color(red: 0.9, green: 0.3, blue: 0.5))
    }
}

// ======================================================
// MARK: - 2) Gift Records — Card & List
// ======================================================
import SwiftUI

struct GiftRecordCard: View {
    let e: GiftRecordEntry
    
    var body: some View {
        VStack(spacing: 0) {
            // Romantic header with love-themed gradient
            VStack(spacing: 12) {
                HStack {
                    VStack(alignment: .leading, spacing: 6) {
                        HStack(spacing: 8) {
                            Text("\(e.direction == "Given" ? "💝" : "🎁") \(e.commonName)")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            
                            Image(systemName: e.direction == "Given" ? "heart.fill" : "heart.circle.fill")
                                .foregroundColor(.white)
                                .font(.title3)
                        }
                        
                        Text(e.scientificName)
                            .font(.subheadline)
                            .italic()
                            .foregroundColor(.white.opacity(0.95))
                    }
                    
                    Spacer()
                    
                    // Multiple hearts for extra romance
                    HStack(spacing: 4) {
                        Image(systemName: "heart.fill")
                            .foregroundColor(.white.opacity(0.8))
                            .font(.caption)
                        Image(systemName: "heart.fill")
                            .foregroundColor(.white.opacity(0.9))
                            .font(.subheadline)
                        Image(systemName: "heart.fill")
                            .foregroundColor(.white)
                            .font(.title3)
                    }
                }
                
                // Romantic info chips
                HStack(spacing: 10) {
                    LovelyGiftChip(text: "📅 \(e.date)", color: .white.opacity(0.25))
                    LovelyGiftChip(text: "🎉 \(e.occasion)", color: .white.opacity(0.25))
                    LovelyGiftChip(text: "✨ \(e.quantity)x", color: .white.opacity(0.25))
                    Spacer()
                }
            }
            .padding(20)
            .background(
                LinearGradient(
                    colors: [
                        Color(red: 0.95, green: 0.2, blue: 0.5),
                        Color(red: 0.85, green: 0.15, blue: 0.65),
                        Color(red: 0.75, green: 0.25, blue: 0.75)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            
            // Content section with romantic styling
            VStack(alignment: .leading, spacing: 16) {
                // Image if available with heart overlay
                if let data = e.imageData {
                    ZStack {
                        DataImageView(data: data)
                            .frame(height: 160)
                            .frame(maxWidth: .infinity)
                            .clipped()
                            .background(Color.pink.opacity(0.1))
                        
                        // Romantic overlay
                        VStack {
                            Spacer()
                            HStack {
                                Spacer()
                                Image(systemName: "gift.circle.fill")
                                    .foregroundColor(.white)
                                    .font(.title2)
                                    .background(
                                        Circle()
                                            .fill(Color(red: 0.9, green: 0.3, blue: 0.5))
                                            .frame(width: 36, height: 36)
                                    )
                                    .padding(.trailing, 12)
                                    .padding(.bottom, 12)
                            }
                        }
                    }
                }
                
                // Romantic details section
                VStack(alignment: .leading, spacing: 12) {
                    // Special arrangement section
                    HStack(spacing: 12) {
                        Image(systemName: "sparkles")
                            .foregroundColor(.pink)
                            .font(.title3)
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Gift Details")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(.pink)
                            Text("\(e.arrangementType) • \(e.colorPalette)")
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .foregroundColor(.primary)
                        }
                        Spacer()
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.pink.opacity(0.08))
                    )
                    
                    // People and love connection
                    LovelyGiftDetailRow(
                        icon: "heart.text.square.fill",
                        title: "Love Connection",
                        value: "\(e.fromName) → \(e.toName)",
                        color: Color(red: 0.9, green: 0.3, blue: 0.5)
                    )
                    
                    LovelyGiftDetailRow(
                        icon: "location.heart.fill",
                        title: "Special Place",
                        value: e.location,
                        color: .green
                    )
                    
                    LovelyGiftDetailRow(
                        icon: "text.quote",
                        title: "Love Message",
                        value: e.cardMessage,
                        color: .purple
                    )
                    
                    LovelyGiftDetailRow(
                        icon: "sparkles",
                        title: "What It Meant",
                        value: e.symbolism,
                        color: .orange
                    )
                    
                    // Special moment section
                    if !e.reactionOrMoment.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            HStack(spacing: 8) {
                                Image(systemName: "heart.circle")
                                    .foregroundColor(.red)
                                    .font(.subheadline)
                                
                                Text("That Special Moment")
                                    .font(.caption)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.red)
                            }
                            
                            Text(e.reactionOrMoment)
                                .font(.subheadline)
                                .foregroundColor(.primary)
                                .padding(.leading, 24)
                                .padding(.vertical, 8)
                                .padding(.horizontal, 12)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color.red.opacity(0.08))
                                )
                        }
                    }
                    
                    // Tags in romantic bubble style
                    if !e.tags.isEmpty {
                        HStack(spacing: 8) {
                            Image(systemName: "heart.rectangle.fill")
                                .foregroundColor(.pink)
                                .font(.caption)
                            
                            Text("#\(e.tags.replacingOccurrences(of: ",", with: " #"))")
                                .font(.caption)
                                .fontWeight(.medium)
                                .foregroundColor(.white)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(
                                    Capsule()
                                        .fill(
                                            LinearGradient(
                                                colors: [Color.pink, Color(red: 0.9, green: 0.3, blue: 0.5)],
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            )
                                        )
                                )
                        }
                    }
                    
                    // Love notes section
                    if !e.notes.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            HStack(spacing: 6) {
                                Image(systemName: "heart.text.square")
                                    .foregroundColor(.pink)
                                    .font(.caption)
                                Text("Memory Notes")
                                    .font(.caption)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.pink)
                            }
                            
                            Text(e.notes)
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .padding(12)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color.pink.opacity(0.08))
                                )
                        }
                    }
                    
                    // Created date in romantic style
                    HStack(spacing: 6) {
                        Image(systemName: "calendar.heart")
                            .foregroundColor(.pink.opacity(0.7))
                            .font(.caption2)
                        Text("Remembered on \(e.createdDate)")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                        Spacer()
                    }
                }
                .padding(20)
            }
        }
        .background(Color(.systemBackground))
        .cornerRadius(20)
        .shadow(color: Color.pink.opacity(0.15), radius: 12, x: 0, y: 6)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(
                    LinearGradient(
                        colors: [Color.pink.opacity(0.3), Color.clear],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        )
    }
}

struct LovelyGiftChip: View {
    let text: String
    let color: Color
    
    var body: some View {
        Text(text)
            .font(.caption)
            .fontWeight(.semibold)
            .foregroundColor(.white)
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(
                Capsule()
                    .fill(color)
                    .overlay(
                        Capsule()
                            .stroke(Color.white.opacity(0.3), lineWidth: 1)
                    )
            )
    }
}

struct LovelyGiftDetailRow: View {
    let icon: String
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .foregroundColor(color)
                    .font(.subheadline)
                
                Text(title)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(color)
            }
            
            Text(value)
                .font(.subheadline)
                .foregroundColor(.primary)
                .padding(.leading, 24)
        }
    }
}

struct GiftRecordListView: View {
    @EnvironmentObject var manager: GiftRecordManager
    @State private var showingAdd = false
    @State private var selected: GiftRecordEntry?

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 20) {
                ForEach(manager.items) { item in
                    // CHANGE: Use Button instead of NavigationLink
                    Button {
                        selected = item
                        showingAdd = true
                    } label: {
                        GiftRecordCard(e: item)
                    }
                    .buttonStyle(PlainButtonStyle())
                    .contextMenu {
                        Button(role: .destructive) {
                            if let index = manager.items.firstIndex(where: { $0.id == item.id }) {
                                manager.deleteItem(at: IndexSet(integer: index))
                            }
                        } label: {
                            Label("Remove Memory", systemImage: "heart.slash.fill")
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 12)
        }
        .background(
            LinearGradient(
                colors: [
                    Color(red: 0.99, green: 0.96, blue: 0.98),
                    Color(red: 0.97, green: 0.93, blue: 0.97),
                    Color(red: 0.98, green: 0.94, blue: 0.96)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        )
        // REMOVE THESE LINES:
        // .navigationTitle("💕 Gift Memories")
        // .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    selected = nil  // Clear selected for new entry
                    showingAdd = true
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "gift.fill")
                        Text("New Memory")
                    }
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(
                        Capsule()
                            .fill(
                                LinearGradient(
                                    colors: [
                                        Color(red: 0.95, green: 0.2, blue: 0.5),
                                        Color(red: 0.85, green: 0.15, blue: 0.65)
                                    ],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .shadow(color: Color.pink.opacity(0.4), radius: 8, x: 0, y: 4)
                    )
                }
            }
        }
        .sheet(isPresented: $showingAdd) {
            AddEditGiftRecordView(entryToEdit: selected)
                .environmentObject(manager)
        }
        .tint(Color(red: 0.9, green: 0.3, blue: 0.5))
    }
}


// ======================================================
// MARK: - 3) Garden Moments — Card & List
// ======================================================
import SwiftUI

struct GardenMomentCard: View {
    let e: GardenMomentEntry
    
    var body: some View {
        VStack(spacing: 0) {
            // Romantic header with love-themed gradient
            VStack(spacing: 12) {
                HStack {
                    VStack(alignment: .leading, spacing: 6) {
                        HStack(spacing: 8) {
                            Text("🌸 \(e.title)")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            
                            Image(systemName: "heart.fill")
                                .foregroundColor(.white)
                                .font(.title3)
                        }
                        
                        Text(e.moodOrFeeling)
                            .font(.subheadline)
                            .italic()
                            .foregroundColor(.white.opacity(0.95))
                    }
                    
                    Spacer()
                    
                    // Multiple hearts for extra romance
                    HStack(spacing: 4) {
//                        Image(systemImage: "heart.fill")
                        Image(systemName: "heart.fill")
                            .foregroundColor(.white.opacity(0.8))
                            .font(.caption)
                        Image(systemName: "heart.fill")
                            .foregroundColor(.white.opacity(0.9))
                            .font(.subheadline)
                        Image(systemName: "heart.fill")
                            .foregroundColor(.white)
                            .font(.title3)
                    }
                }
                
                // Romantic info chips
                HStack(spacing: 10) {
                    LovelyMomentChip(text: "📅 \(e.date)", color: .white.opacity(0.25))
                    LovelyMomentChip(text: "📍 \(e.location)", color: .white.opacity(0.25))
                    Spacer()
                }
            }
            .padding(20)
            .background(
                LinearGradient(
                    colors: [
                        Color(red: 0.95, green: 0.2, blue: 0.5),
                        Color(red: 0.85, green: 0.15, blue: 0.65),
                        Color(red: 0.75, green: 0.25, blue: 0.75)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            
            // Content section with romantic styling
            VStack(alignment: .leading, spacing: 16) {
                // Image if available with heart overlay
                if let data = e.imageData {
                    ZStack {
                        DataImageView(data: data)
                            .frame(height: 160)
                            .frame(maxWidth: .infinity)
                            .clipped()
                            .background(Color.pink.opacity(0.1))
                        
                        // Romantic overlay
                        VStack {
                            Spacer()
                            HStack {
                                Spacer()
                                Image(systemName: "camera.circle.fill")
                                    .foregroundColor(.white)
                                    .font(.title2)
                                    .background(
                                        Circle()
                                            .fill(Color(red: 0.9, green: 0.3, blue: 0.5))
                                            .frame(width: 36, height: 36)
                                    )
                                    .padding(.trailing, 12)
                                    .padding(.bottom, 12)
                            }
                        }
                    }
                }
                
                // Romantic details section
                VStack(alignment: .leading, spacing: 12) {
                    // Special moment description
                    HStack(spacing: 12) {
                        Image(systemName: "sparkles")
                            .foregroundColor(.pink)
                            .font(.title3)
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text("The Beautiful Moment")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(.pink)
                            Text(e.descriptionText)
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .foregroundColor(.primary)
                        }
                        Spacer()
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.pink.opacity(0.08))
                    )
                    
                    // Shared with someone special
                    if !e.withName.isEmpty {
                        LovelyMomentDetailRow(
                            icon: "heart.2.fill",
                            title: "Shared With My Love",
                            value: e.withName,
                            color: Color(red: 0.9, green: 0.3, blue: 0.5)
                        )
                    }
                    
                    LovelyMomentDetailRow(
                        icon: "leaf.circle.fill",
                        title: "Nature's Beauty",
                        value: e.plantsObserved,
                        color: .green
                    )
                    
                    // Weather and sounds in romantic style
                    HStack(spacing: 20) {
                        VStack(alignment: .leading, spacing: 6) {
                            HStack(spacing: 6) {
                                Image(systemName: "cloud.sun.rain.fill")
                                    .foregroundColor(.blue)
                                    .font(.caption)
                                Text("Perfect Weather")
                                    .font(.caption)
                                    .fontWeight(.medium)
                                    .foregroundColor(.blue)
                            }
                            Text(e.weatherOrSeason)
                                .font(.caption)
                                .foregroundColor(.primary)
                        }
                        
                        VStack(alignment: .leading, spacing: 6) {
                            HStack(spacing: 6) {
                                Image(systemName: "music.note")
                                    .foregroundColor(.purple)
                                    .font(.caption)
                                Text("Sweet Sounds")
                                    .font(.caption)
                                    .fontWeight(.medium)
                                    .foregroundColor(.purple)
                            }
                            Text(e.soundtrackOrSounds)
                                .font(.caption)
                                .foregroundColor(.primary)
                        }
                        Spacer()
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.gray.opacity(0.05))
                    )
                    
                    // Tags in romantic bubble style
                    if !e.tags.isEmpty {
                        HStack(spacing: 8) {
                            Image(systemName: "heart.rectangle.fill")
                                .foregroundColor(.pink)
                                .font(.caption)
                            
                            Text("#\(e.tags.replacingOccurrences(of: ",", with: " #"))")
                                .font(.caption)
                                .fontWeight(.medium)
                                .foregroundColor(.white)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(
                                    Capsule()
                                        .fill(
                                            LinearGradient(
                                                colors: [Color.pink, Color(red: 0.9, green: 0.3, blue: 0.5)],
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            )
                                        )
                                )
                        }
                    }
                    
                    // Love notes section
                    if !e.notes.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            HStack(spacing: 6) {
                                Image(systemName: "heart.text.square")
                                    .foregroundColor(.pink)
                                    .font(.caption)
                                Text("Cherished Thoughts")
                                    .font(.caption)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.pink)
                            }
                            
                            Text(e.notes)
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .padding(12)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color.pink.opacity(0.08))
                                )
                        }
                    }
                    
                    // Created date in romantic style
                    HStack(spacing: 6) {
                        Image(systemName: "calendar.heart")
                            .foregroundColor(.pink.opacity(0.7))
                            .font(.caption2)
                        Text("Captured on \(e.createdDate)")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                        Spacer()
                    }
                }
                .padding(20)
            }
        }
        .background(Color(.systemBackground))
        .cornerRadius(20)
        .shadow(color: Color.pink.opacity(0.15), radius: 12, x: 0, y: 6)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(
                    LinearGradient(
                        colors: [Color.pink.opacity(0.3), Color.clear],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        )
    }
}

struct LovelyMomentChip: View {
    let text: String
    let color: Color
    
    var body: some View {
        Text(text)
            .font(.caption)
            .fontWeight(.semibold)
            .foregroundColor(.white)
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(
                Capsule()
                    .fill(color)
                    .overlay(
                        Capsule()
                            .stroke(Color.white.opacity(0.3), lineWidth: 1)
                    )
            )
    }
}

struct LovelyMomentDetailRow: View {
    let icon: String
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .foregroundColor(color)
                    .font(.subheadline)
                
                Text(title)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(color)
            }
            
            Text(value)
                .font(.subheadline)
                .foregroundColor(.primary)
                .padding(.leading, 24)
        }
    }
}

struct GardenMomentListView: View {
    @EnvironmentObject var manager: GardenMomentManager
    @State private var showingAdd = false
    @State private var selected: GardenMomentEntry?

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 20) {
                ForEach(manager.items) { item in
                    // CHANGE: Use Button instead of NavigationLink
                    Button {
                        selected = item
                        showingAdd = true
                    } label: {
                        GardenMomentCard(e: item)
                    }
                    .buttonStyle(PlainButtonStyle())
                    .contextMenu {
                        Button(role: .destructive) {
                            if let index = manager.items.firstIndex(where: { $0.id == item.id }) {
                                manager.deleteItem(at: IndexSet(integer: index))
                            }
                        } label: {
                            Label("Remove Moment", systemImage: "heart.slash.fill")
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 12)
        }
        .background(
            LinearGradient(
                colors: [
                    Color(red: 0.99, green: 0.96, blue: 0.98),
                    Color(red: 0.97, green: 0.93, blue: 0.97),
                    Color(red: 0.98, green: 0.94, blue: 0.96)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        )
        // REMOVE THESE LINES:
        // .navigationTitle("💕 Garden Romance")
        // .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    selected = nil  // Clear selected for new entry
                    showingAdd = true
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "camera.fill")
                        Text("Capture Moment")
                    }
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(
                        Capsule()
                            .fill(
                                LinearGradient(
                                    colors: [
                                        Color(red: 0.95, green: 0.2, blue: 0.5),
                                        Color(red: 0.85, green: 0.15, blue: 0.65)
                                    ],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .shadow(color: Color.pink.opacity(0.4), radius: 8, x: 0, y: 4)
                    )
                }
            }
        }
        .sheet(isPresented: $showingAdd) {
            AddEditGardenMomentView(entryToEdit: selected)
                .environmentObject(manager)
        }
        .tint(Color(red: 0.9, green: 0.3, blue: 0.5))
    }
}

// ======================================================
// MARK: - 4) Future Blooms — Card & List
// ======================================================
import SwiftUI

struct FutureBloomCard: View {
    let e: FutureBloomEntry
    
    var body: some View {
        VStack(spacing: 0) {
            // Romantic header with love-themed gradient
            VStack(spacing: 12) {
                HStack {
                    VStack(alignment: .leading, spacing: 6) {
                        HStack(spacing: 8) {
                            Text("🌱 \(e.planTitle)")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            
                            Image(systemName: statusIcon(for: e.status))
                                .foregroundColor(.white)
                                .font(.title3)
                        }
                        
                        Text(e.targetSeason)
                            .font(.subheadline)
                            .italic()
                            .foregroundColor(.white.opacity(0.95))
                    }
                    
                    Spacer()
                    
                    // Multiple hearts for extra romance
                    HStack(spacing: 4) {
                        Image(systemName: "heart.fill")
                            .foregroundColor(.white.opacity(0.8))
                            .font(.caption)
                        Image(systemName: "heart.fill")
                            .foregroundColor(.white.opacity(0.9))
                            .font(.subheadline)
                        Image(systemName: "heart.fill")
                            .foregroundColor(.white)
                            .font(.title3)
                    }
                }
                
                // Romantic info chips
                HStack(spacing: 10) {
                    LovelyBloomChip(text: "📅 \(e.targetDate)", color: .white.opacity(0.25))
                    LovelyBloomChip(text: statusEmoji(for: e.status), color: .white.opacity(0.25))
                    Spacer()
                }
            }
            .padding(20)
            .background(
                LinearGradient(
                    colors: [
                        Color(red: 0.95, green: 0.2, blue: 0.5),
                        Color(red: 0.85, green: 0.15, blue: 0.65),
                        Color(red: 0.75, green: 0.25, blue: 0.75)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            
            // Content section with romantic styling
            VStack(alignment: .leading, spacing: 16) {
                // Image if available with heart overlay
                if let data = e.imageData {
                    ZStack {
                        DataImageView(data: data)
                            .frame(height: 160)
                            .frame(maxWidth: .infinity)
                            .clipped()
                            .background(Color.pink.opacity(0.1))
                        
                        // Romantic overlay
                        VStack {
                            Spacer()
                            HStack {
                                Spacer()
                                Image(systemName: "photo.circle.fill")
                                    .foregroundColor(.white)
                                    .font(.title2)
                                    .background(
                                        Circle()
                                            .fill(Color(red: 0.9, green: 0.3, blue: 0.5))
                                            .frame(width: 36, height: 36)
                                    )
                                    .padding(.trailing, 12)
                                    .padding(.bottom, 12)
                            }
                        }
                    }
                }
                
                // Romantic details section
                VStack(alignment: .leading, spacing: 12) {
                    // Dream garden plants
                    HStack(spacing: 12) {
                        Image(systemName: "sparkles")
                            .foregroundColor(.pink)
                            .font(.title3)
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Our Dream Garden")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(.pink)
                            Text(e.plantsList)
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .foregroundColor(.primary)
                        }
                        Spacer()
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.pink.opacity(0.08))
                    )
                    
                    LovelyBloomDetailRow(
                        icon: "location.heart.fill",
                        title: "Where Love Will Bloom",
                        value: e.gardenLocation,
                        color: .green
                    )
                    
                    LovelyBloomDetailRow(
                        icon: "heart.rectangle.fill",
                        title: "Our Vision",
                        value: e.layoutOrDesignIdea,
                        color: Color(red: 0.9, green: 0.3, blue: 0.5)
                    )
                    
                    LovelyBloomDetailRow(
                        icon: "creditcard.and.123",
                        title: "Investment in Love",
                        value: e.budgetEstimate,
                        color: .purple
                    )
                    
                    // Progress and partnership section
                    if !e.partnerRoles.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            HStack(spacing: 8) {
                                Image(systemName: "heart.2.fill")
                                    .foregroundColor(.red)
                                    .font(.subheadline)
                                
                                Text("Partnership in Bloom")
                                    .font(.caption)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.red)
                            }
                            
                            Text(e.partnerRoles)
                                .font(.subheadline)
                                .foregroundColor(.primary)
                                .padding(.leading, 24)
                                .padding(.vertical, 8)
                                .padding(.horizontal, 12)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color.red.opacity(0.08))
                                )
                        }
                    }
                    
                    // Suppliers and tools in romantic style
                    HStack(spacing: 20) {
                        VStack(alignment: .leading, spacing: 6) {
                            HStack(spacing: 6) {
                                Image(systemName: "cart.fill")
                                    .foregroundColor(.blue)
                                    .font(.caption)
                                Text("Where to Shop")
                                    .font(.caption)
                                    .fontWeight(.medium)
                                    .foregroundColor(.blue)
                            }
                            Text(e.suppliersOrNurseries)
                                .font(.caption)
                                .foregroundColor(.primary)
                        }
                        
                        VStack(alignment: .leading, spacing: 6) {
                            HStack(spacing: 6) {
                                Image(systemName: "hammer.fill")
                                    .foregroundColor(.orange)
                                    .font(.caption)
                                Text("Love Tools")
                                    .font(.caption)
                                    .fontWeight(.medium)
                                    .foregroundColor(.orange)
                            }
                            Text(e.toolsOrMaterials)
                                .font(.caption)
                                .foregroundColor(.primary)
                        }
                        Spacer()
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.gray.opacity(0.05))
                    )
                    
                    // Milestones section
                    if !e.milestones.isEmpty {
                        LovelyBloomDetailRow(
                            icon: "checklist",
                            title: "Journey to Bloom",
                            value: e.milestones,
                            color: .indigo
                        )
                    }
                    
                    // Tags in romantic bubble style
                    if !e.tags.isEmpty {
                        HStack(spacing: 8) {
                            Image(systemName: "heart.rectangle.fill")
                                .foregroundColor(.pink)
                                .font(.caption)
                            
                            Text("#\(e.tags.replacingOccurrences(of: ",", with: " #"))")
                                .font(.caption)
                                .fontWeight(.medium)
                                .foregroundColor(.white)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(
                                    Capsule()
                                        .fill(
                                            LinearGradient(
                                                colors: [Color.pink, Color(red: 0.9, green: 0.3, blue: 0.5)],
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            )
                                        )
                                )
                        }
                    }
                    
                    // Love notes section
                    if !e.notes.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            HStack(spacing: 6) {
                                Image(systemName: "heart.text.square")
                                    .foregroundColor(.pink)
                                    .font(.caption)
                                Text("Dream Notes")
                                    .font(.caption)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.pink)
                            }
                            
                            Text(e.notes)
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .padding(12)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color.pink.opacity(0.08))
                                )
                        }
                    }
                    
                    // Created date in romantic style
                    HStack(spacing: 6) {
                        Image(systemName: "calendar.heart")
                            .foregroundColor(.pink.opacity(0.7))
                            .font(.caption2)
                        Text("Dream started on \(e.createdDate)")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                        Spacer()
                    }
                }
                .padding(20)
            }
        }
        .background(Color(.systemBackground))
        .cornerRadius(20)
        .shadow(color: Color.pink.opacity(0.15), radius: 12, x: 0, y: 6)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(
                    LinearGradient(
                        colors: [Color.pink.opacity(0.3), Color.clear],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        )
    }
    
    private func statusIcon(for status: String) -> String {
        switch status.lowercased() {
        case "pending": return "clock.heart"
        case "in-progress": return "heart.fill"
        case "blooming": return "heart.circle.fill"
        default: return "heart.fill"
        }
    }
    
    private func statusEmoji(for status: String) -> String {
        switch status.lowercased() {
        case "pending": return "⏳ \(status)"
        case "in-progress": return "🌱 \(status)"
        case "blooming": return "🌸 \(status)"
        default: return "💕 \(status)"
        }
    }
}

struct LovelyBloomChip: View {
    let text: String
    let color: Color
    
    var body: some View {
        Text(text)
            .font(.caption)
            .fontWeight(.semibold)
            .foregroundColor(.white)
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(
                Capsule()
                    .fill(color)
                    .overlay(
                        Capsule()
                            .stroke(Color.white.opacity(0.3), lineWidth: 1)
                    )
            )
    }
}

struct LovelyBloomDetailRow: View {
    let icon: String
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .foregroundColor(color)
                    .font(.subheadline)
                
                Text(title)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(color)
            }
            
            Text(value)
                .font(.subheadline)
                .foregroundColor(.primary)
                .padding(.leading, 24)
        }
    }
}

struct FutureBloomListView: View {
    @EnvironmentObject var manager: FutureBloomManager
    @State private var showingAdd = false
    @State private var selected: FutureBloomEntry?

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 20) {
                ForEach(manager.items) { item in
                    // CHANGE: Use Button instead of NavigationLink
                    Button {
                        selected = item
                        showingAdd = true
                    } label: {
                        FutureBloomCard(e: item)
                    }
                    .buttonStyle(PlainButtonStyle())
                    .contextMenu {
                        Button(role: .destructive) {
                            if let index = manager.items.firstIndex(where: { $0.id == item.id }) {
                                manager.deleteItem(at: IndexSet(integer: index))
                            }
                        } label: {
                            Label("Remove Dream", systemImage: "heart.slash.fill")
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 12)
        }
        .background(
            LinearGradient(
                colors: [
                    Color(red: 0.99, green: 0.96, blue: 0.98),
                    Color(red: 0.97, green: 0.93, blue: 0.97),
                    Color(red: 0.98, green: 0.94, blue: 0.96)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        )
        // REMOVE THESE LINES:
        // .navigationTitle("💕 Future Love Gardens")
        // .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    selected = nil  // Clear selected for new entry
                    showingAdd = true
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "seedling")
                        Text("Dream New Garden")
                    }
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(
                        Capsule()
                            .fill(
                                LinearGradient(
                                    colors: [
                                        Color(red: 0.95, green: 0.2, blue: 0.5),
                                        Color(red: 0.85, green: 0.15, blue: 0.65)
                                    ],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .shadow(color: Color.pink.opacity(0.4), radius: 8, x: 0, y: 4)
                    )
                }
            }
        }
        .sheet(isPresented: $showingAdd) {
            AddEditFutureBloomView(entryToEdit: selected)
                .environmentObject(manager)
        }
        .tint(Color(red: 0.9, green: 0.3, blue: 0.5))
    }
}
