//
//  TermsAndConditionsView.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-03-13.
//

import SwiftUI

struct TermsAndConditionsView: View {
    var body: some View {
        
        ZStack {
            Color.black
                .ignoresSafeArea()
        
                VStack() {
                    Text("don't use our search function in front of kids pls")
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
            }
        }
    }
}
#Preview {
    TermsAndConditionsView()
}
