import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:live_score_app/core/api/api_const.dart';
import 'package:live_score_app/core/utils/app_const.dart';
import 'package:live_score_app/features/profile/domain/entities/user_entity.dart';
import 'package:live_score_app/shard/entities/match_entity.dart';
import 'package:live_score_app/shard/entities/team_entity.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> setUpHive() async {
  await Hive.initFlutter();
  Hive.registerAdapter(TeamEntityAdapter());
  Hive.registerAdapter(UserEntityAdapter());
  await Hive.openBox<TeamEntity>(AppConst.kFavTeam);
  await Hive.openBox<UserEntity>(AppConst.kUser);
}

String leagueNameSplit(String name) {
  final List<String> nameList = name.split('-');
  return nameList[0].length < 3 ? name : nameList[0];
}

List<List<MatchEntity>> groupMatchesByLeague(List<MatchEntity> matches) {
  final Map<int, List<MatchEntity>> groupedMatches = {};
  for (var item in matches) {
    (groupedMatches[item.leagueId] ??= []).add(item);
  }
  return groupedMatches.values.toList();
}

String getCountryName(int id) {
  final Map countriesNamesMap = {
    for (var item in AppConst.countiesList) item['id']: item['name'],
  };
  return countriesNamesMap[id] ?? '';
}

String getCountryImage(int id) {
  final Map countriesImagesMap = {
    for (var item in AppConst.countiesList) item['id']: item['isoCode'],
  };
  return ApiConst.countryFlag(countriesImagesMap[id] ?? '');
}

const Map<String, String> _countryCodes3 = <String, String>{
    'ad': 'AND',
    'ae': 'UAE',
    'af': 'AFG',
    'ag': 'ATG',
    'al': 'ALB',
    'am': 'ARM',
    'ao': 'ANG',
    'ar': 'ARG',
    'at': 'AUT',
    'au': 'AUS',
    'aw': 'ARU',
    'az': 'AZE',
    'ba': 'BIH',
    'bb': 'BRB',
    'bd': 'BAN',
    'be': 'BEL',
    'bf': 'BFA',
    'bg': 'BUL',
    'bh': 'BHR',
    'bi': 'BDI',
    'bm': 'BER',
    'bn': 'BRU',
    'bo': 'BOL',
    'br': 'BRA',
    'bs': 'BAH',
    'bw': 'BOT',
    'by': 'BLR',
    'bz': 'BLZ',
    'ca': 'CAN',
    'ch': 'SUI',
    'ci': 'CIV',
    'cl': 'CHI',
    'cm': 'CMR',
    'cn': 'CHN',
    'co': 'COL',
    'cr': 'CRC',
    'cu': 'CUB',
    'cw': 'CUW',
    'cy': 'CYP',
    'cz': 'CZE',
    'de': 'GER',
    'dk': 'DEN',
    'dm': 'DMA',
    'do': 'DOM',
    'dz': 'ALG',
    'ec': 'ECU',
    'ee': 'EST',
    'eg': 'EGY',
    'es': 'ESP',
    'et': 'ETH',
    'fi': 'FIN',
    'fj': 'FIJ',
    'fo': 'FRO',
    'fr': 'FRA',
    'ga': 'GAB',
    'gb': 'ENG',
    'gb-eng': 'ENG',
    'gb-nir': 'NIR',
    'gb-sct': 'SCO',
    'gb-wls': 'WAL',
    'gd': 'GRN',
    'ge': 'GEO',
    'gh': 'GHA',
    'gi': 'GIB',
    'gr': 'GRE',
    'gt': 'GUA',
    'gy': 'GUY',
    'hk': 'HKG',
    'hn': 'HON',
    'hr': 'CRO',
    'ht': 'HAI',
    'hu': 'HUN',
    'id': 'IDN',
    'ie': 'IRL',
    'il': 'ISR',
    'in': 'IND',
    'iq': 'IRQ',
    'ir': 'IRN',
    'is': 'ISL',
    'it': 'ITA',
    'jm': 'JAM',
    'jo': 'JOR',
    'jp': 'JPN',
    'ke': 'KEN',
    'kg': 'KGZ',
    'kh': 'CAM',
    'kn': 'SKN',
    'kp': 'PRK',
    'kr': 'KOR',
    'kw': 'KUW',
    'kz': 'KAZ',
    'la': 'LAO',
    'lb': 'LBN',
    'li': 'LIE',
    'lr': 'LBR',
    'lt': 'LTU',
    'lu': 'LUX',
    'lv': 'LVA',
    'ly': 'LBY',
    'ma': 'MAR',
    'md': 'MDA',
    'me': 'MNE',
    'mk': 'MKD',
    'ml': 'MLI',
    'mm': 'MYA',
    'mn': 'MNG',
    'mt': 'MLT',
    'mu': 'MRI',
    'mx': 'MEX',
    'my': 'MAS',
    'ne': 'NIG',
    'ng': 'NGA',
    'ni': 'NCA',
    'nl': 'NED',
    'no': 'NOR',
    'nz': 'NZL',
    'om': 'OMA',
    'pa': 'PAN',
    'pe': 'PER',
    'ph': 'PHI',
    'pk': 'PAK',
    'pl': 'POL',
    'pr': 'PUR',
    'ps': 'PLE',
    'pt': 'POR',
    'py': 'PAR',
    'qa': 'QAT',
    'ro': 'ROU',
    'rs': 'SRB',
    'ru': 'RUS',
    'sa': 'KSA',
    'sd': 'SDN',
    'se': 'SWE',
    'sg': 'SGP',
    'si': 'SVN',
    'sk': 'SVK',
    'sm': 'SMR',
    'sn': 'SEN',
    'sr': 'SUR',
    'sv': 'SLV',
    'sy': 'SYR',
    'tc': 'TCA',
    'tg': 'TOG',
    'th': 'THA',
    'tj': 'TJK',
    'tl': 'TLS',
    'tm': 'TKM',
    'tn': 'TUN',
    'tr': 'TUR',
    'tt': 'TRI',
    'tw': 'TPE',
    'tz': 'TAN',
    'ua': 'UKR',
    'ug': 'UGA',
    'us': 'USA',
    'uy': 'URU',
    'uz': 'UZB',
    've': 'VEN',
    'vn': 'VIE',
    'xk': 'KVX',
    'ye': 'YEM',
    'za': 'RSA',
    'zm': 'ZAM',
    'zw': 'ZIM',
};

const Map<String, String> _positionCodes = <String, String>{
  'goalkeeper': 'GK',
  'sweeper': 'SW',
  'centre back': 'CB',
  'center back': 'CB',
  'left back': 'LB',
  'right back': 'RB',
  'left wing back': 'LWB',
  'right wing back': 'RWB',
  'defensive midfield': 'CDM',
  'defensive midfielder': 'CDM',
  'central midfield': 'CM',
  'centre midfield': 'CM',
  'central midfielder': 'CM',
  'attacking midfield': 'CAM',
  'attacking midfielder': 'CAM',
  'left midfield': 'LM',
  'right midfield': 'RM',
  'left wing': 'LW',
  'right wing': 'RW',
  'left forward': 'LW',
  'right forward': 'RW',
  'centre forward': 'ST',
  'center forward': 'ST',
  'striker': 'ST',
  'second striker': 'SS',
  'defender': 'DF',
  'midfielder': 'MF',
  'attacker': 'FW',
  'forward': 'FW',
};

TeamEntity teamEntityOf({
  required int id,
  required String name,
  required String image,
}) {
  return TeamEntity(
    teamId: id,
    teamName: name,
    teamImage: image,
    isNational: false,
    nationalRank: 0,
    countryId: 0,
    countryName: '',
    countryImage: '',
    leagueId: 0,
    leagueName: '',
    leagueImage: '',
    squad: false,
    standing: false,
    transfers: false,
  );
}

String getCountryCode(int id) {
  final Map countriesCodesMap = {
    for (var item in AppConst.countiesList) item['id']: item['isoCode'],
  };
  final String isoCode = countriesCodesMap[id] ?? '';
  return _countryCodes3[isoCode] ??
      (isoCode.length >= 2 ? isoCode.substring(0, 2).toUpperCase() : '');
}

String getPositionCode(String name) {
  final String key = name.trim().toLowerCase();
  if (key.isEmpty) return '';
  final String? code = _positionCodes[key];
  if (code != null) return code;
  final List<String> words = key
      .split(RegExp(r"[\s\-]+"))
      .where((word) => word.isNotEmpty)
      .toList();
  if (words.isEmpty) return '';
  if (words.length == 1) {
    final String word = words.first;
    return word.substring(0, word.length >= 2 ? 2 : 1).toUpperCase();
  }
  return words.map((word) => word[0]).join().toUpperCase();
}

Future<void> openUrl({required String url}) async {
  final Uri uri = Uri.parse(url);
  if (!await launchUrl(uri)) {
    throw Exception('Could not launch $uri');
  }
}

Future<void> shareItem({
  required String url,
  String? title,
  String? subTitle,
}) async {
  await SharePlus.instance.share(
    ShareParams(text: url, title: title, subject: subTitle),
  );
}

String get todayFormat => DateFormat('dd/MM/y').format(DateTime.now());
