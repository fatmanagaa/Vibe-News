import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_routes.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/utils/extensions/context_extensions.dart';
import '../../../../model/news_response.dart';
import '../../../../providers/app_theme_provider.dart';
import '../../../article_web_view/article_web_view_screen.dart';
import '../../widget/main_loading_widget.dart';

typedef NewsModel = News;

class NewsBottomSheet extends StatelessWidget {
  final NewsModel news;

  const NewsBottomSheet({super.key, required this.news});

  static Future<void> show(BuildContext context, NewsModel news) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
      builder: (context) => NewsBottomSheet(news: news),
    );
  }

  static bool _isValidUrl(String? url) {
    if (url == null || url.trim().isEmpty) return false;
    final uri = Uri.tryParse(url.trim());
    return uri != null &&
        (uri.isScheme('http') || uri.isScheme('https')) &&
        uri.host.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    final height = context.height;
    final themeProvider = Provider.of<AppThemeProvider>(context);
    final isDark = themeProvider.isDarkMode();

    final String contentText = (news.content != null && news.content!.trim().isNotEmpty)
        ? news.content!
        : (news.description ?? 'No description available for this article.');

    return SafeArea(
      child: Container(
        margin: const EdgeInsets.only(left: 16, right: 16, bottom: 24),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? AppColors.blackColor : AppColors.whiteColor,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isDark ? AppColors.whiteColor : AppColors.blackColor,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: (isDark ? Colors.white : Colors.black).withValues(alpha: 0.12),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Rounded News Image with BoxFit.cover and loading/error fallback
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SizedBox(
                height: height * 0.25,
                width: double.infinity,
                child: news.urlToImage != null && news.urlToImage!.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: news.urlToImage!,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => const MainLoadingWidget(),
                        errorWidget: (context, url, error) => Container(
                          color: isDark ? const Color(0xFF262626) : Colors.grey.shade200,
                          child: const Icon(
                            Icons.broken_image_outlined,
                            size: 40,
                            color: AppColors.greyColor,
                          ),
                        ),
                      )
                    : Container(
                        color: isDark ? const Color(0xFF262626) : Colors.grey.shade200,
                        child: const Icon(
                          Icons.image_not_supported_outlined,
                          size: 40,
                          color: AppColors.greyColor,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 14),

            // Full, non-truncated content / description text adapting to theme
            Flexible(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Text(
                  contentText,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: isDark ? AppColors.whiteColor : AppColors.blackColor,
                    height: 1.45,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),

            // Full-width action button adapting to theme
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark ? AppColors.whiteColor : AppColors.blackColor,
                  foregroundColor: isDark ? AppColors.blackColor : AppColors.whiteColor,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () {
                  final rawUrl = news.url;
                  if (!_isValidUrl(rawUrl)) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Invalid or unavailable article link.'),
                        backgroundColor: Colors.redAccent,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                    return;
                  }

                  Navigator.pop(context); // Close bottom sheet
                  Navigator.pushNamed(
                    context,
                    AppRoutes.articleWebViewScreen,
                    arguments: ArticleWebViewArgs(
                      url: rawUrl!.trim(),
                      sourceName: news.source?.name ?? 'News Article',
                    ),
                  );
                },
                child: Text(
                  'View Full Article',
                  style: isDark ? AppStyles.bold16Black : AppStyles.bold16White,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
