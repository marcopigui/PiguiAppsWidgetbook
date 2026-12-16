import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/// Text that spreads its words over the lines instead of leaving a single
/// word alone on the last line.
///
/// It is the CSS `text-wrap: balance`: it finds the narrowest width that does
/// not add lines and draws the text there. Short centered texts such as titles
/// and status messages use it. If the text fits on one line it behaves like a
/// plain [Text].
class PiguiBalancedText extends StatelessWidget {
  const PiguiBalancedText(
    this.data, {
    super.key,
    this.style,
    this.textAlign = TextAlign.center,
  });

  final String data;
  final TextStyle? style;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return _Balanced(
      textAlign: textAlign,
      child: Text(data, style: style, textAlign: textAlign),
    );
  }
}

class _Balanced extends SingleChildRenderObjectWidget {
  const _Balanced({required this.textAlign, required super.child});

  final TextAlign textAlign;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderBalanced(textAlign, Directionality.of(context));

  @override
  void updateRenderObject(BuildContext context, _RenderBalanced renderObject) {
    renderObject
      ..textAlign = textAlign
      ..textDirection = Directionality.of(context);
  }
}

class _RenderBalanced extends RenderShiftedBox {
  _RenderBalanced(this._textAlign, this._textDirection) : super(null);

  TextAlign _textAlign;
  set textAlign(TextAlign value) {
    if (value == _textAlign) return;
    _textAlign = value;
    markNeedsLayout();
  }

  TextDirection _textDirection;
  set textDirection(TextDirection value) {
    if (value == _textDirection) return;
    _textDirection = value;
    markNeedsLayout();
  }

  /// Where the narrow box sits inside the width it receives: 0 left,
  /// 0.5 center, 1 right.
  double get _alignFactor {
    final rtl = _textDirection == TextDirection.rtl;
    return switch (_textAlign) {
      TextAlign.center => 0.5,
      TextAlign.left => 0,
      TextAlign.right => 1,
      TextAlign.end => rtl ? 0 : 1,
      TextAlign.start || TextAlign.justify => rtl ? 1 : 0,
    };
  }

  static const double _epsilon = 0.01;

  /// The narrowest width at which the text keeps the same number of lines as
  /// at [maxWidth]. Height counts the lines: while it does not grow, no line
  /// has been added.
  double _balancedWidth(double maxWidth) {
    final child = this.child!;
    final height = child.getMaxIntrinsicHeight(maxWidth);
    final oneLine = child.getMaxIntrinsicHeight(double.infinity);
    if (height <= oneLine + _epsilon) return maxWidth;

    // Below the longest word the text would have to break a word.
    var lo = child.getMinIntrinsicWidth(double.infinity);
    var hi = maxWidth;
    if (lo >= hi) return maxWidth;
    while (hi - lo > 0.5) {
      final mid = (lo + hi) / 2;
      if (child.getMaxIntrinsicHeight(mid) <= height + _epsilon) {
        hi = mid;
      } else {
        lo = mid;
      }
    }
    return hi;
  }

  BoxConstraints _childConstraints(BoxConstraints constraints) {
    if (!constraints.hasBoundedWidth) return constraints.loosen();
    return BoxConstraints(
      maxWidth: _balancedWidth(constraints.maxWidth),
      maxHeight: constraints.maxHeight,
    );
  }

  @override
  Size computeDryLayout(covariant BoxConstraints constraints) {
    final child = this.child;
    if (child == null) return constraints.smallest;
    return constraints.constrain(
      child.getDryLayout(_childConstraints(constraints)),
    );
  }

  @override
  void performLayout() {
    final child = this.child;
    if (child == null) {
      size = constraints.smallest;
      return;
    }
    child.layout(_childConstraints(constraints), parentUsesSize: true);
    size = constraints.constrain(child.size);
    (child.parentData! as BoxParentData).offset = Offset(
      (size.width - child.size.width) * _alignFactor,
      0,
    );
  }
}
