import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/utils/app_colors.dart';
import 'package:news_app/core/utils/app_styles.dart';
import 'package:news_app/data/repository/news/repository/news_repository.dart';
import 'package:news_app/di/di_injectable.dart';
import 'package:news_app/features/home/news/news_item.dart';
import 'package:news_app/features/home/widget/main_error_widget.dart';
import 'package:news_app/features/home/widget/main_loading_widget.dart';
import 'package:news_app/providers/app_theme_provider.dart';
import 'package:provider/provider.dart';
import 'cubit/search_cubit.dart';
import 'cubit/search_states.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late final SearchCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = getIt.isRegistered<SearchCubit>()
        ? getIt<SearchCubit>()
        : SearchCubit(newsRepository: getIt<NewsRepository>());

    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.hasClients &&
        _scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200) {
      _cubit.loadMore();
    }
  }

  void _clearSearch() {
    _searchController.clear();
    _cubit.resetSearch();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    _cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppThemeProvider>(
      builder: (context, themeProvider, child) {
        final isDark = themeProvider.isDarkMode();
        final bgColor = isDark ? AppColors.blackColor : AppColors.whiteColor;
        final textColor = isDark ? AppColors.whiteColor : AppColors.blackColor;
        final textStyle = isDark ? AppStyles.medium14White : AppStyles.medium14Black;
        final headerStyle = isDark ? AppStyles.medium20White : AppStyles.medium20Black;

        return BlocProvider<SearchCubit>.value(
          value: _cubit,
          child: Scaffold(
            backgroundColor: bgColor,
            body: SafeArea(
              child: Column(
                children: [
                  // Search Input Field matching design, dynamically themed
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: ValueListenableBuilder<TextEditingValue>(
                      valueListenable: _searchController,
                      builder: (context, value, _) {
                        final hasText = value.text.isNotEmpty;
                        return TextField(
                          controller: _searchController,
                          autofocus: true,
                          style: textStyle,
                          cursorColor: textColor,
                          onChanged: _cubit.onQueryChanged,
                          decoration: InputDecoration(
                            hintText: 'Search',
                            hintStyle: textStyle.copyWith(
                              color: AppColors.greyColor,
                            ),
                            prefixIcon: Icon(
                              Icons.search,
                              color: textColor,
                              size: 24,
                            ),
                            suffixIcon: IconButton(
                              icon: Icon(
                                Icons.close,
                                color: textColor,
                                size: 22,
                              ),
                              onPressed: () {
                                if (hasText) {
                                  _clearSearch();
                                } else {
                                  Navigator.maybePop(context);
                                }
                              },
                            ),
                            filled: true,
                            fillColor: Colors.transparent,
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 14,
                              horizontal: 16,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide(
                                color: textColor,
                                width: 1.5,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide(
                                color: textColor,
                                width: 2.0,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // Search States & List
                  Expanded(
                    child: BlocBuilder<SearchCubit, SearchStates>(
                      builder: (context, state) {
                        if (state is SearchLoadingState) {
                          return const MainLoadingWidget();
                        } else if (state is SearchEmptyState) {
                          return Center(
                            child: Text(
                              'No articles found',
                              style: headerStyle,
                            ),
                          );
                        } else if (state is SearchErrorState) {
                          return MainErrorWidget(
                            errorMsg: state.errorMessage,
                            onRetry: () =>
                                _cubit.onQueryChanged(_searchController.text),
                          );
                        } else if (state is SearchSuccessState) {
                          return ListView.builder(
                            controller: _scrollController,
                            physics: const BouncingScrollPhysics(),
                            itemCount: state.newsList.length +
                                (state.isLoadingMore ? 1 : 0),
                            itemBuilder: (context, index) {
                              if (index == state.newsList.length) {
                                return const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 16),
                                  child: MainLoadingWidget(),
                                );
                              }
                              return NewsItem(news: state.newsList[index]);
                            },
                          );
                        }
                        // SearchInitialState:
                        return Center(
                          child: Text(
                            'Search for news topics or headlines',
                            style: textStyle.copyWith(
                              color: AppColors.greyColor,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
