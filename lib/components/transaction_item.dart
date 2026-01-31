import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transaction.dart';
import 'dart:math';

class TransactionItem extends StatefulWidget {
  const TransactionItem({super.key, required this.tr, required this.onRemove});

  final Transaction tr;
  final void Function(String) onRemove;

  @override
  State<TransactionItem> createState() => _TransactionItemState();
}

class _TransactionItemState extends State<TransactionItem> {
  static const colors = [Colors.red, Colors.black, Colors.purple, Colors.orange, Colors.blue];

  late Color _backGroundColor;

  @override
  void initState() {
    super.initState();
    int i = Random().nextInt(5);
    _backGroundColor = colors[i];
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      key: ObjectKey(widget.tr),
      elevation: 5,
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 5),
      child: ListTile(
        leading: CircleAvatar(
          radius: 30,
          backgroundColor: _backGroundColor,
          child: Padding(
            padding: EdgeInsets.all(6),
            child: FittedBox(child: Text('R\$${widget.tr.value}')),
          ),
        ),
        title: Text(widget.tr.title, style: Theme.of(context).textTheme.titleLarge),
        subtitle: Text(DateFormat('dMMMy').format(widget.tr.date)),
        trailing: MediaQuery.of(context).size.width > 400
            ? TextButton.icon(
                onPressed: () => widget.onRemove(widget.tr.id),
                icon: Icon(Icons.delete_forever),
                label: Text('Excluir'),
                style: TextButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.error),
              )
            : IconButton(
                onPressed: () => widget.onRemove(widget.tr.id),
                icon: Icon(Icons.delete_forever),
                color: Theme.of(context).colorScheme.error,
              ),
      ),
    );
  }
}
