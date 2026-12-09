import 'package:go_router/go_router.dart';
import 'package:live_score_app/features/onboarding/presentation/views/onboarding_page.dart';
import 'package:live_score_app/features/profile/presentation/views/create_user_page.dart';
import 'package:live_score_app/features/slider_menu/presentation/views/contact_us_page.dart';
import 'package:live_score_app/shared/entities/match_entity.dart';
import 'package:live_score_app/features/coaches/domain/entities/coach_entity.dart';
import 'package:live_score_app/shared/entities/player_entity.dart';
import 'package:live_score_app/shared/entities/team_entity.dart';
import 'package:live_score_app/shared/widgets/page_navigation_bar.dart';
import 'package:live_score_app/shared/entities/league_entity.dart';
import 'package:live_score_app/features/leagues/presentation/views/league_details_page.dart';
import 'package:live_score_app/features/matches/presentation/views/match_page.dart';
import 'package:live_score_app/features/coaches/presentation/views/coach_page.dart';
import 'package:live_score_app/features/players/presentation/views/player_page.dart';
import 'package:live_score_app/features/teams/presentation/views/team_page.dart';

abstract class AppRouters {
  static const String onBoardingPage = '/onBoardingPage';
  static const String createUserPage = '/createUserPage';
  static const String contactUsPage = '/contactUsPage';
  static const String homePage = '/homePage';
  static const String leaguePage = '/leaguePage';
  static const String teamPage = '/teamPage';
  static const String matchPage = '/matchPage';
  static const String playerPage = '/playerPage';
  static const String coachPage = '/coachPage';

  static GoRouter router(bool isSeen) => GoRouter(
    initialLocation: isSeen ? homePage : onBoardingPage,
    routes: <RouteBase>[
      GoRoute(
        path: onBoardingPage,
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: createUserPage,
        builder: (context, state) => const CreateUserPage(),
      ),
      GoRoute(
        path: contactUsPage,
        builder: (context, state) => const ContactUs(),
      ),
      GoRoute(
        path: homePage,
        builder: (context, state) => const PageNavigationBar(),
      ),
      GoRoute(
        path: leaguePage,
        builder: (context, state) =>
            LeagueDetailsPage(leagueEntity: state.extra as LeagueEntity),
      ),
      GoRoute(
        path: teamPage,
        builder: (context, state) =>
            TeamPage(teamEntity: state.extra as TeamEntity),
      ),
      GoRoute(
        path: coachPage,
        builder: (context, state) =>
            CoachPage(coach: state.extra as CoachEntity),
      ),
      GoRoute(
        path: playerPage,
        builder: (context, state) =>
            PlayerPage(player: state.extra as PlayerEntity),
      ),
      GoRoute(
        path: matchPage,
        builder: (context, state) =>
            MatchPage(match: state.extra as MatchEntity),
      ),
    ],
  );
}
