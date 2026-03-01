abstract class ApiConst {
  // base
  static const _baseUrl = "https://webws.365scores.com/web";
  static const headers = {'Content-Type': 'application/json'};
  static const _baseImageUrl =
      'https://imagecache.365scores.com/image/upload/f_png,w_68,h_68,c_limit,q_auto:eco,dpr_2,d_';

  // images
  static String leagueImage(int id) =>
      "$_baseImageUrl Countries:Round:131.png/v12/Competitions/$id";
  static String teamImage(int id) =>
      "$_baseImageUrl Competitors:default1.png/v6/Competitors/$id";
  static String playerImage(int id) =>
      "$_baseImageUrl Athletes:default.png,r_max,c_thumb,g_face,z_0.65/Athletes/$id";

  // leagues feature
  static String allLeaguesEndPoint() =>
      "$_baseUrl/competitions/?competitions=7,552,17,11,72,113,35,25,57,73,649,104";
  static String leagueTableEndPoint(int leagueId, int? season) =>
      "$_baseUrl/standings/?competitions=$leagueId&seasonNum=$season&withSeasonsFilter=true";
  static String leagueMatchesEndPoint(int leagueId) =>
      "$_baseUrl/games/results/?competitions=$leagueId";
  static String leagueMoreMatchesEndPoint(String pageUrl) =>
      "https://webws.365scores.com$pageUrl";
  static String leagueStatsEndPoint(int leagueId) =>
      "$_baseUrl/stats/?competitions=$leagueId";
  static String leagueNewsEndPoint(int leagueId) =>
      "$_baseUrl/news/?competitions=$leagueId&isPreview=false";

  // teams feature
  static String teamSquadEndPoint(int teamId) =>
      "$_baseUrl/squads/?competitors=$teamId";
  static String teamMatchesEndPoint(int teamId) =>
      "$_baseUrl/games/fixtures/?competitors=$teamId";
  static String teamStandingEndPoint(int teamId, int? leagueId) =>
      "$_baseUrl/standings/?competitions=$leagueId&competitor=$teamId";
  static String teamNewsEndPoint(int teamId) =>
      "$_baseUrl/news/?competitors=$teamId&isPreview=false";

  // matches feature
  static String matchDetailsEndPoint(int matchId) =>
      "$_baseUrl/game/?timezoneName=Africa/Cairo&userCountryId=131&gameId=$matchId";
  static String matchStatsEndPoint(int matchId) =>
      "$_baseUrl/game/stats/?games=$matchId";

  static String matchLineupStatsEndPoint(int matchId) =>
      "$_baseUrl/fixtures/players?fixture=$matchId";

  // matches day feature
  static String dayMatchesEndPoint(String? day) =>
      "$_baseUrl/games/allscores/?appTypeId=5&timezoneName=Africa/Cairo&userCountryId=131&sports=1&startDate=$day&endDate=$day&onlyMajorGames=true&withTop=true";

  // search feature
  static String searchEndPoint(String? keyword) =>
      "$_baseUrl/search/?appTypeId=5&langId=1&timezoneName=Africa/Cairo&userCountryId=131&query=$keyword&filter=all&sports=1";
}
