import 'node.dart';

class DoublyLinkedList {
  final dynamic value;
  late Node head;
  late Node tail;
  late int length;

  DoublyLinkedList({required this.value}) {
    this.head = Node(value: this.value, next: null, previous: null);
    this.tail = this.head;
    this.length = 1;
  }

  @override
  String toString() {
    final values = <String>[];
    Node? current = head;

    while (current != null) {
      values.add(current.value.toString());
      current = current.next;
    }

    return '${values.join('<-->')}\nHead: ${this.head.value}\nTail: ${this.tail.value}\nLength: $length\n';
  }

  DoublyLinkedList append(dynamic value) {
    final newNode = Node(value: value, previous: this.tail, next: null);
    this.tail.next = newNode;
    this.tail = newNode;
    this.length++;
    return this;
  }

  DoublyLinkedList prepend(dynamic value) {
    final newNode = Node(value: value, previous: null, next: this.head);
    this.head.previous = newNode;
    this.head = newNode;
    this.length++;
    return this;
  }

  DoublyLinkedList insert({required int index, required dynamic value}) {
    final newNode = Node(value: value, next: null);

    if (index >= this.length) {
      return this.append(value);
    }

    if (index <= 0) {
      return this.prepend(value);
    }

    Node? leader = this._traverseToIndex(index - 1);
    newNode.next = leader?.next;
    leader?.next = newNode;
    newNode.previous = leader;

    this.length++;

    return this;
  }

  DoublyLinkedList remove({required int index}) {
    if ((this.length == 1 && index == 0) || index >= this.length || index < 0) {
      return this;
    }

    if (index == 0) {
      this.head = this._traverseToIndex(index + 1) ?? Node(value: null, next: null);
      this.head.previous = null;
      this.length--;
      return this;
    }

    Node? leader = this._traverseToIndex(index - 1);
    if (index == (this.length - 1)) {
      leader?.next = null;
      this.tail = leader ?? Node(value: null, next: null);
    } else {
      final trailingNode = this._traverseToIndex(index + 1);
      leader?.next = trailingNode;
      trailingNode?.previous = leader;
    }

    this.length--;

    return this;
  }

  Node? _traverseToIndex(int index) {
    if (index == 0) {
      return this.head;
    }

    if (index == this.length - 1) {
      return this.tail;
    }

    int i = 0;
    Node? currentNode = this.head;
    while (i != index) {
      currentNode = currentNode?.next;
      i++;
    }

    return currentNode;
  }
}
