import 'linked_list.dart';

main() {
  // Singly linked list ->
  final myLinkedList = LinkedList(value: 10);
  // print(myLinkedList.insert(index: 2, value: 99));
  // print(myLinkedList.append(50));
  // print(myLinkedList.prepend(99));
  // print(myLinkedList.prepend(22));
  myLinkedList.append(20);
  myLinkedList.append(30);
  print(myLinkedList.prepend(40));
  // print(myLinkedList.reverse());

  // // Doubly linked list ->
  // final myLinkedList = DoublyLinkedList(value: 10);

  // print(myLinkedList);

  // print(myLinkedList.append(20));
  // print(myLinkedList.append(30));
  // print(myLinkedList.append(40));
  // print(myLinkedList.insert(index: 2, value: 99));
}
