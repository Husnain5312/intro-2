import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final bool isLoading; // Changed from dynamic to bool for safety

  const CustomButton({
    super.key,
    required this.text,
    required this.onTap,
    this.isLoading = false, // Defaulted to false
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Disables clicks completely while loading
      onTap: isLoading ? null : onTap,
      child: Opacity(
        // Visually softens the button color while loading
        opacity: isLoading ? 0.7 : 1.0,
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.indigoAccent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : Text(
                      text,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
