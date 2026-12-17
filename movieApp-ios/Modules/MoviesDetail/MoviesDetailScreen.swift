import SwiftUI
import SwiftyJSON

struct MoviesDetailScreen: View {
    
    @State private var isLoading = false
    @State private var errorMessage = ""
    @State private var detailMovie: MoviesDetail = MoviesDetail()
    
    let movieId: Int
    var presenter: MoviesDetailPresenter
    
    init(movieId: Int, presenter: MoviesDetailPresenter) {
        self.movieId = movieId
        self.presenter = presenter
    }
    
    var body: some View {
        VStack {
            Text("Detail Movie").font(.system(size: 30, weight: .bold))
            if (isLoading) {
                Spacer()
                ProgressView("Loading...").padding()
                Spacer()
            } else {
                ScrollView {
                    Text("Movie Id: \(movieId)").font(.system(size: 30, weight: .bold))
                }
            }
        }
        .onAppear {
            guard !isLoading else { return }
            isLoading = true
            presenter.view = self
            presenter.getDetailMovie(movieId: movieId)
        }.padding()
    }
}

extension MoviesDetailScreen: PTVMoviesDetailProtocol {
    func onSuccessGetDetailMovie(data: MoviesDetail) {
        isLoading = false
        detailMovie = data
    }
    
    func onFailedGetDetailMovie(data: JSON) {
        isLoading = false
        errorMessage = data["status_message"].stringValue
    }
}

#Preview {
    MoviesDetailRouter.createDetailMoviesModule(
        movieId: 1003596
    )
}
