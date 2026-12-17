import Foundation
import SwiftyJSON

struct Countries {
    var code: String = ""
    var nameEnglish: String? = nil
    var nameNative: String? = nil
    var name: String? = nil
    
    init() {}
    
    init(code: String, nameEnglish: String?, nameNative: String?, name: String?) {
        self.code = code
        self.nameEnglish = nameEnglish
        self.nameNative = nameNative
        self.name = name
    }
    
    init (_ json: JSON) {
        if let _code = json["iso_3166_1"].string {
            code = _code
        }
        if let _nameEnglish = json["english_name"].string {
            nameEnglish = _nameEnglish
        }
        if let _nameNative = json["native_name"].string {
            nameNative = _nameNative
        }
        if let _name = json["name"].string {
            name = _name
        }
    }
}
