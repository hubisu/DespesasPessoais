import 'package:expenses/components/chart.dart';
import 'package:expenses/components/transaction_form.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'components/transactions_list.dart';
import 'package:expenses/models/transaction.dart';
import 'dart:io';

void main(List<String> args) {
  runApp(const ExpensesApp());
}

class ExpensesApp extends StatelessWidget {
  const ExpensesApp({super.key});

  @override
  Widget build(BuildContext context) {
    // SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    return MaterialApp(
      home: const MyHomepage(),
      // ═══════════════════════════════════════════════════════════════
      // TEMA GLOBAL DO APP - afeta todos os widgets que não têm estilo próprio
      // ═══════════════════════════════════════════════════════════════
      theme: ThemeData(
        useMaterial3: false, // usa Material Design 2 (visual clássico)
        // ─── APPBAR (barra superior) ───
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.purple, // cor de fundo da AppBar
          foregroundColor: Colors.white, // cor dos ícones da AppBar
          titleTextStyle: TextStyle(
            // estilo do título "Despesas Pessoais"
            fontFamily: 'OpenSans',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        // ─── FONTE GLOBAL ───
        fontFamily: 'Quicksand', // fonte padrão para TODOS os textos do app
        // ─── ESTILOS DE TEXTO (para usar com Theme.of(context).textTheme) ───
        textTheme: const TextTheme(
          // titleLarge: título das transações (ex: "compra tênis")
          titleLarge: TextStyle(
            fontFamily: 'OpenSans',
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
          // bodyMedium: textos secundários (ex: datas)
          bodyMedium: TextStyle(fontSize: 14, color: Colors.grey),
        ),

        // ─── PALETA DE CORES ───
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.amber, // cor base para gerar a paleta
          primary: Colors.purple, // cor principal (botões, links, destaques)
          secondary: Colors.amber, // cor secundária (FAB, chips, seleções)
        ),
      ),
    );
  }
}

class MyHomepage extends StatefulWidget {
  const MyHomepage({super.key});

  @override
  State<MyHomepage> createState() => _MyHomepageState();
}

class _MyHomepageState extends State<MyHomepage> with WidgetsBindingObserver {
  bool _showChart = false;
  int _transactionId = 0;
  final List<Transaction> _transactions = [
    // Transaction(
    //   id: 't0',
    //   title: 'compra antiga',
    //   value: 23,
    //   date: DateTime.now().subtract(Duration(days: 33)),
    // ),
    // Transaction(
    //   id: 't1',
    //   title: 'compra tênis',
    //   value: 400.43,
    //   date: DateTime.now().subtract(Duration(days: 1)),
    // ),
    // Transaction(
    //   id: 't2',
    //   title: 'compra doces',
    //   value: 20.15,
    //   date: DateTime.now().subtract(Duration(days: 2)),
    // ),
    // Transaction(
    //   id: 't3',
    //   title: 'compra mercado',
    //   value: 1200.84,
    //   date: DateTime.now().subtract(Duration(days: 3)),
    // ),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  void didChangeAppLifecycleState(AppLifecycleState state) {
    print(state);
  }

  @override
  void dipose() {
    super.dispose();
    WidgetsBinding.instance.removeObserver(this);
  }

  List<Transaction> get _recentTransactions {
    return _transactions.where((tr) {
      return tr.date.isAfter(DateTime.now().subtract(Duration(days: 7)));
    }).toList();
  }

  _addTransaction(String title, double value, DateTime date) {
    final newTransaction = Transaction(
      id: 't${_transactionId++}',
      title: title,
      value: value,
      date: date,
    );

    setState(() {
      _transactions.add(newTransaction);
    });

    Navigator.of(context).pop();
  }

  _deleteTransaction(String id) {
    setState(() {
      _transactions.removeWhere((tr) {
        return tr.id == id;
      });
    });
  }

  _openTransactionFormModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return TransactionForm(onSubmit: _addTransaction);
      },
    );
  }

  Widget _getIconButton(IconData icon, void Function() fn) {
    return Platform.isIOS
        ? GestureDetector(onTap: fn, child: Icon(icon))
        : IconButton(icon: Icon(icon), onPressed: fn);
  }

  @override
  Widget build(BuildContext context) {
    // print('build() MyHomepage');
    final mediaQuery = MediaQuery.of(context);
    bool isLandscape = mediaQuery.orientation == Orientation.landscape;

    final iconList = Platform.isIOS ? CupertinoIcons.refresh : Icons.list;
    final chartList = Platform.isIOS ? CupertinoIcons.refresh : Icons.show_chart;

    final actions = [
      _getIconButton(
        Platform.isIOS ? CupertinoIcons.add : Icons.add,
        () => _openTransactionFormModal(context),
      ),
      if (isLandscape)
        _getIconButton(_showChart ? iconList : chartList, () {
          setState(() {
            _showChart = !_showChart;
          });
        }),
    ];

    final PreferredSizeWidget appBar = Platform.isIOS
        ? CupertinoNavigationBar(
            middle: Text('Despesas Pessoais IOS'),
            trailing: Row(mainAxisSize: MainAxisSize.min, children: actions),
          )
        : AppBar(title: const Text('Despesas Pessoais'), actions: actions);

    final availableHeight =
        mediaQuery.size.height - appBar.preferredSize.height - mediaQuery.padding.top;

    final bodyPage = SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // if (isLandscape)
            //   Row(
            //     mainAxisAlignment: MainAxisAlignment.center,
            //     children: [
            //       Text('Exibir gráfico'),
            //       Switch(
            //         value: _showChart,
            //         onChanged: (value) {
            //           setState(() {
            //             _showChart = value;
            //           });
            //         },
            //       ),
            //     ],
            //   ),
            if (_showChart || !isLandscape)
              SizedBox(
                height: availableHeight * (isLandscape ? 0.75 : 0.25),
                child: Chart(recentTransaction: _recentTransactions),
              ),
            if (!_showChart || !isLandscape)
              /* TransactionUser(),*/
              SizedBox(
                height: availableHeight * (isLandscape ? 1 : 0.75),
                child: TransactionList(transactions: _transactions, onRemove: _deleteTransaction),
              ),
          ],
        ),
      ),
    );

    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: appBar as ObstructingPreferredSizeWidget,
            child: bodyPage,
          )
        : Scaffold(
            appBar: appBar,
            body: bodyPage,
            floatingActionButton: Platform.isIOS
                ? Container()
                : FloatingActionButton(
                    onPressed: () => _openTransactionFormModal(context),
                    child: Icon(Icons.add),
                  ),
            floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
          );
  }
}
