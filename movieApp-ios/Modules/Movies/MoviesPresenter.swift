import Foundation
import SwiftyJSON

class MoviesPresenter: VTPMoviesProtocol {
    var view: PTVMoviesProtocol?
    var interactor: PTIMoviesProtocol?
    
    init() {
        let interactor = MoviesInteractor()
        self.interactor = interactor
        interactor.presenter = self
    }
    
    func getListMovies(page: Int) {
        interactor?.getListMovies(page: page)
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
