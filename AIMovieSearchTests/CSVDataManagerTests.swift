//
//  CSVDataManagerTests.swift
//  AIMovieSearchTests
//
//  Created by Jules on 6/20/24.
//

import XCTest
@testable import AIMovieSearch
import SwiftData
import CorePersistence
import LargeLanguageModels

final class CSVDataManagerTests: XCTestCase {

    var modelContainer: ModelContainer!
    var dataManager: CSVDataManager!

    override func setUpWithError() throws {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        modelContainer = try ModelContainer(for: MovieItem.self, configurations: config)
        dataManager = CSVDataManager(modelContainer: modelContainer)
    }

    override func tearDownWithError() throws {
        modelContainer = nil
        dataManager = nil
    }

    func testParseCSV_LoadsAndInsertsMovies() async throws {
        // Given
        let context = ModelContext(modelContainer)

        // When
        await dataManager.parseCSV()

        // Then
        let fetchDescriptor = FetchDescriptor<MovieItem>()
        let movieItems = try context.fetch(fetchDescriptor)
        XCTAssertFalse(movieItems.isEmpty)
    }

    func testParseCSV_HandlesDuplicates() async throws {
        // Given
        let context = ModelContext(modelContainer)
        let movieDataItem = MovieDataItem(
            title: "The Shawshank Redemption",
            titleProcessed: "the shawshank redemption",
            releaseYear: "1994",
            posterLinkSmall: "url",
            posterLinkLarge: "url",
            plotIMBDShort: "plot",
            plotWikiLong: "plot",
            certificate: "A",
            runtime: "142 min",
            genre: "Drama",
            imbdRating: "9.3",
            metaScore: "80",
            director: "Frank Darabont"
        )
        let movieItem = MovieItem(movieData: movieDataItem)
        context.insert(movieItem)
        try context.save()

        // When
        await dataManager.parseCSV()

        // Then
        let fetchDescriptor = FetchDescriptor<MovieItem>()
        let movieItems = try context.fetch(fetchDescriptor)
        XCTAssertEqual(movieItems.count, 1) // Should not insert a duplicate
    }
}
