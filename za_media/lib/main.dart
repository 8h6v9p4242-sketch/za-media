import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'screens.dart';
import 'theme.dart';
import 'widgets.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations(
      <DeviceOrientation>[DeviceOrientation.portraitUp]);
  runApp(const ZaMediaApp());
}

class ZaMediaApp extends StatelessWidget {
  const ZaMediaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'За! Медиа',
      debugShowCheckedModeBanner: false,
      theme: zaTheme(Brightness.light),
      darkTheme: zaTheme(Brightness.dark),
      themeMode: ThemeMode.system,
      home: const StartGate(),
    );
  }
}

class StartGate extends StatefulWidget {
  const StartGate({super.key});

  @override
  State<StartGate> createState() => _StartGateState();
}

class _StartGateState extends State<StartGate> {
  bool _splash = true;
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer(const Duration(milliseconds: 700), () {
      if (mounted) setState(() => _splash = false);
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        const HomeShell(),
        Positioned.fill(
          child: IgnorePointer(
            ignoring: !_splash,
            child: AnimatedOpacity(
              opacity: _splash ? 1 : 0,
              duration: const Duration(milliseconds: 260),
              child: const _Splash(),
            ),
          ),
        ),
      ],
    );
  }
}

class _Splash extends StatelessWidget {
  const _Splash();

  @override
  Widget build(BuildContext context) {
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    return ColoredBox(
      color: dark ? const Color(0xFF0F1116) : Colors.white,
      child: Center(
        child: Image.asset(ZaBrand.mark, width: 120, height: 120),
      ),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _i = 0;

  static const List<Widget> _pages = <Widget>[
    LiveScreen(),
    RadioScreen(),
    TvScreen(),
    NewsScreen(),
  ];

  static const List<List<dynamic>> _tabs = <List<dynamic>>[
    <dynamic>['Главный', Icons.play_circle_fill_rounded],
    <dynamic>['Радио', Icons.radio_rounded],
    <dynamic>['ТВ', Icons.tv_rounded],
    <dynamic>['Новости', Icons.article_rounded],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(index: _i, children: _pages),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
          child: GlassPanel(
            radius: 26,
            child: SizedBox(
              height: 66,
              child: Row(
                children: <Widget>[
                  for (int k = 0; k < _tabs.length; k++)
                    Expanded(
                      child: _NavItem(
                        label: _tabs[k][0] as String,
                        icon: _tabs[k][1] as IconData,
                        selected: k == _i,
                        onTap: () => setState(() => _i = k),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    final Color c = selected
        ? ZaBrand.red
        : (dark ? const Color(0xFFA8AEBB) : ZaBrand.muted);
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: SizedBox(
          height: 66,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(icon, size: 24, color: c),
              const SizedBox(height: 3),
              Text(label,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: c,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
