import 'dart:math' hide log;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rxdart/rxdart.dart';

class LoadMoreSliver<T> extends StatefulWidget {
  final int totalElements;
  final int limit;
  final List<T> items;
  final SliverGridDelegate? gridDelegate;
  final ScrollController controller;
  final Future Function(int page, int limit) fetchPage;
  final Widget? Function(BuildContext context, int index) itemBuilder;
  final Widget Function(BuildContext context, int index)? separatorBuilder;
  const LoadMoreSliver.list({
    super.key,
    required this.totalElements,
    required this.fetchPage,
    required this.controller,
    required this.items,
    required this.itemBuilder,
    int? limit,
    this.separatorBuilder,
  })  : limit = limit ?? 20,
        gridDelegate = null;

  const LoadMoreSliver.grid(
      {super.key,
      required this.totalElements,
      required this.limit,
      required this.fetchPage,
      required this.itemBuilder,
      required this.items,
      required this.controller,
      required SliverGridDelegate this.gridDelegate})
      : separatorBuilder = null;

  @override
  State<LoadMoreSliver> createState() => _LoadMoreSliverState();
}

class _LoadMoreSliverState extends State<LoadMoreSliver> {
  bool isLoading = false;
  int get itemsLength => items.length;
  BehaviorSubject<int>? _searchSubject;
  List items = [];
  ScrollController get controller => widget.controller;

  void initPublishSubject() {
    _searchSubject?.close();
    _searchSubject = BehaviorSubject<int>();
    _searchSubject!
        .distinct()
        .debounceTime(300.milliseconds)
        .listen((_) => fetchNewPage());
  }

  @override
  void initState() {
    initPublishSubject();
    controller.addListener(_onScroll);
    items = widget.items;
    super.initState();
  }

  @override
  void didUpdateWidget(covariant LoadMoreSliver oldWidget) {
    items = widget.items;
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    _searchSubject?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    assert(controller.hasClients, 'Controller unattached to any scroll views');
    final gridDelegate = widget.gridDelegate;
    final separatorBuilder = widget.separatorBuilder;
    if (separatorBuilder != null) {
      return SliverList.separated(
        itemBuilder: _myBuilder,
        separatorBuilder: separatorBuilder,
        itemCount: childCount,
      );
    }
    if (gridDelegate == null) {
      return SliverList(
        delegate: _builderDelegate(),
      );
    } else {
      return SliverGrid(
        delegate: _builderDelegate(),
        gridDelegate: gridDelegate,
      );
    }
  }

  int get childCount => min(itemsLength + 1, widget.totalElements);
  SliverChildBuilderDelegate _builderDelegate() {
    return SliverChildBuilderDelegate(
      _myBuilder,
      childCount: childCount,
    );
  }

  Widget? _myBuilder(context, index) {
    if (index < itemsLength) {
      return widget.itemBuilder(context, index);
    } else if (index == itemsLength) {
      return AnimatedSize(
        duration: const Duration(milliseconds: 500),
        child: () {
          return const SizedBox.square(
              dimension: 100,
              child: Center(
                child: SizedBox.square(
                    dimension: 25, child: CircularProgressIndicator()),
              ));
        }(),
      );
    }
    return null;
  }

  bool get isAtEnd =>
      controller.position.pixels >= controller.position.maxScrollExtent;

  void _onScroll() async {
    if (!mounted ||
        !isAtEnd ||
        isLoading ||
        widget.totalElements <= itemsLength) {
      return;
    }
    _searchSubject?.add(actualPage);
  }

  int get actualPage => (itemsLength / widget.limit).floor();
  //? Calculamos si debemos pedir la siguiente pagina o no.

  // int get summatory => itemsLength < widget.limit * actualPage ? 0 : 1;
  int get nextPage => actualPage + 1;
  void fetchNewPage() async {
    if (isLoading) return; // Evitar llamadas duplicadas

    isLoading = true;
    debugPrint('fetching... actual page: $nextPage');

    try {
      20 < 6 * 1 ? 0 : 1;
      await widget.fetchPage(nextPage, widget.limit);
    } catch (e) {
      debugPrint('Error fetching page $actualPage: $e');
    } finally {
      //? Este delay se coloca para que le de tiempo a la pantalla de pintar los nuevos
      //? elementos antes de que se llame a otra pagina
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          isLoading = false;
        }
      });
    }
  }
}
