import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import '../widgets/custom_keyboard.dart'; 

class PinScreen extends StatefulWidget {
  const PinScreen({super.key});

  @override
  State<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends State<PinScreen> {
  final pinController = TextEditingController();
  final focusNode = FocusNode();

  void _onKeyTap(String val) {
    if (val == 'back') {
      if (pinController.text.isNotEmpty) {
        pinController.text = pinController.text.substring(0, pinController.text.length - 1);
      }
    } 
    // ✨ CHANGED: Now checks if length is less than 6 instead of 4
    else if (val.isNotEmpty && pinController.text.length < 6) { 
      pinController.text += val;
    }
  }

  @override 
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      // ✨ CHANGED: Reduced width/height slightly to fit 6 boxes horizontally 
      width: 44, 
      height: 56,
      textStyle: const TextStyle(
        fontSize: 22, // Slightly reduced font size to fit narrower box
        fontWeight: FontWeight.bold, 
        color: Color(0xFFFBBF24) // Keeps the yellow text feature
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10), // Slightly smaller border radius
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: const Border(
        bottom: BorderSide(color: Color(0xFFFBBF24), width: 4),
      ),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 24),
                    // Reduced side padding slightly to give the 6 boxes more room
                    padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 16), 
                    decoration: BoxDecoration(
                      color: const Color(0xFFE5E7EB),
                      borderRadius: BorderRadius.circular(32),
                    ),
                    child: Column(
                      children: [
                        const Icon(Icons.lock_outline, size: 64, color: Colors.black87),
                        const SizedBox(height: 24),
                        const Text(
                          "Enter your PIN",
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "Please enter your current PIN",
                          style: TextStyle(color: Colors.black54, fontSize: 14),
                        ),
                        const SizedBox(height: 32),
                        Pinput(
                          // ✨ CHANGED: Set Pinput length to 6
                          length: 6, 
                          controller: pinController,
                          focusNode: focusNode,
                          useNativeKeyboard: false, 
                          defaultPinTheme: defaultPinTheme,
                          focusedPinTheme: focusedPinTheme,
                          // ✨ CHANGED: Reduced spacing between boxes so they fit
                          separatorBuilder: (index) => const SizedBox(width: 8), 
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40), 
                ],
              ),
            ),
            
            SliverFillRemaining(
              hasScrollBody: false,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 30, left: 40, right: 40),
                  child: CustomKeyboard(
                    onKeyTap: _onKeyTap,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}