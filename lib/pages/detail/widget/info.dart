import 'package:flutter/material.dart';
import 'package:game_store/models/game.dart';
import 'package:game_store/pages/home/widget/descrition.dart';
import 'package:game_store/pages/home/widget/galerry.dart';
import 'package:game_store/pages/home/widget/header.dart';
import 'package:game_store/pages/home/widget/review.dart';


class GameInfo extends StatelessWidget {
  final Game game;

  const GameInfo(this.game, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          HeaderSection(),
          GallerySection(game),
          DescriptionSection(game),
          ReviewSection(game)
        ],
      ),
    );
  }
}
