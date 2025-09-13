import 'dart:convert';

class Node {
  dynamic value;
  Node? previous;
  Node? next;

  Node({required this.value, this.previous, required this.next});

  @override
  toString() {
    return jsonEncode({'value': this.value, 'previous': jsonDecode((this.previous?.value ?? null).toString()), 'next': jsonDecode((this.next?.value ?? null).toString())});
  }
}
