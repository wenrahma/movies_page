import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import '../widgets/daftar_movie.dart';

class LayarHome extends StatefulWidget {
  const LayarHome({super.key});

  @override
  State<LayarHome> createState() => _LayarHomeState();
}

class _LayarHomeState extends State<LayarHome> {
  @override
  Widget build(BuildContext context) {
    List<Widget> cards = [
      Image.network(
        'https://cdn.myanimelist.net/images/anime/1009/103147l.jpg',
        fit: BoxFit.cover,
      ),
      Image.network(
        'https://cdn.myanimelist.net/images/anime/1258/147105l.jpg',
        fit: BoxFit.cover,
      ),
      Image.network(
        'https://cdn.myanimelist.net/images/anime/1681/148216l.jpg',
        fit: BoxFit.cover,
      ),
      Image.network(
        'https://cdn.myanimelist.net/images/anime/1441/148713l.jpg',
        fit: BoxFit.cover,
      )
    ];
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 350,
              child: CardSwiper(
                cardBuilder:
                    (
                    context,
                    index,
                    horizontalOffsetPercentage,
                    verticalOffsetPercentage,
                    ) => cards[index],
                cardsCount: cards.length,
              ),
            ),
            DaftarMovie(
              judul: 'Trending',
              gambarList: [
                'https://cdn.myanimelist.net/images/anime/1276/150585l.jpg',
                'https://cdn.myanimelist.net/images/anime/1885/127108l.jpg',
                'https://cdn.myanimelist.net/images/anime/1430/143493l.jpg',
              ],
            ),
            DaftarMovie(
              judul: 'Popular Movies',
              gambarList: [
                'https://cdn.myanimelist.net/images/anime/1687/143891l.jpg',
                'https://cdn.myanimelist.net/images/anime/1258/147105l.jpg',
                'https://cdn.myanimelist.net/images/anime/1337/136363l.jpg',
              ],
            ),
            DaftarMovie(
              judul: 'Top Rated',
              gambarList: [
                'https://cdn.myanimelist.net/images/anime/1009/103147l.jpg',
                'https://cdn.myanimelist.net/images/anime/3/87049l.jpg',
                'https://cdn.myanimelist.net/images/anime/1598/128450.jpg',
              ],
            ),
          ],
        ),
      ),
    );
  }
}