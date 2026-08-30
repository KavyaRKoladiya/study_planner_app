import '../domain/models/subject.dart';

/// Seed catalog. Replace with Firestore or bundled JSON later.
class MaterialsLocalDataSource {
  List<Subject> subjectsForSemester(int semester) {
    return _catalog.where((subject) => subject.semester == semester).toList();
  }

  static const _catalog = [
    Subject(
      code: 'CE201',
      name: 'Data Structures',
      semester: 3,
      chapters: ['Arrays', 'Linked Lists', 'Trees', 'Graphs'],
    ),
    Subject(
      code: 'CE202',
      name: 'Digital Logic',
      semester: 3,
      chapters: ['Boolean Algebra', 'Combinational Circuits'],
    ),
    Subject(
      code: 'CE301',
      name: 'Operating Systems',
      semester: 5,
      chapters: ['Processes', 'Memory Management', 'File Systems'],
    ),
    Subject(
      code: 'CE302',
      name: 'Computer Networks',
      semester: 5,
      chapters: ['OSI Model', 'TCP/IP', 'Routing'],
    ),
  ];
}
