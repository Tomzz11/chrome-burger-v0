

// use("sample_mflix");


// 115
// db.movies.aggregate([
//     {$match: {directors: "Christopher Nolan"}},
//     {$sort: {yesr: -1}},
//     {$limit: 5},
//     {$project: {_id: 0, title:1, year: 1}},
// ]);



//116
// db.movies.aggregate([
//     { $match: { year: { $gte: 2000, $lte: 2010 } } },
//     { $group: { _id: "$year", totalMovies: { $sum: 1 } } },
//     { $sort: { _id: 1 } }
// ])



// 117
// db.movies.aggregate([
//     { $unwind: "$genres" },
//     { $sortByCount: "$genres" },   // groups + counts + sorts, all in one
//     { $limit: 10 }
// ])




// 118
// db.comments.aggregate([
//   {
//     $lookup: {
//       from: "movies",          // right-hand collection
//       localField: "movie_id",  // value present in comments
//       foreignField: "_id",     // matching field in movies
//       as: "movie"              // new array field to hold matches
//     }
//   },
//   { $unwind: "$movie" },       // flatten the single match
//   {
//     $project: {                // keep it tidy
//       _id: 0,
//       text: 1,
//       movieTitle: "$movie.title"
//     }
//   },
//   { $limit: 3 }
// ])




// 119
// db.movies.aggregate([
//   {
//     $match: {
//       $and: [
//         { year: { $gt: 2010 } },
//         { "imdb.rating": { $gte: 8.0 } }
//       ]
//     }
//   },
//   { $project: { _id: 0, title: 1, year: 1, "imdb.rating": 1 } }
// ])




// 120
// db.movies.aggregate([
//   {
//     $match: {
//       $or: [
//         { languages: "English" },
//         { languages: "French" }
//       ]
//     }
//   },
//   { $project: { _id: 0, title: 1, languages: 1 } }
// ])



// 121
// db.movies.aggregate([
//   {
//     $match: {
//       $and: [
//         { year: { $gte: 2000, $lte: 2009 } },   
//         {
//           $or: [                               
//             { genres: "Drama" },
//             { "imdb.rating": { $gte: 7.0 } }
//           ]
//         }
//       ]
//     }
//   },
//   { $limit: 10 },
//   { $project: { _id: 0, title: 1, year: 1, genres: 1, "imdb.rating": 1 } }
// ])
























