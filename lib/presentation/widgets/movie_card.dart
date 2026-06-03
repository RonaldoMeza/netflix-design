import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import 'package:netflix_design/core/constants/app_colors.dart';
import 'package:netflix_design/data/models/movie_model.dart';

class MovieCard extends StatefulWidget {
  final Movie movie;
  final int? rank;

  const MovieCard({
    super.key,
    required this.movie,
    this.rank,
  });

  @override
  State<MovieCard> createState() => _MovieCardState();
}

class _MovieCardState extends State<MovieCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(horizontal: 8),
        transform: _isHovered 
            ? (Matrix4.identity()..scale(1.05)) 
            : Matrix4.identity(),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Movie Poster
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: widget.movie.fullPosterPath,
                width: 160,
                height: 240,
                fit: BoxFit.cover,
                placeholder: (context, url) => Shimmer.fromColors(
                  baseColor: Colors.grey[900]!,
                  highlightColor: Colors.grey[800]!,
                  child: Container(
                    width: 160,
                    height: 240,
                    color: Colors.black,
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  width: 160,
                  height: 240,
                  color: AppColors.darkGray,
                  child: const Icon(Icons.error, color: AppColors.netflixRed),
                ),
              ),
            ),
            
            // Rank Number (for Trending Section)
            if (widget.rank != null)
              Positioned(
                left: -25,
                bottom: -15,
                child: Text(
                  '${widget.rank}',
                  style: TextStyle(
                    fontSize: 100,
                    fontWeight: FontWeight.w900,
                    color: Colors.black,
                    shadows: [
                      Shadow(
                        offset: const Offset(-2, -2),
                        color: Colors.white.withOpacity(0.8),
                      ),
                      Shadow(
                        offset: const Offset(2, -2),
                        color: Colors.white.withOpacity(0.8),
                      ),
                      Shadow(
                        offset: const Offset(2, 2),
                        color: Colors.white.withOpacity(0.8),
                      ),
                      Shadow(
                        offset: const Offset(-2, 2),
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ],
                  ),
                ),
              ),
              
            // Hover Overlay
            if (_isHovered)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withOpacity(0.8),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.movie.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            widget.movie.voteAverage.toStringAsFixed(1),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
