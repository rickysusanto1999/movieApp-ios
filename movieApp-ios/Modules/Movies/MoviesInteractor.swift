import Foundation
import SwiftyJSON
import Alamofire

class MoviesInteractor: PTIMoviesProtocol {
    weak var presenter: ITPMoviesProtocol?
    
    func getListMovies(page: Int) {
        let url = Constant.BASE_URL + "discover/movie"
        let headers: HTTPHeaders = [
            "Authorization": Constant.BEARER_TOKEN,
            "accept": "application/json"
        ]
        let params: [String: Any] = [
            "include_adult": false,
            "include_video": false,
            "page": page,
            "sort_by": "popularity.desc"
        ]
        
        AF.request(url,
                   method: .get,
                   parameters: params,
                   encoding: URLEncoding.default,
                   headers: headers
        ).validate().responseData { response in
            switch response.result {
            case .success(let data):
                let json = JSON(data)
                let movieData = Movies(json)
                self.presenter?.successGetListMovies(data: movieData)
            case .failure(let error):
                if let message = response.data {
                    let errorData = JSON(message)
                    self.presenter?.failedGetListMovies(data: errorData)
                } else {
                    let errorData = JSON([
                        "status_message": error.localizedDescription
                    ])
                    self.presenter?.failedGetListMovies(data: errorData)
                }
                
            }
        }
        
    }
}
