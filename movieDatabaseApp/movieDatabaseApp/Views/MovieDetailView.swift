//
//  MovieDetailView.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-02-27.
//
// -- LINKS BELOW FOR MASKING + OVERLAYING LINEAR GRADIENTS --
// youtube.com/watch?v=mR7_GBIv3nM
// dtundwal.medium.com/mastering-masking-in-swiftui-a-guide-to-dynamic-uis-38928b35cafb
// lineargradients hackingwithswift.com/quick-start/swiftui/how-to-render-a-gradient
//
// -- LINKS BELOW FOR BUTTONS -
// hackingwithswift.com/quick-start/swiftui/how-to-create-a-tappable-button
// hackingwithswift.com/books/ios-swiftui/buttons-and-images
// 
// implementing show more/show less chatgpt.com/share/67c97f01-3d00-8010-92bb-1402abb82bb0

    import SwiftUI
    import SwiftData

struct MovieDetailView: View {
    let movieId: Int
    @State private var viewModel = MovieViewModel() // private(set) not rendering directors for backdropcarousel
    @Environment(\.modelContext) private var modelContext
    @Query private var watchlistMovies: [MovieEntity]
    @Query private var users: [User]
    @Query private var movieEntities: [MovieEntity]
    
    
   @State private var isLiked: Bool = false
    // to toggle between addToWatchlist buttons
        private var isInWatchlist: Bool {
        watchlistMovies.contains { $0.id == movieId }
}
    
    
    
    
    
    var body: some View {
        ScrollView {
            
            if let movie = viewModel.movieDetail {
                ZStack(alignment: .leading) {
                    VStack(alignment: .leading){
                        AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w500\(movie.backdropPath ?? "")")) { image in
                            image
                                .resizable()
                                .frame(height: 250)
                                .overlay(
                                    LinearGradient(gradient: Gradient(colors: [.clear,.black]), startPoint: .top, endPoint: .bottom)
                                )
                        } placeholder: {
                            ZStack{
                                Rectangle()
                                    .fill(Color.gray.opacity(0.3))
                                    .frame(height: 250)
                                Text("No connection")
                            }
                        }
                        
                        HStack{
                            Text(movie.title)
                                .font(.title)
                                .padding(.leading, 20)
                            
                            Spacer()
                            Button {
                                toggleWatchlist(movie: movie)
                            } label: {
                                Image(systemName: isInWatchlist ? "checkmark.circle.fill" : "plus.circle")
                                    .font(.system(size: 25))
                                    .foregroundColor(.gray)
                            }
                            .buttonStyle(PlainButtonStyle())
                            
                            Button {
                                toggleLike(movie: movie) // Call toggleLike with the movie to update the like status
                            } label: {
                                // Fetch the isLiked status from the watchlistMovies or other source by movie.id
                                let movieEntity = watchlistMovies.first(where: { $0.id == movie.id })
                                let isLiked = movieEntity?.isLiked ?? false // Use the isLiked status from the MovieEntity or false if not found
                                
                                Image(systemName: isLiked ? "star.fill" : "star")
                                    .font(.system(size: 25))
                                    .foregroundColor(isLiked ? .yellow : .gray)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                        
                        
                        let directors = movie.crew?.filter { $0.job == "Director" } ?? []
                        
                        Text(movie.releaseDate.prefix(4))
                            .font(.subheadline)
                            .padding(.leading, 20)
                        Text("Genres: \(movie.genres?.map { $0.name }.joined(separator: ", ") ?? "N/A")")
                            .font(.subheadline)
                            .padding(.leading, 20)
                        Text(movie.overview ?? "No overview available.")
                            .padding(20)
                        Spacer()
                        
                        Text("Starring: ")
                            .padding(.leading, 20)
                        Text("\(movie.cast?.map { $0.name }.joined(separator: ", ") ?? "N/A")")
                            .padding(.leading, 20)
                        
                        if !directors.isEmpty {
                            Text("Director: ")
                                .padding(.leading, 20)
                            Text("\(directors.map { $0.name }.joined(separator: ", "))")
                                .padding(.leading, 20)
                        } else {
                            Text("Director: ")
                        }
                        
                    }
                }
            }
        }
        .edgesIgnoringSafeArea(.top)
        .task {
            await viewModel.fetchFullMovieDetails(movieId: movieId)
        }
        
    }
    
    private func toggleWatchlist(movie: Movie) {
        if isInWatchlist {
            if let movieEntity = watchlistMovies.first(where: { $0.id == movieId }) {
                if let user = users.first, let watchlist = user.watchlist {
                    watchlist.movies.removeAll { $0.id == movieId }
                    modelContext.delete(movieEntity)
                    print("Deleted movie \(movie.title) from watchlist")
                }
            }
        } else {
            let movieEntity = MovieEntity(
                id: movie.id,
                isInWatchlist: true
            )
            if let user = users.first, let watchlist = user.watchlist {
                watchlist.movies.append(movieEntity)
                print("Added movie \(movie.title) to watchlist")
            }
            modelContext.insert(movieEntity)
        }
    }
    
    private func toggleLike(movie: Movie) {
        isLiked.toggle()
        print("Movie is \(isLiked ? "liked" : "unliked")")
        
        if let movieEntity = watchlistMovies.first(where: { $0.id == movie.id }) {
            if let user = users.first, let watchlist = user.watchlist {
                watchlist.movies.removeAll { $0.id == movie.id }
                modelContext.delete(movieEntity)
                print("Removed movie \(movie.title) from watchlist")
            }
            let updatedMovieEntity = MovieEntity(id: movie.id, isLiked: isLiked)
            
            if let user = users.first, let watchlist = user.watchlist {
                watchlist.movies.append(updatedMovieEntity)
                modelContext.insert(updatedMovieEntity)
                print("Added movie \(movie.title) to watchlist with liked status: \(isLiked)")
            }
        }
    }
}



#Preview {
}


