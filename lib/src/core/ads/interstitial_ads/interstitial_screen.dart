/// Identifies WHICH interstitial trigger fired, so
/// InterstitialAdService can look up the right Remote Config switch.
///
/// splash/onboarding/home/other -- existing navigation-triggered values,
/// one per route category.
///
/// onClick -- the counter-based trigger: fires after the user navigates
/// to a feature screen from Home a set number of times in a row (e.g.
/// every 3rd feature opened).
///
/// timer -- the periodic trigger: fires on its own every N seconds,
/// independent of anything the user does.
enum InterstitialScreen { splash, onboarding, home, other, onClick, timer }
