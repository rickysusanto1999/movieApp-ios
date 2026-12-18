import SwiftUI
import SwiftyJSON

struct MoviesScreen: View {
    
    @State private var presenter: MoviesPresenter = MoviesPresenter()
    @State private var router: MoviesRouter = MoviesRouter()
    @State private var interactor: MoviesInteractor = MoviesInteractor()
    
    @State private var isLoading = false
    @State private var errorMessage = ""
    @State private var currentPage: Int = 1
    @State private var listMovies: [MoviesDetail] = []
    
    // To Movie Detail Page
    @State private var detailMovieScreen: MoviesDetailScreen?
    @State private var isDetailMovieShow = false
    
    var body: some View {
        NavigationStack {
            VStack {
                Text("Movies List").font(.system(size: 30, weight: .bold))
                if (isLoading) {
                    Spacer()
                    ProgressView("Loading...").padding()
                    Spacer()
                } else {
                    if (!listMovies.isEmpty) {
                        viewListMovies(listMovies: listMovies)
                    } else {
                        Text(errorMessage)
                    }
                }
                HStack {
                    Button {
                        if (currentPage > 1) {
                            currentPage -= 1
                            isLoading = true
                            presenter.getListMovies(page: currentPage)
                        }
                    } label: {
                        Image(systemName: "chevron.backward")
                            .font(.system(size: 15, weight: .bold))
                            .tint(Color.black)
                            .padding(10)
                            .clipShape(Circle())
                            .overlay {
                                Circle().stroke(Color.gray, lineWidth: 1)
                            }
                    }
                    .disabled(currentPage <= 1)
                    Text(String(currentPage))
                        .font(.system(size: 20, weight: .bold))
                    Button {
                        currentPage += 1
                        isLoading = true
                        presenter.getListMovies(page: currentPage)
                    } label: {
                        Image(systemName: "chevron.forward")
                            .font(.system(size: 15, weight: .bold))
                            .tint(Color.black)
                            .padding(10)
                            .clipShape(Circle())
                            .overlay {
                                Circle().stroke(Color.gray, lineWidth: 1)
                            }
                    }
                }.padding()
            }
            .navigationDestination(isPresented: $isDetailMovieShow) {
                if let detailScreen = detailMovieScreen {
                    detailScreen
                }
            }
        }
        .onAppear {
            initData()
            presenter.getListMovies(page: currentPage)
        }
    }
    
    func initData() {
        presenter.view = self
        presenter.router = router
        presenter.interactor = interactor
        
        interactor.presenter = presenter
        
        router.navigateToDetailMovie = { detailMovie in
            detailMovieScreen = detailMovie
            isDetailMovieShow = true
        }
        
        guard !isLoading else { return }
        isLoading = true
    }
    
    func viewListMovies(listMovies: [MoviesDetail]) -> some View {
        
        let columns = [
            GridItem(.flexible()),
            GridItem(.flexible())
        ]
        
        return ScrollView {
            LazyVGrid(columns: columns) {
                ForEach(listMovies, id: \.id) { movie in
                    Button {
                        presenter.goToDetailMovie(movieId: movie.id)
                    } label: {
                        VStack(spacing: 10) {
                            viewImage(imagePath: movie.posterPath)
                            Text(movie.title)
                                .font(.system(size: 15, weight: .bold))
                                .tint(Color.black)
                                .multilineTextAlignment(.center)
                                .lineLimit(2)
                                .frame(height: 40, alignment: .top)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.horizontal)
                    }
                }
            }.padding(.horizontal)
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
        .frame(width: 200)
        .frame(maxWidth: .infinity)
    }
}

extension MoviesScreen: PTVMoviesProtocol {
    func onSuccessGetListMovies(data: Movies) {
        isLoading = false
        currentPage = data.page
        listMovies = data.results
    }
    
    func onFailedGetListMovies(data: JSON) {
        isLoading = false
        errorMessage = data["status_message"].stringValue
    }
}

#Preview {
    MoviesScreen()
}
