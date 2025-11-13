import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class KalkulatorFragment extends StatefulWidget {
  @override
  _KalkulatorFragmentState createState() => _KalkulatorFragmentState();
}

class _KalkulatorFragmentState extends State<KalkulatorFragment> {
  String _exp = "";
  String _result = "";

  void _press(String t) {
    setState(() {
      if (t == 'C') {
        _exp = "";
        _result = "";
      } else if (t == 'DEL') {
        if (_exp.isNotEmpty) _exp = _exp.substring(0, _exp.length - 1);
      } else if (t == '=') {
        try {
          Parser p = Parser();
          Expression exp =
              p.parse(_exp.replaceAll('×', '*').replaceAll('÷', '/'));
          double res = exp.evaluate(EvaluationType.REAL, ContextModel());
          _result = res.toString();
        } catch (e) {
          _result = "Error";
        }
      } else {
        _exp += t;
      }
    });
  }

  Widget _btn(String t, {Color? c}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
              backgroundColor: c ?? Colors.indigo.shade100,
              padding: EdgeInsets.symmetric(vertical: 18)),
          onPressed: () => _press(t),
          child: Text(t, style: TextStyle(fontSize: 20, color: Colors.black)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Expanded(
        flex: 2,
        child: Container(
          alignment: Alignment.bottomRight,
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(_exp, style: TextStyle(fontSize: 24)),
              Text(_result,
                  style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold))
            ],
          ),
        ),
      ),
      Expanded(
        flex: 4,
        child: Column(children: [
          Row(children: [
            _btn('C', c: Colors.red[200]),
            _btn('DEL', c: Colors.red[100]),
            _btn('÷', c: Colors.blue[100]),
            _btn('×', c: Colors.blue[100])
          ]),
          Row(children: [_btn('7'), _btn('8'), _btn('9'), _btn('-')]),
          Row(children: [_btn('4'), _btn('5'), _btn('6'), _btn('+')]),
          Row(children: [_btn('1'), _btn('2'), _btn('3'), _btn('=')]),
          Row(children: [_btn('0'), _btn('.')])
        ]),
      ),
    ]);
  }
}
