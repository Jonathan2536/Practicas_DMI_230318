import 'package:flutter/material.dart';

class AppLanguage {
  final String code;
  final String nativeName;
  final String tmdbCode;
  final String? countryCode;

  const AppLanguage({
    required this.code,
    required this.nativeName,
    required this.tmdbCode,
    this.countryCode,
  });
}

class AppStrings {
  static const supportedLanguages = [
    AppLanguage(
      code: 'es',
      nativeName: 'Español',
      tmdbCode: 'es-MX',
      countryCode: 'MX',
    ),
    AppLanguage(
      code: 'en',
      nativeName: 'English',
      tmdbCode: 'en-US',
      countryCode: 'US',
    ),
    AppLanguage(code: 'fr', nativeName: 'Français', tmdbCode: 'fr-FR'),
    AppLanguage(code: 'pt', nativeName: 'Português', tmdbCode: 'pt-BR'),
    AppLanguage(
      code: 'de',
      nativeName: 'Deutsch',
      tmdbCode: 'de-DE',
      countryCode: 'DE',
    ),
    AppLanguage(code: 'it', nativeName: 'Italiano', tmdbCode: 'it-IT'),
    AppLanguage(
      code: 'ja',
      nativeName: '日本語',
      tmdbCode: 'ja-JP',
      countryCode: 'JP',
    ),
    AppLanguage(code: 'zh', nativeName: '中文', tmdbCode: 'zh-CN'),
  ];

  static const _translations = <String, Map<String, String>>{
    'es': {
      'home': 'Inicio',
      'categories': 'Categorías',
      'favorites': 'Favoritos',
      'section15': 'Sección 15',
      'series': 'Series',
      'filterByCountry': 'Filtrar por país',
      'countryAndLanguage': 'País / idioma',
      'allCountries': 'Todos',
      'language': 'Idioma',
      'lightMode': 'Modo claro',
      'darkMode': 'Modo oscuro',
      'openMenu': 'Abrir menú',
      'retry': 'Reintentar',
      'categoriesComingSoon': 'Categorías próximamente',
      'favoritesEmpty': 'No tienes películas favoritas',
      'cinemas': 'En cines',
      'upcoming': 'Próximamente',
      'thisMonth': 'Este mes',
      'popular': 'Populares',
      'topRated': 'Mejor calificadas',
      'allTime': 'Desde siempre',
      'scrollToTop': 'Volver al principio',
      'moviesLoadError':
          'No se pudieron cargar las películas. Verifica tu conexión y que THE_MOVIEDB_KEY sea una API key v3 válida de TMDB.',
      'searchMovies': 'Buscar películas',
      'searchSeries': 'Buscar series',
      'movie': 'Película',
      'countryAndRating': 'País y clasificación',
      'noRating': 'Sin clasificación',
      'noCountryRating': 'No hay clasificación disponible para {country}.',
      'synopsisUnavailable': 'Sinopsis no disponible.',
      'cast': 'Reparto',
      'section15Description':
          'El país seleccionado se aplica al catálogo desde el menú.',
      'globalCatalog': 'Catálogo global',
      'seriesLoadError': 'No se pudieron cargar las series.',
      'seriesEmpty': 'No hay series para mostrar.',
      'favoriteUpdated': '{title} actualizada en favoritos',
      'preferenceSaveError':
          'No se pudo guardar la preferencia. Inténtalo de nuevo.',
      'pleaseWait': 'Espere por favor',
      'loading': 'Cargando...',
      'close': 'Cerrar',
    },
    'en': {
      'home': 'Home',
      'categories': 'Categories',
      'favorites': 'Favorites',
      'section15': 'Section 15',
      'series': 'TV Series',
      'filterByCountry': 'Filter by country',
      'countryAndLanguage': 'Country / language',
      'allCountries': 'All',
      'language': 'Language',
      'lightMode': 'Light mode',
      'darkMode': 'Dark mode',
      'openMenu': 'Open menu',
      'retry': 'Retry',
      'categoriesComingSoon': 'Categories coming soon',
      'favoritesEmpty': 'No favorite movies yet',
      'cinemas': 'Now playing',
      'upcoming': 'Coming soon',
      'thisMonth': 'This month',
      'popular': 'Popular',
      'topRated': 'Top rated',
      'allTime': 'All time',
      'scrollToTop': 'Back to top',
      'moviesLoadError':
          'Could not load movies. Check your connection and confirm THE_MOVIEDB_KEY is a valid TMDB v3 API key.',
      'searchMovies': 'Search movies',
      'searchSeries': 'Search TV series',
      'movie': 'Movie',
      'countryAndRating': 'Country and certification',
      'noRating': 'Not rated',
      'noCountryRating': 'No certification is available for {country}.',
      'synopsisUnavailable': 'Synopsis unavailable.',
      'cast': 'Cast',
      'section15Description':
          'The selected country is applied to the catalog from the menu.',
      'globalCatalog': 'Global catalog',
      'seriesLoadError': 'Could not load TV series.',
      'seriesEmpty': 'No TV series to show.',
      'favoriteUpdated': '{title} updated in favorites',
      'preferenceSaveError': 'Could not save your preference. Please try again.',
      'pleaseWait': 'Please wait',
      'loading': 'Loading...',
      'close': 'Close',
    },
    'fr': {
      'home': 'Accueil',
      'categories': 'Catégories',
      'favorites': 'Favoris',
      'section15': 'Section 15',
      'series': 'Séries',
      'filterByCountry': 'Filtrer par pays',
      'countryAndLanguage': 'Pays / langue',
      'allCountries': 'Tous',
      'language': 'Langue',
      'lightMode': 'Mode clair',
      'darkMode': 'Mode sombre',
      'openMenu': 'Ouvrir le menu',
      'retry': 'Réessayer',
      'categoriesComingSoon': 'Catégories bientôt disponibles',
      'favoritesEmpty': 'Vous n’avez pas de films favoris',
      'cinemas': 'À l’affiche',
      'upcoming': 'Prochainement',
      'thisMonth': 'Ce mois-ci',
      'popular': 'Populaires',
      'topRated': 'Les mieux notés',
      'allTime': 'Depuis toujours',
      'scrollToTop': 'Retour en haut',
      'moviesLoadError':
          'Impossible de charger les films. Vérifiez votre connexion et la clé API v3 TMDB THE_MOVIEDB_KEY.',
      'searchMovies': 'Rechercher des films',
      'searchSeries': 'Rechercher des séries',
      'movie': 'Film',
      'countryAndRating': 'Pays et classification',
      'noRating': 'Non classé',
      'noCountryRating': 'Aucune classification disponible pour {country}.',
      'synopsisUnavailable': 'Synopsis indisponible.',
      'cast': 'Distribution',
      'section15Description':
          'Le pays sélectionné s’applique au catalogue depuis le menu.',
      'globalCatalog': 'Catalogue mondial',
      'seriesLoadError': 'Impossible de charger les séries.',
      'seriesEmpty': 'Aucune série à afficher.',
      'favoriteUpdated': '{title} mis à jour dans les favoris',
      'preferenceSaveError':
          'Impossible d’enregistrer ce réglage. Réessayez.',
      'pleaseWait': 'Veuillez patienter',
      'loading': 'Chargement...',
      'close': 'Fermer',
    },
    'pt': {
      'home': 'Início',
      'categories': 'Categorias',
      'favorites': 'Favoritos',
      'section15': 'Seção 15',
      'series': 'Séries',
      'filterByCountry': 'Filtrar por país',
      'countryAndLanguage': 'País / idioma',
      'allCountries': 'Todos',
      'language': 'Idioma',
      'lightMode': 'Modo claro',
      'darkMode': 'Modo escuro',
      'openMenu': 'Abrir menu',
      'retry': 'Tentar novamente',
      'categoriesComingSoon': 'Categorias em breve',
      'favoritesEmpty': 'Você ainda não tem filmes favoritos',
      'cinemas': 'Em cartaz',
      'upcoming': 'Em breve',
      'thisMonth': 'Este mês',
      'popular': 'Populares',
      'topRated': 'Mais bem avaliados',
      'allTime': 'De todos os tempos',
      'scrollToTop': 'Voltar ao início',
      'moviesLoadError':
          'Não foi possível carregar os filmes. Verifique a conexão e se THE_MOVIEDB_KEY é uma chave de API v3 válida do TMDB.',
      'searchMovies': 'Buscar filmes',
      'searchSeries': 'Buscar séries',
      'movie': 'Filme',
      'countryAndRating': 'País e classificação',
      'noRating': 'Sem classificação',
      'noCountryRating': 'Não há classificação disponível para {country}.',
      'synopsisUnavailable': 'Sinopse indisponível.',
      'cast': 'Elenco',
      'section15Description':
          'O país selecionado é aplicado ao catálogo pelo menu.',
      'globalCatalog': 'Catálogo global',
      'seriesLoadError': 'Não foi possível carregar as séries.',
      'seriesEmpty': 'Não há séries para exibir.',
      'favoriteUpdated': '{title} atualizada nos favoritos',
      'preferenceSaveError':
          'Não foi possível salvar a preferência. Tente novamente.',
      'pleaseWait': 'Aguarde, por favor',
      'loading': 'Carregando...',
      'close': 'Fechar',
    },
    'de': {
      'home': 'Startseite',
      'categories': 'Kategorien',
      'favorites': 'Favoriten',
      'section15': 'Abschnitt 15',
      'series': 'Serien',
      'filterByCountry': 'Nach Land filtern',
      'countryAndLanguage': 'Land / Sprache',
      'allCountries': 'Alle',
      'language': 'Sprache',
      'lightMode': 'Heller Modus',
      'darkMode': 'Dunkler Modus',
      'openMenu': 'Menü öffnen',
      'retry': 'Erneut versuchen',
      'categoriesComingSoon': 'Kategorien folgen in Kürze',
      'favoritesEmpty': 'Du hast noch keine Lieblingsfilme',
      'cinemas': 'Im Kino',
      'upcoming': 'Demnächst',
      'thisMonth': 'Diesen Monat',
      'popular': 'Beliebt',
      'topRated': 'Am besten bewertet',
      'allTime': 'Seit jeher',
      'scrollToTop': 'Zurück nach oben',
      'moviesLoadError':
          'Filme konnten nicht geladen werden. Prüfe deine Verbindung und ob THE_MOVIEDB_KEY ein gültiger TMDB-v3-API-Schlüssel ist.',
      'searchMovies': 'Filme suchen',
      'searchSeries': 'Serien suchen',
      'movie': 'Film',
      'countryAndRating': 'Land und Altersfreigabe',
      'noRating': 'Keine Altersfreigabe',
      'noCountryRating': 'Keine Altersfreigabe für {country} verfügbar.',
      'synopsisUnavailable': 'Keine Zusammenfassung verfügbar.',
      'cast': 'Besetzung',
      'section15Description':
          'Das ausgewählte Land gilt für den Katalog im Menü.',
      'globalCatalog': 'Globaler Katalog',
      'seriesLoadError': 'Serien konnten nicht geladen werden.',
      'seriesEmpty': 'Keine Serien verfügbar.',
      'favoriteUpdated': '{title} wurde bei den Favoriten aktualisiert',
      'preferenceSaveError':
          'Einstellung konnte nicht gespeichert werden. Bitte erneut versuchen.',
      'pleaseWait': 'Bitte warten',
      'loading': 'Wird geladen...',
      'close': 'Schließen',
    },
    'it': {
      'home': 'Home',
      'categories': 'Categorie',
      'favorites': 'Preferiti',
      'section15': 'Sezione 15',
      'series': 'Serie TV',
      'filterByCountry': 'Filtra per paese',
      'countryAndLanguage': 'Paese / lingua',
      'allCountries': 'Tutti',
      'language': 'Lingua',
      'lightMode': 'Modalità chiara',
      'darkMode': 'Modalità scura',
      'openMenu': 'Apri menu',
      'retry': 'Riprova',
      'categoriesComingSoon': 'Categorie in arrivo',
      'favoritesEmpty': 'Non hai ancora film preferiti',
      'cinemas': 'Al cinema',
      'upcoming': 'Prossimamente',
      'thisMonth': 'Questo mese',
      'popular': 'Popolari',
      'topRated': 'Più votati',
      'allTime': 'Di sempre',
      'scrollToTop': 'Torna all’inizio',
      'moviesLoadError':
          'Impossibile caricare i film. Controlla la connessione e verifica che THE_MOVIEDB_KEY sia una chiave API v3 TMDB valida.',
      'searchMovies': 'Cerca film',
      'searchSeries': 'Cerca serie TV',
      'movie': 'Film',
      'countryAndRating': 'Paese e classificazione',
      'noRating': 'Non classificato',
      'noCountryRating': 'Nessuna classificazione disponibile per {country}.',
      'synopsisUnavailable': 'Sinossi non disponibile.',
      'cast': 'Cast',
      'section15Description':
          'Il paese selezionato viene applicato al catalogo dal menu.',
      'globalCatalog': 'Catalogo globale',
      'seriesLoadError': 'Impossibile caricare le serie.',
      'seriesEmpty': 'Nessuna serie da mostrare.',
      'favoriteUpdated': '{title} aggiornato nei preferiti',
      'preferenceSaveError':
          'Impossibile salvare la preferenza. Riprova.',
      'pleaseWait': 'Attendere prego',
      'loading': 'Caricamento...',
      'close': 'Chiudi',
    },
    'ja': {
      'home': 'ホーム',
      'categories': 'カテゴリー',
      'favorites': 'お気に入り',
      'section15': 'セクション15',
      'series': 'テレビシリーズ',
      'filterByCountry': '国で絞り込む',
      'countryAndLanguage': '国 / 言語',
      'allCountries': 'すべて',
      'language': '言語',
      'lightMode': 'ライトモード',
      'darkMode': 'ダークモード',
      'openMenu': 'メニューを開く',
      'retry': '再試行',
      'categoriesComingSoon': 'カテゴリーは近日公開',
      'favoritesEmpty': 'お気に入りの映画はありません',
      'cinemas': '上映中',
      'upcoming': '近日公開',
      'thisMonth': '今月',
      'popular': '人気',
      'topRated': '高評価',
      'allTime': '歴代',
      'scrollToTop': '先頭に戻る',
      'moviesLoadError':
          '映画を読み込めません。接続とTHE_MOVIEDB_KEYが有効なTMDB v3 APIキーであることを確認してください。',
      'searchMovies': '映画を検索',
      'searchSeries': 'テレビシリーズを検索',
      'movie': '映画',
      'countryAndRating': '国とレーティング',
      'noRating': 'レーティングなし',
      'noCountryRating': '{country}のレーティングはありません。',
      'synopsisUnavailable': 'あらすじはありません。',
      'cast': 'キャスト',
      'section15Description': '選択した国はメニューからカタログに適用されます。',
      'globalCatalog': '全世界のカタログ',
      'seriesLoadError': 'シリーズを読み込めませんでした。',
      'seriesEmpty': '表示できるシリーズはありません。',
      'favoriteUpdated': '{title}のお気に入りを更新しました',
      'preferenceSaveError': '設定を保存できませんでした。もう一度お試しください。',
      'pleaseWait': 'お待ちください',
      'loading': '読み込み中...',
      'close': '閉じる',
    },
    'zh': {
      'home': '首页',
      'categories': '分类',
      'favorites': '收藏',
      'section15': '第15区',
      'series': '电视剧',
      'filterByCountry': '按国家筛选',
      'countryAndLanguage': '国家 / 语言',
      'allCountries': '全部',
      'language': '语言',
      'lightMode': '浅色模式',
      'darkMode': '深色模式',
      'openMenu': '打开菜单',
      'retry': '重试',
      'categoriesComingSoon': '分类即将推出',
      'favoritesEmpty': '还没有收藏的电影',
      'cinemas': '正在上映',
      'upcoming': '即将上映',
      'thisMonth': '本月',
      'popular': '热门',
      'topRated': '高分电影',
      'allTime': '全部时间',
      'scrollToTop': '返回顶部',
      'moviesLoadError':
          '无法加载电影。请检查网络连接，并确认THE_MOVIEDB_KEY是有效的TMDB v3 API密钥。',
      'searchMovies': '搜索电影',
      'searchSeries': '搜索电视剧',
      'movie': '电影',
      'countryAndRating': '国家和分级',
      'noRating': '暂无分级',
      'noCountryRating': '没有{country}的分级信息。',
      'synopsisUnavailable': '暂无简介。',
      'cast': '演员',
      'section15Description': '所选国家目录可从菜单中应用。',
      'globalCatalog': '全球目录',
      'seriesLoadError': '无法加载电视剧。',
      'seriesEmpty': '没有可显示的电视剧。',
      'favoriteUpdated': '已更新收藏：{title}',
      'preferenceSaveError': '无法保存设置，请重试。',
      'pleaseWait': '请稍候',
      'loading': '加载中...',
      'close': '关闭',
    },
  };

  static const _countryNames = <String, Map<String, String>>{
    'es': {'US': 'Estados Unidos', 'MX': 'México', 'DE': 'Alemania', 'JP': 'Japón'},
    'en': {'US': 'United States', 'MX': 'Mexico', 'DE': 'Germany', 'JP': 'Japan'},
    'fr': {'US': 'États-Unis', 'MX': 'Mexique', 'DE': 'Allemagne', 'JP': 'Japon'},
    'pt': {'US': 'Estados Unidos', 'MX': 'México', 'DE': 'Alemanha', 'JP': 'Japão'},
    'de': {'US': 'Vereinigte Staaten', 'MX': 'Mexiko', 'DE': 'Deutschland', 'JP': 'Japan'},
    'it': {'US': 'Stati Uniti', 'MX': 'Messico', 'DE': 'Germania', 'JP': 'Giappone'},
    'ja': {'US': 'アメリカ合衆国', 'MX': 'メキシコ', 'DE': 'ドイツ', 'JP': '日本'},
    'zh': {'US': '美国', 'MX': '墨西哥', 'DE': '德国', 'JP': '日本'},
  };

  static const _loadingMessages = <String, List<String>>{
    'es': [
      'Cargando películas',
      'Comprando palomitas de maíz',
      'Cargando populares',
      'Buscando una buena película',
      'Ya mero...',
      'Esto está tardando más de lo esperado :(',
    ],
    'en': [
      'Loading movies',
      'Getting the popcorn',
      'Loading popular titles',
      'Looking for a good movie',
      'Almost there...',
      'This is taking longer than expected :(',
    ],
    'fr': [
      'Chargement des films',
      'Préparation du popcorn',
      'Chargement des titres populaires',
      'Recherche d’un bon film',
      'Encore un instant...',
      'Le chargement prend plus de temps que prévu :(',
    ],
    'pt': [
      'Carregando filmes',
      'Preparando a pipoca',
      'Carregando os populares',
      'Procurando um bom filme',
      'Quase lá...',
      'Está demorando mais do que o esperado :(',
    ],
    'de': [
      'Filme werden geladen',
      'Popcorn wird vorbereitet',
      'Beliebte Titel werden geladen',
      'Suche nach einem guten Film',
      'Gleich geschafft...',
      'Das dauert länger als erwartet :(',
    ],
    'it': [
      'Caricamento dei film',
      'Preparazione dei popcorn',
      'Caricamento dei titoli popolari',
      'Cerco un bel film',
      'Quasi fatto...',
      'Ci sta mettendo più del previsto :(',
    ],
    'ja': [
      '映画を読み込んでいます',
      'ポップコーンを用意しています',
      '人気作品を読み込んでいます',
      'おすすめの映画を検索中',
      'もうすぐです...',
      '予想より時間がかかっています :(',
    ],
    'zh': [
      '正在加载电影',
      '正在准备爆米花',
      '正在加载热门影片',
      '正在寻找好电影',
      '马上就好...',
      '加载时间比预期更长 :(',
    ],
  };

  final String _languageCode;

  AppStrings(Locale locale)
    : _languageCode = _translations.containsKey(locale.languageCode)
          ? locale.languageCode
          : 'en';

  static AppStrings of(BuildContext context) =>
      AppStrings(Localizations.localeOf(context));

  static bool supportsLanguage(String languageCode) =>
      supportedLanguages.any((language) => language.code == languageCode);

  static AppLanguage? languageForCountry(String countryCode) {
    for (final language in supportedLanguages) {
      if (language.countryCode == countryCode) return language;
    }
    return null;
  }

  static String tmdbLanguageFor(String languageCode) {
    for (final language in supportedLanguages) {
      if (language.code == languageCode) return language.tmdbCode;
    }
    return 'en-US';
  }

  String _text(String key) => _translations[_languageCode]![key]!;

  String get home => _text('home');
  String get categories => _text('categories');
  String get favorites => _text('favorites');
  String get section15 => _text('section15');
  String get series => _text('series');
  String get filterByCountry => _text('filterByCountry');
  String get countryAndLanguage => _text('countryAndLanguage');
  String get allCountries => _text('allCountries');
  String get language => _text('language');
  String get lightMode => _text('lightMode');
  String get darkMode => _text('darkMode');
  String get openMenu => _text('openMenu');
  String get retry => _text('retry');
  String get categoriesComingSoon => _text('categoriesComingSoon');
  String get favoritesEmpty => _text('favoritesEmpty');
  String get cinemas => _text('cinemas');
  String get upcoming => _text('upcoming');
  String get thisMonth => _text('thisMonth');
  String get popular => _text('popular');
  String get topRated => _text('topRated');
  String get allTime => _text('allTime');
  String get scrollToTop => _text('scrollToTop');
  String get moviesLoadError => _text('moviesLoadError');
  String get searchMovies => _text('searchMovies');
  String get searchSeries => _text('searchSeries');
  String get movie => _text('movie');
  String get countryAndRating => _text('countryAndRating');
  String get noRating => _text('noRating');
  String noCountryRating(String country) =>
      _text('noCountryRating').replaceAll('{country}', country);
  String get synopsisUnavailable => _text('synopsisUnavailable');
  String get cast => _text('cast');
  String get section15Description => _text('section15Description');
  String get globalCatalog => _text('globalCatalog');
  String get seriesLoadError => _text('seriesLoadError');
  String get seriesEmpty => _text('seriesEmpty');
  String favoriteUpdated(String title) =>
      _text('favoriteUpdated').replaceAll('{title}', title);
  String get preferenceSaveError => _text('preferenceSaveError');
  String get pleaseWait => _text('pleaseWait');
  String get loading => _text('loading');
  String get close => _text('close');
  List<String> get loadingMessages => _loadingMessages[_languageCode]!;

  String countryName(String code, String fallback) =>
      _countryNames[_languageCode]?[code] ?? fallback;

  String countryLanguageTooltip(String code, String fallback) {
    final country = countryName(code, fallback);
    final language = languageForCountry(code)?.nativeName;
    return language == null ? country : '$country · $language';
  }

  String countryShortName(String code, String fallback) {
    if (_languageCode == 'es') {
      return const {'US': 'USA', 'MX': 'MÉX', 'DE': 'ALE', 'JP': 'JAP'}[code] ??
          fallback;
    }
    return const {'US': 'USA', 'MX': 'MEX', 'DE': 'GER', 'JP': 'JPN'}[code] ??
        fallback;
  }
}

extension AppStringsExtension on BuildContext {
  AppStrings get strings => AppStrings.of(this);
}
