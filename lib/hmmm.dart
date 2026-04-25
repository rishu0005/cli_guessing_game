List<String?> tasks = [];

void addTask(String? task) {
  tasks.add(task);
}

void viewTasks() {
  if (tasks.isEmpty) {
    print('No Task Available');
  }

  for (int i = 0; i < tasks.length; i++) {
    print("${i + 1}. ${tasks[i]}");
  }
}

void deleteTask(int index) {
  if (index < 0 || index >= tasks.length) {
    print('Invalid TasK Number');
  }

  tasks.removeAt(index);
}
