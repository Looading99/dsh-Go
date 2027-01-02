// Helpers for jumping to and highlighting target lines in code and Markdown previews.

import 'dart:async';

import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/material.dart';
import 'package:gpt_markdown/gpt_markdown.dart' show MarkdownDefinitions, MarkdownHtml, splitStreamSegments;

import '../../../state/artifacts.dart' show WorkspaceLinkLocation;
import '../../theme/theme.dart';

/// Compact display label for a link location (`L42` or `L42–50`).
String formatLineLocation(WorkspaceLinkLocation location) {
  final start = location.startLine;
  final end = location.endLine;
  return end == null || end <= start ? 'L$start' : 'L$start–$end';
}

/// Sliced highlighted code spans for [before], [target], and [after] lines,
/// plus the clamped 1-based line range actually present in the loaded window.
typedef HighlightedCodeSlices = ({
  TextSpan? before,
  TextSpan target,
  TextSpan? after,
  int startLine,
  int endLine,
});

/// Splits a syntax-highlighted [TextSpan] into three line-aligned spans around
/// the 1-based `[startLine, endLine]` range (relative to [firstLine]).
///
/// Returns null if the target range falls completely outside the loaded lines.
HighlightedCodeSlices? sliceHighlightedLines(
  TextSpan root, {
  required int firstLine,
  required int totalLines,
  required int startLine,
  required int endLine,
}) {
  if (totalLines <= 0) return null;
  final lastLine = firstLine + totalLines - 1;
  if (endLine < firstLine || startLine > lastLine) return null;
  final clampedStart = startLine.clamp(firstLine, lastLine);
  final clampedEnd = endLine.clamp(clampedStart, lastLine);
  final startOffset = clampedStart - firstLine; // 0-based inclusive
  final endOffset = clampedEnd - firstLine; // 0-based inclusive

  final beforeLeaves = <InlineSpan>[];
  final targetLeaves = <InlineSpan>[];
  final afterLeaves = <InlineSpan>[];
  var line = 0;

  void emit(String text, TextStyle? style) {
    if (text.isEmpty) return;
    var index = 0;
    while (index < text.length) {
      final nl = text.indexOf('\n', index);
      final hasNewline = nl >= 0;
      final end = hasNewline ? nl : text.length;
      final chunk = text.substring(index, end);

      if (line < startOffset) {
        if (chunk.isNotEmpty) beforeLeaves.add(TextSpan(text: chunk, style: style));
        // Drop the boundary newline right before the highlighted band.
        if (hasNewline && line + 1 < startOffset) {
          beforeLeaves.add(TextSpan(text: '\n', style: style));
        }
      } else if (line <= endOffset) {
        if (chunk.isNotEmpty) targetLeaves.add(TextSpan(text: chunk, style: style));
        // Drop the boundary newline right after the highlighted band.
        if (hasNewline && line < endOffset) {
          targetLeaves.add(TextSpan(text: '\n', style: style));
        }
      } else {
        if (chunk.isNotEmpty) afterLeaves.add(TextSpan(text: chunk, style: style));
        if (hasNewline) afterLeaves.add(TextSpan(text: '\n', style: style));
      }

      if (!hasNewline) break;
      line++;
      index = nl + 1;
    }
  }

  void walk(InlineSpan span, TextStyle? inherited) {
    if (span is! TextSpan) {
      final bucket = line < startOffset
          ? beforeLeaves
          : line <= endOffset
          ? targetLeaves
          : afterLeaves;
      bucket.add(span);
      return;
    }
    final merged = inherited == null ? span.style : inherited.merge(span.style);
    if (span.text != null) emit(span.text!, merged);
    final children = span.children;
    if (children != null) {
      for (final child in children) {
        walk(child, merged);
      }
    }
  }

  walk(root, null);

  TextSpan spanOf(List<InlineSpan> leaves) =>
      leaves.isEmpty ? TextSpan(style: root.style, text: '') : TextSpan(style: root.style, children: leaves);

  return (
    before: startOffset > 0 ? spanOf(beforeLeaves) : null,
    target: spanOf(targetLeaves),
    after: endOffset < totalLines - 1 ? spanOf(afterLeaves) : null,
    startLine: clampedStart,
    endLine: clampedEnd,
  );
}

/// Markdown source split around the rendered block(s) covering a target line range.
typedef MarkdownLineSplit = ({
  String before,
  String target,
  String after,
  int blockStartLine,
  int blockEndLine,
});

/// Maps 1-based source line coordinates onto rendered top-level Markdown blocks
/// (VS Code `data-line` strategy) using `gpt_markdown`'s segment boundaries.
///
/// Returns null if [body] is empty or the target lies before [bodyStartLine].
MarkdownLineSplit? splitMarkdownForTarget(
  String body, {
  required int bodyStartLine,
  required WorkspaceLinkLocation location,
  required MarkdownHtml html,
}) {
  if (body.trim().isEmpty) return null;
  final targetStart = location.startLine;
  final targetEnd = (location.endLine ?? location.startLine) < targetStart
      ? targetStart
      : (location.endLine ?? location.startLine);
  if (targetEnd < bodyStartLine) return null;

  final rawSegments = splitStreamSegments(body, html: html);
  if (rawSegments.isEmpty) return null;

  final segments = <({String text, int start, int end, int startLine, int endLine, bool onlyDefs})>[];
  var cursor = 0;
  var lineAtCursor = bodyStartLine;

  int countNewlines(String s, int from, int to) {
    var count = 0;
    for (var i = from; i < to; i++) {
      if (s.codeUnitAt(i) == 10) count++;
    }
    return count;
  }

  for (final seg in rawSegments) {
    if (seg.isEmpty) continue;
    final found = body.indexOf(seg, cursor);
    if (found < 0) {
      return (before: '', target: body, after: '', blockStartLine: bodyStartLine, blockEndLine: bodyStartLine);
    }
    lineAtCursor += countNewlines(body, cursor, found);
    final endOffset = found + seg.length;
    final startLine = lineAtCursor;
    final segNewlines = countNewlines(body, found, endOffset);
    final endLine = startLine + segNewlines;
    final trimmed = seg.trimLeft();
    final hasDefs = seg.contains(']:') && !MarkdownDefinitions.collect(seg, html: html).isEmpty;
    final onlyDefs = hasDefs && trimmed.startsWith('[');
    segments.add((
      text: seg,
      start: found,
      end: endOffset,
      startLine: startLine,
      endLine: endLine,
      onlyDefs: onlyDefs,
    ));
    cursor = endOffset;
    lineAtCursor = endLine;
  }

  if (segments.isEmpty) return null;

  var firstHit = -1;
  var lastHit = -1;
  for (var i = 0; i < segments.length; i++) {
    final s = segments[i];
    if (s.endLine >= targetStart && s.startLine <= targetEnd) {
      if (firstHit < 0) firstHit = i;
      lastHit = i;
    }
  }
  // Target landed on blank lines between blocks or past EOF: pick nearest block.
  if (firstHit < 0) {
    var nearest = segments.length - 1;
    for (var i = 0; i < segments.length; i++) {
      if (segments[i].startLine >= targetStart) {
        nearest = i;
        break;
      }
    }
    firstHit = lastHit = nearest;
  }

  // Refine a hit top-level list segment into individual list items so pointing
  // at one bullet/numbered item doesn't highlight the entire surrounding list.
  final refined = <({String text, int start, int end, int startLine, int endLine, bool onlyDefs})>[];
  for (var i = 0; i < segments.length; i++) {
    final s = segments[i];
    if (i >= firstHit && i <= lastHit && !s.onlyDefs) {
      final items = _splitTopLevelListItems(body, s);
      if (items != null) {
        refined.addAll(items);
        continue;
      }
    }
    refined.add(s);
  }

  firstHit = -1;
  lastHit = -1;
  for (var i = 0; i < refined.length; i++) {
    final s = refined[i];
    if (s.endLine >= targetStart && s.startLine <= targetEnd) {
      if (firstHit < 0) firstHit = i;
      lastHit = i;
    }
  }
  if (firstHit < 0) {
    var nearest = refined.length - 1;
    for (var i = 0; i < refined.length; i++) {
      if (refined[i].startLine >= targetStart) {
        nearest = i;
        break;
      }
    }
    firstHit = lastHit = nearest;
  }

  // Keep reference/footnote definitions available to every rendered piece.
  final defs = [
    for (final s in refined)
      if (s.onlyDefs) s.text,
  ].join('\n\n');

  String sliceRange(int fromIndex, int toIndex) {
    if (fromIndex > toIndex) return '';
    return body.substring(refined[fromIndex].start, refined[toIndex].end).trim();
  }

  String withDefs(String chunk) {
    if (chunk.isEmpty || defs.isEmpty) return chunk;
    return '$chunk\n\n$defs';
  }

  final before = withDefs(sliceRange(0, firstHit - 1));
  final target = withDefs(sliceRange(firstHit, lastHit));
  final after = withDefs(sliceRange(lastHit + 1, refined.length - 1));
  if (target.isEmpty) return null;

  return (
    before: before,
    target: target,
    after: after,
    blockStartLine: refined[firstHit].startLine,
    blockEndLine: refined[lastHit].endLine,
  );
}

final _listItemStart = RegExp(r'^([ \t]*)(?:[-*+]|\d{1,9}[.)])[ \t]+');
final _fenceToggle = RegExp(r'^[ \t]*(`{3,}|~{3,})');

/// Splits a multi-item top-level Markdown list segment into per-item sub-segments
/// (keeping nested indented lines and fenced blocks attached to their parent item).
/// Returns null if [segment] is not a multi-item list.
List<({String text, int start, int end, int startLine, int endLine, bool onlyDefs})>? _splitTopLevelListItems(
  String body,
  ({String text, int start, int end, int startLine, int endLine, bool onlyDefs}) segment,
) {
  final firstLineEnd = segment.text.indexOf('\n');
  final firstLine = firstLineEnd < 0 ? segment.text : segment.text.substring(0, firstLineEnd);
  final firstMatch = _listItemStart.firstMatch(firstLine);
  if (firstMatch == null) return null;
  final baseIndent = firstMatch.group(1)!.length;

  final itemStarts = <({int offset, int line})>[];
  var offset = 0;
  var lineNo = segment.startLine;
  String? activeFence;

  while (offset <= segment.text.length) {
    final nl = segment.text.indexOf('\n', offset);
    final lineEnd = nl < 0 ? segment.text.length : nl;
    final line = segment.text.substring(offset, lineEnd);

    final fence = _fenceToggle.firstMatch(line)?.group(1);
    if (fence != null) {
      if (activeFence == null) {
        activeFence = fence;
      } else if (fence[0] == activeFence[0] && fence.length >= activeFence.length) {
        activeFence = null;
      }
    } else if (activeFence == null) {
      final m = _listItemStart.firstMatch(line);
      if (m != null && m.group(1)!.length <= baseIndent) {
        itemStarts.add((offset: offset, line: lineNo));
      }
    }

    if (nl < 0) break;
    offset = nl + 1;
    lineNo++;
  }

  if (itemStarts.length < 2) return null;

  final out = <({String text, int start, int end, int startLine, int endLine, bool onlyDefs})>[];
  for (var i = 0; i < itemStarts.length; i++) {
    final startRel = itemStarts[i].offset;
    var endRel = i + 1 < itemStarts.length ? itemStarts[i + 1].offset : segment.text.length;
    var endLine = i + 1 < itemStarts.length ? itemStarts[i + 1].line - 1 : segment.endLine;
    // Trim trailing newline separator between items so line spans remain exact.
    while (endRel > startRel && segment.text.codeUnitAt(endRel - 1) == 10) {
      endRel--;
      if (endRel > startRel && i + 1 < itemStarts.length && endLine > itemStarts[i].line) {
        // Only adjust when extra blank lines separated loose list items.
        if (segment.text.codeUnitAt(endRel - 1) == 10) endLine--;
      }
    }
    final absStart = segment.start + startRel;
    final absEnd = segment.start + endRel;
    out.add((
      text: body.substring(absStart, absEnd),
      start: absStart,
      end: absEnd,
      startLine: itemStarts[i].line,
      endLine: endLine < itemStarts[i].line ? itemStarts[i].line : endLine,
      onlyDefs: false,
    ));
  }
  return out;
}

/// Persistent soft highlight with an accent bar and a gentle arrival pulse
/// triggered once scrolling and route transition settle (static under reduced motion).
class LineHighlightBox extends StatefulWidget {
  const LineHighlightBox({
    super.key,
    required this.child,
    this.pulseSignal,
    this.showBar = true,
    this.rounded = false,
    this.padding = EdgeInsets.zero,
  });

  final Widget child;
  final ValueListenable<int>? pulseSignal;
  final bool showBar;
  final bool rounded;
  final EdgeInsetsGeometry padding;

  @override
  State<LineHighlightBox> createState() => _LineHighlightBoxState();
}

class _LineHighlightBoxState extends State<LineHighlightBox> with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );
  int _seenPulse = 0;

  // Rise from steady → peak, hold briefly so the eye catches the landing,
  // then settle smoothly back to the persistent soft highlight.
  static final _curve = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.0).chain(CurveTween(curve: Curves.easeOut)), weight: 22),
    TweenSequenceItem(tween: ConstantTween(1.0), weight: 16),
    TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0).chain(CurveTween(curve: Curves.easeOutCubic)), weight: 62),
  ]);

  @override
  void initState() {
    super.initState();
    _attachSignal(widget.pulseSignal);
  }

  @override
  void didUpdateWidget(LineHighlightBox oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.pulseSignal != widget.pulseSignal) {
      oldWidget.pulseSignal?.removeListener(_onPulseSignal);
      _attachSignal(widget.pulseSignal);
    }
  }

  void _attachSignal(ValueListenable<int>? signal) {
    if (signal == null) return;
    signal.addListener(_onPulseSignal);
    if (signal.value > _seenPulse) {
      _seenPulse = signal.value;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _triggerPulse();
      });
    }
  }

  void _onPulseSignal() {
    final value = widget.pulseSignal?.value ?? 0;
    if (value <= _seenPulse) return;
    _seenPulse = value;
    _triggerPulse();
  }

  void _triggerPulse() {
    if (!mounted || AppMotion.reduced(context)) return;
    unawaited(_pulse.forward(from: 0));
  }

  @override
  void dispose() {
    widget.pulseSignal?.removeListener(_onPulseSignal);
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final dark = theme.brightness == Brightness.dark;
    final steadyAlpha = dark ? 0.16 : 0.10;
    final peakAlpha = dark ? 0.42 : 0.30;
    final steadyBarAlpha = dark ? 0.85 : 0.78;

    return AnimatedBuilder(
      animation: _pulse,
      builder: (context, child) {
        final boost = _pulse.isAnimating ? _curve.evaluate(_pulse) : 0.0;
        final alpha = steadyAlpha + (peakAlpha - steadyAlpha) * boost;
        final bg = colors.primary.withValues(alpha: alpha);
        final barColor = colors.primary.withValues(alpha: steadyBarAlpha + (1.0 - steadyBarAlpha) * boost);
        final decoration = BoxDecoration(
          color: bg,
          border: widget.showBar ? Border(left: BorderSide(color: barColor, width: 3)) : null,
        );
        if (widget.rounded) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(AppShape.sm),
            child: DecoratedBox(
              decoration: decoration,
              child: Padding(padding: widget.padding, child: child),
            ),
          );
        }
        return DecoratedBox(
          decoration: decoration,
          child: Padding(padding: widget.padding, child: child),
        );
      },
      child: widget.child,
    );
  }
}
