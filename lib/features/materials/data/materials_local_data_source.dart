import '../domain/models/subject.dart';
import '../domain/models/topic_material.dart';

/// Seed catalog. Replace with Firestore or bundled JSON later.
class MaterialsLocalDataSource {
  List<Subject> subjectsForSemester(int semester) {
    return _catalog.where((subject) => subject.semester == semester).toList();
  }

  List<TopicMaterial> materialsForSubject(String subjectId) {
    return _materials[subjectId] ?? const [];
  }

  static const _catalog = [
    Subject(id: 'CE201', semester: 3, name: 'Data Structures'),
    Subject(id: 'CE202', semester: 3, name: 'Digital Logic'),
    Subject(id: 'CE301', semester: 5, name: 'Operating Systems'),
    Subject(id: 'CE302', semester: 5, name: 'Computer Networks'),
  ];

  static const _materials = <String, List<TopicMaterial>>{
    'CE201': [
      TopicMaterial(
        id: 'CE201-arrays',
        title: 'Arrays',
        content: 'Introduction to arrays, indexing, and time complexity.',
      ),
      TopicMaterial(
        id: 'CE201-linked-lists',
        title: 'Linked Lists',
        pdfUrl: 'https://example.com/materials/linked-lists.pdf',
      ),
    ],
    'CE202': [
      TopicMaterial(
        id: 'CE202-boolean',
        title: 'Boolean Algebra',
        content: 'Laws of Boolean algebra and simplification.',
      ),
    ],
    'CE301': [
      TopicMaterial(
        id: 'CE301-processes',
        title: 'Processes',
        pdfUrl: 'https://example.com/materials/processes.pdf',
        content: 'Process states, PCB, and scheduling overview.',
      ),
    ],
    'CE302': [
      TopicMaterial(
        id: 'CE302-osi',
        title: 'OSI Model',
        content: 'Seven layers of the OSI reference model.',
      ),
    ],
  };
}
