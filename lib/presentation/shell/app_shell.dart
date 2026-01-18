import 'package:flutter/material.dart';
import 'package:gyawun_video/l10n/app_localizations.dart';
import 'package:gyawun_video/presentation/home/home_page.dart';
import 'package:gyawun_video/presentation/search/search_page.dart';
import 'package:yaru/yaru.dart';

enum NavItem { home, search, history }

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: YaruMasterDetailPage(
        appBar: YaruWindowTitleBar(
          title: Text(AppLocalizations.of(context)!.appTitle),
        ),
        length: NavItem.values.length,
        initialIndex: 0,
        tileBuilder: (context, index, selected, availableWidth) {
          final item = NavItem.values[index];

          return YaruMasterTile(
            leading: _iconFor(item, selected),
            title: Text(_labelFor(item)),
          );
        },
        pageBuilder: (context, index) {
          final item = NavItem.values[index];
          return _buildPage(item);
        },
      ),
    );
  }

  Widget _buildPage(NavItem item) {
    switch (item) {
      case NavItem.home:
        return const HomePage();
      case NavItem.search:
        return const SearchPage(query: "abx");
      case NavItem.history:
        return _placeholder(AppLocalizations.of(context)!.navHistory);
    }
  }

  Widget _placeholder(String text) {
    return Center(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Text(text, style: Theme.of(context).textTheme.headlineMedium),
        ),
      ),
    );
  }

  Widget _iconFor(NavItem item, bool selected) {
    switch (item) {
      case NavItem.home:
        return Icon(selected ? YaruIcons.home_filled : YaruIcons.home);
      case NavItem.search:
        return Icon(selected ? YaruIcons.search_filled : YaruIcons.search);
      case NavItem.history:
        return Icon(
          selected ? YaruIcons.document_open_filled : YaruIcons.document_open,
        );
    }
  }

  String _labelFor(NavItem item) {
    switch (item) {
      case NavItem.home:
        return AppLocalizations.of(context)!.navHome;
      case NavItem.search:
        return AppLocalizations.of(context)!.navSearch;
      case NavItem.history:
        return AppLocalizations.of(context)!.navHistory;
    }
  }
}
