enum Status {
  pending,
  approved,
  rejected,
  done
}

// Viết extension cho Enum
extension StatusExtension on Status {
  // Phương thức trả về tên hiển thị tiếng Việt
  String getDisplayName() {
    switch (this) {
      case Status.pending:
        return "Đang chờ";
      case Status.approved:
        return "Đã duyệt";
      case Status.rejected:
        return "Từ chối";
      case Status.done:
        return "Hoàn thành";
    }
  }

  // Phương thức kiểm tra trạng thái done
  bool isCompleted() {
    return this == Status.done;
  }
}

void main() {
  List<Status> statuses = Status.values;

  print('--- Kiểm tra các trạng thái ---');
  for (var status in statuses) {
    print('Status: $status');
    print('Tên hiển thị: ${status.getDisplayName()}');
    print('Đã hoàn thành chưa? ${status.isCompleted()}');
    print('---');
  }
}
