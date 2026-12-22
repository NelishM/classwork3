import 'package:material_ui/material_ui.dart';

class StudentDetailsPage extends StatefulWidget {
  const StudentDetailsPage({super.key});

  @override
  State<StudentDetailsPage> createState() => _StudentDetailsPageState();
}

class _StudentDetailsPageState extends State<StudentDetailsPage> {
  final List<_Student> _students = [
    const _Student(name: 'Aarav Sharma', id: '101', className: '10'),
    const _Student(name: 'Maya Gurung', id: '102', className: '10'),
    const _Student(name: 'Sita Thapa', id: '103', className: '10'),
  ];

  Future<void> _confirmDelete(_Student student) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remove student?'),
        content: Text('Delete ${student.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );

    if (shouldDelete == true && mounted) {
      setState(() => _students.remove(student));
    }
  }

  @override
  Widget build(BuildContext context) {
    return _students.isEmpty
        ? const Center(child: Text('There are no students.'))
        : ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: _students.length,
            itemBuilder: (context, index) {
              final student = _students[index];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(child: Text(student.id)),
                  title: Text(student.name),
                  subtitle: Text(
                    'No. ${student.id} • Class ${student.className}',
                  ),
                  trailing: TextButton.icon(
                    onPressed: () => _confirmDelete(student),
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Remove'),
                  ),
                ),
              );
            },
          );
  }
}

class _Student {
  const _Student({
    required this.name,
    required this.id,
    required this.className,
  });

  final String name;
  final String id;
  final String className;
}
