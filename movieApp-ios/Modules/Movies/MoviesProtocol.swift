import Foundation
import SwiftyJSON

protocol VTPMoviesProtocol: AnyObject {
    var view: PTVMoviesProtocol? {get set}
    var interactor: PTIMoviesProtocol? {get set}
    var router: PTRMoviesProtocol? {get set}
    
    func getListMovies(page: Int)
    func goToDetailMovie(movieId: Int)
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

protocol PTRMoviesProtocol: AnyObject {
    func pushToDetailMovie(movieId: Int)
}
