import Foundation
import SwiftyJSON

struct MovieCollections {
    var id: Int = 0
    var name: String = ""
    var posterPath: String = ""
    var backdropPath: String = ""
    
    init() {}
    
    init(id: Int, name: String, posterPath: String, backdropPath: String) {
        self.id = id
        self.name = name
        self.posterPath = posterPath
        self.backdropPath = backdropPath
    }
    
    init(_ json: JSON) {
        if let _id = json["id"].int {
            id = _id
        }
        if let _name = json["name"].string {
            name = _name
        }
        if let _posterPath = json["poster_path"].string {
            posterPath = _posterPath
        }
        if let _backdropPath = json["backdrop_path"].string {
            backdropPath = _backdropPath
        }
    }
}

