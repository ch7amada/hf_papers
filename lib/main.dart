import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/theme/app_theme.dart';
import 'data/datasources/bookmark_local_datasource.dart';
import 'data/datasources/paper_remote_datasource.dart';
import 'data/repositories/bookmark_repository_impl.dart';
import 'data/repositories/paper_repository_impl.dart';
import 'domain/usecases/bookmark_usecases.dart';
import 'domain/usecases/get_papers.dart';
import 'presentation/pages/home_shell.dart';
import 'presentation/providers/bookmark_provider.dart';
import 'presentation/providers/paper_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Manual dependency injection wiring the clean-architecture layers together.
  final httpClient = http.Client();
  final remoteDataSource = PaperRemoteDataSourceImpl(httpClient);
  final paperRepository = PaperRepositoryImpl(remoteDataSource);
  final getPapers = GetPapers(paperRepository);

  final prefs = await SharedPreferences.getInstance();
  final bookmarkDataSource = BookmarkLocalDataSourceImpl(prefs);
  final bookmarkRepository = BookmarkRepositoryImpl(bookmarkDataSource);
  final getBookmarks = GetBookmarks(bookmarkRepository);
  final toggleBookmark = ToggleBookmark(bookmarkRepository);

  runApp(
    AiNewsApp(
      getPapers: getPapers,
      getBookmarks: getBookmarks,
      toggleBookmark: toggleBookmark,
    ),
  );
}

class AiNewsApp extends StatelessWidget {
  final GetPapers getPapers;
  final GetBookmarks getBookmarks;
  final ToggleBookmark toggleBookmark;

  const AiNewsApp({
    super.key,
    required this.getPapers,
    required this.getBookmarks,
    required this.toggleBookmark,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PaperProvider(getPapers)),
        ChangeNotifierProvider(
          create: (_) => BookmarkProvider(
            getBookmarks: getBookmarks,
            toggleBookmark: toggleBookmark,
          ),
        ),
      ],
      child: MaterialApp(
        title: 'HF Papers',
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.dark,
        theme: AppTheme.dark,
        darkTheme: AppTheme.dark,
        home: const HomeShell(),
      ),
    );
  }
}
