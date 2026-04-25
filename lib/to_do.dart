List<String?> tasks = [];
List<String?> completedTasks = [];

void addTask(String? task) {
  tasks.add(task);
}

void viewTasks() {
  if (tasks.isEmpty) {
    print("No Task Available");
    return;
  }

  if (tasks.isNotEmpty) {
    print('Pending Task');
    for (int i = 0; i < tasks.length; i++) {
      print(tasks[i]);
    }
  }
  if (completedTasks.isNotEmpty) {
    print('Completed Task');
    for (int i = 0; i < completedTasks.length; i++) {
      print(completedTasks[i]);
    }
  }
}

void deleteTask(int task) {
  if (task < 0 || task >= tasks.length) {
    print('We dont have any Task no. as $task');
    return;
  } 
  tasks.removeAt(task);
}

void markCompleteTask(int task) {
  if (task < 0 || task >= tasks.length) {
    print('We dont have any Task no. as $task');
    return;
  }

  completedTasks.add(tasks[task]);
  tasks.removeAt(task);
}
