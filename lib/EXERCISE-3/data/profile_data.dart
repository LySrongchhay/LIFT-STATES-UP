import 'package:flutter/material.dart';

import '../model/profile_tile_model.dart';

ProfileData bmoProfile = ProfileData(
  name: "BMO",
  position: "Living Video Game Console",
  avatarUrl: 'assets/BMO.jpg',
  tiles: [
    TileData(
      icon: Icons.phone,
      title: "Phone Number",
      value: "+000 8-BIT-BMO",
    ),
    TileData(
      icon: Icons.location_on,
      title: "Address",
      value: "Tree Fort, Land of Ooo",
    ),
    TileData(
      icon: Icons.email,
      title: "Mail",
      value: "bmo@moco.ooo",
    ),
    TileData(
      icon: Icons.videogame_asset,
      title: "Favorite Game",
      value: "Guardians of Sunshine",
    ),
    TileData(
      icon: Icons.build,
      title: "Creator",
      value: "Moseph \"Moe\" Giovanni",
    ),
  ],
);
