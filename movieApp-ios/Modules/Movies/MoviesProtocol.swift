import Foundation
import SwiftyJSON

protocol VTPMoviesProtocol: AnyObject {
    func getListMovies(page: Int)
}

protocol PTIMoviesProtocol: AnyObject {
    func getListMovies(page: Int)
}

protocol ITPMoviesProtocol: AnyObject {
    func successGetListMovies(data: Movies)
    func failedGetListMovies(data: JSON)
}

protocol PTVMoviesProtocol {
    func onSuccessGetListMovies(data: Movies)
    func onFailedGetListMovies(data: JSON)
}
