//
//  RecipeModeel.swift
//  gnix_avocados
//
//  Created by Davi Gomes Florencio on 08/02/26.
//

import SwiftUI

struct Recipe: Identifiable{
  var id:UUID = UUID()
  var title:String
  var headline:String
  var image:String
  var rating:Int
  var serves:Int
  var preparation:Int
  var cooking:Int
  var instructions: [String]
  var ingredients: [String]
}
