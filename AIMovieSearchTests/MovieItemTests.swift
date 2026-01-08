//
//  MovieItemTests.swift
//  AIMovieSearchTests
//
//  Created by Jules on 6/20/24.
//

import XCTest
@testable import AIMovieSearch

final class MovieItemTests: XCTestCase {

    let helper = MovieItemHelper()

    // MARK: - MovieItemHelper Tests

    func testConvertToYear_ValidYear() {
        let yearString = "2023"
        let date = helper.convertToYear(yearString)
        let calendar = Calendar.current
        let components = calendar.dateComponents([.year], from: date!)
        XCTAssertEqual(components.year, 2023)
    }

    func testConvertToYear_InvalidYear() {
        let yearString = "invalid"
        let date = helper.convertToYear(yearString)
        XCTAssertNil(date)
    }

    func testConvertToYear_PGYear() {
        let yearString = "PG-13"
        let date = helper.convertToYear(yearString)
        XCTAssertNil(date)
    }

    func testConvertToMinutes_ValidMinutes() {
        let minutesString = "120 min"
        let minutes = helper.convertToMinutes(minutesString)
        XCTAssertEqual(minutes, 120)
    }

    func testConvertToMinutes_InvalidMinutes() {
        let minutesString = "invalid"
        let minutes = helper.convertToMinutes(minutesString)
        XCTAssertNil(minutes)
    }

    // MARK: - MovieItem Tests

    func testAdjustedRating() {
        let movieDataItem = createSampleMovieDataItem(imbdRating: "8.5")
        let movieItem = MovieItem(movieData: movieDataItem)
        XCTAssertEqual(movieItem.adjustedRating, 4.25, accuracy: 0.01)
    }

    func testAdjustedRating_NilRating() {
        let movieDataItem = createSampleMovieDataItem(imbdRating: "N/A")
        let movieItem = MovieItem(movieData: movieDataItem)
        XCTAssertNil(movieItem.adjustedRating)
    }

    func testAdjustedRuntime() {
        let movieDataItem = createSampleMovieDataItem(runtime: "154 min")
        let movieItem = MovieItem(movieData: movieDataItem)
        XCTAssertEqual(movieItem.adjustedRuntime, "2 hours, 34 minutes")
    }

    func testAdjustedRuntime_Singular() {
        let movieDataItem = createSampleMovieDataItem(runtime: "61 min")
        let movieItem = MovieItem(movieData: movieDataItem)
        XCTAssertEqual(movieItem.adjustedRuntime, "1 hour, 1 minute")
    }

    func testAdjustedRuntime_NilRuntime() {
        let movieDataItem = createSampleMovieDataItem(runtime: "N/A")
        let movieItem = MovieItem(movieData: movieDataItem)
        XCTAssertNil(movieItem.adjustedRuntime)
    }

    func testMovieItemInitialization() {
        let movieDataItem = createSampleMovieDataItem()
        let movieItem = MovieItem(movieData: movieDataItem)

        XCTAssertEqual(movieItem.title, "The Shawshank Redemption")
        XCTAssertEqual(movieItem.titleProcessed, "the shawshank redemption")

        let calendar = Calendar.current
        let components = calendar.dateComponents([.year], from: movieItem.releaseYear!)
        XCTAssertEqual(components.year, 1994)

        XCTAssertEqual(movieItem.posterLinkSmall, URL(string: "https://m.media-amazon.com/images/M/MV5BMDFkYTc0MGEtZmNhMC00ZDIzLWFmNTEtODM1ZmRlYWMwMWFmXkEyXkFqcGdeQXVyMTMxODk2OTU@._V1_UX67_CR0,0,67,98_AL_.jpg"))
        XCTAssertEqual(movieItem.posterLinkLarge, URL(string: "https://m.media-amazon.com/images/M/MV5BMDFkYTc0MGEtZmNhMC00ZDIzLWFmNTEtODM1ZmRlYWMwMWFmXkEyXkFqcGdeQXVyMTMxODk2OTU@._V1_QL75_UX380_CR0,0,380,562_.jpg"))
        XCTAssertEqual(movieItem.plotIMBDShort, "Two imprisoned men bond over a number of years, finding solace and eventual redemption through acts of common decency.")
        XCTAssertEqual(movieItem.plotWikiLong, "In 1947, Andy Dufresne (Tim Robbins), a successful banker, is arrested for the murders of his wife and her lover, and is sentenced to life imprisonment at the Shawshank Penitentiary. He is brutally beaten and raped on a regular basis by a gang of inmates called the \\\"Sisters\\\".")
        XCTAssertEqual(movieItem.certificate, "A")
        XCTAssertEqual(movieItem.runtime, 142)
        XCTAssertEqual(movieItem.genre, "Drama")
        XCTAssertEqual(movieItem.imbdRating, 9.3)
        XCTAssertEqual(movieItem.metaScore, 80)
        XCTAssertEqual(movieItem.director, "Frank Darabont")
    }

    // MARK: - Helper

    func createSampleMovieDataItem(
        title: String = "The Shawshank Redemption",
        titleProcessed: String = "the shawshank redemption",
        releaseYear: String = "1994",
        posterLinkSmall: String = "https://m.media-amazon.com/images/M/MV5BMDFkYTc0MGEtZmNhMC00ZDIzLWFmNTEtODM1ZmRlYWMwMWFmXkEyXkFqcGdeQXVyMTMxODk2OTU@._V1_UX67_CR0,0,67,98_AL_.jpg",
        posterLinkLarge: String = "https://m.media-amazon.com/images/M/MV5BMDFkYTc0MGEtZmNhMC00ZDIzLWFmNTEtODM1ZmRlYWMwMWFmXkEyXkFqcGdeQXVyMTMxODk2OTU@._V1_QL75_UX380_CR0,0,380,562_.jpg",
        plotIMBDShort: String = "Two imprisoned men bond over a number of years, finding solace and eventual redemption through acts of common decency.",
        plotWikiLong: String? = "In 1947, Andy Dufresne (Tim Robbins), a successful banker, is arrested for the murders of his wife and her lover, and is sentenced to life imprisonment at the Shawshank Penitentiary. He is brutally beaten and raped on a regular basis by a gang of inmates called the \\\"Sisters\\\".",
        certificate: String = "A",
        runtime: String = "142 min",
        genre: String = "Drama",
        imbdRating: String = "9.3",
        metaScore: String = "80",
        director: String = "Frank Darabont"
    ) -> MovieDataItem {
        return MovieDataItem(
            title: title,
            titleProcessed: titleProcessed,
            releaseYear: releaseYear,
            posterLinkSmall: posterLinkSmall,
            posterLinkLarge: posterLinkLarge,
            plotIMBDShort: plotIMBDShort,
            plotWikiLong: plotWikiLong,
            certificate: certificate,
            runtime: runtime,
            genre: genre,
            imbdRating: imbdRating,
            metaScore: metaScore,
            director: director
        )
    }
}
