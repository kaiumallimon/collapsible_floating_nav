import 'package:collapsible_floating_nav/collapsible_floating_nav.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'theme.dart';

/// Separate go_router example for collapsible_floating_nav.
///
/// Run it with:
///
/// ```sh
/// flutter run -t lib/go_router_example.dart
/// ```
///
/// Shows a [StatefulShellRoute] with four branches, scroll-collapse,
/// re-tapping the active tab to pop to the branch root, and a nested
/// route inside the Home branch that switches the bar into detached
/// back-button mode.
void main() => runApp(const GoRouterExampleApp());

/// Root app for the go_router example.
class GoRouterExampleApp extends StatelessWidget {
  /// Creates the go_router example app.
  const GoRouterExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'collapsible_floating_nav go_router example',
      debugShowCheckedModeBanner: false,
      theme: exampleTheme(Brightness.light),
      darkTheme: exampleTheme(Brightness.dark),
      routerConfig: _router,
    );
  }
}

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final _router = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/home',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          _ShellPage(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const _BranchPage(
                title: 'Home',
                actionLabel: 'Open nested page',
                actionPath: '/home/details',
              ),
              routes: [
                GoRoute(
                  path: 'details',
                  builder: (context, state) => const _BranchPage(
                    title: 'Home details',
                    subtitle:
                        'Nested route: notice the detached '
                        'back button and the hidden Home item.',
                  ),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/search',
              builder: (context, state) => const _BranchPage(title: 'Search'),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/notifications',
              builder: (context, state) =>
                  const _BranchPage(title: 'Notifications'),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const _BranchPage(title: 'Profile'),
            ),
          ],
        ),
      ],
    ),
  ],
);

class _ShellPage extends StatefulWidget {
  const _ShellPage({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  State<_ShellPage> createState() => _ShellPageState();
}

class _ShellPageState extends State<_ShellPage> {
  final _controller = CollapsibleFloatingNavController();

  static const _items = [
    CollapsibleFloatingNavItem(
      icon: FluentIcons.home_24_regular,
      selectedIcon: FluentIcons.home_24_filled,
      label: 'Home',
    ),
    CollapsibleFloatingNavItem(
      icon: FluentIcons.search_24_regular,
      selectedIcon: FluentIcons.search_24_filled,
      label: 'Search',
    ),
    CollapsibleFloatingNavItem(
      icon: FluentIcons.alert_24_regular,
      selectedIcon: FluentIcons.alert_24_filled,
      label: 'Notifications',
      badgeCount: 3,
    ),
    CollapsibleFloatingNavItem(
      icon: FluentIcons.person_24_regular,
      selectedIcon: FluentIcons.person_24_filled,
      label: 'Profile',
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shell = widget.navigationShell;
    final location = GoRouterState.of(context).uri.path;
    final nested = location.split('/').where((s) => s.isNotEmpty).length > 1;
    final branch = shell.currentIndex;

    // In nested mode the current branch item is removed and the
    // detached back button appears, so visible positions no longer
    // match branch indices.
    final visibleIndices = nested
        ? [
            for (int i = 0; i < _items.length; i++)
              if (i != branch) i,
          ]
        : [for (int i = 0; i < _items.length; i++) i];

    return Scaffold(
      extendBody: true,
      appBar: AppBar(title: const Text('Collapsible Floating Nav (go_router)')),
      body: NotificationListener<ScrollNotification>(
        onNotification: _controller.handleScrollNotification,
        child: shell,
      ),
      bottomNavigationBar: ValueListenableBuilder<bool>(
        valueListenable: _controller.collapsed,
        builder: (context, collapsed, _) {
          return CollapsibleFloatingNav(
            items: [for (final i in visibleIndices) _items[i]],
            selectedIndex: nested ? null : branch,
            collapsed: collapsed,
            onExpand: _controller.expand,
            onBack: nested ? () => context.pop() : null,
            onDestinationSelected: (visiblePos) {
              final target = visibleIndices[visiblePos];
              shell.goBranch(
                target,
                // Re-tapping the active tab pops it to its root.
                initialLocation: target == branch,
              );
              _controller.reset();
            },
            style: const CollapsibleFloatingNavStyle(enableHaptics: true),
          );
        },
      ),
    );
  }
}

class _BranchPage extends StatelessWidget {
  const _BranchPage({
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.actionPath,
  });

  final String title;
  final String? subtitle;
  final String? actionLabel;
  final String? actionPath;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 140),
      itemCount: 21,
      itemBuilder: (context, i) {
        if (i == 0) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.headlineSmall),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(subtitle!),
                ],
                if (actionLabel != null && actionPath != null) ...[
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () => context.push(actionPath!),
                    child: Text(actionLabel!),
                  ),
                ],
              ],
            ),
          );
        }
        return Card(
          child: ListTile(
            leading: CircleAvatar(child: Text('$i')),
            title: Text('$title item $i'),
            subtitle: const Text(
              'Scroll down: the bar shrinks. Scroll up: it returns.',
            ),
          ),
        );
      },
    );
  }
}
