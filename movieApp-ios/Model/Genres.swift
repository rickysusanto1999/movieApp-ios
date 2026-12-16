import Foundation
import SwiftyJSON

struct Genres {
    var genres: [GenresDetail] = [GenresDetail]()
    
    init() {}
    
    init(_ json: JSON) {
        for list in json["genres"].arrayValue {
            genres.append(GenresDetail(list))
        }
    }
}

struct GenresDetail {
    var id: Int = 0
    var name: String = ""
    
    init() {}
    
    init(id: Int, name: String) {
        self.id = id
        self.name = name
    }
    
    init (_ json: JSON) {
        if let _id = json["id"].int {
            id = _id
        }
        if let _name = json["name"].string {
            name = _name
        }
    }
}
