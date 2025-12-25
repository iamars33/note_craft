import 'package:flutter/material.dart';
import 'package:note_craft/core/common/widgets/custom_text.dart';
import 'package:note_craft/core/common/widgets/note_item.dart';
import 'package:note_craft/core/extensions/context_ext.dart';
import 'package:note_craft/core/res/colours.dart';
import 'package:note_craft/core/res/dynamic_fonts.dart';
import 'package:note_craft/core/res/fonts.dart';
import 'package:note_craft/src/notes/domain/entities/note.dart';

class HomeSearch extends SearchDelegate<Note?> {
  HomeSearch({required this.allNotes});

  final List<Note> allNotes;

  List<Note> _filteredNotes() {
    final q = query.trim();
    if (q.isEmpty) return [];
    return allNotes.where((note) {
      final titleMatch = note.title.toLowerCase().contains(q.toLowerCase());
      final contentMatch = note.content.toLowerCase().contains(q.toLowerCase());
      return titleMatch || contentMatch;
    }).toList();
  }

  @override
  ThemeData appBarTheme(BuildContext context) {
    final colorScheme = context.colorScheme;
    return Theme.of(context).copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.onPrimary,
        shape: OutlineInputBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(Dimensions.r30),
          ),
          borderSide: BorderSide.none,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: InputBorder.none,
        hintStyle: TextStyle(
          color: colorScheme.primary,
          fontSize: Dimensions.h15,
          fontFamily: Fonts.poppins,
          fontWeight: FontWeight.w500,
        ),
      ),
      textTheme: Theme.of(context).textTheme.copyWith(
        titleLarge: TextStyle(
          color: colorScheme.primary,
          fontSize: Dimensions.h16,
          fontFamily: Fonts.poppins,
          fontWeight: FontWeight.w500,
        ),
        titleMedium: TextStyle(
          color: colorScheme.primary,
          fontSize: Dimensions.h15,
          fontFamily: Fonts.poppins,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear, color: Colours.textLight),
          onPressed: () => query = '',
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back, color: Colours.textLight),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = _filteredNotes();
    if (results.isEmpty) {
      return Center(
        child: CustomText(text: 'No matching notes', size: Dimensions.f16),
      );
    }
    return ListView.separated(
      padding: EdgeInsets.all(Dimensions.h16),
      itemCount: results.length,
      separatorBuilder: (_, __) => SizedBox(height: Dimensions.h8),
      itemBuilder: (context, index) {
        final note = results[index];
        return NoteItem(note: note, isSelected: false);
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.isEmpty) {
      return const SizedBox.shrink();
    }
    return buildResults(context);
  }
}
