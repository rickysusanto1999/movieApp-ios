import Foundation
import SwiftyJSON

struct Companies {
    var id: Int = 0
    var logoPath: String? = nil
    var name: String = ""
    var country: String = ""
    
    init() {}
    
    init(id: Int, logoPath: String?, name: String, country: String) {
        self.id = id
        self.logoPath = logoPath
        self.name = name
        self.country = country
    }
    
    init(_ json: JSON) {
        if let _id = json["id"].int {
            id = _id
        }
        logoPath = json["logo_path"].string
        if let _name = json["name"].string {
            name = _name
        }
        if let _country = json["origin_country"].string {
            country = _country
        }
    }
}
