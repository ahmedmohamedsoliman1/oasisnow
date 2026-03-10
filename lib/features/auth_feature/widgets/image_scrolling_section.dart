import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:oasisnow/config/extensions/size_extension.dart';

import 'build_infinite_list.dart';

class ImageScrollingSection extends StatefulWidget {

  final List<String> upperImages;
  final List<String> downImages;
  const ImageScrollingSection({super.key , required this.upperImages , required this.downImages});

  @override
  State<ImageScrollingSection> createState() => _ImageScrollingSectionState();
}

class _ImageScrollingSectionState extends State<ImageScrollingSection> {
  late ScrollController _scrollController1;
  late ScrollController _scrollController2;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _scrollController1 = ScrollController();
    _scrollController2 = ScrollController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startAutoScroll();
    });
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(milliseconds: 30), (timer) {
      if (_scrollController1.hasClients) {
        double maxScroll = _scrollController1.position.maxScrollExtent;
        double currentScroll = _scrollController1.offset;

        if (currentScroll >= maxScroll) {
          _scrollController1.jumpTo(0);
        } else {
          _scrollController1.jumpTo(currentScroll + 1);
        }
      }

      if (_scrollController2.hasClients) {
        if (_scrollController2.offset <= 0) {
          _scrollController2.jumpTo(_scrollController2.position.maxScrollExtent);
        } else {
          _scrollController2.jumpTo(_scrollController2.offset - 1);
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scrollController1.dispose();
    _scrollController2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        buildInfiniteList(_scrollController1 , widget.upperImages ,context),
        const SizedBox(height: 10),
        buildInfiniteList(_scrollController2 , widget.downImages ,context),
      ],
    );
  }
}