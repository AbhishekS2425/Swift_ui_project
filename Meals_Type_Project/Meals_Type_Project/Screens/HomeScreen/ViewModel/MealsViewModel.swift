//
//  MealsViewModel.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 19/06/26.
//

import Foundation
import Combine

@MainActor
class MealsViewModel: ObservableObject {
    @Published var mealCategories : [MealsItemModel] = []
    @Published var isLoading = false
    @Published var errorMessage: String? = nil
    @Published var showErrorAlert = false
    
    private let mealRepository: MealsRepositoryProtocol
    
    init(mealRepository: MealsRepositoryProtocol? = nil) {
        self.mealRepository = mealRepository ?? MealsRepository()
    }
    
    func fetchCategories() async {
        isLoading = true
        errorMessage = nil
        defer {
            isLoading = false
        }
        do {
            mealCategories = try await mealRepository.fetchCategories()
        }catch {
            errorMessage = error.localizedDescription
            showErrorAlert = true
        }
    }
}
