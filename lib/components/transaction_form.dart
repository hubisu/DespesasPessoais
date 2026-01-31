import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'adaptative_button.dart';

class TransactionForm extends StatefulWidget {
  final void Function(String, double, DateTime) onSubmit;

  TransactionForm({super.key, required this.onSubmit}) {
    print('Construtor TransactionForm');
  }

  @override
  State<TransactionForm> createState() {
    print('CreateState TransactionForm');
    return _TransactionFormState();
  }
}

class _TransactionFormState extends State<TransactionForm> {
  final titleController = TextEditingController();
  final valueController = TextEditingController();
  DateTime? _selectedDate = DateTime.now();

  _TransactionFormState() {
    // print('Construtor _TransactionFormState');
  }

  @override
  void initState() {
    super.initState();
    // print('initState() _TransactionFormState');
  }

  @override
  void didUpdateWidget(Widget oldWidget) {
    super.didUpdateWidget(oldWidget as TransactionForm);
    // print('didUpdateWidget() _TransactionFormState');
  }

  void dispose() {
    super.dispose();
    // print('dipose() _TransactionFormState');
  }

  _submitForm() {
    final title = titleController.text;
    final value = double.tryParse(valueController.text) ?? 0.0;

    if (title.isEmpty || value <= 0 || _selectedDate == null) {
      return;
    }

    widget.onSubmit(title, value, _selectedDate!);
  }

  _showDatePicker() {
    showDatePicker(context: context, firstDate: DateTime(2020), lastDate: DateTime.now()).then((
      pickedDate,
    ) {
      if (pickedDate == null) {
        return;
      }

      setState(() {
        _selectedDate = pickedDate;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Card(
          /*nova transação janela*/
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                TextField(
                  controller: titleController,
                  onSubmitted: (_) => _submitForm(),
                  /*onChanged: (newValue) => title = newValue,*/
                  decoration: InputDecoration(labelText: 'Título da transação'),
                ),
                TextField(
                  controller: valueController,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  onSubmitted: (_) => _submitForm(),

                  /*onChanged: (newValue) => value = newValue,*/
                  decoration: InputDecoration(labelText: 'Valor R\$'),
                ),

                SizedBox(
                  height: 70,
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          _selectedDate == null
                              ? 'Nenhuma data selecionada'
                              : 'Data selecionada: ${DateFormat('dd/MM/y').format(_selectedDate!)}',
                        ),
                      ),
                      TextButton(
                        onPressed: _showDatePicker,
                        child: Text(
                          'Selecionar Data',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Row(
                  /*botão nova compra registrar*/
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    AdaptativeButton(label: "Nova Transação", onPressed: _submitForm),
                    // ElevatedButton(
                    //   /* O BOTÃO NOVA TRANSAÇÃO*/
                    //   onPressed: (_submitForm),
                    //   child: Text('Nova Transação', style: TextStyle(fontWeight: FontWeight.bold)),
                    // ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
