class UpdateTaskInputs {
  final bool? completed;
  final String? taskId;

  UpdateTaskInputs({this.completed, this.taskId});

  Map<String, dynamic> toMap() {
    return {'completed': completed};
  }
}
