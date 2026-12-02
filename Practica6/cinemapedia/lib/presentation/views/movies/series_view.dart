import 'dart:async';

import 'package:cinemapedia/config/helpers/human_formats.dart';
import 'package:cinemapedia/config/localization/app_strings.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/delegates/search_movie_delegate.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_repository_provider.dart';
import 'package:cinemapedia/presentation/providers/series/popular_series_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SeriesView extends ConsumerWidget {
  const SeriesView({super.key});

  Future<void> _searchSeries(BuildContext context, WidgetRef ref) async {
    final strings = context.strings;
    final selectedSeries = await showSearch<Movie?>(
      context: context,
      delegate: SearchMovieDelegate(
        initialMovies: const [],
        searchFieldLabel: strings.searchSeries,
        searchMovies: (query) =>
            ref.read(movieRepositoryProvider).searchSeries(query),
      ),
    );
    if (selectedSeries == null || !context.mounted) return;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => _SeriesSearchDetails(series: selectedSeries),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final state = ref.watch(popularSeriesProvider);

    if (state.movies.isEmpty &&
        !state.isLoading &&
        !state.hasLoaded &&
        state.error == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted) return;
        ref.read(popularSeriesProvider.notifier).loadNextPage();
      });
    }

    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification.metrics.extentAfter < 300 &&
            !state.isLoading &&
            state.hasMore &&
            state.error == null) {
          unawaited(ref.read(popularSeriesProvider.notifier).loadNextPage());
        }
        return false;
      },
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: Text(strings.series),
            actions: [
              IconButton(
                tooltip: strings.searchSeries,
                onPressed: () => _searchSeries(context, ref),
                icon: const Icon(Icons.search),
              ),
            ],
            leading: Builder(
              builder: (context) => IconButton(
                tooltip: strings.openMenu,
                onPressed: () => Scaffold.of(context).openDrawer(),
                icon: const Icon(Icons.menu),
              ),
            ),
          ),
          if (state.error != null && state.movies.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: _SeriesError(
                message: strings.seriesLoadError,
                onRetry: () =>
                    ref.read(popularSeriesProvider.notifier).loadNextPage(),
              ),
            )
          else if (state.movies.isEmpty && !state.hasLoaded)
            const SliverFillRemaining(
              hasScrollBody: false,
              child: Center(child: CircularProgressIndicator()),
            )
          else if (state.movies.isEmpty && state.hasLoaded)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(child: Text(strings.seriesEmpty)),
            )
          else ...[
            SliverPadding(
              padding: const EdgeInsets.all(12),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final series = state.movies[index];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            series.posterPath,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                const Center(
                                  child: Icon(Icons.tv_outlined, size: 48),
                                ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        series.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      Text(
                        HumanFormats.decimal(
                          series.voteAverage,
                          locale: Localizations.localeOf(context).languageCode,
                        ),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  );
                }, childCount: state.movies.length),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.55,
                ),
              ),
            ),
            if (state.isLoading)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                ),
              ),
            if (state.error != null)
              SliverToBoxAdapter(
                child: TextButton(
                  onPressed: () =>
                      ref.read(popularSeriesProvider.notifier).loadNextPage(),
                  child: Text(strings.retry),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _SeriesSearchDetails extends StatelessWidget {
  final Movie series;

  const _SeriesSearchDetails({required this.series});

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      series.posterPath,
                      width: 96,
                      height: 144,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const SizedBox(
                            width: 96,
                            height: 144,
                            child: Icon(Icons.tv_outlined, size: 40),
                          ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(series.title, style: textTheme.titleLarge),
                        const SizedBox(height: 8),
                        Text(
                          series.overview.isEmpty
                              ? strings.synopsisUnavailable
                              : series.overview,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          HumanFormats.decimal(
                            series.voteAverage,
                            locale: Localizations.localeOf(context)
                                .languageCode,
                          ),
                          style: textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(strings.close),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SeriesError extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _SeriesError({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          FilledButton(onPressed: onRetry, child: Text(context.strings.retry)),
        ],
      ),
    ),
  );
}
