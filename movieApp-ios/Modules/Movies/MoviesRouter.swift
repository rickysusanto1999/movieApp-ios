import Foundation

class MoviesRouter: PTRMoviesProtocol {
    
    var navigateToDetailMovie: ((MoviesDetailScreen) -> Void)?
    
    func pushToDetailMovie(movieId: Int) {
        let view = MoviesDetailRouter.createDetailMoviesModule(movieId: movieId)
        navigateToDetailMovie?(view)
    }
}
