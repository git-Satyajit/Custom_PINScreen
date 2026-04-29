import 'package:flutter/material.dart';

class CustomKeyboard extends StatefulWidget {
  final Function(String) onKeyTap;

  const CustomKeyboard({super.key, required this.onKeyTap});

  @override
  State<CustomKeyboard> createState() => _CustomKeyboardState();
}

class _CustomKeyboardState extends State<CustomKeyboard> {
  late List<String> keys;

  @override
  void initState() {
    super.initState();
    _scrambleKeys();
  }

  void _scrambleKeys() {
    // Generate standard numbers 0-9
    List<String> numbers = List.generate(10, (index) => index.toString());
    
    // Shuffle the numbers for security
    numbers.shuffle(); 

    // Build the specific layout: 9 numbers, an empty space, the last number, and backspace
    keys = [
      numbers[0], numbers[1], numbers[2],
      numbers[3], numbers[4], numbers[5],
      numbers[6], numbers[7], numbers[8],
      '',         numbers[9], 'back'
    ];
  }

  // A helper method to build individual buttons
  Widget _buildKey(String key) {
    // If it's the empty bottom-left space, return an invisible box of the same size
    if (key == '') {
      return const SizedBox(width: 70, height: 70); 
    }

    bool isBack = key == 'back';

    return InkWell(
      onTap: () => widget.onKeyTap(key),
      borderRadius: BorderRadius.circular(50),
      child: Container(
        width: 70, 
        height: 70,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isBack ? const Color.from(alpha: 0, red: 0, green: 0, blue: 0) : const Color(0xFF374151),
          border: isBack ? Border.all(color: Colors.black54, width: 1) : null,
        ),
        alignment: Alignment.center,
        child: isBack
            ? const Icon(Icons.backspace_outlined, color: Colors.black87)
            : Text(
                key,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w400,
                ),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Replaced GridView with a simple Column of Rows to fix the intrinsic height crash
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (int i = 0; i < 4; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 20), // Spacing between rows
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween, // Spaces columns evenly
              children: [
                for (int j = 0; j < 3; j++)
                  _buildKey(keys[i * 3 + j]), // Math to grab the correct key from the flat list
              ],
            ),
          ),
      ],
    );
  }
}
