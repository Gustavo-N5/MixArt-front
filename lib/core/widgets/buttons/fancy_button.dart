import 'package:mixart_front/core/widgets/text/text_base.dart';
import 'package:flutter/material.dart';

class FancyButton extends StatelessWidget {
  final String label;
  final void Function()? onTap;
  final bool? isLoading;

  const FancyButton({
    super.key,
    required this.label,
    this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isLoading != true ? onTap : null,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF202124), Color(0xFF474A4F)],
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
          ),
          borderRadius: BorderRadius.circular(24),
        ),
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Visibility(
              visible: isLoading != true,
              maintainState: true,
              maintainAnimation: true,
              maintainSize: true,
              child: SizedBox(
                width: double.infinity,
                child: Wrap(
                  runAlignment: WrapAlignment.center,
                  alignment: WrapAlignment.center,
                  children: [
                    TextBase(
                      text: label,
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
            ),

            if (isLoading == true)
              const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  // use a cor que preferir
                  color: Colors.white,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
