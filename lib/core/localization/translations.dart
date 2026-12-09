import 'package:easy_localization/easy_localization.dart';

const t = _Translations();

class _Translations {
  const _Translations();

  // Navigation
  String get matches => 'matches'.tr();
  String get leagues => 'leagues'.tr();
  String get favorites => 'favorites'.tr();

  // Tabs
  String get tableTab => 'tableTab'.tr();
  String get matchesTab => 'matchesTab'.tr();
  String get statsTab => 'statsTab'.tr();
  String get newsTab => 'newsTab'.tr();
  String get squadTab => 'squadTab'.tr();
  String get standingTab => 'standingTab'.tr();
  String get profileTab => 'profileTab'.tr();
  String get careerTab => 'careerTab'.tr();
  String get eventsTab => 'eventsTab'.tr();
  String get lineupTab => 'lineupTab'.tr();
  String get goalsTab => 'goalsTab'.tr();
  String get assistsTab => 'assistsTab'.tr();

  // Table
  String get rank => 'rank'.tr();
  String get team => 'team'.tr();
  String get played => 'played'.tr();
  String get won => 'won'.tr();
  String get draw => 'draw'.tr();
  String get lost => 'lost'.tr();
  String get goalDiffShort => 'goalDiffShort'.tr();
  String get goalDiff => 'goalDiff'.tr();
  String get points => 'points'.tr();
  String get name => 'name'.tr();
  String get goal => 'goal'.tr();
  String get penalty => 'penalty'.tr();
  String get assist => 'assist'.tr();

  // Empty States
  String get noLeaguesAvailable => 'noLeaguesAvailable'.tr();
  String get noTableAvailable => 'noTableAvailable'.tr();
  String get noMatchesAvailable => 'noMatchesAvailable'.tr();
  String get noStatsAvailable => 'noStatsAvailable'.tr();
  String get noCareerAvailable => 'noCareerAvailable'.tr();
  String get noNewsAvailable => 'noNewsAvailable'.tr();
  String get noStandingAvailable => 'noStandingAvailable'.tr();
  String get noFavoriteTeams => 'noFavoriteTeams'.tr();
  String get matchDetailsNotAvailable => 'matchDetailsNotAvailable'.tr();
  String get lineupNotAvailable => 'lineupNotAvailable'.tr();
  String get matchStatsNotAvailable => 'matchStatsNotAvailable'.tr();

  // Dates & Months
  String get today => 'today'.tr();
  String get tomorrow => 'tomorrow'.tr();
  String inDays({required Object count}) =>
      'inDays'.tr(namedArgs: {'count': count.toString()});
  String month(int m) => 'month$m'.tr();

  // Search
  String get searchHint => 'searchHint'.tr();
  String get searchLeagues => 'searchLeagues'.tr();
  String get searchTeams => 'searchTeams'.tr();
  String get searchPlayers => 'searchPlayers'.tr();

  // Onboarding
  String get livescore => 'livescore'.tr();
  String get welcome => 'welcome'.tr();
  String get realtimeTitle => 'realtimeTitle'.tr();
  String get favoritesTitle => 'favoritesTitle'.tr();
  String get welcomeBody => 'welcomeBody'.tr();
  String get realtimeBody => 'realtimeBody'.tr();
  String get favoritesBody => 'favoritesBody'.tr();
  String get getStarted => 'getStarted'.tr();
  String get skip => 'skip'.tr();

  // Menu & Reset Dialog
  String get notifications => 'notifications'.tr();
  String get shareApp => 'shareApp'.tr();
  String get shareMessage => 'shareMessage'.tr();
  String get contactUs => 'contactUs'.tr();
  String get reset => 'reset'.tr();
  String get resetApp => 'resetApp'.tr();
  String get resetMessage => 'resetMessage'.tr();
  String get cancel => 'cancel'.tr();

  // Contact Us
  String get contactTitle => 'contactTitle'.tr();
  String get contactIntro => 'contactIntro'.tr();
  String get getInTouch => 'getInTouch'.tr();
  String get emailSupport => 'emailSupport'.tr();
  String get emailBody => 'emailBody'.tr();
  String get emailSubject => 'emailSubject'.tr();
  String get whatsappSupport => 'whatsappSupport'.tr();
  String get whatsappBody => 'whatsappBody'.tr();
  String get contactThanks => 'contactThanks'.tr();

  // Profile
  String get appName => 'appName'.tr();
  String get userName => 'userName'.tr();
  String get joinNow => 'joinNow'.tr();
  String get enterName => 'enterName'.tr();
  String get nameTooShort => 'nameTooShort'.tr();

  // League
  String get international => 'international'.tr();

  // Match
  String get favoriteMatches => 'favoriteMatches'.tr();
  String get formation => 'formation'.tr();
  String get substitutions => 'substitutions'.tr();
  String get coach => 'coach'.tr();
  String get matchEvents => 'matchEvents'.tr();
  String get possession => 'possession'.tr();
  String matchAssist({required Object name}) =>
      'matchAssist'.tr(namedArgs: {'name': name.toString()});
  String get unknownPlayer => 'unknownPlayer'.tr();

  // Match Status
  String get statusHt => 'statusHt'.tr();
  String get statusFt => 'statusFt'.tr();
  String get statusAet => 'statusAet'.tr();
  String get statusPen => 'statusPen'.tr();
  String get statusCancelled => 'statusCancelled'.tr();
  String get statusPostponed => 'statusPostponed'.tr();
  String get statusFinalResultOnly => 'statusFinalResultOnly'.tr();
  String get statusAbandoned => 'statusAbandoned'.tr();
  String get statusSuspended => 'statusSuspended'.tr();
  String get statusAwarded => 'statusAwarded'.tr();

  // Match Events
  String get eventGoal => 'eventGoal'.tr();
  String get eventYellowCard => 'eventYellowCard'.tr();
  String get eventRedCard => 'eventRedCard'.tr();
  String get eventSubst => 'eventSubst'.tr();
  String get eventVar => 'eventVar'.tr();
  String get eventCrossbar => 'eventCrossbar'.tr();
  String get eventGoalType => 'eventGoalType'.tr();
  String get eventWoodWork => 'eventWoodWork'.tr();
  String get eventPenaltyMiss => 'eventPenaltyMiss'.tr();

  // Player
  String get trophies => 'trophies'.tr();
  String get competitionsThisSeason => 'competitionsThisSeason'.tr();
  String get height => 'height'.tr();
  String years({required Object age}) =>
      'years'.tr(namedArgs: {'age': age.toString()});
  String get country => 'country'.tr();
  String get shirt => 'shirt'.tr();
  String get preferredFoot => 'preferredFoot'.tr();
  String get position => 'position'.tr();
  String cm({required Object value}) =>
      'cm'.tr(namedArgs: {'value': value.toString()});
  String competitionStats({required Object name}) =>
      'competitionStats'.tr(namedArgs: {'name': name.toString()});
  String get playerMatches => 'playerMatches'.tr();
  String get cleanSheets => 'cleanSheets'.tr();
  String get savedPenalties => 'savedPenalties'.tr();
  String get yellowCards => 'yellowCards'.tr();
  String get redCards => 'redCards'.tr();
  String get goals => 'goals'.tr();
  String get assists => 'assists'.tr();
  String get rating => 'rating'.tr();
  String matchDate({
    required Object month,
    required Object day,
    required Object year,
  }) => 'matchDate'.tr(
    namedArgs: {
      'month': month.toString(),
      'day': day.toString(),
      'year': year.toString(),
    },
  );
  String get categoryAppearances => 'categoryAppearances'.tr();
  String get categoryShooting => 'categoryShooting'.tr();
  String get categoryCreation => 'categoryCreation'.tr();
  String get categoryPerformance => 'categoryPerformance'.tr();
  String get categoryDiscipline => 'categoryDiscipline'.tr();
  String get categoryDefence => 'categoryDefence'.tr();

  // Team
  String get teamCoach => 'teamCoach'.tr();
  String get goalkeepers => 'goalkeepers'.tr();
  String get defenders => 'defenders'.tr();
  String get midfielders => 'midfielders'.tr();
  String get attackers => 'attackers'.tr();
  String teamRank({required Object rank}) =>
      'teamRank'.tr(namedArgs: {'rank': rank.toString()});

  // Coach
  String get coachCareer => 'coachCareer'.tr();
  String get coachCountry => 'coachCountry'.tr();
  String monthYear({required Object month, required Object year}) =>
      'monthYear'.tr(
        namedArgs: {'month': month.toString(), 'year': year.toString()},
      );
  String activeSince({required Object date}) =>
      'activeSince'.tr(namedArgs: {'date': date.toString()});

  // Errors
  String get connectionTimeout => 'connectionTimeout'.tr();
  String get sendTimeout => 'sendTimeout'.tr();
  String get receiveTimeout => 'receiveTimeout'.tr();
  String get badCertificate => 'badCertificate'.tr();
  String get requestCancelled => 'requestCancelled'.tr();
  String get noInternet => 'noInternet'.tr();
  String get unexpectedError => 'unexpectedError'.tr();
  String get unauthorized => 'unauthorized'.tr();
  String get notFound => 'notFound'.tr();
  String get serverError => 'serverError'.tr();
  String get genericError => 'genericError'.tr();
}
