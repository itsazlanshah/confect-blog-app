import 'package:flutter/material.dart';

class CommentMentionController extends ChangeNotifier {
  final TextEditingController textController = TextEditingController();
  bool _showMentions = false;
  String _mentionQuery = '';
  TextRange? _activeMentionRange;

  bool get showMentions => _showMentions;
  String get mentionQuery => _mentionQuery;

  CommentMentionController() {
    textController.addListener(_handleTextChanged);
  }

  void _handleTextChanged() {
    final selection = textController.selection;
    if (!selection.isValid || !selection.isCollapsed) {
      _hideMentions();
      return;
    }
    final cursor = selection.extentOffset;
    if (cursor < 0 || cursor > textController.text.length) {
      _hideMentions();
      return;
    }

    final beforeCursor = textController.text.substring(0, cursor);
    final match = RegExp(r'(^|\s)@([A-Za-z0-9_]*)$').firstMatch(beforeCursor);
    if (match == null) {
      _hideMentions();
      return;
    }

    final prefix = match.group(1) ?? '';
    _activeMentionRange = TextRange(
      start: match.start + prefix.length,
      end: cursor,
    );
    final query = match.group(2) ?? '';
    if (!_showMentions || _mentionQuery != query) {
      _showMentions = true;
      _mentionQuery = query;
      notifyListeners();
    }
  }

  void _hideMentions() {
    _activeMentionRange = null;
    if (_showMentions || _mentionQuery.isNotEmpty) {
      _showMentions = false;
      _mentionQuery = '';
      notifyListeners();
    }
  }

  void select(String user) {
    final range = _activeMentionRange;
    if (range == null) return;
    final replacement = '@${user.replaceAll(' ', '_')} ';
    final text = textController.text.replaceRange(
      range.start,
      range.end,
      replacement,
    );
    textController.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(
        offset: range.start + replacement.length,
      ),
    );
    _hideMentions();
  }

  @override
  void dispose() {
    textController
      ..removeListener(_handleTextChanged)
      ..dispose();
    super.dispose();
  }
}
