
import Foundation

// MARK: - Storage Keys
private enum PetalPathsKeys {
    static let favorites   = "PetalPaths_FavoritePlantEntries"
    static let gifts       = "PetalPaths_GiftRecordEntries"
    static let moments     = "PetalPaths_GardenMomentEntries"
    static let futureBlooms = "PetalPaths_FutureBloomEntries"
}

// =====================================================
// 1) Favorite Plants Manager
// =====================================================
class FavoritePlantManager: ObservableObject {
    @Published var items: [FavoritePlantEntry] = []
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()
    private let storageKey = PetalPathsKeys.favorites

    init() {
        loadData()
        if items.isEmpty {
            items = [
                FavoritePlantEntry(
                    commonName: "Damask Rose",
                    scientificName: "Rosa × damascena",
                    varietyOrCultivar: "Ispahan",
                    symbolism: "Love, devotion",
                    personalMeaning: "Reminds me of our first spring walk.",
                    preferredColors: "Blush pink",
                    scentNotes: "Tea, honeyed",
                    careLevel: "Moderate",
                    lightNeeds: "Full sun",
                    waterNeeds: "Weekly deep soak",
                    seasonality: "Spring–early summer bloom",
                    regionOrClimate: "Zone 6–9, Mediterranean",
                    tags: "romance,classic,fragrant",
                    createdDate: "2025-08-26",
                    notes: "Try training as a shrub near the gate.",
                    imageData: nil
                ),
                FavoritePlantEntry(
                    commonName: "Lavender",
                    scientificName: "Lavandula angustifolia",
                    varietyOrCultivar: "Hidcote",
                    symbolism: "Calm, protection",
                    personalMeaning: "Her scent helps us relax after work.",
                    preferredColors: "Violet",
                    scentNotes: "Herbal, camphor",
                    careLevel: "Easy",
                    lightNeeds: "Full sun",
                    waterNeeds: "Drought tolerant",
                    seasonality: "Evergreen, blooms in summer",
                    regionOrClimate: "Dry, warm temperate",
                    tags: "aromatic,low-water",
                    createdDate: "2025-08-26",
                    notes: "Good for balcony planters.",
                    imageData: nil
                )
            ]
            saveData()
        }
    }

    func addItem(_ item: FavoritePlantEntry) { items.append(item); saveData() }
    func updateItem(_ item: FavoritePlantEntry) {
        if let idx = items.firstIndex(where: { $0.id == item.id }) { items[idx] = item; saveData() }
    }
    func deleteItem(at offsets: IndexSet) { items.remove(atOffsets: offsets); saveData() }

    func loadData() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let decoded = try? decoder.decode([FavoritePlantEntry].self, from: data) else { return }
        items = decoded
    }
    func saveData() {
        guard let data = try? encoder.encode(items) else { return }
        UserDefaults.standard.set(data, forKey: storageKey)
    }
}

// =====================================================
// 2) Gift Records Manager
// =====================================================
class GiftRecordManager: ObservableObject {
    @Published var items: [GiftRecordEntry] = []
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()
    private let storageKey = PetalPathsKeys.gifts

    init() {
        loadData()
        if items.isEmpty {
            items = [
                GiftRecordEntry(
                    direction: "Given",
                    date: "2025-02-14",
                    occasion: "Valentine’s Day",
                    commonName: "Tulip",
                    scientificName: "Tulipa gesneriana",
                    quantity: 12,
                    arrangementType: "Bouquet",
                    colorPalette: "Red + white",
                    fromName: "Ali",
                    toName: "Hira",
                    location: "Home doorstep",
                    cardMessage: "To more springs together.",
                    symbolism: "Affection, renewal",
                    reactionOrMoment: "Smiles and chai on the porch",
                    tags: "valentines,surprise",
                    createdDate: "2025-02-14",
                    notes: "Used kraft paper wrap.",
                    imageData: nil
                ),
                GiftRecordEntry(
                    direction: "Received",
                    date: "2025-05-10",
                    occasion: "Just because",
                    commonName: "Sunflower",
                    scientificName: "Helianthus annuus",
                    quantity: 3,
                    arrangementType: "Single stems",
                    colorPalette: "Yellow",
                    fromName: "Hira",
                    toName: "Ali",
                    location: "Farmers market",
                    cardMessage: "You are my sunshine.",
                    symbolism: "Loyalty, happiness",
                    reactionOrMoment: "Photos in the kitchen window light",
                    tags: "market,summer",
                    createdDate: "2025-05-10",
                    notes: "Place near brightest window.",
                    imageData: nil
                )
            ]
            saveData()
        }
    }

    func addItem(_ item: GiftRecordEntry) { items.append(item); saveData() }
    func updateItem(_ item: GiftRecordEntry) {
        if let idx = items.firstIndex(where: { $0.id == item.id }) { items[idx] = item; saveData() }
    }
    func deleteItem(at offsets: IndexSet) { items.remove(atOffsets: offsets); saveData() }

    func loadData() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let decoded = try? decoder.decode([GiftRecordEntry].self, from: data) else { return }
        items = decoded
    }
    func saveData() {
        guard let data = try? encoder.encode(items) else { return }
        UserDefaults.standard.set(data, forKey: storageKey)
    }
}

// =====================================================
// 3) Garden Moments Manager
// =====================================================
class GardenMomentManager: ObservableObject {
    @Published var items: [GardenMomentEntry] = []
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()
    private let storageKey = PetalPathsKeys.moments

    init() {
        loadData()
        if items.isEmpty {
            items = [
                GardenMomentEntry(
                    title: "Sunrise at Rose Garden",
                    date: "2025-04-18",
                    location: "Lawrence Gardens",
                    withName: "Hira",
                    descriptionText: "Watched dew sparkle on petals; sat by the fountain.",
                    plantsObserved: "Roses, jasmine, magnolia",
                    weatherOrSeason: "Spring, cool morning",
                    moodOrFeeling: "Calm, grateful",
                    soundtrackOrSounds: "Birdsong and soft city hum",
                    tags: "morning,fragrance",
                    createdDate: "2025-04-18",
                    notes: "Bench 5 is the quiet corner.",
                    imageData: nil
                ),
                GardenMomentEntry(
                    title: "Monsoon Walk",
                    date: "2025-07-22",
                    location: "Neighborhood park",
                    withName: "Ali",
                    descriptionText: "Light rain; we shared an umbrella under the jacaranda.",
                    plantsObserved: "Jacaranda, hibiscus",
                    weatherOrSeason: "Monsoon drizzle, 22°C",
                    moodOrFeeling: "Playful, nostalgic",
                    soundtrackOrSounds: "Rain on leaves",
                    tags: "rain,evening",
                    createdDate: "2025-07-22",
                    notes: "Bring a thermos next time.",
                    imageData: nil
                )
            ]
            saveData()
        }
    }

    func addItem(_ item: GardenMomentEntry) { items.append(item); saveData() }
    func updateItem(_ item: GardenMomentEntry) {
        if let idx = items.firstIndex(where: { $0.id == item.id }) { items[idx] = item; saveData() }
    }
    func deleteItem(at offsets: IndexSet) { items.remove(atOffsets: offsets); saveData() }

    func loadData() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let decoded = try? decoder.decode([GardenMomentEntry].self, from: data) else { return }
        items = decoded
    }
    func saveData() {
        guard let data = try? encoder.encode(items) else { return }
        UserDefaults.standard.set(data, forKey: storageKey)
    }
}

// =====================================================
// 4) Future Blooms Manager
// =====================================================
class FutureBloomManager: ObservableObject {
    @Published var items: [FutureBloomEntry] = []
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()
    private let storageKey = PetalPathsKeys.futureBlooms

    init() {
        loadData()
        if items.isEmpty {
            items = [
                FutureBloomEntry(
                    planTitle: "Balcony Herb Trio",
                    targetDate: "2026-03-15",
                    targetSeason: "Spring 2026",
                    plantsList: "Basil, mint, rosemary",
                    gardenLocation: "South-facing balcony",
                    layoutOrDesignIdea: "Three clay pots on a cedar rack",
                    budgetEstimate: "PKR 12,000",
                    suppliersOrNurseries: "GreenLeaf Nursery, Sunday Market",
                    toolsOrMaterials: "Soil mix, clay pots, snips",
                    partnerRoles: "A: watering • B: pruning",
                    milestones: "Buy pots → sow seeds → first harvest",
                    status: "Pending",
                    tags: "herbs,aromatic,easy",
                    createdDate: "2025-08-26",
                    notes: "Consider self-watering spikes.",
                    imageData: nil
                ),
                FutureBloomEntry(
                    planTitle: "Fragrant Night Garden",
                    targetDate: "2026-10-01",
                    targetSeason: "Autumn 2026",
                    plantsList: "Night-blooming jasmine, moonflower, tuberose",
                    gardenLocation: "Courtyard border",
                    layoutOrDesignIdea: "White-on-green palette with path lights",
                    budgetEstimate: "PKR 45,000",
                    suppliersOrNurseries: "MoonNursery, City Garden Center",
                    toolsOrMaterials: "Trellis, compost, mulch",
                    partnerRoles: "A: design • B: installation",
                    milestones: "Soil prep → planting → trellis setup",
                    status: "In-progress",
                    tags: "fragrant,evening",
                    createdDate: "2025-08-26",
                    notes: "Add bench near jasmine arch.",
                    imageData: nil
                )
            ]
            saveData()
        }
    }

    func addItem(_ item: FutureBloomEntry) { items.append(item); saveData() }
    func updateItem(_ item: FutureBloomEntry) {
        if let idx = items.firstIndex(where: { $0.id == item.id }) { items[idx] = item; saveData() }
    }
    func deleteItem(at offsets: IndexSet) { items.remove(atOffsets: offsets); saveData() }

    func loadData() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let decoded = try? decoder.decode([FutureBloomEntry].self, from: data) else { return }
        items = decoded
    }
    func saveData() {
        guard let data = try? encoder.encode(items) else { return }
        UserDefaults.standard.set(data, forKey: storageKey)
    }
}
