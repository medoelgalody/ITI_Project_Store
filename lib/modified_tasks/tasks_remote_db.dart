import 'dart:convert';

import 'package:flutter_first_project/cubit_tasks/task.dart';
import 'package:http/http.dart';

class TasksRemoteDb {
static const String baseUrl = 'https://6ab5250524ee9d3caa1c3d43.mockapi.io/tasks-management';

// =========================
// Add Task
// =========================
static Future<bool> addTask(Task task) async {
final taskMap = task.toMap();

final taskJson = jsonEncode(taskMap);

final response = await post(
Uri.parse('$baseUrl/tasks'),
body: taskJson,
headers: {
'Content-Type': 'application/json',
},
);

if (response.statusCode == 200 ||
response.statusCode == 201) {
return true;
} else {
return false;
}
}

// =========================
// Get Tasks
// =========================
static Future<List<Task>?> getTask() async {
final response = await get(
Uri.parse('$baseUrl/tasks'),
);

if (response.statusCode == 200 ||
response.statusCode == 201) {
final tasksJson = response.body;

final tasksMap = jsonDecode(tasksJson) as List;

List<Task> tasks = [];

for (var taskMap in tasksMap) {
tasks.add(
Task.fromMap(
taskMap as Map<String, dynamic>,
),
);
}

return tasks;
} else {
return null;
}
}

// =========================
// Update Task
// =========================
static Future<bool> updateTask(Task task) async {
final taskMap = task.toMap();

final taskJson = jsonEncode(taskMap);

final response = await put(
Uri.parse('$baseUrl/tasks/${task.id}'),
body: taskJson,
headers: {
'Content-Type': 'application/json',
},
);

if (response.statusCode == 200 ||
response.statusCode == 201) {
return true;
} else {
return false;
}
}

// =========================
// Remove Task
// =========================
static Future<bool> removeTask(int id) async {
final response = await delete(
Uri.parse('$baseUrl/tasks/$id'),
);

if (response.statusCode == 200 ||
response.statusCode == 204) {
return true;
} else {
return false;
}
}

// =========================
// Remove All Tasks
// =========================
static Future<bool> removeAllTask(List<Task> tasks) async {
for (var task in tasks) {
  await removeTask(task.id);
}

return true;
}
}

