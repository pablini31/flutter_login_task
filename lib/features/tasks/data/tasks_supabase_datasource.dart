import 'package:supabase_flutter/supabase_flutter.dart';
import '../domain/task.dart';

class TasksSupabaseDataSource {
  final SupabaseClient _client;

  TasksSupabaseDataSource({SupabaseClient? client}) : _client = client ?? Supabase.instance.client;

  Future<Task> createTask(Task task) async {
    final response = await _client
        .from('tasks')
        .insert(task.toMap())
        .select()
        .single();

    return Task.fromMap(response as Map<String, dynamic>);
  }

  Future<List<Task>> getAllTasks(String userId) async {
    final response = await _client
        .from('tasks')
        .select()
        .eq('user_id', userId)
        .order('inserted_at', ascending: false);

    if (response is! List) return [];

    return (response as List)
        .map((e) => Task.fromMap(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> deleteTask(int id) async {
    await _client.from('tasks').delete().eq('id', id);
  }
}
