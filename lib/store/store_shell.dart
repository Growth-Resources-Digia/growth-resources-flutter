import 'package:flutter/material.dart';

import 'campaign_layer.dart';
import 'cart.dart';
import 'pages/home_page.dart';

/// One tab's copy of the demo store, with its own navigation stack and cart.
class StoreShell extends StatefulWidget {
  const StoreShell({
    super.key,
    required this.layer,
    required this.active,
    required this.navigatorKey,
  });

  final CampaignLayer layer;

  /// Whether this tab is on screen. Only the visible tab reports screens.
  final bool active;
  final GlobalKey<NavigatorState> navigatorKey;

  @override
  State<StoreShell> createState() => _StoreShellState();
}

class _StoreShellState extends State<StoreShell> {
  final _cart = Cart();
  late final _observer = _ScreenObserver(_onScreen);
  StoreScreen _screen = StoreScreen.home;

  @override
  void initState() {
    super.initState();
    if (widget.active) _report();
  }

  @override
  void didUpdateWidget(StoreShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.active && !oldWidget.active) _report();
  }

  @override
  void dispose() {
    _cart.dispose();
    super.dispose();
  }

  void _onScreen(StoreScreen screen) {
    _screen = screen;
    if (widget.active) _report();
  }

  void _report() => widget.layer.onScreen(_screen);

  @override
  Widget build(BuildContext context) {
    return CampaignLayerScope(
      layer: widget.layer,
      child: CartScope(
        cart: _cart,
        // Store snackbars stay inside this tab instead of covering the
        // store's own bottom bars from the outer demo screen.
        child: ScaffoldMessenger(
          child: HeroControllerScope(
            controller: MaterialApp.createMaterialHeroController(),
            child: Navigator(
              key: widget.navigatorKey,
              observers: [_observer],
              onGenerateInitialRoutes: (_, __) => [
                MaterialPageRoute<void>(
                  settings: RouteSettings(name: StoreScreen.home.id),
                  builder: (_) => const HomePage(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Gives store pages access to the tab's [CampaignLayer].
class CampaignLayerScope extends InheritedWidget {
  const CampaignLayerScope({
    super.key,
    required this.layer,
    required super.child,
  });

  final CampaignLayer layer;

  static CampaignLayer of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<CampaignLayerScope>()!.layer;

  /// Hero tag for a product's art. Both tabs live in one route, so tags are
  /// scoped to the tab to keep them unique.
  static String productHeroTag(BuildContext context, String productId) =>
      '${of(context).id}-product-$productId';

  @override
  bool updateShouldNotify(CampaignLayerScope oldWidget) =>
      layer != oldWidget.layer;
}

/// Pushes a store page whose route name is the [StoreScreen] id, so the
/// shell knows which screen is showing.
Future<T?> pushStorePage<T>(
  BuildContext context,
  StoreScreen screen,
  WidgetBuilder builder,
) {
  return Navigator.of(context).push<T>(
    MaterialPageRoute<T>(
      settings: RouteSettings(name: screen.id),
      builder: builder,
    ),
  );
}

class _ScreenObserver extends NavigatorObserver {
  _ScreenObserver(this.onScreen);

  final ValueChanged<StoreScreen> onScreen;

  void _emit(Route<dynamic>? route) {
    final name = route?.settings.name;
    for (final screen in StoreScreen.values) {
      if (screen.id == name) {
        onScreen(screen);
        return;
      }
    }
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _emit(route);

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _emit(previousRoute);

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _emit(previousRoute);

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) =>
      _emit(newRoute);
}
