import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';



class AuthShimmer extends StatelessWidget {
  const AuthShimmer({super.key});

  Widget _shimmerBox({double height = 50, double width = double.infinity, double radius = 12}) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            Container(height: 24, width: 180, color: Colors.white),
            const SizedBox(height: 20),

            _shimmerBox(height: 60),
            const SizedBox(height: 12),

            
            _shimmerBox(height: 60),
            const SizedBox(height: 20),

           
            Container(height: 20, width: 120, color: Colors.white),
            const SizedBox(height: 12),

            Row(
              children: [
                _shimmerBox(height: 30, width: 60, radius: 20),
                const SizedBox(width: 10),
                _shimmerBox(height: 30, width: 70, radius: 20),
                const SizedBox(width: 10),
                _shimmerBox(height: 30, width: 80, radius: 20),
              ],
            ),
            const SizedBox(height: 20),

            
            _shimmerBox(height: 60),
            const SizedBox(height: 20),

           
            _shimmerBox(height: 55, radius: 10),
            const SizedBox(height: 20),

            
            _shimmerBox(height: 80, radius: 12),
          ],
        ),
      ),
    );
  }
}
