import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:note_craft/core/common/app/providers/user_provider.dart';
import 'package:note_craft/core/common/views/loading_view.dart';
import 'package:note_craft/core/common/widgets/custom_drawer.dart';
import 'package:note_craft/core/common/widgets/custom_end_drawer.dart';
import 'package:note_craft/core/common/widgets/custom_text.dart';
import 'package:note_craft/core/common/widgets/home_search.dart';
import 'package:note_craft/core/common/widgets/note_item.dart';
import 'package:note_craft/core/extensions/context_ext.dart';
import 'package:note_craft/core/extensions/double_ext.dart';
import 'package:note_craft/core/res/colours.dart';
import 'package:note_craft/core/res/dynamic_fonts.dart';
import 'package:note_craft/core/services/service_locator/injection_container.dart';
import 'package:note_craft/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:note_craft/src/notes/domain/entities/note.dart';
import 'package:note_craft/src/notes/presentation/bloc/note_bloc.dart';
import 'package:note_craft/src/notes/presentation/views/new_and_edit_note_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const routeName = '/home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Track view mode: true for grid view, false for list view
  bool isGridView = true;
  bool selectionMode = false;
  final Set<String> selectedNoteIds = {};

  final searchCtrl = TextEditingController();
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void dispose() {
    searchCtrl.dispose();
    super.dispose();
  }

  void _toggleViewMode() {
    setState(() {
      isGridView = !isGridView;
    });
  }

  void _toggleSelectionMode(Note note) {
    setState(() {
      if (selectedNoteIds.contains(note.id)) {
        selectedNoteIds.remove(note.id);
        selectionMode = false;
      } else {
        selectedNoteIds.add(note.id);
        selectionMode = true;
      }
    });
  }

  void _clearSelection() {
    setState(() {
      selectedNoteIds.clear();
      selectionMode = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final user = context.watch<UserProvider>().user;

    return Scaffold(
      key: scaffoldKey,
      drawer: CustomDrawer(),
      endDrawer: BlocProvider(
        create: (context) => sl<AuthBloc>(),
        child: CustomEndDrawer(scaffoldKey: scaffoldKey),
      ),
      // extendBody: true,
      // primary: true,
      // extendBodyBehindAppBar: false,
      // appBar: AppBar(
      //   title: CustomText(
      //     text: 'NoteCraft',
      //     color: colorScheme.primary,
      //     fontWeight: FontWeight.w500,
      //   ),
      //   automaticallyImplyLeading: false,
      //   actions: [SizedBox.shrink()],
      // ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(Dimensions.h16),
          child: Column(
            children: [
              Row(
                children: [
                  if (!selectionMode) ...[
                    IconButton(
                      padding: EdgeInsets.zero,
                      icon: Icon(
                        Icons.menu_outlined,
                        color: colorScheme.primary,
                      ),
                      onPressed: () => scaffoldKey.currentState?.openDrawer(),
                    ),
                    Dimensions.h10.w,
                    Expanded(
                      child: GestureDetector(
                        onTap: () async {
                          final state = context.read<NoteBloc>().state;
                          if (state is! NotesLoaded || state.notes.isEmpty) {
                            return;
                          }

                          final result = await showSearch(
                            context: context,
                            delegate: HomeSearch(allNotes: state.notes),
                          );

                          if (result != null) {
                            if (context.mounted) {
                              Navigator.pushNamed(
                                context,
                                NewAndEditNoteScreen.routeName,
                                arguments: result,
                              );
                            }
                          }
                        },
                        child: Container(
                          padding: EdgeInsets.only(
                            left: Dimensions.h12,
                            right: Dimensions.h10 / 2,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: colorScheme.outline),
                            borderRadius: BorderRadius.circular(Dimensions.r30),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomText(
                                text: 'Search notes',
                                size: Dimensions.f14,
                                color: colorScheme.onSurfaceVariant,
                                fontWeight: FontWeight.w500,
                              ),
                              Row(
                                children: [
                                  IconButton(
                                    padding: EdgeInsets.zero,
                                    icon: Icon(
                                      isGridView
                                          ? Icons
                                                .view_agenda_outlined // multi column view
                                          : Icons
                                                .grid_view_outlined, // single column view
                                      color: colorScheme.primary,
                                    ),
                                    onPressed: () => _toggleViewMode(),
                                  ),

                                  IconButton(
                                    padding: EdgeInsets.zero,
                                    icon: Icon(
                                      Icons.swap_vert_outlined,
                                      color: colorScheme.primary,
                                    ),
                                    onPressed: () =>
                                        scaffoldKey.currentState?.openDrawer(),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Dimensions.h10.w,
                    GestureDetector(
                      onTap: () => scaffoldKey.currentState?.openEndDrawer(),
                      child: CircleAvatar(
                        backgroundColor: context.colorScheme.primaryContainer,
                        foregroundColor: context.colorScheme.onPrimary,
                        child: CustomText(
                          text: user!.fullName.isNotEmpty
                              ? user.fullName[0].toUpperCase()
                              : '',
                          size: Dimensions.f18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ] else ...[
                    IconButton(
                      padding: EdgeInsets.zero,
                      icon: Icon(Icons.arrow_back, color: colorScheme.primary),
                      onPressed: _clearSelection,
                    ),
                    Dimensions.h10.w,
                    Expanded(
                      child: CustomText(
                        text: '${selectedNoteIds.length} selected',
                        color: colorScheme.primary,
                        size: Dimensions.f16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    Builder(
                      builder: (context) {
                        final bloc = context.read<NoteBloc>();
                        final state = bloc.state;

                        bool allPinned = false;
                        if (state is NotesLoaded &&
                            selectedNoteIds.isNotEmpty) {
                          final selectedNotes = state.notes
                              .where((n) => selectedNoteIds.contains(n.id))
                              .toList();
                          allPinned =
                              selectedNotes.isNotEmpty &&
                              selectedNotes.every((n) => n.isPinned);
                        }
                        return IconButton(
                          padding: EdgeInsets.zero,
                          icon: Icon(
                            allPinned
                                ? Icons.push_pin
                                : Icons.push_pin_outlined,
                            color: colorScheme.primary,
                          ),
                          onPressed: () {
                            final uid = sl<FirebaseAuth>().currentUser!.uid;
                            final bloc = context.read<NoteBloc>();
                            final currentState = bloc.state;
                            if (currentState is! NotesLoaded) return;

                            final notes = currentState.notes
                                .where((n) => selectedNoteIds.contains(n.id))
                                .toList();

                            for (final note in notes) {
                              bloc.add(NotePinToggled(uid, note));
                            }
                            _clearSelection();
                          },
                        );
                      },
                    ),
                    IconButton(
                      padding: EdgeInsets.zero,
                      icon: Icon(
                        Icons.delete_outline,

                        color: colorScheme.error,
                      ),
                      onPressed: () {
                        final uid = sl<FirebaseAuth>().currentUser!.uid;
                        final bloc = context.read<NoteBloc>();
                        for (final id in selectedNoteIds) {
                          bloc.add(NoteDeleted(uid, id));
                        }
                        _clearSelection();
                      },
                    ),
                  ],
                ],
              ),
              Dimensions.h10.h,

              Expanded(
                child: BlocBuilder<NoteBloc, NotesState>(
                  builder: (context, state) {
                    if (state is NotesLoading) {
                      return LoadingView();
                    }
                    if (state is NotesError) {
                      return Center(child: CustomText(text: state.message));
                    }
                    if (state is NotesLoaded) {
                      final allNotes = [...state.notes];

                      final pinned = allNotes.where((n) => n.isPinned).toList();
                      final others = allNotes
                          .where((n) => !n.isPinned)
                          .toList();

                      if (allNotes.isEmpty) {
                        return Center(
                          child: CustomText(
                            text: 'No notes found. Tap + to add a new note.',
                            size: Dimensions.f16,
                          ),
                        );
                      }

                      // Example for grid mode; you can adapt list mode similarly
                      return isGridView
                          ? CustomScrollView(
                              slivers: [
                                if (pinned.isNotEmpty) ...[
                                  SliverToBoxAdapter(
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                        top: Dimensions.h16,
                                        bottom: Dimensions.h8,
                                      ),
                                      child: CustomText(
                                        text: 'Pinned',
                                        size: Dimensions.f14,
                                        fontWeight: FontWeight.w600,
                                        color: Colours.textLight,
                                      ),
                                    ),
                                  ),
                                  SliverPadding(
                                    padding: EdgeInsets.only(
                                      bottom: Dimensions.h16,
                                    ),
                                    sliver: SliverMasonryGrid.count(
                                      crossAxisCount: 2,
                                      mainAxisSpacing: 8,
                                      crossAxisSpacing: 8,
                                      childCount: pinned.length,
                                      itemBuilder: (context, index) {
                                        final note = pinned[index];
                                        final isSelected = selectedNoteIds
                                            .contains(note.id);
                                        return GestureDetector(
                                          onLongPress: () =>
                                              _toggleSelectionMode(note),
                                          onTap: () {
                                            if (selectionMode) {
                                              _toggleSelectionMode(note);
                                            } else {
                                              Navigator.pushNamed(
                                                context,
                                                NewAndEditNoteScreen.routeName,
                                                arguments: note,
                                              );
                                            }
                                          },
                                          child: NoteItem(
                                            note: note,
                                            isSelected: isSelected,
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                                if (others.isNotEmpty) ...[
                                  SliverToBoxAdapter(
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                        top: Dimensions.h8,
                                        bottom: Dimensions.h8,
                                      ),
                                      child: CustomText(
                                        text: pinned.isNotEmpty
                                            ? 'Others'
                                            : 'Notes',
                                        size: Dimensions.f14,
                                        fontWeight: FontWeight.w600,
                                        color: Colours.textLight,
                                      ),
                                    ),
                                  ),
                                  SliverPadding(
                                    padding: EdgeInsets.only(
                                      bottom: Dimensions.h16,
                                    ),
                                    sliver: SliverMasonryGrid.count(
                                      crossAxisCount: 2,
                                      mainAxisSpacing: 8,
                                      crossAxisSpacing: 8,
                                      childCount: others.length,
                                      itemBuilder: (context, index) {
                                        final note = others[index];
                                        final isSelected = selectedNoteIds
                                            .contains(note.id);
                                        return GestureDetector(
                                          onLongPress: () =>
                                              _toggleSelectionMode(note),
                                          onTap: () {
                                            if (selectionMode) {
                                              _toggleSelectionMode(note);
                                            } else {
                                              Navigator.pushNamed(
                                                context,
                                                NewAndEditNoteScreen.routeName,
                                                arguments: note,
                                              );
                                            }
                                          },
                                          child: NoteItem(
                                            note: note,
                                            isSelected: isSelected,
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ],
                            )
                          : CustomScrollView(
                              slivers: [
                                if (pinned.isNotEmpty) ...[
                                  SliverToBoxAdapter(
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                        top: Dimensions.h16,
                                        bottom: Dimensions.h8,
                                      ),
                                      child: CustomText(
                                        text: 'Pinned',
                                        size: Dimensions.f14,
                                        fontWeight: FontWeight.w600,
                                        color: Colours.textLight,
                                      ),
                                    ),
                                  ),
                                  SliverList(
                                    delegate: SliverChildBuilderDelegate((
                                      context,
                                      index,
                                    ) {
                                      final note = pinned[index];
                                      final isSelected = selectedNoteIds
                                          .contains(note.id);
                                      return Padding(
                                        padding: EdgeInsets.only(
                                          bottom: Dimensions.h12,
                                        ),
                                        child: GestureDetector(
                                          onLongPress: () =>
                                              _toggleSelectionMode(note),
                                          onTap: () {
                                            if (selectionMode) {
                                              _toggleSelectionMode(note);
                                            } else {
                                              Navigator.pushNamed(
                                                context,
                                                NewAndEditNoteScreen.routeName,
                                                arguments: note,
                                              );
                                            }
                                          },
                                          child: NoteItem(
                                            note: note,
                                            isSelected: isSelected,
                                          ),
                                        ),
                                      );
                                    }, childCount: pinned.length),
                                  ),
                                ],
                                if (others.isNotEmpty) ...[
                                  SliverToBoxAdapter(
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                        top: Dimensions.h8,
                                        bottom: Dimensions.h8,
                                      ),
                                      child: CustomText(
                                        text: pinned.isNotEmpty
                                            ? 'Others'
                                            : 'Notes',
                                        size: Dimensions.f14,
                                        fontWeight: FontWeight.w600,
                                        color: Colours.textLight,
                                      ),
                                    ),
                                  ),
                                  SliverList(
                                    delegate: SliverChildBuilderDelegate((
                                      context,
                                      index,
                                    ) {
                                      final note = others[index];
                                      final isSelected = selectedNoteIds
                                          .contains(note.id);
                                      return Padding(
                                        padding: EdgeInsets.only(
                                          bottom: Dimensions.h12,
                                        ),
                                        child: GestureDetector(
                                          onLongPress: () =>
                                              _toggleSelectionMode(note),
                                          onTap: () {
                                            if (selectionMode) {
                                              _toggleSelectionMode(note);
                                            } else {
                                              Navigator.pushNamed(
                                                context,
                                                NewAndEditNoteScreen.routeName,
                                                arguments: note,
                                              );
                                            }
                                          },
                                          child: NoteItem(
                                            note: note,
                                            isSelected: isSelected,
                                          ),
                                        ),
                                      );
                                    }, childCount: others.length),
                                  ),
                                ],
                              ],
                            );
                    }

                    return const SizedBox.shrink();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        onPressed: () {
          Navigator.pushNamed(context, NewAndEditNoteScreen.routeName);
        },
        label: Icon(Icons.add_outlined),
      ),
    );
  }
}
