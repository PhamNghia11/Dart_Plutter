void main() {
  List<int> list1 = [1, 2, 3, 4, 5];
  List<int> list2 = [3, 4, 5, 6, 7];

  print('List 1: $list1');
  print('List 2: $list2');

  // Tạo hợp của 2 danh sách (Union) - Không trùng lặp
  Set<int> set1 = list1.toSet();
  Set<int> set2 = list2.toSet();
  
  List<int> unionList = set1.union(set2).toList();
  print('Hợp của 2 danh sách (Không trùng lặp): $unionList');

  // Tạo giao của 2 danh sách (Intersection)
  List<int> intersectionList = set1.intersection(set2).toList();
  print('Giao của 2 danh sách: $intersectionList');
}
