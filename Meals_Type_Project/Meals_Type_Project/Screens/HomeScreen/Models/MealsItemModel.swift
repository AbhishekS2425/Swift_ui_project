//
//  MealsItemModel.swift
//  Meals_Type_Project
//
//  Created by Manisha Sinha on 19/06/26.
//

import Foundation

struct MealsCategoriesResponse: Decodable {
    let categories: [MealsItemModel]
}

// MARK: - Category
struct MealsItemModel: Decodable {
    let idCategory, category: String
    let categoryThumb: String
    let categoryDescription: String
    
    enum CodingKeys: String, CodingKey {
        case idCategory = "idCategory"
        case category = "strCategory"
        case categoryThumb = "strCategoryThumb"
        case categoryDescription = "strCategoryDescription"
    }
}
