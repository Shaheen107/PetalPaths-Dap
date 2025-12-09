
import Foundation

// MARK: - 1️⃣ Favorite Flowers/Plants
struct FavoritePlantEntry: Identifiable, Codable {
    var id = UUID()
    // Identity
    var commonName: String              // "Rose"
    var scientificName: String          // "Rosa damascena"
    var varietyOrCultivar: String       // "Mr. Lincoln"
    // Meaning & Preferences
    var symbolism: String               // Love, remembrance
    var personalMeaning: String         // Why it matters to you
    var preferredColors: String         // "Red, blush"
    var scentNotes: String              // "Tea, citrus"
    // Care
    var careLevel: String               // Easy, Moderate, Advanced
    var lightNeeds: String              // Full sun, partial shade
    var waterNeeds: String              // Weekly, moist, drought tolerant
    var seasonality: String             // Spring bloom, evergreen
    // Meta
    var regionOrClimate: String         // "Zone 9–10, Mediterranean"
    var tags: String                    // "romance, classic"
    var createdDate: String             // "YYYY-MM-DD"
    var notes: String
    // Media
    var imageData: Data?                // Photo of the plant
}

// MARK: - 2️⃣ Gift Records (Given/Received)
struct GiftRecordEntry: Identifiable, Codable {
    var id = UUID()
    // Gift
    var direction: String               // "Given" or "Received"
    var date: String                    // "YYYY-MM-DD"
    var occasion: String                // Anniversary, apology, just-because
    // Plant
    var commonName: String              // "Tulip"
    var scientificName: String          // "Tulipa gesneriana"
    var quantity: Int                   // 12
    var arrangementType: String         // Bouquet, potted, single stem
    var colorPalette: String            // "Yellow + white"
    // People & Place
    var fromName: String                // Giver
    var toName: String                  // Recipient
    var location: String                // "Home", "Cafe", "Garden gate"
    // Message & Meaning
    var cardMessage: String             // Text from the note/card
    var symbolism: String               // Cheerfulness, renewal
    var reactionOrMoment: String        // How it felt
    // Meta
    var tags: String                    // "surprise,spring"
    var createdDate: String             // "YYYY-MM-DD"
    var notes: String
    // Media
    var imageData: Data?                // Photo of bouquet/plant
}

// MARK: - 3️⃣ Garden Moments (Memories in Nature)
struct GardenMomentEntry: Identifiable, Codable {
    var id = UUID()
    // Core
    var title: String                   // "Sunrise at Rose Garden"
    var date: String                    // "YYYY-MM-DD"
    var location: String                // Park/botanical garden/home yard
    var withName: String                // Partner or friends
    // Experience
    var descriptionText: String         // The story of the moment
    var plantsObserved: String          // "Iris, jasmine, maple"
    var weatherOrSeason: String         // "Spring drizzle, 18°C"
    var moodOrFeeling: String           // Calm, joyful, nostalgic
    var soundtrackOrSounds: String      // Birds, fountain, favorite song
    // Meta
    var tags: String                    // "morning,fragrance,bench-5"
    var createdDate: String             // "YYYY-MM-DD"
    var notes: String
    // Media
    var imageData: Data?                // Photo from the moment
}

// MARK: - 4️⃣ Future Blooms (Plants to Grow Together)
struct FutureBloomEntry: Identifiable, Codable {
    var id = UUID()
    // Plan
    var planTitle: String               // "Mini herb garden"
    var targetDate: String              // "YYYY-MM-DD"
    var targetSeason: String            // Spring 2026
    // Planting
    var plantsList: String              // "Lavender, basil, marigold"
    var gardenLocation: String          // "Balcony south-facing", "Community plot"
    var layoutOrDesignIdea: String      // Raised bed, hex pots, color blocks
    // Logistics
    var budgetEstimate: String          // "PKR 25,000"
    var suppliersOrNurseries: String    // Shop names/links
    var toolsOrMaterials: String        // Soil mix, trellis, watering can
    // Progress
    var partnerRoles: String            // A: watering • B: pruning
    var milestones: String              // Buy pots → sow seeds → first bloom
    var status: String                  // Pending, In-progress, Blooming
    // Meta
    var tags: String                    // "herbs,fragrant,easy-care"
    var createdDate: String             // "YYYY-MM-DD"
    var notes: String
    // Media
    var imageData: Data?                // Moodboard/reference image
}
