
import SwiftUI

// MARK: - Shared Date Helper (ISO yyyy-MM-dd)
fileprivate struct DateISO {
    static let df: DateFormatter = {
        let f = DateFormatter()
        f.calendar = .init(identifier: .iso8601)
        f.locale   = .init(identifier: "en_US_POSIX")
        f.timeZone = .init(secondsFromGMT: 0)
        f.dateFormat = "yyyy-MM-dd"
        return f
    }()
    static func from(_ s: String) -> Date { df.date(from: s) ?? Date() }
    static func to(_ d: Date) -> String { df.string(from: d) }
}

//
// =====================================================
// 1) Favorite Plants — Add/Edit
// =====================================================
struct AddEditFavoritePlantView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var manager: FavoritePlantManager
    let entryToEdit: FavoritePlantEntry?

    @State private var commonName = ""
    @State private var scientificName = ""
    @State private var varietyOrCultivar = ""
    @State private var symbolism = ""
    @State private var personalMeaning = ""
    @State private var preferredColors = ""
    @State private var scentNotes = ""
    @State private var careLevel = ""
    @State private var lightNeeds = ""
    @State private var waterNeeds = ""
    @State private var seasonality = ""
    @State private var regionOrClimate = ""
    @State private var tags = ""
    @State private var createdDate = Date()
    @State private var notes = ""
    @State private var imageData: Data? = nil

    var body: some View {
        NavigationStack {
            Form {
                Section("Identity") {
                    TextField("Common Name", text: $commonName)
                    TextField("Scientific Name", text: $scientificName)
                    TextField("Variety/Cultivar", text: $varietyOrCultivar)
                }
                Section("Meaning & Preferences") {
                    TextField("Symbolism", text: $symbolism)
                    TextField("Personal Meaning", text: $personalMeaning, axis: .vertical).lineLimit(3)
                    HStack {
                        TextField("Preferred Colors", text: $preferredColors)
                        TextField("Scent Notes", text: $scentNotes)
                    }
                }
                Section("Care") {
                    HStack {
                        TextField("Care Level", text: $careLevel)
                        TextField("Light Needs", text: $lightNeeds)
                    }
                    HStack {
                        TextField("Water Needs", text: $waterNeeds)
                        TextField("Seasonality", text: $seasonality)
                    }
                }
                Section("Meta") {
                    TextField("Region/Climate", text: $regionOrClimate)
                    TextField("Tags (comma-separated)", text: $tags)
                    DatePicker("Created Date", selection: $createdDate, displayedComponents: .date)
                    TextField("Notes", text: $notes, axis: .vertical).lineLimit(3)
                }
                Section("Photo") {
                    DataPhotosPicker(imageData: $imageData, label: "Select Plant Photo")
                    DataImageView(data: imageData).frame(height: 160).clipped().cornerRadius(10)
                }
            }
            .navigationTitle(entryToEdit == nil ? "Add Favorite Plant" : "Edit Favorite Plant")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) { Button("Save", action: save) }
            }
            .onAppear(perform: populate)
        }
    }

    private func populate() {
        guard let e = entryToEdit else { return }
        commonName = e.commonName
        scientificName = e.scientificName
        varietyOrCultivar = e.varietyOrCultivar
        symbolism = e.symbolism
        personalMeaning = e.personalMeaning
        preferredColors = e.preferredColors
        scentNotes = e.scentNotes
        careLevel = e.careLevel
        lightNeeds = e.lightNeeds
        waterNeeds = e.waterNeeds
        seasonality = e.seasonality
        regionOrClimate = e.regionOrClimate
        tags = e.tags
        createdDate = DateISO.from(e.createdDate)
        notes = e.notes
        imageData = e.imageData
    }

    private func save() {
        let item = FavoritePlantEntry(
            id: entryToEdit?.id ?? UUID(),
            commonName: commonName,
            scientificName: scientificName,
            varietyOrCultivar: varietyOrCultivar,
            symbolism: symbolism,
            personalMeaning: personalMeaning,
            preferredColors: preferredColors,
            scentNotes: scentNotes,
            careLevel: careLevel,
            lightNeeds: lightNeeds,
            waterNeeds: waterNeeds,
            seasonality: seasonality,
            regionOrClimate: regionOrClimate,
            tags: tags,
            createdDate: DateISO.to(createdDate),
            notes: notes,
            imageData: imageData
        )
        entryToEdit == nil ? manager.addItem(item) : manager.updateItem(item)
        dismiss()
    }
}

//
// =====================================================
// 2) Gift Records — Add/Edit
// =====================================================
struct AddEditGiftRecordView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var manager: GiftRecordManager
    let entryToEdit: GiftRecordEntry?

    @State private var direction = ""          // Given/Received
    @State private var date = Date()
    @State private var occasion = ""
    @State private var commonName = ""
    @State private var scientificName = ""
    @State private var quantity = ""
    @State private var arrangementType = ""
    @State private var colorPalette = ""
    @State private var fromName = ""
    @State private var toName = ""
    @State private var location = ""
    @State private var cardMessage = ""
    @State private var symbolism = ""
    @State private var reactionOrMoment = ""
    @State private var tags = ""
    @State private var createdDate = Date()
    @State private var notes = ""
    @State private var imageData: Data? = nil

    var body: some View {
        NavigationStack {
            Form {
                Section("Gift") {
                    HStack {
                        TextField("Direction (Given/Received)", text: $direction)
                        DatePicker("Date", selection: $date, displayedComponents: .date)
                    }
                    TextField("Occasion", text: $occasion)
                }
                Section("Plant") {
                    HStack {
                        TextField("Common Name", text: $commonName)
                        TextField("Scientific Name", text: $scientificName)
                    }
                    HStack {
                        TextField("Quantity", text: $quantity).keyboardType(.numberPad)
                        TextField("Arrangement Type", text: $arrangementType)
                    }
                    TextField("Color Palette", text: $colorPalette)
                }
                Section("People & Place") {
                    HStack {
                        TextField("From", text: $fromName)
                        TextField("To", text: $toName)
                    }
                    TextField("Location", text: $location)
                }
                Section("Message & Meaning") {
                    TextField("Card Message", text: $cardMessage, axis: .vertical).lineLimit(3)
                    HStack {
                        TextField("Symbolism", text: $symbolism)
                        TextField("Reaction/Moment", text: $reactionOrMoment)
                    }
                }
                Section("Meta") {
                    TextField("Tags (comma-separated)", text: $tags)
                    DatePicker("Created Date", selection: $createdDate, displayedComponents: .date)
                    TextField("Notes", text: $notes, axis: .vertical).lineLimit(3)
                }
                Section("Photo") {
                    DataPhotosPicker(imageData: $imageData, label: "Select Photo")
                    DataImageView(data: imageData).frame(height: 160).clipped().cornerRadius(10)
                }
            }
            .navigationTitle(entryToEdit == nil ? "Add Gift Record" : "Edit Gift Record")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) { Button("Save", action: save) }
            }
            .onAppear(perform: populate)
        }
    }

    private func populate() {
        guard let e = entryToEdit else { return }
        direction = e.direction
        date = DateISO.from(e.date)
        occasion = e.occasion
        commonName = e.commonName
        scientificName = e.scientificName
        quantity = String(e.quantity)
        arrangementType = e.arrangementType
        colorPalette = e.colorPalette
        fromName = e.fromName
        toName = e.toName
        location = e.location
        cardMessage = e.cardMessage
        symbolism = e.symbolism
        reactionOrMoment = e.reactionOrMoment
        tags = e.tags
        createdDate = DateISO.from(e.createdDate)
        notes = e.notes
        imageData = e.imageData
    }

    private func save() {
        let item = GiftRecordEntry(
            id: entryToEdit?.id ?? UUID(),
            direction: direction,
            date: DateISO.to(date),
            occasion: occasion,
            commonName: commonName,
            scientificName: scientificName,
            quantity: Int(quantity) ?? 0,
            arrangementType: arrangementType,
            colorPalette: colorPalette,
            fromName: fromName,
            toName: toName,
            location: location,
            cardMessage: cardMessage,
            symbolism: symbolism,
            reactionOrMoment: reactionOrMoment,
            tags: tags,
            createdDate: DateISO.to(createdDate),
            notes: notes,
            imageData: imageData
        )
        entryToEdit == nil ? manager.addItem(item) : manager.updateItem(item)
        dismiss()
    }
}

//
// =====================================================
// 3) Garden Moments — Add/Edit
// =====================================================
struct AddEditGardenMomentView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var manager: GardenMomentManager
    let entryToEdit: GardenMomentEntry?

    @State private var title = ""
    @State private var date = Date()
    @State private var location = ""
    @State private var withName = ""
    @State private var descriptionText = ""
    @State private var plantsObserved = ""
    @State private var weatherOrSeason = ""
    @State private var moodOrFeeling = ""
    @State private var soundtrackOrSounds = ""
    @State private var tags = ""
    @State private var createdDate = Date()
    @State private var notes = ""
    @State private var imageData: Data? = nil

    var body: some View {
        NavigationStack {
            Form {
                Section("Moment") {
                    TextField("Title", text: $title)
                    HStack {
                        DatePicker("Date", selection: $date, displayedComponents: .date)
                        TextField("Location", text: $location)
                    }
                    TextField("With (name)", text: $withName)
                    TextField("Description / Story", text: $descriptionText, axis: .vertical).lineLimit(4)
                }
                Section("Experience") {
                    TextField("Plants Observed", text: $plantsObserved)
                    HStack {
                        TextField("Weather/Season", text: $weatherOrSeason)
                        TextField("Mood/Feeling", text: $moodOrFeeling)
                    }
                    TextField("Soundtrack / Sounds", text: $soundtrackOrSounds)
                }
                Section("Meta") {
                    TextField("Tags (comma-separated)", text: $tags)
                    DatePicker("Created Date", selection: $createdDate, displayedComponents: .date)
                    TextField("Notes", text: $notes, axis: .vertical).lineLimit(3)
                }
                Section("Photo") {
                    DataPhotosPicker(imageData: $imageData, label: "Select Photo")
                    DataImageView(data: imageData).frame(height: 160).clipped().cornerRadius(10)
                }
            }
            .navigationTitle(entryToEdit == nil ? "Add Garden Moment" : "Edit Garden Moment")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) { Button("Save", action: save) }
            }
            .onAppear(perform: populate)
        }
    }

    private func populate() {
        guard let e = entryToEdit else { return }
        title = e.title
        date = DateISO.from(e.date)
        location = e.location
        withName = e.withName
        descriptionText = e.descriptionText
        plantsObserved = e.plantsObserved
        weatherOrSeason = e.weatherOrSeason
        moodOrFeeling = e.moodOrFeeling
        soundtrackOrSounds = e.soundtrackOrSounds
        tags = e.tags
        createdDate = DateISO.from(e.createdDate)
        notes = e.notes
        imageData = e.imageData
    }

    private func save() {
        let item = GardenMomentEntry(
            id: entryToEdit?.id ?? UUID(),
            title: title,
            date: DateISO.to(date),
            location: location,
            withName: withName,
            descriptionText: descriptionText,
            plantsObserved: plantsObserved,
            weatherOrSeason: weatherOrSeason,
            moodOrFeeling: moodOrFeeling,
            soundtrackOrSounds: soundtrackOrSounds,
            tags: tags,
            createdDate: DateISO.to(createdDate),
            notes: notes,
            imageData: imageData
        )
        entryToEdit == nil ? manager.addItem(item) : manager.updateItem(item)
        dismiss()
    }
}

//
// =====================================================
// 4) Future Blooms — Add/Edit
// =====================================================
struct AddEditFutureBloomView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var manager: FutureBloomManager
    let entryToEdit: FutureBloomEntry?

    @State private var planTitle = ""
    @State private var targetDate = Date()
    @State private var targetSeason = ""
    @State private var plantsList = ""
    @State private var gardenLocation = ""
    @State private var layoutOrDesignIdea = ""
    @State private var budgetEstimate = ""
    @State private var suppliersOrNurseries = ""
    @State private var toolsOrMaterials = ""
    @State private var partnerRoles = ""
    @State private var milestones = ""
    @State private var status = ""
    @State private var tags = ""
    @State private var createdDate = Date()
    @State private var notes = ""
    @State private var imageData: Data? = nil

    var body: some View {
        NavigationStack {
            Form {
                Section("Plan") {
                    TextField("Plan Title", text: $planTitle)
                    HStack {
                        DatePicker("Target Date", selection: $targetDate, displayedComponents: .date)
                        TextField("Target Season", text: $targetSeason)
                    }
                    TextField("Plants List", text: $plantsList, axis: .vertical).lineLimit(2)
                    TextField("Garden Location", text: $gardenLocation)
                    TextField("Layout / Design Idea", text: $layoutOrDesignIdea, axis: .vertical).lineLimit(2)
                }
                Section("Logistics & Progress") {
                    HStack {
                        TextField("Budget Estimate", text: $budgetEstimate)
                        TextField("Status", text: $status)
                    }
                    TextField("Suppliers / Nurseries", text: $suppliersOrNurseries)
                    TextField("Tools / Materials", text: $toolsOrMaterials)
                    TextField("Partner Roles", text: $partnerRoles)
                    TextField("Milestones", text: $milestones, axis: .vertical).lineLimit(2)
                }
                Section("Meta") {
                    TextField("Tags (comma-separated)", text: $tags)
                    DatePicker("Created Date", selection: $createdDate, displayedComponents: .date)
                    TextField("Notes", text: $notes, axis: .vertical).lineLimit(3)
                }
                Section("Reference Image") {
                    DataPhotosPicker(imageData: $imageData, label: "Select Image")
                    DataImageView(data: imageData).frame(height: 160).clipped().cornerRadius(10)
                }
            }
            .navigationTitle(entryToEdit == nil ? "Add Future Bloom" : "Edit Future Bloom")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) { Button("Save", action: save) }
            }
            .onAppear(perform: populate)
        }
    }

    private func populate() {
        guard let e = entryToEdit else { return }
        planTitle = e.planTitle
        targetDate = DateISO.from(e.targetDate)
        targetSeason = e.targetSeason
        plantsList = e.plantsList
        gardenLocation = e.gardenLocation
        layoutOrDesignIdea = e.layoutOrDesignIdea
        budgetEstimate = e.budgetEstimate
        suppliersOrNurseries = e.suppliersOrNurseries
        toolsOrMaterials = e.toolsOrMaterials
        partnerRoles = e.partnerRoles
        milestones = e.milestones
        status = e.status
        tags = e.tags
        createdDate = DateISO.from(e.createdDate)
        notes = e.notes
        imageData = e.imageData
    }

    private func save() {
        let item = FutureBloomEntry(
            id: entryToEdit?.id ?? UUID(),
            planTitle: planTitle,
            targetDate: DateISO.to(targetDate),
            targetSeason: targetSeason,
            plantsList: plantsList,
            gardenLocation: gardenLocation,
            layoutOrDesignIdea: layoutOrDesignIdea,
            budgetEstimate: budgetEstimate,
            suppliersOrNurseries: suppliersOrNurseries,
            toolsOrMaterials: toolsOrMaterials,
            partnerRoles: partnerRoles,
            milestones: milestones,
            status: status,
            tags: tags,
            createdDate: DateISO.to(createdDate),
            notes: notes,
            imageData: imageData
        )
        entryToEdit == nil ? manager.addItem(item) : manager.updateItem(item)
        dismiss()
    }
}
