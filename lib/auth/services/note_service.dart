import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/note.dart';

class NoteService {
  final CollectionReference _notesRef = FirebaseFirestore.instance.collection(
    "notes",
  );

  Future<void> addNotes(String title, String content) async {
    final note = {
      'title': title,
      'content': content,
      'createdAt': Timestamp.now(),
    };
    await _notesRef.add(note);
  }

  Stream<List<Note>> getNotes() {
    return _notesRef.orderBy('createdAt', descending: true).snapshots().map((
      snapshot,
    ) {
      return snapshot.docs.map((doc) => Note.fromSnapshot(doc)).toList();
    });
  }

  Future<void> deleteNote(String id) async {
    await _notesRef.doc().delete();
  }
}
