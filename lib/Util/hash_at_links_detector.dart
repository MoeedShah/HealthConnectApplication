import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';


/// Trim Modes (By Length, By Line)
// enum TrimMode {
//   Length,
//   Line,
// }

const String _kEllipsis = '\u2026';
const String _kLineSeparator = '\u2028';

abstract class CustomSmartTextElement {}

/// Represents an element containing a link
class LinkElement extends CustomSmartTextElement {
  LinkElement(this.url);

  final String url;

  @override
  String toString() {
    return 'LinkElement: $url';
  }
}

/// Represents an element containing a hashTag
class HashTagElement extends CustomSmartTextElement {
  HashTagElement(this.tag);

  final String tag;

  @override
  String toString() {
    return "HashTagElement: $tag";
  }
}

/// Represents an element containing a At
class AtElement extends CustomSmartTextElement {
  AtElement(this.at);

  final String at;

  @override
  String toString() {
    return "AtElement: $at";
  }
}

/// Represents an element containing text
class TextElement extends CustomSmartTextElement {
  TextElement(this.text);

  final String text;

  @override
  String toString() {
    return "TextElement: $text";
  }
}

final _linkRegex = RegExp(
    r"(http(s)?:\/\/.)?(www\.)?[-a-zA-Z0-9@:%._\+~#=]{2,256}\.[a-z]{2,6}\b([-a-zA-Z0-9@:%_\+.~#?&//=]*)",
    caseSensitive: false);

/// Turns [text] into a list of [SmartTextElement]
List<CustomSmartTextElement> _smartify(
  String text,
  bool link,
  bool hashTag,
  bool at,
) {
  final List<CustomSmartTextElement> span = [];
  final lines = text.split('\n');

  for (int i = 0; i < lines.length; i++) {
    final words = lines[i].split(' ');
    for (final word in words) {
      if (link && _linkRegex.hasMatch(word)) {
        span.add(LinkElement(word + " "));
      } else {
        span.add(TextElement(word + " "));
      }
    }
    if (i != lines.length - 1) {
      span.add(TextElement('\n'));
    }
  }
  return span;
}

/// Callback with URL to open
typedef StringCallback(String url);

/// Turns URLs into links
class CustomSmartText extends StatefulWidget {
  /// Text to be linkified
  final String text;

  /// Style for non-link text
  final TextStyle? style;

  /// Style of link text
  final TextStyle? linkStyle;

  /// Style of HashTag text
  final TextStyle? tagStyle;

  /// Style of At text
  final TextStyle? atStyle;

  /// Callback for tapping a link
  final StringCallback? onUrlClicked;

  /// Callback for tapping a tag
  final StringCallback? onTagClick;

  // final int? maxLines;

  /// Callback for tapping a at
  final StringCallback? onAtClick;

  final bool disableLinks;
  final bool disableAt;
  final bool disableHashTag;

  /// must specify trimLines value if enable it.
  final bool disableMaxLines;

  /// Expanded label
  final String trimExpandedText;

  /// Callback for tapping expanded label
  final Function()? expandedTxtBtnCallBack;

  /// Collapse label
  final String trimCollapsedText;

  /// Callback for tapping collapsed label
  final Function()? collapsedTxtBtnCallBack;

  /// Expansion and Collapse label color
  final Color? colorClickableText;

  // final int trimLength;
  final int? trimLines;

  // final TrimMode trimMode;

  /// Text Alignment
  final TextAlign? textAlign;

  /// Text Direction
  final TextDirection? textDirection;

  /// Locale
  final Locale? locale;

  /// Text Scale Factor
  final double? textScaleFactor;

  const CustomSmartText({
    Key? key,
    required this.text,
    this.style,
    this.linkStyle,
    this.tagStyle,
    this.atStyle,
    // this.maxLines,
    this.onUrlClicked,
    this.onAtClick,
    this.onTagClick,
    this.disableLinks = false,
    this.disableAt = false,
    this.disableHashTag = false,
    this.disableMaxLines = false,
    this.trimExpandedText = '  (show less)',
    this.expandedTxtBtnCallBack,
    this.trimCollapsedText = '...show more',
    this.collapsedTxtBtnCallBack,
    this.colorClickableText,
    // this.trimLength = 250,
    this.trimLines = 5,
    // this.trimMode = TrimMode.Line,
    this.textAlign,
    this.textDirection,
    this.locale,
    this.textScaleFactor,
  }) : super(key: key);

  @override
  State<CustomSmartText> createState() => _CustomSmartTextState();
}

class _CustomSmartTextState extends State<CustomSmartText> {
  /// collapse and expansion flag
  bool _readMore = false;

  /// read more flag tab action function
  void _onTapReadFlag() {
    setState(() => _readMore = !_readMore);
    debugPrint('$_readMore');
    if (_readMore && widget.collapsedTxtBtnCallBack != null) {
      widget.collapsedTxtBtnCallBack!();
    } else if (widget.expandedTxtBtnCallBack != null) {
      widget.expandedTxtBtnCallBack!();
    }
  }

  /// Raw TextSpan builder for more control on the RichText
  TextSpan _buildTextSpan({
    required String text,
    TextStyle style = const TextStyle(color: Colors.blue),
    TextStyle linkStyle = const TextStyle(color: Colors.blue),
    TextStyle tagStyle = const TextStyle(color: Colors.blue),
    TextStyle atStyle = const TextStyle(color: Colors.blue),
    StringCallback? onOpen,
    StringCallback? onTagClick,
    StringCallback? onAtClick,
  }) {
    void _onOpen(String url) {
      if (onOpen != null) {
        onOpen(url);
      }
    }

    void _onTagClick(String url) {
      if (onTagClick != null) {
        onTagClick(url);
      }
    }

    void _onAtClick(String url) {
      if (onAtClick != null) {
        onAtClick(url);
      }
    }

    final elements = _smartify(
        text, !widget.disableLinks, !widget.disableHashTag, !widget.disableAt);

    return TextSpan(
      children: elements.map<TextSpan>((element) {
        if (element is TextElement) {
          return TextSpan(
            text: element.text,
            style: style,
          );
        } else if (element is LinkElement) {
          return LinkTextSpan(
            text: element.url,
            style: linkStyle,
            onPressed: () => _onOpen(element.url),
          );
        } else if (element is HashTagElement) {
          return LinkTextSpan(
            text: element.tag,
            style: tagStyle,
            onPressed: () => _onTagClick(element.tag),
          );
        } else if (element is AtElement) {
          return LinkTextSpan(
            text: element.at,
            style: atStyle,
            onPressed: () => _onAtClick(element.at),
          );
        }
        final e = element as TextElement;
        return TextSpan(
          text: e.text,
          style: style,
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final DefaultTextStyle defaultTextStyle = DefaultTextStyle.of(context);

    TextStyle? effectiveTextStyle = widget.style;
    if (widget.style == null || widget.style!.inherit) {
      effectiveTextStyle = defaultTextStyle.style.merge(widget.style);
    }

    final textAlign =
        widget.textAlign ?? defaultTextStyle.textAlign ?? TextAlign.start;
    final textDirection = widget.textDirection ?? Directionality.of(context);
    final textScaleFactor =
        widget.textScaleFactor ?? MediaQuery.textScaleFactorOf(context);
    final overflow = defaultTextStyle.overflow;
    final locale = widget.locale ?? Localizations.maybeLocaleOf(context);

    TextSpan readMoreTextSpan = LinkTextSpan(
      text: !_readMore ? widget.trimCollapsedText : widget.trimExpandedText,
      style: effectiveTextStyle?.copyWith(color: widget.colorClickableText) ??
          TextStyle(),
      onPressed: _onTapReadFlag,
    );

    Widget result = LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        assert(constraints.hasBoundedWidth);
        final double maxWidth = constraints.maxWidth;
        TextPainter? textPainter;
        if (!widget.disableMaxLines) {
          // Create a TextSpan with data
          final text = TextSpan(
            style: effectiveTextStyle,
            text: widget.text,
          );

          // Layout and measure link
          textPainter = TextPainter(
            text: readMoreTextSpan,
            textAlign: textAlign,
            textDirection: textDirection,
            textScaleFactor: textScaleFactor,
            maxLines: widget.trimLines,
            ellipsis: overflow == TextOverflow.ellipsis ? _kEllipsis : null,
            locale: locale,
          );
          textPainter.layout(
              minWidth: constraints.minWidth, maxWidth: maxWidth);
          final linkSize = textPainter.size;

          // Layout and measure text
          textPainter.text = text;
          textPainter.layout(
              minWidth: constraints.minWidth, maxWidth: maxWidth);
          final textSize = textPainter.size;

          print('linkSize $linkSize textSize $textSize');
        }

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RichText(
              textAlign: textAlign,
              textDirection: textDirection,
              softWrap: true,
              overflow: overflow,
              textScaleFactor: textScaleFactor,
              maxLines: widget.disableMaxLines
                  ? null
                  : (_readMore ? null : widget.trimLines),
              text: _buildTextSpan(
                text: widget.text,
                style:
                    Theme.of(context).textTheme.bodyMedium!.merge(widget.style),
                linkStyle: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .merge(widget.style)
                    .copyWith(
                      color: Colors.blueAccent,
                      decoration: TextDecoration.underline,
                    )
                    .merge(widget.linkStyle),
                tagStyle: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .merge(widget.style)
                    .copyWith(
                      color: Colors.blueAccent,
                    )
                    .merge(widget.tagStyle),
                atStyle: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .merge(widget.style)
                    .copyWith(
                      color: Colors.blueAccent,
                    )
                    .merge(widget.atStyle),
                onOpen: widget.onUrlClicked,
                onTagClick: widget.onTagClick,
                onAtClick: widget.onAtClick,
              ),
            ),
            if (!widget.disableMaxLines &&
                textPainter != null &&
                textPainter.didExceedMaxLines)
              Align(
                  alignment: Alignment.bottomRight,
                  child: RichText(text: readMoreTextSpan)),
          ],
        );
      },
    );

    return result;
  }
}

class LinkTextSpan extends TextSpan {
  LinkTextSpan({
    required TextStyle style,
    required VoidCallback onPressed,
    required String text,
  }) : super(
          style: style,
          text: text,
          recognizer: new TapGestureRecognizer()..onTap = onPressed,
        );
}
