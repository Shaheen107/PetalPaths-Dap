import SwiftUI

struct ContentView: View {
    @StateObject private var favoriteManager = FavoritePlantManager()
    @StateObject private var giftManager     = GiftRecordManager()
    @StateObject private var momentManager   = GardenMomentManager()
    @StateObject private var bloomManager    = FutureBloomManager()
    
    @State private var selectedView: SelectedView? = nil
    @State private var showingProfile = false
    
    enum SelectedView: Identifiable {
        case favorites, gifts, moments, futureBooms
        
        var id: Int {
            switch self {
            case .favorites: return 0
            case .gifts: return 1
            case .moments: return 2
            case .futureBooms: return 3
            }
        }
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Romantic background
                LinearGradient(
                    colors: [
                        Color(red: 0.98, green: 0.94, blue: 0.96),
                        Color(red: 0.94, green: 0.90, blue: 0.97),
                        Color(red: 0.96, green: 0.92, blue: 0.94)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                // Floating hearts animation
                FloatingHeartsBackground()
                
                ScrollView {
                    VStack(spacing: 0) {
                        // Romantic header
                        headerView
                        
                        // Main dashboard cards
                        LazyVStack(spacing: 20) {
                            // Row 1: Favorites & Gifts
                            HStack(spacing: 16) {
                                DatingCard(
                                    title: "My Favorites",
                                    subtitle: "Beloved flowers & plants",
                                    description: "Your heart's garden collection",
                                    icon: "leaf.fill",
                                    gradient: [Color.green.opacity(0.8), Color.mint],
                                    action: { selectedView = .favorites }
                                )
                                
                                DatingCard(
                                    title: "Love Gifts",
                                    subtitle: "Romantic memories",
                                    description: "Every gift tells a story",
                                    icon: "gift.fill",
                                    gradient: [Color(red: 0.9, green: 0.3, blue: 0.5), Color.pink],
                                    action: { selectedView = .gifts }
                                )
                            }
                            
                            // Row 2: Moments & Future Blooms
                            HStack(spacing: 16) {
                                DatingCard(
                                    title: "Garden Moments",
                                    subtitle: "Special times together",
                                    description: "Captured memories in time",
                                    icon: "sun.max.fill",
                                    gradient: [Color.orange.opacity(0.8), Color.yellow.opacity(0.7)],
                                    action: { selectedView = .moments }
                                )
                                
                                DatingCard(
                                    title: "Future Blooms",
                                    subtitle: "Dreams to grow",
                                    description: "What love will cultivate",
                                    icon: "sprinkler.and.droplets.fill",
                                    gradient: [Color.blue.opacity(0.7), Color.cyan.opacity(0.6)],
                                    action: { selectedView = .futureBooms }
                                )
                            }
                            
                            // Romance stats card
                            romanceStatsCard
                            
                            // Quote of love section
                            loveQuoteCard
                            
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 30)
                        .padding(.bottom, 100)
                    }
                }
            }
        }
        .fullScreenCover(item: $selectedView) { view in
            destinationView(for: view)
        }
        .sheet(isPresented: $showingProfile) {
            ProfileView()
        }
    }
    
    @ViewBuilder
    private func destinationView(for view: SelectedView) -> some View {
        switch view {
        case .favorites:
            NavigationView {
                FavoritePlantListView()
                    .environmentObject(favoriteManager)
                    .navigationTitle("💕 My Plant Loves")
                    .navigationBarTitleDisplayMode(.large)
                    .toolbar {
                        ToolbarItem(placement: .navigationBarLeading) {
                            Button("Back") {
                                selectedView = nil
                            }
                            .foregroundColor(.pink)
                            .fontWeight(.semibold)
                        }
                    }
            }
        case .gifts:
            NavigationView {
                GiftRecordListView()
                    .environmentObject(giftManager)
                    .navigationTitle("Love Gifts")
                    .navigationBarTitleDisplayMode(.large)
                    .toolbar {
                        ToolbarItem(placement: .navigationBarLeading) {
                            Button("Back") {
                                selectedView = nil
                            }
                            .foregroundColor(.pink)
                            .fontWeight(.semibold)
                        }
                    }
            }
        case .moments:
            NavigationView {
                GardenMomentListView()
                    .environmentObject(momentManager)
                    .navigationTitle("Garden Moments")
                    .navigationBarTitleDisplayMode(.large)
                    .toolbar {
                        ToolbarItem(placement: .navigationBarLeading) {
                            Button("Back") {
                                selectedView = nil
                            }
                            .foregroundColor(.pink)
                            .fontWeight(.semibold)
                        }
                    }
            }
        case .futureBooms:
            NavigationView {
                FutureBloomListView()
                    .environmentObject(bloomManager)
                    .navigationTitle("Future Blooms")
                    .navigationBarTitleDisplayMode(.large)
                    .toolbar {
                        ToolbarItem(placement: .navigationBarLeading) {
                            Button("Back") {
                                selectedView = nil
                            }
                            .foregroundColor(.pink)
                            .fontWeight(.semibold)
                        }
                    }
            }
        }
    }
    
    private var headerView: some View {
        VStack(spacing: 20) {
            HStack {
                VStack(alignment: .leading, spacing: 8) {
                    HStack(spacing: 12) {
                        ZStack {
                            Circle()
                                .fill(Color.white.opacity(0.2))
                                .frame(width: 50, height: 50)
                            
                            Image(systemName: "heart.fill")
                                .foregroundColor(.white)
                                .font(.title2)
                        }
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Love Garden")
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            
                            Text("Where memories bloom forever")
                                .font(.subheadline)
                                .foregroundColor(.white.opacity(0.9))
                                .italic()
                        }
                    }
                }
                
                Spacer()
                
                Button(action: { showingProfile = true }) {
                    ZStack {
                        Circle()
                            .fill(Color.white.opacity(0.2))
                            .frame(width: 45, height: 45)
                        
                        Image(systemName: "person.crop.circle.fill")
                            .foregroundColor(.white)
                            .font(.title2)
                    }
                }
            }
            
            // Welcome message
            VStack(spacing: 8) {
                Text("Choose Your Journey")
                    .font(.headline)
                    .foregroundColor(.white)
                
                HStack(spacing: 6) {
                    Image(systemName: "heart.fill")
                        .foregroundColor(.white.opacity(0.8))
                        .font(.caption)
                    
                    Text("Every tap opens a new chapter of love")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.9))
                        .multilineTextAlignment(.center)
                    
                    Image(systemName: "heart.fill")
                        .foregroundColor(.white.opacity(0.8))
                        .font(.caption)
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 30)
        .background(
            ZStack {
                LinearGradient(
                    colors: [
                        Color(red: 0.95, green: 0.2, blue: 0.5),
                        Color(red: 0.85, green: 0.25, blue: 0.65),
                        Color(red: 0.75, green: 0.3, blue: 0.75)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                
                // Romantic pattern overlay
                VStack(spacing: 40) {
                    HStack(spacing: 60) {
                        Image(systemName: "heart.fill")
                            .foregroundColor(.white.opacity(0.1))
                            .font(.title)
                        Image(systemName: "heart.fill")
                            .foregroundColor(.white.opacity(0.08))
                            .font(.title2)
                        Image(systemName: "heart.fill")
                            .foregroundColor(.white.opacity(0.12))
                            .font(.title3)
                    }
                    .offset(x: -50, y: -20)
                    
                    HStack(spacing: 80) {
                        Image(systemName: "heart.fill")
                            .foregroundColor(.white.opacity(0.08))
                            .font(.title3)
                        Image(systemName: "heart.fill")
                            .foregroundColor(.white.opacity(0.1))
                            .font(.title2)
                    }
                    .offset(x: 40, y: 10)
                }
            }
        )
    }
    
    private var romanceStatsCard: some View {
        VStack(spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Your Love Story")
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    Text("Beautiful moments captured")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .italic()
                }
                
                Spacer()
                
                Image(systemName: "chart.line.uptrend.xyaxis")
                    .foregroundColor(.pink)
                    .font(.title2)
            }
            
            HStack(spacing: 20) {
                StatBubble(icon: "heart.fill", value: "247", label: "Love Points", color: .red)
                StatBubble(icon: "gift.fill", value: "23", label: "Gifts", color: .pink)
                StatBubble(icon: "leaf.fill", value: "15", label: "Plants", color: .green)
                StatBubble(icon: "camera.fill", value: "89", label: "Moments", color: .orange)
            }
        }
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(Color.white.opacity(0.9))
                .shadow(color: Color.pink.opacity(0.15), radius: 20, x: 0, y: 10)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 24)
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
    
    private var loveQuoteCard: some View {
        VStack(spacing: 12) {
            Image(systemName: "quote.closing")
                .foregroundColor(.pink.opacity(0.7))
                .font(.title2)
            
            Text("Love is like a beautiful flower which I may not touch, but whose fragrance makes the garden a place of delight just the same.")
                .font(.subheadline)
                .foregroundColor(.primary)
                .multilineTextAlignment(.center)
                .italic()
                .lineSpacing(4)
            
            Text("- Helen Keller")
                .font(.caption)
                .foregroundColor(.secondary)
                .fontWeight(.medium)
        }
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        colors: [
                            Color.pink.opacity(0.1),
                            Color.purple.opacity(0.08)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.pink.opacity(0.2), lineWidth: 1)
        )
    }
}

struct DatingCard: View {
    let title: String
    let subtitle: String
    let description: String
    let icon: String
    let gradient: [Color]
    let action: () -> Void
    
    @State private var isPressed = false
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 16) {
                // Icon circle
                ZStack {
                    Circle()
                        .fill(Color.white.opacity(0.25))
                        .frame(width: 60, height: 60)
                    
                    Image(systemName: icon)
                        .foregroundColor(.white)
                        .font(.title2)
                        .fontWeight(.semibold)
                }
                
                VStack(spacing: 8) {
                    Text(title)
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                    
                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.9))
                        .multilineTextAlignment(.center)
                    
                    Text(description)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))
                        .multilineTextAlignment(.center)
                        .italic()
                        .lineSpacing(2)
                }
                
                // Decorative hearts
                HStack(spacing: 4) {
                    ForEach(0..<3, id: \.self) { i in
                        Image(systemName: "heart.fill")
                            .foregroundColor(.white.opacity(0.4 + Double(i) * 0.15))
                            .font(.caption2)
                    }
                }
            }
            .padding(20)
            .frame(maxWidth: .infinity)
            .frame(height: 200)
            .background(
                RoundedRectangle(cornerRadius: 24)
                    .fill(
                        LinearGradient(
                            colors: gradient,
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 24)
                    .stroke(Color.white.opacity(0.3), lineWidth: 1)
            )
            .shadow(color: gradient.first?.opacity(0.3) ?? Color.clear, radius: isPressed ? 8 : 15, x: 0, y: isPressed ? 4 : 8)
            .scaleEffect(isPressed ? 0.96 : 1.0)
        }
        .buttonStyle(PlainButtonStyle())
        .onTapGesture {
            withAnimation(.easeInOut(duration: 0.1)) {
                isPressed = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation(.easeInOut(duration: 0.1)) {
                    isPressed = false
                }
            }
            action()
        }
    }
}

struct StatBubble: View {
    let icon: String
    let value: String
    let label: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(color.opacity(0.15))
                    .frame(width: 40, height: 40)
                
                Image(systemName: icon)
                    .foregroundColor(color)
                    .font(.subheadline)
                    .fontWeight(.semibold)
            }
            
            VStack(spacing: 2) {
                Text(value)
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
                
                Text(label)
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
        }
    }
}

struct FloatingHeartsBackground: View {
    @State private var animate = false
    
    var body: some View {
        ZStack {
            ForEach(0..<8, id: \.self) { i in
                Image(systemName: "heart.fill")
                    .foregroundColor(Color.pink.opacity(0.05))
                    .font(.system(size: CGFloat.random(in: 20...40)))
                    .position(
                        x: CGFloat.random(in: 50...350),
                        y: animate ? CGFloat.random(in: 100...800) : CGFloat.random(in: 200...900)
                    )
                    .animation(
                        Animation.easeInOut(duration: Double.random(in: 3...6))
                            .repeatForever(autoreverses: true)
                            .delay(Double(i) * 0.5),
                        value: animate
                    )
            }
        }
        .onAppear {
            animate = true
        }
    }
}

// Profile View (same as before)
struct ProfileView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                VStack(spacing: 16) {
                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 80))
                        .foregroundColor(.pink)
                    
                    Text("Love Garden Profile")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("Your romantic garden journey")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .italic()
                }
                
                VStack(spacing: 16) {
                    ProfileStatsCard(icon: "heart.fill", title: "Love Points", value: "1,247", color: .red)
                    ProfileStatsCard(icon: "gift.fill", title: "Gifts Given", value: "23", color: .pink)
                    ProfileStatsCard(icon: "leaf.fill", title: "Plants Loved", value: "15", color: .green)
                }
                
                Spacer()
            }
            .padding(20)
            .background(
                LinearGradient(
                    colors: [
                        Color(red: 0.98, green: 0.95, blue: 0.97),
                        Color(red: 0.95, green: 0.92, blue: 0.98)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .foregroundColor(.pink)
                    .fontWeight(.semibold)
                }
            }
        }
    }
}

struct ProfileStatsCard: View {
    let icon: String
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .foregroundColor(color)
                .font(.title2)
                .frame(width: 40)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                Text(value)
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
            }
            
            Spacer()
            
            Image(systemName: "heart.fill")
                .foregroundColor(color.opacity(0.3))
                .font(.caption)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white.opacity(0.8))
                .shadow(color: color.opacity(0.1), radius: 8, x: 0, y: 4)
        )
    }
}
