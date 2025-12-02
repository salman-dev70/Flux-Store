import 'package:flutter/material.dart';

class CategoryAvatar extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryAvatar({
    Key? key,
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              // Back border avatar when selected
              if (isSelected)
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Color(0xFF3A2C27), width: 1.5),
                  ),
                ),
              // Main avatar
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: isSelected ? 45 : 40,
                height: isSelected ? 45 : 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? Color(0xFF3A2C27) : Colors.grey[200],
                  border: Border.all(
                    color: isSelected ? Colors.white : Colors.transparent,
                    width: isSelected ? 1.5 : 0,
                  ),
                ),
                // padding: const EdgeInsets.all(10),
                child: Icon(
                  icon,
                  color: isSelected ? Colors.white : Colors.grey[350],
                  size: 23,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 300),
            style: TextStyle(
              fontFamily: 'ProductSans',
              fontWeight: FontWeight.w200,
              color: isSelected ? Colors.black : Colors.grey[350],
            ),
            child: Text(title),
          ),
        ],
      ),
    );
  }
}
