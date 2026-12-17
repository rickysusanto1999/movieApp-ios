import Foundation
import SwiftyJSON

class MoviesPresenter: VTPMoviesProtocol {
    var view: PTVMoviesProtocol?
    var interactor: PTIMoviesProtocol?
    var router: PTRMoviesProtocol?
    
    func getListMovies(page: Int) {
        interactor?.getListMovies(page: page)
    }
    
    func goToDetailMovie(movieId: Int) {
        router?.pushToDetailMovie(movieId: movieId)
    }
}

extension MoviesPresenter: ITPMoviesProtocol {
    func successGetListMovies(data: Movies) {
        view?.onSuccessGetListMovies(data: data)
    }
    
    func failedGetListMovies(data: JSON) {
        view?.onFailedGetListMovies(data: data)
    }
}
