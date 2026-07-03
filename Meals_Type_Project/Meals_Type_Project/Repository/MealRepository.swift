//
//  MealRepository.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 19/06/26.
//

import Foundation

protocol MealsRepositoryProtocol {
    func fetchCategories() async throws -> [MealsItemModel]
}

class MealsRepository: MealsRepositoryProtocol {
    private let network : NetworkServiceProtocol
    
    init(network: NetworkServiceProtocol = NetworkServiceManager()) {
        self.network = network
    }
    
    func fetchCategories() async throws -> [MealsItemModel] {
        let response: MealsCategoriesResponse = try await self.network.fetchNetworkRequest(endPoint: mealCateorgierEndPoint())
        return response.categories
    }
}

extension MealsRepository {
    func mealCateorgierEndPoint() -> String {
        return "api/json/v1/1/categories.php"
    }
}
