import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_styles.dart';
import '../../providers/app_theme_provider.dart';

class ArticleWebViewArgs {
  final String url;
  final String sourceName;

  const ArticleWebViewArgs({
    required this.url,
    required this.sourceName,
  });
}

class ArticleWebViewScreen extends StatefulWidget {
  final ArticleWebViewArgs args;

  const ArticleWebViewScreen({super.key, required this.args});

  @override
  State<ArticleWebViewScreen> createState() => _ArticleWebViewScreenState();
}

class _ArticleWebViewScreenState extends State<ArticleWebViewScreen> {
  late final WebViewController _controller;
  int _progress = 0;
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _initController();
  }

  void _initController() {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            setState(() {
              _progress = progress;
            });
          },
          onPageStarted: (String url) {
            setState(() {
              _isLoading = true;
              _hasError = false;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              _isLoading = false;
            });
          },
          onWebResourceError: (WebResourceError error) {
            if (error.isForMainFrame ?? true) {
              setState(() {
                _hasError = true;
                _isLoading = false;
              });
            }
          },
        ),
      );

    _loadUrl();
  }

  void _loadUrl() {
    final uri = Uri.tryParse(widget.args.url.trim());
    if (uri != null && (uri.isScheme('http') || uri.isScheme('https'))) {
      _controller.loadRequest(uri);
    } else {
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<AppThemeProvider>(context);
    final isDark = themeProvider.isDarkMode();

    // Dynamically adjust WebView background to prevent white flashes in dark mode
    _controller.setBackgroundColor(
      isDark ? AppColors.blackColor : AppColors.whiteColor,
    );

    return Scaffold(
      backgroundColor: isDark ? AppColors.blackColor : AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.blackColor : AppColors.whiteColor,
        iconTheme: IconThemeData(
          color: isDark ? AppColors.whiteColor : AppColors.blackColor,
        ),
        title: Text(
          widget.args.sourceName.isNotEmpty
              ? widget.args.sourceName
              : 'Article Details',
          style: isDark ? AppStyles.medium20White : AppStyles.medium20Black,
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          if (!_hasError) WebViewWidget(controller: _controller),
          if (_isLoading && !_hasError)
            LinearProgressIndicator(
              value: _progress / 100.0,
              backgroundColor: AppColors.greyColor.withValues(alpha: 0.3),
              valueColor: AlwaysStoppedAnimation<Color>(
                isDark ? AppColors.whiteColor : AppColors.blackColor,
              ),
            ),
          if (_hasError)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline_rounded,
                      color: Colors.redAccent,
                      size: 48,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Failed to load article.',
                      style: isDark ? AppStyles.bold16White : AppStyles.bold16Black,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDark ? AppColors.whiteColor : AppColors.blackColor,
                        foregroundColor: isDark ? AppColors.blackColor : AppColors.whiteColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          _hasError = false;
                          _isLoading = true;
                        });
                        _loadUrl();
                      },
                      child: Text(
                        'Retry',
                        style: isDark ? AppStyles.bold16Black : AppStyles.bold16White,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
