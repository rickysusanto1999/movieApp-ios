import Foundation
import SwiftyJSON

struct Movies {
    var page: Int = 0
    var results: [MoviesDetail] = [MoviesDetail]()
    var totalPages: Int = 0
    var totalResults: Int = 0
    
    init() {}
    
    init(page: Int, totalPages: Int, totalResults: Int) {
        self.page = page
        self.totalPages = totalPages
        self.totalResults = totalResults
    }
    
    init(_ json: JSON) {
        if let _page = json["page"].int {
            page = _page
        }
        for list in json["results"].arrayValue {
            results.append(MoviesDetail(list))
        }
        if let _totalPages = json["total_pages"].int {
            totalPages = _totalPages
        }
        if let _totalResults = json["total_results"].int {
            totalResults = _totalResults
        }
    }
}

struct MoviesDetail {
    var adult: Bool = false
    var backdrop_path: String = ""
    var listGenreId: [Int] = [Int]()
    var id: Int = 0
    var originalLanguage: String = ""
    var originalTitle: String = ""
    var overview: String = ""
    var popularity: Double = 0.0
    var posterPath: String = ""
    var releaseDate: String = ""
    var title: String = ""
    var video: Bool = false
    var voteAverage: Double = 0.0
    var voteCount: Int = 0
    
    init() {}
    
    init(
        adult: Bool,
        backdrop_path: String,
        id: Int,
        originalLanguage: String,
        originalTitle: String,
        overview: String,
        popularity: Double,
        posterPath: String,
        releaseDate: String,
        title: String,
        video: Bool,
        voteAverage: Double,
        voteCount: Int
    ) {
        self.adult = adult
        self.backdrop_path = backdrop_path
        self.id = id
        self.originalLanguage = originalLanguage
        self.originalTitle = originalTitle
        self.overview = overview
        self.popularity = popularity
        self.posterPath = posterPath
        self.releaseDate = releaseDate
        self.title = title
        self.video = video
        self.voteAverage = voteAverage
        self.voteCount = voteCount
    }
    
    init(_ json: JSON) {
        if let _adult = json["adult"].bool {
            adult = _adult
        }
        if let _backdrop_path = json["backdrop_path"].string {
            backdrop_path = _backdrop_path
        }
        for list in json["genre_ids"].arrayValue {
            listGenreId.append(list.intValue)
        }
        if let _id = json["id"].int {
            id = _id
        }
        if let _originalLanguage = json["original_language"].string {
            originalLanguage = _originalLanguage
        }
        if let _originalTitle = json["original_title"].string {
            originalTitle = _originalTitle
        }
        if let _overview = json["overview"].string {
            overview = _overview
        }
        if let _popularity = json["popularity"].double {
            popularity = _popularity
        }
        if let _posterPath = json["poster_path"].string {
            posterPath = _posterPath
        }
        if let _releaseDate = json["release_date"].string {
            releaseDate = _releaseDate
        }
        if let _title = json["title"].string {
            title = _title
        }
        if let _video = json["video"].bool {
            video = _video
        }
        if let _voteAverage = json["vote_average"].double {
            voteAverage = _voteAverage
        }
        if let _voteCount = json["vote_count"].int {
            voteCount = _voteCount
        }
    }
}
