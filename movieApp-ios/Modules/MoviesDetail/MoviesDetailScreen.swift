import SwiftUI
import SwiftyJSON

struct MoviesDetailScreen: View {
    
    @Environment(\.dismiss) private var dismiss
    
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
            ZStack {
                Text("Detail Movie")
                    .font(.system(size: 30, weight: .bold))
                    .frame(maxWidth: .infinity)
                
                HStack {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "arrow.backward")
                            .font(.system(size: 20))
                            .tint(Color.black)
                    }
                    Spacer()
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 10)
            
            if (isLoading) {
                Spacer()
                ProgressView("Loading...").padding()
                Spacer()
            } else {
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        HStack(alignment: VerticalAlignment.top, spacing: 20) {
                            viewImage(imagePath: detailMovie.posterPath)
                            VStack(alignment: .leading, spacing: 20) {
                                Text(detailMovie.title)
                                    .font(.system(size: 20, weight: .bold))
                                    .tint(Color.black)
                                    .fixedSize(horizontal: false, vertical: true)
                                    .lineLimit(2)
                                    .frame(height: 20, alignment: .top)
                                Text("Release Date: \(formatDate(date: detailMovie.releaseDate))")
                                    .font(.system(size: 20))
                                    .tint(Color.black)
                                    .fixedSize(horizontal: false, vertical: true)
                                    .lineLimit(2)
                                    .frame(height: 20, alignment: .top)
                                Text("Rating: \(String(format: "%.1f", detailMovie.voteAverage))/10")
                                    .font(.system(size: 20))
                                    .tint(Color.black)
                                    .fixedSize(horizontal: false, vertical: true)
                                    .lineLimit(2)
                                    .frame(height: 20, alignment: .top)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        Divider()
                            .frame(height: 2)
                            .background(Color.black)
                        Text("Overview")
                            .font(.system(size: 20, weight: .bold))
                            .tint(Color.black)
                        Text(detailMovie.overview)
                            .font(.system(size: 20))
                            .tint(Color.black)
                            .fixedSize(horizontal: false, vertical: true)
                            .lineLimit(1...8)
                            .frame(height: 20, alignment: .top)
                    }
                }.padding()
            }
        }
        .navigationBarBackButtonHidden(true)
        .onAppear {
            guard !isLoading else { return }
            isLoading = true
            presenter.view = self
            presenter.getDetailMovie(movieId: movieId)
        }
    }
    
    func viewImage(imagePath: String) -> some View {
        return AsyncImage(url: URL(string: Constant.BASE_URL_IMAGE + imagePath)
        ) { phase in
            switch phase {
            case .success(let image):
                image.resizable().scaledToFill()
            case .failure(_):
                Image(systemName: "photo").resizable().scaledToFit()
            case .empty:
                ProgressView()
            @unknown default:
                EmptyView()
            }
        }
        .frame(width: 150, height: 250).clipped()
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

extension MoviesDetailScreen {
    func formatDate(date: String) -> String {
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "yyyy-MM-dd"
        inputFormatter.locale = Locale(identifier: "en_US_POSIX")
        
        let outputFormatter = DateFormatter()
        outputFormatter.dateFormat = "dd-MM-yyyy"
        
        guard let formattedDate = inputFormatter.date(from: date) else {
            return date
        }
        
        return outputFormatter.string(from: formattedDate)
    }
}

#Preview {
    MoviesDetailRouter.createDetailMoviesModule(
        movieId: 1003596
    )
}
