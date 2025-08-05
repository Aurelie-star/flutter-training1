import 'package:flutter/material.dart';
import 'package:game_store/models/game.dart';
import 'package:game_store/pages/detail/widget/info.dart';
import 'package:game_store/pages/detail/widget/detail_silver.dart';

class DetailPage extends StatelessWidget {
   DetailPage(this.game,  {super.key});
   
  final Game game;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverPersistentHeader(
            delegate: DetailSliverDelegate(
              game: game,
              expandedHeight: 360,
              roundedContainerHeight: 30,
            ),
            ),
            SliverToBoxAdapter(
              child: GameInfo(game),
            )
        ],
      ),
    );
  }
}