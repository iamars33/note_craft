import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_craft/core/extensions/color_scheme_ext.dart';
import 'package:note_craft/core/extensions/context_ext.dart';
import 'package:note_craft/core/extensions/double_ext.dart';
import 'package:note_craft/core/res/dynamic_fonts.dart';
import 'package:note_craft/core/services/service_locator/injection_container.dart';
import 'package:note_craft/src/notes/domain/entities/note.dart';
import 'package:note_craft/src/notes/presentation/bloc/note_bloc.dart';

class NewAndEditNoteScreen extends StatefulWidget {
  const NewAndEditNoteScreen({this.note, super.key});

  static const String routeName = '/new-and-edit-note';
  final Note? note;

  @override
  State<NewAndEditNoteScreen> createState() => _NewAndEditNoteScreenState();
}

class _NewAndEditNoteScreenState extends State<NewAndEditNoteScreen> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _contentCtrl;
  // Optional if you want more control:
  final FocusNode _contentFocusNode = FocusNode();

  late bool isEditing;
  late bool isPinned;

  @override
  void initState() {
    super.initState();
    isEditing = widget.note != null;
    isPinned = widget.note?.isPinned ?? false;
    _titleCtrl = TextEditingController(text: widget.note?.title ?? '');
    _contentCtrl = TextEditingController(text: widget.note?.content ?? '');
    // // If you want to ensure focus after navigation/frame:
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   _contentFocusNode.requestFocus();
    // });
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _contentCtrl.dispose();
    _contentFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    // final viewInsets = MediaQuery.of(context).viewInsets;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colorScheme.onSurface),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: Icon(
              isPinned ? Icons.push_pin : Icons.push_pin_outlined,
              color: colorScheme.onSurface,
            ),
            onPressed: () {
              setState(() {
                isPinned = !isPinned;
              });
              if (isEditing && widget.note != null) {
                final uid = sl<FirebaseAuth>().currentUser!.uid;
                final bloc = context.read<NoteBloc>();
                final toggled = widget.note!.copyWith(isPinned: isPinned);
                bloc.add(NoteUpdated(uid, toggled));
              }
            },
          ),
          IconButton(
            icon: Icon(Icons.more_vert, color: colorScheme.onSurface),
            onPressed: () {
              //show bottom sheet / menu (delete, labels, etc.)
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.h16,
          vertical: Dimensions.h8,
        ),
        child: Column(
          children: [
            TextField(
              controller: _titleCtrl,
              style: TextStyle(
                fontSize: Dimensions.f20,
                fontWeight: FontWeight.w600,
                color: colorScheme.textDark,
              ),
              decoration: InputDecoration(
                hintText: 'Title',
                hintStyle: TextStyle(
                  color: context.colorScheme.onSurfaceVariant,
                ),
                border: InputBorder.none,
              ),
              textCapitalization: TextCapitalization.sentences,
            ),
            Dimensions.h10.h,
            Expanded(
              child: TextField(
                controller: _contentCtrl,
                expands: true,
                minLines: null,
                maxLines: null,
                autofocus: isEditing ? false : true,
                focusNode: _contentFocusNode,
                keyboardType: TextInputType.multiline,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  hintText: 'Note...',
                  hintStyle: TextStyle(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                  border: InputBorder.none,
                ),
                style: TextStyle(
                  fontSize: Dimensions.f16,
                  height: 1.4,
                  color: colorScheme.textDark,
                ),
              ),
            ),

            // toolbar above keyboard
            // AnimatedContainer(
            //   duration: const Duration(milliseconds: 150),
            //   padding: EdgeInsets.only(
            //     bottom: viewInsets.bottom > 0
            //         ? 0
            //         : MediaQuery.of(context).padding.bottom,
            //   ),
            //   color: colorScheme.surface,
            //   child: SafeArea(
            //     top: false,
            //     child: SizedBox(
            //       height: 48,
            //       child: Row(
            //         mainAxisAlignment: MainAxisAlignment.center,
            //         children: [
            //           IconButton(
            //             icon: const Icon(Icons.undo),
            //             onPressed: () {},
            //             // onPressed: p.canUndo ? vm.undo : null,
            //           ),
            //           IconButton(
            //             icon: const Icon(Icons.redo),
            //             onPressed: () {},
            //             // onPressed: p.canRedo ? vm.redo : null,
            //           ),
            //           const SizedBox(width: 8),
            //         ],
            //       ),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        onPressed: () {
          final uid = sl<FirebaseAuth>().currentUser!.uid;
          final now = DateTime.now();
          final title = _titleCtrl.text.trim();
          final content = _contentCtrl.text.trim();

          final note = Note(
            id: isEditing ? widget.note!.id : '',
            title: title,
            content: content,
            isPinned: isPinned,
            createdAt: isEditing ? widget.note!.createdAt : now,
            updatedAt: now,
          );

          final bloc = context.read<NoteBloc>();
          if (isEditing) {
            bloc.add(NoteUpdated(uid, note));
            debugPrint('UpdateNote for id=${note.id}');
          } else {
            bloc.add(NoteAdded(uid, note));
          }
          context.pop();
        },
        label: Icon(Icons.check_outlined),
      ),
    );
  }
}
