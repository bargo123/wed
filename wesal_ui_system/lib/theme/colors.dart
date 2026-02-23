import 'dart:ui';

class AppColors {
  // Primary Colors
  final Color appPrimaryColor; // #17AAB1
  final Color friendsModePrimary; // #FEC018
  final Color datingModePrimary; // #ED4F51
  final Color eventsModePrimary; // #5D277E
  final Color culturalModePrimary; // #2566EF
  final Color redColor; // #FF0000

  // Secondary Colors
  final Color appSecondaryColor; // #BDD8DA
  final Color friendsModeSecondary; // #F0F0C0
  final Color datingModeSecondary; // #EBC4C7
  final Color eventsModeSecondary; // #E5D7F6
  final Color culturalModeSecondary; // #C3D8FF

  // Third color (Containers)
  final Color friendsModeThirdColor; // #FFF6E2
  final Color datingModeThirdColor; // #fed5d6
  final Color culturalModeThirdColor; // #EBF2FF

  // Other
  final Color whiteColor; // #FEFEFE
  final Color blackColor; // #333333
  final Color onlineGreen; // #27AE60
  final Color blueColor; // #4267B2

  // Gray
  final Color gray6; // #F2F2F2
  final Color gray5; // #E0E0E0
  final Color gray3; // #B2B2B2
  final Color gray2; // #616161
  final Color gray1; // #333333

  //Red
  final Color red3; // #FFF0FB
  final Color styleRed; // #F8CCED

  // Primary (Neutral) Colors
  final Color primary50; // #FAFAFA
  final Color primary100; // #F5F5F5
  final Color primary200; // #E5E5E5
  final Color primary300; // #D4D4D4
  final Color primary400; // #A3A3A3
  final Color primary500; // #737373
  final Color primary600; // #525252
  final Color primary700; // #404040
  final Color primary800; // #262626
  final Color primary900; // #171717
  final Color primary950; // #0A0A0A

  // Beige Colors
  final Color beige50; // #FAF6F4
  final Color beige100; // #F1EBE3
  final Color beige200; // #E9DFD4
  final Color beige300; // #CEBAA3
  final Color beige400; // #B99A7E
  final Color beige500; // #AB8264
  final Color beige600; // #9E7159
  final Color beige700; // #835C4B
  final Color beige800; // #6C4D41
  final Color beige900; // #583F38
  final Color beige950; // #2E201C

  // Neutral Colors
  final Color neutral50; // #FAFAFA
  final Color neutral100; // #F5F5F5
  final Color neutral200; // #E5E5E5
  final Color neutral300; // #D4D4D4
  final Color neutral400; // #A3A3A3
  final Color neutral500; // #737373
  final Color neutral600; // #525252
  final Color neutral700; // #404040
  final Color neutral800; // #262626
  final Color neutral900; // #171717
  final Color neutral950; // #0A0A0A

  // State Colors
  final Color statusWarning; // #FCD9AD
  final Color statusInfo; // #A3A3A3
  final Color statusError; // #FD364D
  final Color statusSuccess; // #369372

  // Base Colors
  final Color baseWhite; // #FFFFFF
  final Color baseBlack; // #1E1F20

  // Foreground Colors
  final Color baseForegroundPrimary; // #0A0A0A
  final Color baseForegroundSecondary; // #737373
  final Color baseDivider; // #E5E5E5

  const AppColors({
    this.styleRed = const Color(0xFFF8CCED),
    this.red3 = const Color(0xFFFFF0FB),
    this.appPrimaryColor = const Color(0xFF00A6B2),
    this.friendsModePrimary = const Color(0xFFFEC018),
    this.datingModePrimary = const Color(0xFFcb5b6b),
    this.eventsModePrimary = const Color(0xFF5D277E),
    this.culturalModePrimary = const Color(0xFF2566EF),

    this.appSecondaryColor = const Color(0xFFBBDBDE),
    this.friendsModeSecondary = const Color(0xFFF0F0C0),
    this.datingModeSecondary = const Color(0xFFf7d0d1),
    this.eventsModeSecondary = const Color(0xFFE5D7F6),
    this.culturalModeSecondary = const Color(0xFFC3D8FF),

    this.friendsModeThirdColor = const Color(0xFFFFF6E2),
    this.datingModeThirdColor = const Color(0xFFf8dad9),
    this.culturalModeThirdColor = const Color(0xFFEBF2FF),

    this.whiteColor = const Color(0xFFFEFEFE),
    this.blackColor = const Color(0xFF333333),
    this.onlineGreen = const Color(0xFF27AE60),

    this.gray6 = const Color(0xFFF2F2F2),
    this.gray5 = const Color(0xFFE0E0E0),
    this.gray3 = const Color(0xFFB2B2B2),
    this.gray2 = const Color(0xFF616161),
    this.blueColor = const Color(0xFF4267B2),
    this.gray1 = const Color(0xFF333333),
    this.redColor = const Color(0xFFFF0000),

    // Primary (Neutral) Colors
    this.primary50 = const Color(0xFFFAFAFA),
    this.primary100 = const Color(0xFFF5F5F5),
    this.primary200 = const Color(0xFFE5E5E5),
    this.primary300 = const Color(0xFFD4D4D4),
    this.primary400 = const Color(0xFFA3A3A3),
    this.primary500 = const Color(0xFF737373),
    this.primary600 = const Color(0xFF525252),
    this.primary700 = const Color(0xFF404040),
    this.primary800 = const Color(0xFF262626),
    this.primary900 = const Color(0xFF171717),
    this.primary950 = const Color(0xFF0A0A0A),

    // Beige Colors
    this.beige50 = const Color(0xFFFAF6F4),
    this.beige100 = const Color(0xFFF1EBE3),
    this.beige200 = const Color(0xFFE9DFD4),
    this.beige300 = const Color(0xFFCEBAA3),
    this.beige400 = const Color(0xFFB99A7E),
    this.beige500 = const Color(0xFFAB8264),
    this.beige600 = const Color(0xFF9E7159),
    this.beige700 = const Color(0xFF835C4B),
    this.beige800 = const Color(0xFF6C4D41),
    this.beige900 = const Color(0xFF583F38),
    this.beige950 = const Color(0xFF2E201C),

    // Neutral Colors
    this.neutral50 = const Color(0xFFFAFAFA),
    this.neutral100 = const Color(0xFFF5F5F5),
    this.neutral200 = const Color(0xFFE5E5E5),
    this.neutral300 = const Color(0xFFD4D4D4),
    this.neutral400 = const Color(0xFFA3A3A3),
    this.neutral500 = const Color(0xFF737373),
    this.neutral600 = const Color(0xFF525252),
    this.neutral700 = const Color(0xFF404040),
    this.neutral800 = const Color(0xFF262626),
    this.neutral900 = const Color(0xFF171717),
    this.neutral950 = const Color(0xFF0A0A0A),

    // State Colors
    this.statusWarning = const Color(0xFFFCD9AD),
    this.statusInfo = const Color(0xFFA3A3A3),
    this.statusError = const Color(0xFFFD364D),
    this.statusSuccess = const Color(0xFF369372),

    // Base Colors
    this.baseWhite = const Color(0xFFFFFFFF),
    this.baseBlack = const Color(0xFF1E1F20),

    // Foreground Colors
    this.baseForegroundPrimary = const Color(0xFF0A0A0A),
    this.baseForegroundSecondary = const Color(0xFF737373),
    this.baseDivider = const Color(0xFFE5E5E5),
  });
}
