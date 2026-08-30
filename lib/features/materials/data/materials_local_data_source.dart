import '../domain/models/subject.dart';
import '../domain/models/topic_material.dart';

/// Seed catalog for Computer Engineering semesters 1–8.
class MaterialsLocalDataSource {
  List<Subject> subjectsForSemester(int semester) {
    return _catalog.where((subject) => subject.semester == semester).toList();
  }

  List<TopicMaterial> materialsForSubject(String subjectId) {
    return _materials[subjectId] ?? const [];
  }

  static const _catalog = [
    Subject(id: 'CE101', semester: 1, name: 'Engineering Mathematics I'),
    Subject(id: 'CE102', semester: 1, name: 'Programming Fundamentals'),
    Subject(id: 'CE201', semester: 2, name: 'Object Oriented Programming'),
    Subject(id: 'CE202', semester: 2, name: 'Digital Electronics'),
    Subject(id: 'CE301', semester: 3, name: 'Data Structures'),
    Subject(id: 'CE302', semester: 3, name: 'Digital Logic Design'),
    Subject(id: 'CE401', semester: 4, name: 'Computer Organization'),
    Subject(id: 'CE402', semester: 4, name: 'Database Management Systems'),
    Subject(id: 'CE501', semester: 5, name: 'Operating Systems'),
    Subject(id: 'CE502', semester: 5, name: 'Computer Networks'),
    Subject(id: 'CE601', semester: 6, name: 'Compiler Design'),
    Subject(id: 'CE602', semester: 6, name: 'Artificial Intelligence'),
    Subject(id: 'CE701', semester: 7, name: 'Software Engineering'),
    Subject(id: 'CE702', semester: 7, name: 'Elective I'),
    Subject(id: 'CE801', semester: 8, name: 'Project Work'),
    Subject(id: 'CE802', semester: 8, name: 'Elective II'),
  ];

  static const _materials = <String, List<TopicMaterial>>{
    'CE301': [
      TopicMaterial(
        id: 'CE301-arrays',
        title: 'Arrays',
        content: 'Introduction to arrays, indexing, and time complexity.',
      ),
      TopicMaterial(
        id: 'CE301-linked-lists',
        title: 'Linked Lists',
        pdfUrl: 'https://example.com/materials/linked-lists.pdf',
      ),
    ],
    'CE501': [
      TopicMaterial(
        id: 'CE501-processes',
        title: 'Processes',
        pdfUrl: 'https://example.com/materials/processes.pdf',
        content: 'Process states, PCB, and scheduling overview.',
      ),
    ],
  };
}
