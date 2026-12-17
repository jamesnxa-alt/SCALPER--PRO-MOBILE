import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() => runApp(const ScalperApp());

class ScalperApp extends StatefulWidget {
  const ScalperApp({super.key});
  @override
  State<ScalperApp> createState() => _ScalperAppState();
}

class _ScalperAppState extends State<ScalperApp> {
  Locale _locale = const Locale('fr');
  void setLocale(Locale locale) => setState(() => _locale = locale);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SCALPER PRO MOBILE',
      locale: _locale,
      supportedLocales: const [Locale('fr'), Locale('en')],
      localizationsDelegates: const [
        AppStrings.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF090E18),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF35D0A0),
          secondary: Color(0xFF35D0A0),
          surface: Color(0xFF121B2A),
        ),
        useMaterial3: true,
        cardTheme: CardThemeData(
          color: const Color(0xFF121B2A),
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
      ),
      home: MainShell(onLocaleChanged: setLocale, locale: _locale),
    );
  }
}

class AppStrings {
  final Locale locale;
  AppStrings(this.locale);
  static AppStrings of(BuildContext context) =>
      Localizations.of<AppStrings>(context, AppStrings)!;
  static const delegate = _AppStringsDelegate();
  static const Map<String, Map<String, String>> _values = {
    'fr': {
      'overview':'Vue d’ensemble','robots':'Mes robots','lab':'AI Robot Lab',
      'settings':'Paramètres','balance':'Solde du compte','demo':'Mode démonstration',
      'connected':'Non connecté à MT5','connect':'Configurer MT5','active':'Robots actifs',
      'trades':'Positions ouvertes','profit':'Résultat simulé','risk':'Gestion du risque',
      'risk_note':'Les données affichées sont fictives. Aucun ordre réel n’est envoyé.',
      'import':'Importer un robot','create':'Créer une stratégie','tests':'Laboratoire de tests',
      'language':'Langue','french':'Français','english':'Anglais','account':'Compte utilisateur',
      'security':'Sécurité','coming':'Disponible dans une prochaine étape',
    },
    'en': {
      'overview':'Overview','robots':'My robots','lab':'AI Robot Lab',
      'settings':'Settings','balance':'Account balance','demo':'Demo mode',
      'connected':'Not connected to MT5','connect':'Set up MT5','active':'Active robots',
      'trades':'Open positions','profit':'Simulated result','risk':'Risk management',
      'risk_note':'Displayed data is fictional. No live orders are sent.',
      'import':'Import a robot','create':'Create a strategy','tests':'Testing laboratory',
      'language':'Language','french':'French','english':'English','account':'User account',
      'security':'Security','coming':'Coming in a future development stage',
    }
  };
  String t(String key) => _values[locale.languageCode]?[key] ?? _values['en']![key]!;
}

class _AppStringsDelegate extends LocalizationsDelegate<AppStrings> {
  const _AppStringsDelegate();
  @override
  bool isSupported(Locale locale) => ['fr','en'].contains(locale.languageCode);
  @override
  Future<AppStrings> load(Locale locale) async => AppStrings(locale);
  @override
  bool shouldReload(covariant LocalizationsDelegate<AppStrings> old) => false;
}

class MainShell extends StatefulWidget {
  final ValueChanged<Locale> onLocaleChanged;
  final Locale locale;
  const MainShell({super.key, required this.onLocaleChanged, required this.locale});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final pages = [
      const DashboardPage(),
      const RobotsPage(),
      const LabPage(),
      SettingsPage(locale: widget.locale, onLocaleChanged: widget.onLocaleChanged),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('SCALPER PRO', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.2)),
        actions: const [Padding(padding: EdgeInsets.only(right: 16), child: Icon(Icons.bolt, color: Color(0xFF35D0A0)))],
      ),
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (v) => setState(() => index = v),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.dashboard_outlined), label: s.t('overview')),
          NavigationDestination(icon: const Icon(Icons.smart_toy_outlined), label: s.t('robots')),
          NavigationDestination(icon: const Icon(Icons.science_outlined), label: s.t('lab')),
          NavigationDestination(icon: const Icon(Icons.settings_outlined), label: s.t('settings')),
        ],
      ),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});
  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return ListView(padding: const EdgeInsets.all(18), children: [
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF183B3A), Color(0xFF142033)]),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(s.t('demo').toUpperCase(), style: const TextStyle(color: Color(0xFF35D0A0), fontWeight: FontWeight.bold, letterSpacing: 1)),
          const SizedBox(height: 12),
          Text(s.t('balance'), style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 4),
          const Text('\$10,000.00', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          Row(children: [const Icon(Icons.cloud_off, size: 16, color: Colors.orangeAccent), const SizedBox(width: 8), Expanded(child: Text(s.t('connected'), style: const TextStyle(color: Colors.white70)))]),
        ]),
      ),
      const SizedBox(height: 16),
      Row(children: [
        Expanded(child: MetricCard(title: s.t('active'), value: '0', icon: Icons.smart_toy)),
        const SizedBox(width: 12),
        Expanded(child: MetricCard(title: s.t('trades'), value: '0', icon: Icons.swap_vert)),
      ]),
      const SizedBox(height: 12),
      MetricCard(title: s.t('profit'), value: '\$0.00', icon: Icons.show_chart, subtitle: s.t('risk_note')),
      const SizedBox(height: 18),
      Text(s.t('risk'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      const Card(child: Padding(padding: EdgeInsets.all(16), child: Column(children: [
        RiskLine(label: 'Daily loss limit', value: 'Not configured'),
        Divider(height: 24),
        RiskLine(label: 'Maximum drawdown', value: 'Not configured'),
        Divider(height: 24),
        RiskLine(label: 'Emergency stop', value: 'Ready for setup'),
      ]))),
      const SizedBox(height: 10),
      Text(s.t('risk_note'), style: const TextStyle(color: Colors.white54, fontSize: 12)),
    ]);
  }
}

class MetricCard extends StatelessWidget {
  final String title, value;
  final IconData icon;
  final String? subtitle;
  const MetricCard({super.key, required this.title, required this.value, required this.icon, this.subtitle});
  @override
  Widget build(BuildContext context) => Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Icon(icon, color: const Color(0xFF35D0A0)), const SizedBox(height: 12),
    Text(title, style: const TextStyle(color: Colors.white60, fontSize: 12)),
    const SizedBox(height: 4), Text(value, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
    if (subtitle != null) ...[const SizedBox(height: 8), Text(subtitle!, style: const TextStyle(fontSize: 11, color: Colors.white54))],
  ])));
}

class RiskLine extends StatelessWidget {
  final String label, value;
  const RiskLine({super.key, required this.label, required this.value});
  @override
  Widget build(BuildContext context) => Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
    Text(label, style: const TextStyle(color: Colors.white70)), Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
  ]);
}

class RobotsPage extends StatelessWidget {
  const RobotsPage({super.key});
  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return ListView(padding: const EdgeInsets.all(18), children: [
      Text(s.t('robots'), style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
      const SizedBox(height: 14),
      const Card(child: ListTile(leading: Icon(Icons.smart_toy, color: Color(0xFF35D0A0)), title: Text('Aucun robot importé'), subtitle: Text('Les fichiers EA seront gérés ici après mise en place du serveur MT5.'))),
      const SizedBox(height: 12),
      FilledButton.icon(onPressed: () => _notice(context, s.t('coming')), icon: const Icon(Icons.upload_file), label: Text(s.t('import'))),
      OutlinedButton.icon(onPressed: () => _notice(context, s.t('coming')), icon: const Icon(Icons.add), label: Text(s.t('create'))),
    ]);
  }
}

class LabPage extends StatelessWidget {
  const LabPage({super.key});
  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return ListView(padding: const EdgeInsets.all(18), children: [
      Text(s.t('lab'), style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
      const SizedBox(height: 14),
      _labTile(context, Icons.science, 'Backtesting', 'Tester les robots sur données historiques'),
      _labTile(context, Icons.analytics_outlined, 'Forward testing', 'Valider les résultats en compte démo'),
      _labTile(context, Icons.shield_outlined, 'Risk analysis', 'Drawdown, profit factor et exposition'),
      _labTile(context, Icons.compare_arrows, 'Robot comparison', 'Comparer les résultats à conditions égales'),
      const SizedBox(height: 12), Text(s.t('coming'), style: const TextStyle(color: Colors.white54)),
    ]);
  }
  Widget _labTile(BuildContext context, IconData icon, String title, String subtitle) =>
      Card(child: ListTile(leading: Icon(icon, color: const Color(0xFF35D0A0)), title: Text(title), subtitle: Text(subtitle), trailing: const Icon(Icons.lock_outline, size: 18)));
}

class SettingsPage extends StatelessWidget {
  final Locale locale;
  final ValueChanged<Locale> onLocaleChanged;
  const SettingsPage({super.key, required this.locale, required this.onLocaleChanged});
  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return ListView(padding: const EdgeInsets.all(18), children: [
      Text(s.t('settings'), style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
      const SizedBox(height: 16),
      Card(child: Column(children: [
        ListTile(leading: const Icon(Icons.language, color: Color(0xFF35D0A0)), title: Text(s.t('language')), subtitle: Text(locale.languageCode == 'fr' ? s.t('french') : s.t('english'))),
        RadioListTile<String>(value: 'fr', groupValue: locale.languageCode, title: Text(s.t('french')), onChanged: (_) => onLocaleChanged(const Locale('fr'))),
        RadioListTile<String>(value: 'en', groupValue: locale.languageCode, title: Text(s.t('english')), onChanged: (_) => onLocaleChanged(const Locale('en'))),
      ])),
      const SizedBox(height: 12),
      Card(child: ListTile(leading: const Icon(Icons.person_outline), title: Text(s.t('account')), subtitle: Text(s.t('coming')))),
      Card(child: ListTile(leading: const Icon(Icons.security_outlined), title: Text(s.t('security')), subtitle: Text(s.t('coming')))),
    ]);
  }
}

void _notice(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}
