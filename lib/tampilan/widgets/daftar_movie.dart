import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class DaftarMovie extends StatelessWidget {
  final String judul;
  final List<String> gambarList;

  const DaftarMovie({
    super.key,
    required this.judul,
    required this.gambarList,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          color: Colors.black87,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                judul,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const Text(
                'More',
                style: TextStyle(color: Colors.redAccent),
              ),
            ],
          ),
        ),

        Container(
          height: 180,
          color: Colors.black,
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) => ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image(
                width: 120,
                fit: BoxFit.cover,
                image: CachedNetworkImageProvider(gambarList[index]),
              ),
            ),
            separatorBuilder: (context, index) => const SizedBox(width: 10),
            itemCount: gambarList.length,
          ),
        ),
      ],
    );
  }
}
