import Foundation

class MoviesDetailRouter {
    static func createDetailMoviesModule(movieId: Int) -> MoviesDetailScreen {
        let presenter = MoviesDetailPresenter()
        let interactor = MoviesDetailInteractor()
        let view = MoviesDetailScreen(
            movieId: movieId,
            presenter: presenter
        )
        
        presenter.interactor = interactor
        interactor.presenter = presenter
        
        return view
    }
    
}
