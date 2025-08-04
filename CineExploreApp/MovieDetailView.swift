//
//  MovieDetailView.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import SwiftUI
import SDWebImageSwiftUI

struct MovieDetailView: View {
    var movie: Movie

    var body: some View {
        ScrollView {
            VStack(alignment: .center, spacing: 10) {
                // Show title in large, bold text
                Text(movie.title)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                // Show poster
                WebImage(url: URL(string: "https://image.tmdb.org/t/p/w500/\(movie.poster_path)"))
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 300) // Increase the width to make the poster larger
                    .cornerRadius(12)

                // Description of Movie
                if let overview = movie.overview {
                    Text(overview)
                        .font(.body)
                        .padding()
                }
            }
            .padding()
        }
        .navigationTitle("Movie Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}


struct MovieDetailView_Previews: PreviewProvider {
    static var previews: some View {
        MovieDetailView(movie: Movie(id: 1, title: "Inception", overview: "A thief who steals corporate secrets through the use of dream-sharing technology is given the inverse task of planting an idea into the mind of a CEO.", poster_path: "/9gk7adHYeDvHkCSEqAvQNLV5Uge.jpg", vote_average: 8.8))
    }
}
