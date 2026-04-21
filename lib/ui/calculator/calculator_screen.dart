import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'calculator_provider.dart';
import '../core/app_drawer.dart';
import '../../routing/app_router.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('Calculator'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      drawer: AppDrawer(),
      body: SafeArea(
        child: Column(
          children: [
            // Display area
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              color: Colors.black,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    context.watch<CalculatorProvider>().expression,
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                  SizedBox(height: 8),
                  Text(
                    context.watch<CalculatorProvider>().display,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 52,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
            ),
            Divider(color: Colors.grey[800], height: 1),
            // Backspace row
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(
                    width: 70,
                    height: 70,
                    child: _CalcButton(label: '⌫'),
                  ),
                ],
              ),
            ),
            // Button grid
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildRow(context, ['√', 'x²', '1/x', '÷']),
                    _buildRow(context, ['7', '8', '9', '×']),
                    _buildRow(context, ['4', '5', '6', '-']),
                    _buildRow(context, ['1', '2', '3', '+']),
                    _buildRow(context, ['C', '0', '.', '=']),
                  ],
                ),
              ),
            ),
            SizedBox(height: 8),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 1) {
            context.read<AppRouterDelegate>().navigateTo('/lorem');
          } else if (index == 2) {
            context.read<AppRouterDelegate>().navigateTo('/bacon');
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Calculator',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.text_fields),
            label: 'Lorem Ipsum',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.dining),
            label: 'Bacon Ipsum',
          ),
        ],
      ),
    );
  }

  Widget _buildRow(BuildContext context, List<String> labels) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: labels.map((label) {
        return SizedBox(
          width: 70,
          height: 70,
          child: _CalcButton(label: label),
        );
      }).toList(),
    );
  }
}

class _CalcButton extends StatefulWidget {
  final String label;
  const _CalcButton({required this.label});

  @override
  State<_CalcButton> createState() => _CalcButtonState();
}

class _CalcButtonState extends State<_CalcButton> {
  bool _pressed = false;

  Color _getColor() {
    if (['÷', '×', '-', '+', '='].contains(widget.label)) {
      return Colors.red;
    } else if (['√', 'x²', '1/x', '⌫', 'C'].contains(widget.label)) {
      return Colors.grey[700]!;
    }
    return Colors.grey[850]!;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        context.read<CalculatorProvider>().onButtonPressed(widget.label);
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedOpacity(
        opacity: _pressed ? 0.4 : 1.0,
        duration: Duration(milliseconds: 80),
        child: Container(
          decoration: BoxDecoration(
            color: _getColor(),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              widget.label,
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}