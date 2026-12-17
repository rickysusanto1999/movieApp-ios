import Foundation
import SwiftyJSON
import Alamofire

class MoviesDetailInteractor: PTIMoviesDetailProtocol {
    weak var presenter: ITPMoviesDetailProtocol?
    
    func getDetailMovie(movieId: Int) {
        let url = Constant.BASE_URL + "movie/\(movieId)"
        let headers: HTTPHeaders = [
            "Authorization": Constant.BEARER_TOKEN,
            "accept": "application/json"
        ]
        
        let params: [String: Any] = [
            "language": "en-US"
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
                let movieDetailData = MoviesDetail(json)
                self.presenter?.successGetDetailMovie(data: movieDetailData)
            case .failure(let error):
                if let message = response.data {
                    let errorData = JSON(message)
                    self.presenter?.failedGetDetailMovie(data: errorData)
                } else {
                    let errorData = JSON([
                        "status_message": error.localizedDescription
                    ])
                    self.presenter?.failedGetDetailMovie(data: errorData)
                }
                
            }
        }
    }
    
}
