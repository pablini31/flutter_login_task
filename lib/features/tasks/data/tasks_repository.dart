import '../domain/task.dart';
import 'tasks_supabase_datasource.dart';

class TasksRepository {
  final TasksSupabaseDataSource _dataSource;

  TasksRepository({TasksSupabaseDataSource? dataSource})
      : _dataSource = dataSource ?? TasksSupabaseDataSource();

  Future<Task> createTask(Task task) => _dataSource.createTask(task);

  Future<List<Task>> getAllTasks(String userId) => _dataSource.getAllTasks(userId);

  Future<void> deleteTask(int id) => _dataSource.deleteTask(id);
}
