import Foundation
import SwiftyJSON

class MoviesDetailPresenter: VTPMoviesDetailProtocol {
    var view: PTVMoviesDetailProtocol?
    var interactor: PTIMoviesDetailProtocol?
    
    func getDetailMovie(movieId: Int) {
        interactor?.getDetailMovie(movieId: movieId)
    }
    
}

extension MoviesDetailPresenter: ITPMoviesDetailProtocol {
    func successGetDetailMovie(data: MoviesDetail) {
//        view?.onSuccessGetListMovies(data: data)
    }
    
    func failedGetDetailMovie(data: JSON) {
//        view?.onFailedGetListMovies(data: data)
    }
}
