import 'node.dart';

class LinkedList {
  final dynamic value;
  late Node head;
  late Node tail;
  late int length;

  LinkedList({required this.value}) {
    this.head = Node(value: this.value, next: null);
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

    return '${values.join('-->')}\nHead: ${this.head.value}\nTail: ${this.tail.value}\nLength: $length\n';
  }

  LinkedList append(dynamic value) {
    final newNode = Node(value: value, next: null);
    this.tail.next = newNode;
    this.tail = newNode;
    this.length++;
    return this;
  }

  LinkedList prepend(dynamic value) {
    final newNode = Node(value: value, next: null);
    newNode.next = this.head;
    this.head = newNode;
    this.length++;
    return this;
  }

  LinkedList insert({required int index, required dynamic value}) {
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

    this.length++;

    return this;
  }

  LinkedList remove({required int index}) {
    if ((this.length == 1 && index == 0) || index >= this.length || index < 0) {
      return this;
    }

    if (index == 0) {
      this.head = this._traverseToIndex(index + 1) ?? Node(value: null, next: null);
      this.length--;
      return this;
    }

    Node? leader = this._traverseToIndex(index - 1);
    if (index == (this.length - 1)) {
      leader?.next = null;
      this.tail = leader ?? Node(value: null, next: null);
    } else {
      leader?.next = this._traverseToIndex(index)?.next;
    }

    this.length--;

    return this;
  }

  Node? _traverseToIndex(int index) {
    if (index == 0) {
      return this.head;
    }

    int i = 0;
    Node? currentNode = this.head;
    while (i != index) {
      currentNode = currentNode?.next;
      i++;
    }

    return currentNode;
  }

  LinkedList reverse() {
    if (this.head.next == null) {
      return this;
    }

    Node? firstNode = this.head;
    this.tail = this.head;
    Node? secondNode = firstNode.next;
    while (secondNode != null) {
      final tempNode = secondNode.next;
      secondNode.next = firstNode;
      firstNode = secondNode;
      secondNode = tempNode;
    }
    this.head.next = null;
    this.head = firstNode ?? Node(value: null, next: null);

    return this;
  }
}
