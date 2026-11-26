import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GalleryScreen extends StatelessWidget {
  GalleryScreen({super.key});

  final List<String> images = List.generate(
    100,
        (index) => 'https://picsum.photos/id/${index + 100}/300/450',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8FF),

      appBar: AppBar(
        title: const Text(
          'Gallery',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w400,
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFFFF8FF),
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: GridView.builder(
          itemCount: images.length,

          gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,

            childAspectRatio: 0.66,
          ),

          itemBuilder: (context, index) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(8),

              child: Image.network(
                images[index],
                fit: BoxFit.cover,

                errorBuilder: (context, error, stackTrace) {
                  return SvgPicture.string(
                    '''
                    <svg
                      xmlns="http://www.w3.org/2000/svg"
                      width="300"
                      height="450"
                      viewBox="0 0 300 450">

                      <rect
                        width="300"
                        height="450"
                        fill="#FFF8FF"/>

                      <line
                        x1="20"
                        y1="20"
                        x2="280"
                        y2="430"
                        stroke="#C43C55"
                        stroke-width="2"/>

                      <line
                        x1="280"
                        y1="20"
                        x2="20"
                        y2="430"
                        stroke="#C43C55"
                        stroke-width="2"/>

                      <text
                        x="150"
                        y="250"
                        text-anchor="middle"
                        font-size="12"
                        fill="#333333">
                        Unable to load asset
                      </text>
                    </svg>
                    ''',
                    fit: BoxFit.cover,
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}