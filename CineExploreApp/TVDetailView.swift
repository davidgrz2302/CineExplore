//
//  TVDetailView.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import SwiftUI
import SDWebImageSwiftUI

struct TVShowDetailView: View {
    var show: TVShow

    var body: some View {
        ScrollView {
            VStack(alignment: .center, spacing: 10) {
                // Show title in large, bold text
                Text(show.name)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                // Show poster
                WebImage(url: URL(string: "https://image.tmdb.org/t/p/w500/\(show.poster_path)"))
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 300)
                    .cornerRadius(12)

                // Description of TV Show
                if let overview = show.overview {
                    Text(overview)
                        .font(.body)
                        .padding()
                }

                // Air date
                Text("First aired on \(show.first_air_date)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            .padding()
        }
        .navigationTitle("TV Show Details") // Navigation bar title
        .navigationBarTitleDisplayMode(.inline)
    }
}

// Preview provider for SwiftUI previews
struct TVShowDetailView_Previews: PreviewProvider {
    static var previews: some View {
        TVShowDetailView(show: TVShow(
            id: 100,
            name: "Stranger Things",
            overview: "When a young boy vanishes, a small town uncovers a mystery involving secret experiments, terrifying supernatural forces and one strange little girl.",
            poster_path: "/x2LSRK2Cm7MZhjluni1msVJ3wDF.jpg",
            vote_average: 8.9,
            first_air_date: "2016-07-15"
        ))
    }
}

