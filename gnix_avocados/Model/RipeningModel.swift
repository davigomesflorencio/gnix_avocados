//
//  RipeningModel.swift
//  gnix_avocados
//
//  Created by Davi Gomes Florencio on 08/02/26.
//

import SwiftUI

struct Ripening: Identifiable{
  var id:UUID = UUID()
  var image:String
  var stage:String
  var title:String
  var description:String
  var ripeness:String
  var instruction:String
}
