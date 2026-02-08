//
//  RipeningStagesView.swift
//  gnix_avocados
//
//  Created by Davi Gomes Florencio on 08/02/26.
//

import SwiftUI

struct RipeningStagesView: View {
  
  var ripeningStages: [Ripening] = ripeningData
  
  var body: some View {
    ScrollView(.horizontal,showsIndicators: false){
      VStack{
        Spacer()
        HStack(alignment: .center,spacing: 25){
          ForEach(ripeningStages){ripening in
            RipeningView(ripening: ripening)
          }
        }
        .padding(.vertical)
        .padding(.horizontal,25)
        Spacer()
      }
    }
    .edgesIgnoringSafeArea(.all)
  }
}

#Preview {
  RipeningStagesView()
}
