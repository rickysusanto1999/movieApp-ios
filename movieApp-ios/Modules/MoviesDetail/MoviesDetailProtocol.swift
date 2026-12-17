import Foundation
import SwiftyJSON

protocol VTPMoviesDetailProtocol: AnyObject {
    var view: PTVMoviesDetailProtocol? {get set}
    var interactor: PTIMoviesDetailProtocol? {get set}
    
    func getDetailMovie(movieId: Int)
}

protocol PTIMoviesDetailProtocol: AnyObject {
    func getDetailMovie(movieId: Int)
}

protocol ITPMoviesDetailProtocol: AnyObject {
    func successGetDetailMovie(data: MoviesDetail)
    func failedGetDetailMovie(data: JSON)
}

protocol PTVMoviesDetailProtocol {
    func onSuccessGetDetailMovie(data: MoviesDetail)
    func onFailedGetDetailMovie(data: JSON)
}
