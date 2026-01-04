import 'package:flutter/material.dart';
import 'package:flutter_highlight/flutter_highlight.dart';
import 'package:flutter_highlight/themes/monokai-sublime.dart';
import 'package:clipboard/clipboard.dart';
import 'package:codereview/widgets/components/glass_container.dart';
import 'package:codereview/core/utils/appcolors.dart';
import 'package:codereview/core/utils/appconstants.dart';
import 'package:codereview/core/utils/dimension.dart';

class CodeDisplayWidget extends StatelessWidget {
  final String code;
  final String language;
  final bool showLineNumbers;
  final bool showCopyButton;

  const CodeDisplayWidget({
    super.key,
    required this.code,
    required this.language,
    this.showLineNumbers = true,
    this.showCopyButton = false,
  });

  @override
  Widget build(BuildContext context) {
    final dimension = Dimension(context);
    final scale = dimension.scale;
    final lines = code.split('\n');

    return GlassContainer(
      borderRadius: AppConstants.radiusLG,
      padding: EdgeInsets.zero,
      child: Stack(
        children: [
          // Code with Syntax Highlighting
          Container(
            padding: EdgeInsets.all(16 * scale),
            decoration: BoxDecoration(
              color: const Color(0xFF23241F), // Monokai background
              borderRadius: BorderRadius.circular(AppConstants.radiusLG),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Line Numbers
                  if (showLineNumbers)
                    Container(
                      padding: EdgeInsets.only(right: 16 * scale),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: List.generate(
                          lines.length,
                          (i) => Text(
                            '${i + 1}',
                            style: TextStyle(
                              fontFamily: 'monospace',
                              fontSize: AppConstants.codeFontSize,
                              color: Colors.grey[600],
                              height: AppConstants.codeLineHeight,
                            ),
                          ),
                        ),
                      ),
                    ),

                  // Highlighted Code
                  HighlightView(
                    code,
                    language: _getLanguageKey(language),
                    theme: monokaiSublimeTheme,
                    padding: EdgeInsets.zero,
                    textStyle: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: AppConstants.codeFontSize,
                      height: AppConstants.codeLineHeight,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Copy Button
          if (showCopyButton)
            Positioned(
              top: 12 * scale,
              right: 12 * scale,
              child: GlassContainer(
                padding: EdgeInsets.all(8 * scale),
                borderRadius: AppConstants.radiusSM,
                child: InkWell(
                  onTap: () {
                    FlutterClipboard.copy(code);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Code copied to clipboard'),
                        duration: Duration(seconds: 2),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  child: Icon(
                    Icons.copy_rounded,
                    size: AppConstants.iconSM,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _getLanguageKey(String language) {
    // Map common language names to flutter_highlight keys
    final languageMap = {
      'dart': 'dart',
      'python': 'python',
      'javascript': 'javascript',
      'java': 'java',
      'c++': 'cpp',
      'cpp': 'cpp',
      'c': 'c',
      'go': 'go',
      'rust': 'rust',
      'typescript': 'typescript',
      'html': 'xml',
      'css': 'css',
      'json': 'json',
    };

    return languageMap[language.toLowerCase()] ?? 'plaintext';
  }
}
