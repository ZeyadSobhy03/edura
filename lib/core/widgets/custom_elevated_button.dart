import 'package:edura/core/resources/colors/color_manger.dart';
import 'package:material_ui/material_ui.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    this.onPressed,
    required this.text,
    this.haveIcon = false,
    this.icon = Icons.add,
    this.backgroundColor = ColorManager.primary,
    this.foregroundColor = ColorManager.white,
  });

  final VoidCallback? onPressed;
  final String text;
  final bool haveIcon;
  final IconData icon;
  final Color backgroundColor;
  final Color foregroundColor;


  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        foregroundColor: foregroundColor,

        backgroundColor: backgroundColor,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          side: BorderSide(color: backgroundColor),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      onPressed: onPressed,
      child: haveIcon
          ? Row(
              children: [
                Icon(icon, color: Colors.white),
                const SizedBox(width: 8),
                Text(
                  text,
                  style:  TextStyle(
                    color : foregroundColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            )
          : Center(
              child: Text(
                text,
                style:  TextStyle(
                  color: foregroundColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
    );
  }
}
