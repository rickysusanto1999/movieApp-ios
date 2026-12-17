import Foundation
import SwiftyJSON

struct Languages {
    var code: String = ""
    var nameEnglish: String = ""
    var name: String = ""
    
    init() {}
    
    init(code: String, nameEnglish: String, name: String) {
        self.code = code
        self.nameEnglish = nameEnglish
        self.name = name
    }
    
    init(_ json: JSON) {
        if let _code = json["iso_639_1"].string {
            code = _code
        }
        if let _nameEnglish = json["english_name"].string {
            nameEnglish = _nameEnglish
        }
        if let _name = json["name"].string {
            name = _name
        }
    }
    
}
