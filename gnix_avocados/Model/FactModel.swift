//
//  FactModel.swift
//  gnix_avocados
//
//  Created by Davi Gomes Florencio on 08/02/26.
//

import SwiftUI

struct Fact : Identifiable {
  var id:UUID = UUID()
  var image :String
  var content:String
}
