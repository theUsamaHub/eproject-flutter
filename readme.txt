📚  BookStore
Flutter App — Module-Wise Build Guide
Phase 1: Complete Static UI  |  No Firebase  |  Local Assets
Design System: Airbnb (DESIGN.md)  •  State: GetX  •  Font: Inter
12 Modules  •  Each with Detailed AI Prompt
How to Use This Guide
This document contains 12 self-contained modules. Build them in order — each module depends on the previous. For each module, read the Overview and Specifications first, then copy the Prompt block and paste it to your AI assistant (Claude, GPT-4o, etc.). The AI will generate the complete Flutter code for that module.

Ground Rules for Every Module
•	No Firebase, no HTTP calls, no databases. All data is static — defined in MockDataService.
•	Images are local. Store all images in assets/images/books/, assets/images/authors/, assets/images/banners/, assets/images/genres/. Reference in pubspec.yaml.
•	State Management: GetX only. No StatefulWidget. Use Obx() + GetxController everywhere.
•	Architecture: Feature-first inside lib/features/<module_name>/. Each feature has controllers/, screens/, widgets/ sub-folders.
•	Design: Strictly follow Airbnb DESIGN.md system — colors, fonts, spacing, radii as defined in the prompt.
•	Font: Google Fonts Inter (google_fonts package). NOT the system font.
•	Every screen must be responsive — works on both mobile (360dp) and tablet (768dp).
•	No hardcoded strings outside of the mock data file.

MODULE 1  |  Foundation
Project Setup & Core Foundation

Overview
This is the only module done before any feature. It sets up the entire Flutter project skeleton, installs all packages, creates the theme, defines the design tokens, sets up routing, and creates the MockDataService with all static data for the whole app.

What Gets Created
•	Flutter project: bookstore_app
•	pubspec.yaml with all packages and asset declarations
•	lib/app/ — AppColors, AppTextStyles, AppSpacing, AppRadius, AppTheme
•	lib/core/ — MockDataService, AppRoutes, AppPages, InitialBinding
•	lib/main.dart — GetMaterialApp entry
•	assets/ folder structure with placeholder images

Packages to Install (pubspec.yaml)
Package	Version	Purpose
get	^4.6.6	State management, routing, DI
google_fonts	^6.1.0	Inter font (Airbnb Cereal substitute)
cached_network_image	^3.3.1	Image caching (for future phase)
flutter_rating_bar	^4.0.1	Star ratings on book cards and detail
carousel_slider	^4.2.1	Home banner slider
smooth_page_indicator	^1.1.0	Carousel dots and onboarding dots
shimmer	^3.0.0	Loading skeletons
lottie	^2.7.0	Empty state animations
badges	^3.1.2	Cart count badge on bottom nav icon
flutter_svg	^2.0.9	SVG icons
intl	^0.19.0	Currency and date formatting
share_plus	^7.2.1	Share book links
fl_chart	^0.66.2	Admin analytics charts
pinput	^4.0.0	OTP / pin input on auth screens
equatable	^2.0.5	Model value equality
hive_flutter	^1.1.0	Local storage (Phase 2)
connectivity_plus	^5.0.2	Network status banner
pdf + printing	^3.x / ^5.x	Order invoice PDF generation

Asset Folder Structure
assets/
  images/
    books/          ← book1.jpg, book2.jpg ... book20.jpg
    authors/        ← author1.jpg, author2.jpg ... author8.jpg
    banners/        ← banner1.jpg, banner2.jpg, banner3.jpg
    genres/         ← fiction.jpg, scifi.jpg, history.jpg ...
    users/          ← avatar1.jpg, avatar2.jpg
    logo/           ← logo.png
  lottie/
    empty_cart.json
    empty_wishlist.json
    order_success.json

Detailed Prompt — Module 1
📋  PROMPT — Copy this exactly to your AI assistant
You are building a Flutter app called BookStore. This is MODULE 1: Project Setup.
Create a complete Flutter project structure with the following specifications.

PROJECT NAME: bookstore_app
PACKAGE NAME: com.bookstore.app

=== 1. pubspec.yaml ===
Add all dependencies listed below under dependencies:
  get: ^4.6.6
  google_fonts: ^6.1.0
  flutter_rating_bar: ^4.0.1
  carousel_slider: ^4.2.1
  smooth_page_indicator: ^1.1.0
  shimmer: ^3.0.0
  lottie: ^2.7.0
  badges: ^3.1.2
  flutter_svg: ^2.0.9
  intl: ^0.19.0
  share_plus: ^7.2.1
  fl_chart: ^0.66.2
  equatable: ^2.0.5
  connectivity_plus: ^5.0.2
Add flutter > assets section declaring:
  - assets/images/books/
  - assets/images/authors/
  - assets/images/banners/
  - assets/images/genres/
  - assets/images/users/
  - assets/images/logo/
  - assets/lottie/

=== 2. lib/core/theme/app_colors.dart ===
Create AppColors class with static const Color fields:
  primary      = Color(0xFFFF385C)   // Rausch - all CTAs
  primaryActive= Color(0xFFE00B41)   // pressed state
  primaryDisabled=Color(0xFFFFD1DA) // disabled CTA
  canvas       = Color(0xFFFFFFFF)   // scaffold background
  surfaceSoft  = Color(0xFFF7F7F7)   // section bg, disabled fields
  surfaceStrong= Color(0xFFF2F2F2)   // icon button bg
  ink          = Color(0xFF222222)   // all headings, primary text
  bodyText     = Color(0xFF3F3F3F)   // descriptions, paragraphs
  muted        = Color(0xFF6A6A6A)   // labels, hints, captions
  mutedSoft    = Color(0xFF929292)   // disabled text
  hairline     = Color(0xFFDDDDDD)   // dividers, card borders
  error        = Color(0xFFC13515)   // form validation errors
  starRating   = Color(0xFF222222)   // same as ink (Airbnb style)
  scrim        = Color(0x80000000)   // modal backdrop 50% black
  onPrimary    = Color(0xFFFFFFFF)   // white text on primary

=== 3. lib/core/theme/app_text_styles.dart ===
Create AppTextStyles with static TextStyle getters using GoogleFonts.inter():
  displayXL: size 28, weight w700, letterSpacing 0, height 1.43
  displayLG: size 22, weight w500, letterSpacing -0.44, height 1.18
  displayMD: size 21, weight w700, height 1.43
  displaySM: size 20, weight w600, letterSpacing -0.18, height 1.20
  titleMD:   size 16, weight w600, height 1.25
  titleSM:   size 16, weight w500, height 1.25
  ratingDisplay: size 64, weight w700, letterSpacing -1, height 1.1
  bodyMD:    size 16, weight w400, height 1.5
  bodySM:    size 14, weight w400, height 1.43
  caption:   size 14, weight w500, height 1.29
  captionSM: size 13, weight w400, height 1.23
  badge:     size 11, weight w600, height 1.18
  microLabel:size 12, weight w700, height 1.33
  buttonMD:  size 16, weight w500, height 1.25
  buttonSM:  size 14, weight w500, height 1.29
  navLink:   size 16, weight w600, height 1.25
All colors default to AppColors.ink unless overriding.

=== 4. lib/core/theme/app_spacing.dart ===
Create AppSpacing with static const double fields:
  xxs=2, xs=4, sm=8, md=12, base=16, lg=24, xl=32, xxl=48, section=64

=== 5. lib/core/theme/app_radius.dart ===
Create AppRadius with static const Radius fields:
  none = Radius.circular(0)
  xs   = Radius.circular(4)
  sm   = Radius.circular(8)     // buttons, inputs
  md   = Radius.circular(14)    // cards
  lg   = Radius.circular(20)
  xl   = Radius.circular(32)
  full = Radius.circular(999)   // pills, search bar
Also provide static BoxDecoration cardDecoration getter:
  white bg, radius md, border 1px hairline, boxShadow hover shadow.

=== 6. lib/core/theme/app_theme.dart ===
Create AppTheme.lightTheme ThemeData:
  colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary) with overrides:
    primary=AppColors.primary, surface=AppColors.canvas, background=AppColors.canvas
  scaffoldBackgroundColor: AppColors.canvas
  appBarTheme: background=AppColors.canvas, foreground=AppColors.ink, elevation=0,
    centerTitle=false, titleTextStyle=AppTextStyles.titleMD
  textTheme: bodyMedium=AppTextStyles.bodyMD, bodySmall=AppTextStyles.bodySM
  inputDecorationTheme:
    filled=true, fillColor=AppColors.canvas
    border: OutlineInputBorder radius sm (8) color hairline width 1
    focusedBorder: same but color ink width 2
    errorBorder: color error width 1
    contentPadding: H:12 V:14, height 56
    hintStyle: AppTextStyles.bodyMD.copyWith(color: AppColors.muted)
    labelStyle: AppTextStyles.caption.copyWith(color: AppColors.muted)
  elevatedButtonTheme:
    backgroundColor=AppColors.primary, foreground=AppColors.onPrimary
    shape: RoundedRectangleBorder radius sm (8)
    padding: H:24 V:14, minimumSize: Size(double.infinity, 48)
    textStyle: AppTextStyles.buttonMD
  outlinedButtonTheme:
    foreground=AppColors.ink, side: 1px ink border
    shape: radius sm, padding same, height 48
  dividerTheme: color hairline, thickness 1
  bottomNavigationBarTheme:
    bg=AppColors.canvas, selectedItemColor=AppColors.primary,
    unselectedItemColor=AppColors.muted, elevation=8, type=fixed

=== 7. lib/core/data/mock_data.dart ===
Create these model classes first (each with all fields + fromMap/toMap):

class BookModel {
  final String id, title, slug, isbn, description, coverImage;
  final List<String> images; // local asset paths
  final double price;
  final double? discountPrice;
  final int stockQuantity, pages;
  final List<String> authorIds, genreIds, authorNames, genreNames;
  final double averageRating;
  final int reviewCount;
  final bool isFeatured, isBestseller, isNewArrival;
  final String publisher, language;
  final DateTime publishedDate;
}

class AuthorModel {
  final String id, fullName, bio, photoImage;
}

class GenreModel {
  final String id, name, slug, description, iconImage;
}

class ReviewModel {
  final String id, bookId, userId, userName, userPhotoImage;
  final double rating;
  final String title, body;
  final bool isVerifiedPurchase;
  final int likeCount;
  final DateTime createdAt;
}

class CartItemModel {
  final String bookId, title, coverImage;
  final double price;
  int quantity;
}

class OrderModel {
  final String id, orderNumber, userId, status, paymentMethod, paymentStatus;
  final List<OrderItemModel> items;
  final AddressModel shippingAddress;
  final double subTotal, shippingFee, totalAmount;
  final List<TrackingEntry> trackingHistory;
  final DateTime orderedAt;
}

class OrderItemModel {
  final String bookId, title, coverImage;
  final int quantity;
  final double unitPrice, totalPrice;
}

class AddressModel {
  final String id, label, street, city, country;
  final String? state, postalCode;
  final bool isDefault;
}

class TrackingEntry {
  final String status, message;
  final DateTime timestamp;
}

class UserModel {
  final String id, fullName, email, role, profileImage;
  final bool isActive;
}

=== 8. lib/core/data/mock_data_service.dart ===
Create MockDataService class with static lists. Populate EXACTLY:
  static List<AuthorModel> authors = 6 authors with names and bios.
  static List<GenreModel> genres = 8 genres: Fiction, Sci-Fi, History,
    Biography, Self-Help, Fantasy, Mystery, Children
  static List<BookModel> books = 20 books, 5 per category roughly.
    coverImage paths: 'assets/images/books/book1.jpg' through 'book20.jpg'
    Assign realistic titles, authors, prices (Rs 350 to Rs 2500), ratings.
    5 books: isFeatured=true. 6 books: isBestseller=true. 5: isNewArrival=true.
    discountPrice on 4 books (about 15-20% off).
    stockQuantity: 3 books = 0 (out of stock), rest 5-50.
  static List<ReviewModel> reviews = 15 reviews across books.
  static List<OrderModel> orders = 3 sample orders (Delivered, Shipped, Pending).
  static List<UserModel> users = 5 sample users.
  Provide static helper methods:
    getBooksBy(String genreId), getFeaturedBooks(), getBestsellers(),
    getNewArrivals(), searchBooks(String query), getBookById(String id),
    getReviewsForBook(String bookId), getRelatedBooks(String bookId).

=== 9. lib/app/routes/app_routes.dart ===
Define abstract class AppRoutes with static const String route names for:
  splash, onboarding, login, register, forgotPassword,
  home, catalog, bookDetail, search,
  cart, checkout, orderSuccess, orders, orderDetail,
  wishlist, profile, editProfile, addresses, addAddress, settings,
  writeReview, adminDashboard, adminBooks, adminBookEdit,
  adminOrders, adminOrderDetail, adminUsers

=== 10. lib/app/routes/app_pages.dart ===
Create GetPages list mapping every route to its Screen class + Binding.
Leave Screen classes as placeholder: 'class SplashScreen extends StatelessWidget
  { @override Widget build(ctx)=>Scaffold(body:Center(child:Text('Splash')));}'
We will replace each in its module.

=== 11. lib/app/bindings/initial_binding.dart ===
Create InitialBinding extends Bindings. In dependencies() register:
  Get.lazyPut<MockDataService>(() => MockDataService())

=== 12. lib/main.dart ===
void main() => runApp(BookStoreApp());
class BookStoreApp extends StatelessWidget {
  build: return GetMaterialApp(
    title: 'BookStore',
    theme: AppTheme.lightTheme,
    initialRoute: AppRoutes.splash,
    getPages: AppPages.pages,
    initialBinding: InitialBinding(),
    debugShowCheckedModeBanner: false,
  );
}

Generate ALL files above completely with full working Dart code.
No TODOs, no placeholder implementations for the data/theme files.

MODULE 2  |  Splash · Onboarding · Login · Register · Forgot Password
Authentication Module

Overview
Builds all auth screens with static UI only. No real Firebase. AuthController has mock login/register methods that just navigate to Home after a short delay. All screens strictly follow the Airbnb design system.

Screens
•	SplashScreen — logo + app name, 2s delay then navigate
•	OnboardingScreen — 3 slides with smooth_page_indicator dots
•	LoginScreen — email + password inputs, social buttons, forgot link
•	RegisterScreen — name + email + password + confirm password
•	ForgotPasswordScreen — email input + submit

Files Structure
lib/features/auth/
  controllers/auth_controller.dart
  bindings/auth_binding.dart
  screens/splash_screen.dart
  screens/onboarding_screen.dart
  screens/login_screen.dart
  screens/register_screen.dart
  screens/forgot_password_screen.dart
  widgets/auth_text_field.dart
  widgets/social_login_button.dart

Detailed Prompt — Module 2
📋  PROMPT — Copy this exactly to your AI assistant
You are building MODULE 2: Authentication for the BookStore Flutter app.
This module builds all auth screens with STATIC UI ONLY — no Firebase, no real API.
All navigation is done via GetX named routes.

DESIGN SYSTEM (apply to every widget — no exceptions): Font: Google Fonts Inter (closest substitute for Airbnb Cereal VF per DESIGN.md). Colors:   - Primary/Rausch:    #FF385C  → all primary CTAs, FABs, active icons   - Canvas/Background: #FFFFFF  → scaffold, cards   - Surface Soft:      #F7F7F7  → section backgrounds, disabled fields   - Surface Strong:    #F2F2F2  → circular icon buttons   - Ink:               #222222  → all headings, primary text   - Body text:         #3F3F3F  → paragraphs, descriptions   - Muted:             #6A6A6A  → labels, captions, hints   - Hairline/Border:   #DDDDDD  → dividers, card outlines   - Error:             #C13515  → form errors Border radii:   - Cards:    BorderRadius.circular(14)   - Buttons:  BorderRadius.circular(8)   - Pills:    BorderRadius.circular(999)   - Inputs:   BorderRadius.circular(8) Spacing: xs=4, sm=8, md=12, base=16, lg=24, xl=32, xxl=48, section=64 Shadow (cards on hover): BoxShadow [     rgba(0,0,0,0.02) spread 1px blur 0,     rgba(0,0,0,0.04) 0 2px 6px,     rgba(0,0,0,0.10) 0 4px 8px   ] Buttons: height 48dp, padding H:24 V:14, font size 16, weight 500. Input fields: height 56dp, 1px #DDDDDD border, 2px #222222 on focus. Images: loaded from local assets (assets/images/). No network images. State management: GetX. No StatefulWidget — use Obx()+GetxController. Architecture: Feature-first. Every module lives in lib/features/<module>/.

=== AuthController (lib/features/auth/controllers/auth_controller.dart) ===
class AuthController extends GetxController {
  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;
  RxBool obscurePassword = true.obs;
  TextEditingController emailCtrl = TextEditingController();
  TextEditingController passwordCtrl = TextEditingController();
  TextEditingController nameCtrl = TextEditingController();
  TextEditingController confirmPasswordCtrl = TextEditingController();
  void login() async {
    isLoading.value = true;
    await Future.delayed(Duration(milliseconds: 1500));
    isLoading.value = false;
    Get.offAllNamed(AppRoutes.home);
  }
  void register() async { same delay, then navigate to home }
  void sendResetEmail() async { delay, then Get.back(), show snackbar }
  void toggleObscure() => obscurePassword.toggle();
}

=== SplashScreen ===
Scaffold background: AppColors.canvas.
Center column: BookStore logo image (assets/images/logo/logo.png) width 120,
  SizedBox(h:16),
  Text('BookStore', style: AppTextStyles.displayXL, color: AppColors.ink),
  SizedBox(h:8),
  Text('Discover your next great read', style: AppTextStyles.bodyMD, color: AppColors.muted).
Bottom: CircularProgressIndicator color AppColors.primary.
initState: Future.delayed(2s) => Get.offAllNamed(AppRoutes.onboarding).

=== OnboardingScreen ===
3 slides. Data defined as static list of OnboardingData(title, subtitle, imagePath):
  Slide 1: title='Millions of Books', subtitle='Explore a vast collection of books',
    image='assets/images/banners/banner1.jpg'
  Slide 2: title='Easy Shopping', subtitle='Add to cart and checkout in seconds',
    image='assets/images/banners/banner2.jpg'
  Slide 3: title='Track Your Orders', subtitle='Know where your order is anytime',
    image='assets/images/banners/banner3.jpg'
Layout: full-screen PageView. Each page: Image.asset top half (BoxFit.cover),
  bottom half white container with title (displayMD), subtitle (bodyMD muted),
  SmoothPageIndicator dots (color primary, inactive hairline).
Bottom: Row with 'Skip' TextButton (left) and 'Next'/'Get Started' ElevatedButton (right).
Last slide 'Get Started' navigates to AppRoutes.login.
No StatefulWidget — use PageController inside GetxController.

=== LoginScreen ===
Scaffold: white background. SingleChildScrollView.
Top: SizedBox(h:56) — breathing room.
Logo: assets/images/logo/logo.png width 48, then SizedBox(h:24).
Title: Text('Welcome back', style: AppTextStyles.displayMD).
Subtitle: Text('Sign in to your account', style: AppTextStyles.bodyMD, color: muted).
SizedBox(h:32).
Email field: AuthTextField(label:'Email', hint:'you@email.com', controller:emailCtrl,
  keyboardType:email, prefixIcon: Icons.email_outlined).
SizedBox(h:16).
Password field: AuthTextField with obscureText=true, suffix eye icon that calls toggleObscure().
SizedBox(h:12).
Forgot password: Align(right) TextButton('Forgot password?') => AppRoutes.forgotPassword.
SizedBox(h:24).
Login button: Obx(() => ElevatedButton(onPressed: login, child: isLoading?
  CircularProgressIndicator(color:white) : Text('Sign in'))),
  full width, height 48, radius 8, color primary.
SizedBox(h:24).
Divider row: Row [Expanded(Divider), Text(' or ', style:bodySM muted), Expanded(Divider)].
SizedBox(h:16).
Google button: OutlinedButton with Google icon (flutter_svg or Icon) + 'Continue with Google'.
SizedBox(h:12).
Facebook button: same style + 'Continue with Facebook'.
SizedBox(h:32).
Register link: RichText 'Don't have an account? ' + GestureDetector('Sign up', color primary).
Padding: H:24 on all content.

=== RegisterScreen ===
Same layout as Login. Fields: Full Name, Email, Password, Confirm Password.
Terms text at bottom: 'By registering, you agree to our Terms & Privacy Policy'
  bodySmall muted, center aligned.
Button: 'Create Account'.
Below: 'Already have an account? Sign in' link.

=== ForgotPasswordScreen ===
AppBar: leading back arrow, title 'Reset Password', no elevation.
Body: Padding H:24. SizedBox(h:40).
Illustration: Lottie or Image, h:180.
Title: 'Forgot Password?' displayMD.
Subtitle: 'Enter your email and we will send you a reset link.' bodyMD muted.
SizedBox(h:32).
Email field.
SizedBox(h:24).
Button: 'Send Reset Link' — calls sendResetEmail().

=== AuthTextField widget ===
Reusable widget with: label(String), hint(String), controller, keyboardType,
  obscureText(bool), prefixIcon(IconData), suffixIcon(Widget?), validator.
Uses theme inputDecorationTheme (56dp height, hairline border, ink focus border).
FloatingLabelBehavior.always. Label in caption style muted.
On focus: border becomes 2px ink color.

Generate all files with complete Dart code. No StatefulWidget. Use GetX properly.

MODULE 3  |  Bottom Nav · Home Screen · Sections · Genre Grid
Home Module

Overview
The main shell of the app. Creates the BottomNavigationBar wrapper (MainScreen) and the full HomePage with all sections populated from MockDataService static data.

Screens & Widgets
•	MainScreen — Scaffold with BottomNavigationBar, 4 tabs: Home, Catalog, Wishlist, Profile
•	HomeScreen — scrollable sections: search pill, banner carousel, featured, bestsellers, new arrivals, genres grid
•	BookCard widget — reusable card used everywhere
•	SectionHeader widget — 'Section Title' + 'See all' link
•	GenreChip widget — genre filter chips on home

Files Structure
lib/features/home/
  controllers/home_controller.dart
  screens/main_screen.dart
  screens/home_screen.dart
  widgets/book_card.dart
  widgets/book_card_horizontal.dart
  widgets/section_header.dart
  widgets/genre_card.dart
  widgets/search_pill.dart
  widgets/banner_slider.dart

Detailed Prompt — Module 3
📋  PROMPT — Copy this exactly to your AI assistant
You are building MODULE 3: Home for the BookStore Flutter app.
All data from MockDataService. No network calls. Local asset images.

DESIGN SYSTEM (apply to every widget — no exceptions): Font: Google Fonts Inter (closest substitute for Airbnb Cereal VF per DESIGN.md). Colors:   - Primary/Rausch:    #FF385C  → all primary CTAs, FABs, active icons   - Canvas/Background: #FFFFFF  → scaffold, cards   - Surface Soft:      #F7F7F7  → section backgrounds, disabled fields   - Surface Strong:    #F2F2F2  → circular icon buttons   - Ink:               #222222  → all headings, primary text   - Body text:         #3F3F3F  → paragraphs, descriptions   - Muted:             #6A6A6A  → labels, captions, hints   - Hairline/Border:   #DDDDDD  → dividers, card outlines   - Error:             #C13515  → form errors Border radii:   - Cards:    BorderRadius.circular(14)   - Buttons:  BorderRadius.circular(8)   - Pills:    BorderRadius.circular(999)   - Inputs:   BorderRadius.circular(8) Spacing: xs=4, sm=8, md=12, base=16, lg=24, xl=32, xxl=48, section=64 Shadow (cards on hover): BoxShadow [     rgba(0,0,0,0.02) spread 1px blur 0,     rgba(0,0,0,0.04) 0 2px 6px,     rgba(0,0,0,0.10) 0 4px 8px   ] Buttons: height 48dp, padding H:24 V:14, font size 16, weight 500. Input fields: height 56dp, 1px #DDDDDD border, 2px #222222 on focus. Images: loaded from local assets (assets/images/). No network images. State management: GetX. No StatefulWidget — use Obx()+GetxController. Architecture: Feature-first. Every module lives in lib/features/<module>/.

=== MainScreen ===
class MainScreen: GetView<MainController>.
MainController: RxInt currentIndex = 0.obs. void changePage(int i) { currentIndex.value = i; }
Body: IndexedStack(index: currentIndex, children: [HomeScreen, CatalogScreen,
  WishlistScreen, ProfileScreen]).
BottomNavigationBar: 4 items with Icons: Home(house), Catalog(grid_view),
  Wishlist(favorite_border/favorite), Profile(person_outline/person).
Cart icon in AppBar top-right of HomeScreen with badge count from CartController.
BottomNav: background white, selectedItemColor primary, unselectedItemColor muted,
  showUnselectedLabels true, type fixed, elevation 8.

=== HomeController ===
extends GetxController.
Rx lists loaded from MockDataService in onInit():
  RxList<BookModel> featuredBooks, bestsellers, newArrivals.
  RxList<GenreModel> genres.
  RxInt currentBannerIndex = 0.obs.
  List<String> bannerImages = ['assets/images/banners/banner1.jpg', ...].

=== HomeScreen ===
AppBar: elevation 0, backgroundColor canvas.
  leading: Image.asset logo width 32.
  title: Text('BookStore', style: navLink).
  actions: [CartIconBadge, SizedBox(w:4), CircleAvatar user icon].
Body: Obx(() => CustomScrollView(slivers: [
  SliverToBoxAdapter(child: Column([
    _SearchPill(),
    _BannerSlider(),
    SectionHeader('Featured Books', onSeeAll: go catalog),
    _FeaturedBooksRow(),
    SectionHeader('Browse by Genre', onSeeAll: null),
    _GenreGrid(),
    SectionHeader('Bestsellers', onSeeAll: go catalog filtered),
    _BooksHorizontalList(controller.bestsellers),
    SectionHeader('New Arrivals', onSeeAll: go catalog filtered),
    _BooksHorizontalList(controller.newArrivals),
    SizedBox(h: AppSpacing.section),
  ]))
])).

=== SearchPill widget ===
GestureDetector onTap => Get.toNamed(AppRoutes.search).
Container: H:full width minus H:24 margins, h:56, decoration:
  color canvas, borderRadius full (999), border 1px hairline,
  boxShadow: [BoxShadow(color:Color(0x0A000000), blurRadius:6, offset:Offset(0,2))].
Row inside: Icon(Icons.search, color:muted, size:20), SizedBox(w:12),
  Expanded(Text('Search books, authors...', style:bodySM muted)),
  Container(w:40, h:40, decoration:BoxDecoration(color:primary, shape:circle),
    child: Icon(Icons.search, color:white, size:18)).
Margin: H:24, top:16, bottom:8.

=== BannerSlider widget ===
CarouselSlider.builder(itemCount:3) each item: ClipRRect(borderRadius:md(14),
  child: Image.asset(bannerImages[i], fit:cover, width:double.infinity)).
Options: height:180, viewportFraction:0.92, autoPlay:true, autoPlayInterval:4s,
  enlargeCenterPage:true.
Below: SmoothPageIndicator dots: effect DotEffect(dotColor:hairline,
  activeDotColor:primary, dotHeight:6, dotWidth:20 active/6 inactive).
Margin: H:24 on slider container, top:12, bottom:8.

=== BookCard widget (lib/core/widgets/book_card.dart — shared) ===
Receives: BookModel book, double width (default 160).
GestureDetector onTap => Get.toNamed(AppRoutes.bookDetail, arguments: book.id).
Container width:width, decoration: cardDecoration (radius 14, border hairline, shadow).
Column([
  Stack([
    ClipRRect(radius top-left/right 14, child: Image.asset(book.coverImage,
      height:200, width:double.infinity, fit:BoxFit.cover)),
    if book.isBestseller: badge top-left 'BESTSELLER' pill (#FF385C bg white text)
    if book.isNewArrival: badge top-left 'NEW' pill (green bg white text)
    if book.discountPrice!=null: badge top-right 'SALE' pill (red)
    top-right: WishlistHeartIcon (outline primary, filled when wishlisted)
  ]),
  Padding(all:12, child: Column([
    Text(book.title, maxLines:2, overflow:ellipsis, style:caption w600 ink),
    SizedBox(h:4),
    Text(book.authorNames.join(', '), style:bodySM muted, maxLines:1),
    SizedBox(h:6),
    Row([
      Icon(Icons.star, color:AppColors.starRating, size:13),
      Text(' ${book.averageRating}', style:microLabel),
      Text(' (${book.reviewCount})', style:captionSM muted),
    ]),
    SizedBox(h:8),
    Row([
      if discountPrice: Text('Rs ${book.discountPrice}', style:titleMD primary bold),
      if discountPrice: SizedBox(w:6),
      if discountPrice: Text('Rs ${book.price}', style:captionSM muted strikethrough),
      if no discount: Text('Rs ${book.price}', style:titleMD ink),
    ]),
    SizedBox(h:10),
    SizedBox(width:double.infinity,
      child: ElevatedButton(onPressed: addToCart,
        style: radius 8, height 36, textStyle buttonSM,
        child: Text('Add to Cart'))),
  ])),
]).

=== BookCardHorizontal widget ===
Used in horizontal lists. SizedBox(w:160) BookCard but with height:220 image.
Wrapped in SingleChildScrollView(scrollDirection:horizontal) list.

=== SectionHeader widget ===
Row: Text(title, style:displaySM ink), Spacer,
  if onSeeAll!=null: TextButton('See all', style:bodySM primary onPressed:onSeeAll).
Padding: H:24, top:24, bottom:8.

=== GenreCard widget ===
GestureDetector => navigate to catalog with genreId filter.
Container w:100 h:110 decoration: radius md, color surfSoft.
Column: ClipRRect image h:70 width full cover, SizedBox(h:4),
  Text(genre.name, style:caption w600 ink center).

Genre grid: GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
  crossAxisCount:4, mainAxisSpacing:8, crossAxisSpacing:8, childAspectRatio:0.85)),
  padding H:24, shrinkWrap:true, physics:NeverScrollableScrollPhysics().

Generate all files fully. Every widget complete.

MODULE 4  |  Grid · Filters · Sort · Search
Book Catalog & Search Module

Overview
Full catalog screen with grid layout, filter bottom sheet (by genre, price, availability), sort bottom sheet, and a dedicated search screen with real-time filtering from static data.

Files
lib/features/catalog/
  controllers/catalog_controller.dart
  screens/catalog_screen.dart
  screens/search_screen.dart
  widgets/filter_bottom_sheet.dart
  widgets/sort_bottom_sheet.dart
  widgets/catalog_book_card.dart
  widgets/active_filters_bar.dart

Detailed Prompt — Module 4
📋  PROMPT — Copy this exactly to your AI assistant
You are building MODULE 4: Book Catalog & Search for the BookStore Flutter app.
All data from MockDataService. No network. Local assets.

DESIGN SYSTEM (apply to every widget — no exceptions): Font: Google Fonts Inter (closest substitute for Airbnb Cereal VF per DESIGN.md). Colors:   - Primary/Rausch:    #FF385C  → all primary CTAs, FABs, active icons   - Canvas/Background: #FFFFFF  → scaffold, cards   - Surface Soft:      #F7F7F7  → section backgrounds, disabled fields   - Surface Strong:    #F2F2F2  → circular icon buttons   - Ink:               #222222  → all headings, primary text   - Body text:         #3F3F3F  → paragraphs, descriptions   - Muted:             #6A6A6A  → labels, captions, hints   - Hairline/Border:   #DDDDDD  → dividers, card outlines   - Error:             #C13515  → form errors Border radii:   - Cards:    BorderRadius.circular(14)   - Buttons:  BorderRadius.circular(8)   - Pills:    BorderRadius.circular(999)   - Inputs:   BorderRadius.circular(8) Spacing: xs=4, sm=8, md=12, base=16, lg=24, xl=32, xxl=48, section=64 Shadow (cards on hover): BoxShadow [     rgba(0,0,0,0.02) spread 1px blur 0,     rgba(0,0,0,0.04) 0 2px 6px,     rgba(0,0,0,0.10) 0 4px 8px   ] Buttons: height 48dp, padding H:24 V:14, font size 16, weight 500. Input fields: height 56dp, 1px #DDDDDD border, 2px #222222 on focus. Images: loaded from local assets (assets/images/). No network images. State management: GetX. No StatefulWidget — use Obx()+GetxController. Architecture: Feature-first. Every module lives in lib/features/<module>/.

=== CatalogController ===
extends GetxController. onInit: load all books from MockDataService.
Rx state:
  RxList<BookModel> allBooks, filteredBooks.
  RxString selectedGenreId = ''.obs  (empty = all).
  RxString sortBy = 'default'.obs  (options: 'priceLow','priceHigh','rating','newest').
  RxBool showInStockOnly = false.obs.
  RxDouble minPrice = 0.0.obs, maxPrice = 5000.0.obs.
  RxBool isLoading = false.obs.
Methods:
  applyFilters() — filters allBooks based on selectedGenre, price range,
    inStockOnly, then sorts by sortBy. Sets filteredBooks.
  setGenre(String id) => selectedGenreId=id, applyFilters().
  setSort(String sort) => sortBy=sort, applyFilters().
  toggleInStock() => showInStockOnly.toggle(), applyFilters().
  setPriceRange(double min, double max) => update, applyFilters().
  resetFilters() => reset all to default, applyFilters().
  bool get hasActiveFilters => selectedGenreId.isNotEmpty || showInStockOnly.value ...

=== CatalogScreen ===
AppBar: title 'All Books', actions: [IconButton filter, IconButton sort].
Filter icon taps: Get.bottomSheet(FilterBottomSheet()).
Sort icon taps: Get.bottomSheet(SortBottomSheet()).
Below AppBar: Obx(() => hasActiveFilters ? ActiveFiltersBar() : SizedBox.shrink()).
Body: Obx(() => GridView.builder(
  padding: all 16,
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12,
    childAspectRatio: 0.52),
  itemCount: filteredBooks.length,
  itemBuilder: (ctx, i) => CatalogBookCard(book: filteredBooks[i]))).
Empty state: if filteredBooks.isEmpty: centered column [Lottie or Icon, Text('No books found')].

=== FilterBottomSheet ===
Container: height 70% of screen, radius top 20px, white bg.
Header: Row ['Filters', Spacer, TextButton('Reset')].
Divider.
Section 'Genre': Wrap of FilterChip for each genre.
  Selected chip: bg primary, text white. Unselected: bg surfSoft, text ink.
Section 'Price Range': RangeSlider min:0 max:5000, divisions:50, color primary.
  Row showing 'Rs [min] — Rs [max]'.
Section 'Availability': Row [Text('In Stock Only'), Spacer, Obx(Switch(value, onChanged))].
Bottom: ElevatedButton('Apply Filters', width full) => calls applyFilters, Get.back().

=== SortBottomSheet ===
Container: height 40% screen, radius top 20px.
Title: 'Sort By' displaySM.
List of ListTiles:
  [Default, Price: Low to High, Price: High to Low, Highest Rated, Newest First].
Each tile: trailing Obx(Radio(value, groupValue: sortBy, onChanged)).
Tap tile => setSort(value), Get.back().

=== ActiveFiltersBar ===
Horizontal scrollable Row of chips showing active filters.
Each chip: label + X icon to remove that filter.
Background surfSoft, border hairline, borderRadius full.
Padding H:16, vertical:8.

=== SearchScreen ===
SearchController: RxString query=''.obs, RxList<BookModel> results.
  search(String q): if q.length>=2 filter books by title/author/genre contains q.
AppBar: completely replaced by search TextField:
  AppBar(title: TextField(onChanged: ctrl.search,
    decoration: InputDecoration(hintText:'Search books, authors...', border:none,
    prefixIcon:Icon(search), suffixIcon: clear button))).
Body: Obx(() {
  if query.isEmpty: show 'Recent Searches' placeholder + popular genres chips.
  if results.isEmpty && query.length>=2: empty state.
  else: ListView of SearchResultTile for each result.
}).
SearchResultTile: Row [Image.asset cover w:50 h:70 radius 8, SizedBox(w:12),
  Expanded(Column [title titleMD, author bodySM muted, rating row, price titleMD primary])].
Height 90, tap => bookDetail.

Generate all files completely.

MODULE 5  |  Detail Page · Gallery · Reviews · Related Books
Book Detail Module

Overview
The book detail screen with hero cover image, full info, tabbed content (Description, Reviews), related books section, and sticky Add to Cart bottom bar.

Files
lib/features/book_detail/
  controllers/book_detail_controller.dart
  screens/book_detail_screen.dart
  widgets/book_info_header.dart
  widgets/review_card.dart
  widgets/related_books_section.dart
  widgets/sticky_add_to_cart_bar.dart

Detailed Prompt — Module 5
📋  PROMPT — Copy this exactly to your AI assistant
You are building MODULE 5: Book Detail for the BookStore Flutter app.
Data from MockDataService. Receives bookId as Get.arguments.

DESIGN SYSTEM (apply to every widget — no exceptions): Font: Google Fonts Inter (closest substitute for Airbnb Cereal VF per DESIGN.md). Colors:   - Primary/Rausch:    #FF385C  → all primary CTAs, FABs, active icons   - Canvas/Background: #FFFFFF  → scaffold, cards   - Surface Soft:      #F7F7F7  → section backgrounds, disabled fields   - Surface Strong:    #F2F2F2  → circular icon buttons   - Ink:               #222222  → all headings, primary text   - Body text:         #3F3F3F  → paragraphs, descriptions   - Muted:             #6A6A6A  → labels, captions, hints   - Hairline/Border:   #DDDDDD  → dividers, card outlines   - Error:             #C13515  → form errors Border radii:   - Cards:    BorderRadius.circular(14)   - Buttons:  BorderRadius.circular(8)   - Pills:    BorderRadius.circular(999)   - Inputs:   BorderRadius.circular(8) Spacing: xs=4, sm=8, md=12, base=16, lg=24, xl=32, xxl=48, section=64 Shadow (cards on hover): BoxShadow [     rgba(0,0,0,0.02) spread 1px blur 0,     rgba(0,0,0,0.04) 0 2px 6px,     rgba(0,0,0,0.10) 0 4px 8px   ] Buttons: height 48dp, padding H:24 V:14, font size 16, weight 500. Input fields: height 56dp, 1px #DDDDDD border, 2px #222222 on focus. Images: loaded from local assets (assets/images/). No network images. State management: GetX. No StatefulWidget — use Obx()+GetxController. Architecture: Feature-first. Every module lives in lib/features/<module>/.

=== BookDetailController ===
onInit: String bookId = Get.arguments; load book = MockDataService.getBookById(bookId).
  load reviews = MockDataService.getReviewsForBook(bookId).
  load relatedBooks = MockDataService.getRelatedBooks(bookId).
Rx state: Rx<BookModel?> book, RxList<ReviewModel> reviews,
  RxList<BookModel> relatedBooks, RxInt selectedTab=0.obs,
  RxInt currentImageIndex=0.obs.
  bool isInWishlist — check WishlistController.
  void toggleWishlist().
  void addToCart() => CartController.addItem(book).

=== BookDetailScreen ===
Use Scaffold with CustomScrollView(slivers:).

SliverAppBar: expandedHeight:320, pinned:true, backgroundColor:canvas.
  flexibleSpace: FlexibleSpaceBar(background:
    Stack([
      PageView.builder of book.images (local asset paths), each:
        Image.asset(fit:cover, width:full),
      Positioned bottom:12 center: SmoothPageIndicator dots,
      Positioned top:0 full-width: gradient black transparent-to-black 30% for status bar
    ])
  ).
  leading: CircleAvatar(bg:white opacity 80%, child: BackButton ink).
  actions: [CircleAvatar share icon, CircleAvatar(heart icon — filled red if wishlisted)].

SliverToBoxAdapter children:

1. Book Info Header:
  Padding H:24 top:20.
  Genre chips: Wrap of small pill chips (surfSoft bg, ink text, border hairline).
  SizedBox(h:8).
  Title: Text(book.title, style:displayLG ink).
  SizedBox(h:6).
  Authors: Row [Icon person size:14 muted, Text(authors joined, bodySM muted)].
  SizedBox(h:10).
  Rating row: Row [
    Text(book.averageRating.toString(), style:titleMD bold),
    SizedBox(w:4),
    FlutterRatingBarIndicator(rating:book.averageRating, itemSize:16, color:starRating),
    SizedBox(w:6),
    Text('(${book.reviewCount} reviews)', style:bodySM muted),
  ].
  SizedBox(h:12).
  Price row: if discountPrice: Text(discountPrice, displayMD primary),
    Text(original, bodySM muted strikethrough).
  else: Text(price, displayMD ink).
  SizedBox(h:12).
  Availability chip: if stock>0: pill chip 'In Stock' (green bg), else 'Out of Stock' (error bg).

2. Divider + Book Meta row:
  3-column row with: Pages, Language, Publisher — each column: label muted caption, value titleSM ink.
  Padding H:24, V:16. Dividers between columns.

3. Tab bar: Row of 2 TextButtons: 'Description', 'Reviews'.
  Active: ink text + 2px ink bottom border. Inactive: muted text.
  Padding H:24, top:8.
  Divider below.

4. Tab content (Obx):
  If tab==0 (Description):
    Text(book.description, style:bodyMD body color, maxLines:null).
    Padding H:24 vertical:16.
  If tab==1 (Reviews):
    if reviews empty: Text('No reviews yet', muted center).
    else: Column of ReviewCard for each review.

5. Related Books section:
  SectionHeader('You May Also Like').
  Horizontal BookCard list.

6. SizedBox(h:100) — space for sticky bar.

=== Sticky bottom bar: ===
Scaffold bottomNavigationBar replacement:
Container: H:full, height:80, bg:canvas, border-top 1px hairline, padding H:24 V:16.
Row: Column([Text('Price', captionSM muted), Text(displayPrice, titleMD primary bold)]),
  SizedBox(w:16),
  Expanded(ElevatedButton('Add to Cart', onPressed: addToCart)).
If stock==0: button disabled, text 'Out of Stock'.

=== ReviewCard widget ===
Padding H:24 vertical:16.
Row top: CircleAvatar(radius:20, bg:surfStrong, backgroundImage:AssetImage(userPhoto)),
  SizedBox(w:12),
  Column(crossAxisStart) [
    Text(review.userName, style:titleSM ink),
    Text(formatDate(review.createdAt), style:captionSM muted),
  ],
  Spacer,
  FlutterRatingBarIndicator(rating:review.rating, itemSize:12, color:starRating).
SizedBox(h:8).
if review.title: Text(review.title, style:caption w600 ink).
Text(review.body, style:bodySM body, maxLines:4, overflow:ellipsis).
Row: if isVerifiedPurchase: chip 'Verified Purchase' (surfSoft hairline border caption),
  Spacer,
  Row [Icon(thumb_up_outlined, size:14, muted), SizedBox(w:4), Text(likeCount, captionSM muted)].
Divider at bottom.

Generate all files completely with full Dart code.

MODULE 6  |  Cart Screen · Quantity Stepper · Coupon · Summary
Cart Module

Overview
Shopping cart with add/remove/update quantity, coupon code input (static validation), price breakdown, and proceed to checkout button. CartController is global and shared across all screens.

Files
lib/features/cart/
  controllers/cart_controller.dart      ← registered in InitialBinding (global)
  screens/cart_screen.dart
  widgets/cart_item_tile.dart
  widgets/coupon_section.dart
  widgets/price_summary_card.dart
  widgets/empty_cart_view.dart

Detailed Prompt — Module 6
📋  PROMPT — Copy this exactly to your AI assistant
You are building MODULE 6: Cart for the BookStore Flutter app.
CartController is GLOBAL — registered in InitialBinding so cart is shared everywhere.
No persistence yet — cart resets on app restart (Phase 2 adds Hive).

DESIGN SYSTEM (apply to every widget — no exceptions): Font: Google Fonts Inter (closest substitute for Airbnb Cereal VF per DESIGN.md). Colors:   - Primary/Rausch:    #FF385C  → all primary CTAs, FABs, active icons   - Canvas/Background: #FFFFFF  → scaffold, cards   - Surface Soft:      #F7F7F7  → section backgrounds, disabled fields   - Surface Strong:    #F2F2F2  → circular icon buttons   - Ink:               #222222  → all headings, primary text   - Body text:         #3F3F3F  → paragraphs, descriptions   - Muted:             #6A6A6A  → labels, captions, hints   - Hairline/Border:   #DDDDDD  → dividers, card outlines   - Error:             #C13515  → form errors Border radii:   - Cards:    BorderRadius.circular(14)   - Buttons:  BorderRadius.circular(8)   - Pills:    BorderRadius.circular(999)   - Inputs:   BorderRadius.circular(8) Spacing: xs=4, sm=8, md=12, base=16, lg=24, xl=32, xxl=48, section=64 Shadow (cards on hover): BoxShadow [     rgba(0,0,0,0.02) spread 1px blur 0,     rgba(0,0,0,0.04) 0 2px 6px,     rgba(0,0,0,0.10) 0 4px 8px   ] Buttons: height 48dp, padding H:24 V:14, font size 16, weight 500. Input fields: height 56dp, 1px #DDDDDD border, 2px #222222 on focus. Images: loaded from local assets (assets/images/). No network images. State management: GetX. No StatefulWidget — use Obx()+GetxController. Architecture: Feature-first. Every module lives in lib/features/<module>/.

=== CartController (global) ===
class CartController extends GetxController {
  RxList<CartItemModel> items = <CartItemModel>[].obs;
  RxString couponCode = ''.obs;
  RxDouble couponDiscount = 0.0.obs;
  RxBool couponApplied = false.obs;
  RxString couponError = ''.obs;

  static const validCoupons = {'BOOK10': 0.10, 'SAVE20': 0.20, 'FLAT50': 0.0};
  // FLAT50 gives Rs 50 fixed discount

  int get itemCount => items.fold(0, (sum, i)=>sum+i.quantity);
  double get subTotal => items.fold(0.0,(sum,i)=>sum+i.price*i.quantity);
  double get shippingFee => subTotal > 2000 ? 0.0 : 150.0;
  double get discountAmount => couponCode.value=='FLAT50' ? 50.0 : subTotal*couponDiscount.value;
  double get total => subTotal + shippingFee - discountAmount;

  void addItem(BookModel book) {
    final idx = items.indexWhere((i) => i.bookId == book.id);
    if (idx >= 0) { items[idx].quantity++; items.refresh(); }
    else items.add(CartItemModel(bookId:book.id, title:book.title, coverImage:book.coverImage,
      price: book.discountPrice ?? book.price, quantity:1));
    Get.snackbar('Added to Cart', book.title, backgroundColor:canvas,
      colorText:ink, snackPosition:SnackPosition.BOTTOM, margin:EdgeInsets.all(16),
      duration:Duration(seconds:2));
  }
  void removeItem(String bookId) => items.removeWhere((i)=>i.bookId==bookId);
  void increment(String bookId) { final i=items.firstWhere((x)=>x.bookId==bookId); i.quantity++; items.refresh(); }
  void decrement(String bookId) {
    final i=items.firstWhere((x)=>x.bookId==bookId);
    if (i.quantity>1) { i.quantity--; items.refresh(); }
    else removeItem(bookId);
  }
  void applyCoupon(String code) {
    final upper = code.toUpperCase().trim();
    if (validCoupons.containsKey(upper)) {
      couponCode.value = upper;
      couponDiscount.value = validCoupons[upper]!;
      couponApplied.value = true; couponError.value='';
    } else { couponError.value='Invalid coupon code'; couponApplied.value=false; }
  }
  void removeCoupon() { couponCode.value=''; couponDiscount.value=0; couponApplied.value=false; }
  void clearCart() => items.clear();
}

=== CartScreen ===
AppBar: title 'My Cart', Obx(()=>Text('(${ctrl.itemCount} items)', bodySM muted)) as subtitle.
Body: Obx(() {
  if items.isEmpty => EmptyCartView().
  else => Column([
    Expanded(ListView.builder items => CartItemTile),
    CouponSection(),
    PriceSummaryCard(),
    CheckoutButton,
  ]).
}).

=== CartItemTile ===
Dismissible(key: ValueKey(item.bookId), direction: endToStart,
  background: Container(color:error, alignment:centerRight, padding:R:20,
    child: Icon(delete, color:white)),
  onDismissed: ctrl.removeItem(item.bookId)).
Row inside: Image.asset(cover, w:70, h:90, radius:8),
  SizedBox(w:12),
  Expanded(Column [
    Text(title, titleSM, maxLines:2),
    SizedBox(h:4), Text(authorNames, bodySM muted),
    SizedBox(h:8),
    Row [Text('Rs ${item.price}', titleMD primary), Spacer, QuantityStepper(item)],
  ]),
Padding: H:16, V:12. Divider below.

=== QuantityStepper ===
Row: IconButton(-), Container(w:32, center, Text(qty, titleSM)), IconButton(+).
- icon border: 1px hairline circle, icon color ink.
+ icon: bg primary circle, icon color white.
Min qty 1 (decrement at 1 removes item with confirmation dialog).

=== CouponSection ===
Container padding H:16 V:12, border-top 1px hairline.
Text('Have a coupon?', caption muted).
Row: Expanded(TextField placeholder 'Enter coupon code', border:outline radius 8,
  height:48), SizedBox(w:8),
  ElevatedButton('Apply', width:80, height:48).
Obx: if couponApplied: Row [Icon(check_circle, success), Text('Coupon applied!', success),
  Spacer, TextButton('Remove')].
if couponError.isNotEmpty: Text(couponError, error, bodySM).
Valid codes to show as hint: 'BOOK10 (10% off) | SAVE20 (20% off) | FLAT50 (Rs 50 off)'.

=== PriceSummaryCard ===
Container: padding H:16 V:16, border-top 1px hairline, bg surfSoft.
Column of rows, each: Row [Text(label, bodyMD ink), Spacer, Text(value, bodyMD ink)].
Rows: Subtotal, Shipping (Free if >Rs 2000 else Rs 150), Discount (if coupon), Divider, Total.
Total row: bold displaySM ink.
Note: 'Free shipping on orders above Rs 2,000' — captionSM muted.

=== Checkout Button ===
Container H:full, padding H:16 V:12.
ElevatedButton('Proceed to Checkout', fullWidth, height:52) => AppRoutes.checkout.

=== EmptyCartView ===
Center column: Lottie.asset empty_cart.json h:220,
  Text('Your cart is empty', displaySM ink),
  SizedBox(h:8), Text('Add books to get started', bodyMD muted),
  SizedBox(h:24), ElevatedButton('Browse Books', => AppRoutes.catalog).

Generate all files with complete Dart code.

MODULE 7  |  Wishlist Screen · Save Books · Move to Cart
Wishlist Module

Overview
Wishlist screen with grid of saved books. WishlistController is global. Heart icon on every book card syncs with wishlist state.

Files
lib/features/wishlist/
  controllers/wishlist_controller.dart   ← global, in InitialBinding
  screens/wishlist_screen.dart
  widgets/wishlist_book_card.dart
  widgets/empty_wishlist_view.dart

Detailed Prompt — Module 7
📋  PROMPT — Copy this exactly to your AI assistant
You are building MODULE 7: Wishlist for the BookStore Flutter app.
WishlistController is GLOBAL — registered in InitialBinding.

DESIGN SYSTEM (apply to every widget — no exceptions): Font: Google Fonts Inter (closest substitute for Airbnb Cereal VF per DESIGN.md). Colors:   - Primary/Rausch:    #FF385C  → all primary CTAs, FABs, active icons   - Canvas/Background: #FFFFFF  → scaffold, cards   - Surface Soft:      #F7F7F7  → section backgrounds, disabled fields   - Surface Strong:    #F2F2F2  → circular icon buttons   - Ink:               #222222  → all headings, primary text   - Body text:         #3F3F3F  → paragraphs, descriptions   - Muted:             #6A6A6A  → labels, captions, hints   - Hairline/Border:   #DDDDDD  → dividers, card outlines   - Error:             #C13515  → form errors Border radii:   - Cards:    BorderRadius.circular(14)   - Buttons:  BorderRadius.circular(8)   - Pills:    BorderRadius.circular(999)   - Inputs:   BorderRadius.circular(8) Spacing: xs=4, sm=8, md=12, base=16, lg=24, xl=32, xxl=48, section=64 Shadow (cards on hover): BoxShadow [     rgba(0,0,0,0.02) spread 1px blur 0,     rgba(0,0,0,0.04) 0 2px 6px,     rgba(0,0,0,0.10) 0 4px 8px   ] Buttons: height 48dp, padding H:24 V:14, font size 16, weight 500. Input fields: height 56dp, 1px #DDDDDD border, 2px #222222 on focus. Images: loaded from local assets (assets/images/). No network images. State management: GetX. No StatefulWidget — use Obx()+GetxController. Architecture: Feature-first. Every module lives in lib/features/<module>/.

=== WishlistController ===
RxList<BookModel> items = <BookModel>[].obs;
bool isWishlisted(String bookId) => items.any((b)=>b.id==bookId);
void toggleWishlist(BookModel book) {
  if (isWishlisted(book.id)) items.removeWhere((b)=>b.id==book.id);
  else { items.add(book); Get.snackbar('Saved','Added to wishlist',
    snackPosition:BOTTOM); }
}
void moveToCart(BookModel book) {
  Get.find<CartController>().addItem(book);
  items.removeWhere((b)=>b.id==book.id);
}
void removeAll() => items.clear();

=== WishlistScreen ===
AppBar: title 'Wishlist', Obx(()=>Text('(${ctrl.items.length})', bodySM muted)).
Body: Obx(() {
  if items.isEmpty => EmptyWishlistView().
  else => GridView.builder(crossAxisCount:2, childAspectRatio:0.65,
    spacing 12, padding 16, itemBuilder: WishlistBookCard(book)).
}).

=== WishlistBookCard ===
Same layout as BookCard but with:
  top-right: Filled red heart IconButton => toggleWishlist.
  bottom button: 'Move to Cart' instead of 'Add to Cart' (calls moveToCart).
  Below: TextButton('Remove', color:error) => removeWishlistItem.

=== EmptyWishlistView ===
Lottie empty_wishlist.json h:200, Text('No saved books', displaySM),
Text('Books you love will appear here', bodyMD muted),
ElevatedButton('Explore Books', => catalog).

=== Heart Icon Integration (update BookCard from Module 3) ===
In BookCard, replace static heart with:
Obx(() {
  final wCtrl = Get.find<WishlistController>();
  final saved = wCtrl.isWishlisted(book.id);
  return IconButton(
    icon: Icon(saved ? Icons.favorite : Icons.favorite_border,
      color: saved ? AppColors.primary : Colors.white, size:20),
    onPressed: () => wCtrl.toggleWishlist(book),
  );
}).

Generate all files with complete code.

MODULE 8  |  3-Step Checkout · Address · Payment · Success
Checkout & Order Placement

Overview
3-step checkout flow: address selection, payment method, order review. Placing order creates a static OrderModel and clears the cart. Order success screen with Lottie animation.

Files
lib/features/checkout/
  controllers/checkout_controller.dart
  screens/checkout_screen.dart
  screens/order_success_screen.dart
  widgets/checkout_step_indicator.dart
  widgets/address_selector.dart
  widgets/payment_method_selector.dart
  widgets/order_review_section.dart

Detailed Prompt — Module 8
📋  PROMPT — Copy this exactly to your AI assistant
You are building MODULE 8: Checkout & Order Placement for the BookStore Flutter app.
No real payment processing. Static mock order creation.

DESIGN SYSTEM (apply to every widget — no exceptions): Font: Google Fonts Inter (closest substitute for Airbnb Cereal VF per DESIGN.md). Colors:   - Primary/Rausch:    #FF385C  → all primary CTAs, FABs, active icons   - Canvas/Background: #FFFFFF  → scaffold, cards   - Surface Soft:      #F7F7F7  → section backgrounds, disabled fields   - Surface Strong:    #F2F2F2  → circular icon buttons   - Ink:               #222222  → all headings, primary text   - Body text:         #3F3F3F  → paragraphs, descriptions   - Muted:             #6A6A6A  → labels, captions, hints   - Hairline/Border:   #DDDDDD  → dividers, card outlines   - Error:             #C13515  → form errors Border radii:   - Cards:    BorderRadius.circular(14)   - Buttons:  BorderRadius.circular(8)   - Pills:    BorderRadius.circular(999)   - Inputs:   BorderRadius.circular(8) Spacing: xs=4, sm=8, md=12, base=16, lg=24, xl=32, xxl=48, section=64 Shadow (cards on hover): BoxShadow [     rgba(0,0,0,0.02) spread 1px blur 0,     rgba(0,0,0,0.04) 0 2px 6px,     rgba(0,0,0,0.10) 0 4px 8px   ] Buttons: height 48dp, padding H:24 V:14, font size 16, weight 500. Input fields: height 56dp, 1px #DDDDDD border, 2px #222222 on focus. Images: loaded from local assets (assets/images/). No network images. State management: GetX. No StatefulWidget — use Obx()+GetxController. Architecture: Feature-first. Every module lives in lib/features/<module>/.

=== CheckoutController ===
RxInt currentStep = 0.obs; // 0=Address, 1=Payment, 2=Review
Rx<AddressModel?> selectedAddress;
RxString paymentMethod = 'COD'.obs; // COD, Card, EasyPaisa
RxBool isPlacingOrder = false.obs;
List<AddressModel> savedAddresses: from MockDataService (2 sample addresses).
CartController cartCtrl = Get.find();

void nextStep() { if currentStep<2: currentStep++; else placeOrder(); }
void prevStep() { if currentStep>0: currentStep--; else Get.back(); }

Future<void> placeOrder() async {
  isPlacingOrder.value = true;
  await Future.delayed(Duration(seconds: 2));
  // Create static OrderModel, add to OrderController.orders list
  cartCtrl.clearCart();
  isPlacingOrder.value = false;
  Get.offNamed(AppRoutes.orderSuccess);
}

=== CheckoutScreen ===
AppBar: Obx(()=>Text(['Delivery Address','Payment','Review'][currentStep])).
  leading: BackButton => prevStep().
Body: Column([
  CheckoutStepIndicator(current: currentStep),
  Expanded(Obx(()=>IndexedStack(index:currentStep, children:[
    AddressSelectorStep(),
    PaymentMethodStep(),
    OrderReviewStep(),
  ]))),
  BottomButton,
]).

=== CheckoutStepIndicator ===
Row of 3 steps connected by lines.
Each step: Circle(radius 16, bg: completed/active=primary, inactive=surfSoft,
  child: Text(step number or check icon)).
Lines between: Container(h:2, flex:1, color: completed=primary, inactive=hairline).
Below circles: Row of step labels: 'Address', 'Payment', 'Review' — captionSM.
Padding H:24, V:16.

=== AddressSelectorStep ===
ListView of AddressTile for each savedAddress.
AddressTile: GestureDetector => selectedAddress = address.
  Obx: border 2px primary if selected else 1px hairline.
  BorderRadius: md (14). Padding: 16.
  Row [Radio, Column[label titleSM, street bodySM muted, city+country captionSM muted]].
  'Default' badge if isDefault.
Bottom: TextButton('+ Add New Address') => Get.toNamed(addAddress).

=== PaymentMethodStep ===
List of payment options: COD, Credit/Debit Card, EasyPaisa, JazzCash.
Each: same tile style as address, radio selection.
COD tile: Icon(delivery_dining), 'Cash on Delivery', 'Pay when your order arrives'.
Card tile: Icon(credit_card), show 4 card input fields if selected:
  Card Number (16 digits), Expiry (MM/YY), CVV, Name on Card.
  Inputs: 56dp height, radius 8, hairline border.
EasyPaisa: Icon + 'EasyPaisa', input: mobile number.

=== OrderReviewStep ===
Summary of: selected address card, selected payment method,
  order items list (each: cover w:50, title, qty, price),
  PriceSummaryCard (reuse from Cart module).
All read-only.

=== Bottom Button ===
Container H:full, padding H:24 V:12, border-top hairline.
Obx: ElevatedButton(
  label: ['Continue to Payment','Review Order','Place Order'][currentStep],
  onPressed: isPlacingOrder ? null : nextStep,
  child: isPlacingOrder ? CircularProgressIndicator white : Text(label)).

=== OrderSuccessScreen ===
Scaffold: no AppBar. WillPopScope(onWillPop: return false).
Center column: Lottie order_success.json h:240,
  Text('Order Placed!', displayXL ink),
  SizedBox(h:8),
  Text('Your order #ORD-20240601-001 has been placed.', bodyMD muted center, H:32),
  SizedBox(h:8),
  Text('Estimated delivery: 3-5 business days', bodyMD primary bold),
  SizedBox(h:40),
  ElevatedButton('Track Order', fullWidth, => AppRoutes.orders),
  SizedBox(h:12),
  OutlinedButton('Continue Shopping', fullWidth, => AppRoutes.home pop all).

Generate all files completely.

MODULE 9  |  Orders List · Detail · Timeline
Order History & Tracking Module

Overview
Order history list and detail screen with a visual order tracking timeline. Orders loaded from MockDataService static orders list.

Files
lib/features/orders/
  controllers/order_controller.dart
  screens/orders_screen.dart
  screens/order_detail_screen.dart
  widgets/order_card.dart
  widgets/order_tracking_timeline.dart
  widgets/order_item_tile.dart

Detailed Prompt — Module 9
📋  PROMPT — Copy this exactly to your AI assistant
You are building MODULE 9: Orders for the BookStore Flutter app.
Data from MockDataService.orders (3 sample orders).

DESIGN SYSTEM (apply to every widget — no exceptions): Font: Google Fonts Inter (closest substitute for Airbnb Cereal VF per DESIGN.md). Colors:   - Primary/Rausch:    #FF385C  → all primary CTAs, FABs, active icons   - Canvas/Background: #FFFFFF  → scaffold, cards   - Surface Soft:      #F7F7F7  → section backgrounds, disabled fields   - Surface Strong:    #F2F2F2  → circular icon buttons   - Ink:               #222222  → all headings, primary text   - Body text:         #3F3F3F  → paragraphs, descriptions   - Muted:             #6A6A6A  → labels, captions, hints   - Hairline/Border:   #DDDDDD  → dividers, card outlines   - Error:             #C13515  → form errors Border radii:   - Cards:    BorderRadius.circular(14)   - Buttons:  BorderRadius.circular(8)   - Pills:    BorderRadius.circular(999)   - Inputs:   BorderRadius.circular(8) Spacing: xs=4, sm=8, md=12, base=16, lg=24, xl=32, xxl=48, section=64 Shadow (cards on hover): BoxShadow [     rgba(0,0,0,0.02) spread 1px blur 0,     rgba(0,0,0,0.04) 0 2px 6px,     rgba(0,0,0,0.10) 0 4px 8px   ] Buttons: height 48dp, padding H:24 V:14, font size 16, weight 500. Input fields: height 56dp, 1px #DDDDDD border, 2px #222222 on focus. Images: loaded from local assets (assets/images/). No network images. State management: GetX. No StatefulWidget — use Obx()+GetxController. Architecture: Feature-first. Every module lives in lib/features/<module>/.

=== OrderController ===
RxList<OrderModel> orders loaded from MockDataService.orders.
Also receives new orders from CheckoutController.placeOrder().
Rx<OrderModel?> selectedOrder for detail screen.
loadOrder(String id): selectedOrder = orders.firstWhere(id).

=== OrdersScreen ===
AppBar: title 'My Orders'.
Tab bar: All | Pending | Delivered — TabBar with 3 tabs, labelColor primary, unselected muted.
TabBarView: each tab filters orders by status.
Each tab: ListView of OrderCard.
Empty tab: Text('No orders here', muted center).

=== OrderCard ===
GestureDetector => orderDetail with order.id.
Container: margin H:16 V:6, padding:16, decoration: cardDecoration (radius 14, hairline border, shadow).
Row top: Text('#${order.orderNumber}', titleSM ink bold), Spacer,
  StatusChip(order.status).
SizedBox(h:8).
Row: Text('${order.items.length} item(s)', bodySM muted), Spacer,
  Text('Rs ${order.totalAmount}', titleMD ink bold).
SizedBox(h:8).
Row: Icon(calendar, 14, muted), Text(formatDate(order.orderedAt), bodySM muted).
SizedBox(h:12).
Row of up to 3 book cover images (overlap stack, radius 8, w:40 h:50).
if more than 3: +N more chip.

StatusChip: pill chip, colors by status:
  pending: #FFF3CD bg #856404 text,
  confirmed: #D4EDDA bg #155724 text,
  shipped: #CCE5FF bg #004085 text,
  delivered: surfSoft bg muted text,
  cancelled: #F8D7DA bg #721C24 text.

=== OrderDetailScreen ===
Receives order.id as Get.arguments.
AppBar: title '#${order.orderNumber}', StatusChip as action.
Body: SingleChildScrollView padding H:16.

Section 1: 'Tracking' — OrderTrackingTimeline.
Divider.
Section 2: 'Order Items' — Column of OrderItemTile.
Divider.
Section 3: 'Delivery Address' — AddressCard (label, street, city, country).
Divider.
Section 4: 'Payment' — Row [paymentIcon, Text(paymentMethod), Spacer, StatusChip(paymentStatus)].
Divider.
Section 5: PriceSummaryCard (reuse from cart module, read-only).
SizedBox(h:16).
OutlinedButton('Download Invoice', icon:download, fullWidth).

=== OrderTrackingTimeline ===
Timeline list. For each tracking step (Ordered, Confirmed, Shipped, Delivered):
  Row [
    Column [
      Circle(radius 10, bg: completed=primary, pending=hairline,
        child: if completed: Icon(check, white, 12)),
      if not last: Container(w:2, h:40, color: completed=primary, pending=hairline),
    ],
    SizedBox(w:12),
    Column [
      Text(step status, titleSM ink if active else muted),
      Text(step message, bodySM muted),
      Text(timestamp if exists, captionSM muted),
    ],
  ].
Padding: H:16.
Show all 4 steps always — mark completed ones from order.trackingHistory.

=== OrderItemTile ===
Row: Image.asset(cover, w:50, h:65, radius:8), SizedBox(w:12),
  Expanded(Column [title captionW600, qty captionSM muted, price titleSM primary]).
Padding V:8. Divider below.

Generate all files with complete Dart code.

MODULE 10  |  Profile · Edit · Addresses · Settings
Profile Module

Overview
User profile screen, edit profile, address management, and app settings (dark mode toggle placeholder, notification toggle, logout).

Files
lib/features/profile/
  controllers/profile_controller.dart
  screens/profile_screen.dart
  screens/edit_profile_screen.dart
  screens/addresses_screen.dart
  screens/add_address_screen.dart
  screens/settings_screen.dart
  widgets/profile_menu_tile.dart
  widgets/address_card.dart

Detailed Prompt — Module 10
📋  PROMPT — Copy this exactly to your AI assistant
You are building MODULE 10: Profile for the BookStore Flutter app.
Static user data from MockDataService. No real auth.

DESIGN SYSTEM (apply to every widget — no exceptions): Font: Google Fonts Inter (closest substitute for Airbnb Cereal VF per DESIGN.md). Colors:   - Primary/Rausch:    #FF385C  → all primary CTAs, FABs, active icons   - Canvas/Background: #FFFFFF  → scaffold, cards   - Surface Soft:      #F7F7F7  → section backgrounds, disabled fields   - Surface Strong:    #F2F2F2  → circular icon buttons   - Ink:               #222222  → all headings, primary text   - Body text:         #3F3F3F  → paragraphs, descriptions   - Muted:             #6A6A6A  → labels, captions, hints   - Hairline/Border:   #DDDDDD  → dividers, card outlines   - Error:             #C13515  → form errors Border radii:   - Cards:    BorderRadius.circular(14)   - Buttons:  BorderRadius.circular(8)   - Pills:    BorderRadius.circular(999)   - Inputs:   BorderRadius.circular(8) Spacing: xs=4, sm=8, md=12, base=16, lg=24, xl=32, xxl=48, section=64 Shadow (cards on hover): BoxShadow [     rgba(0,0,0,0.02) spread 1px blur 0,     rgba(0,0,0,0.04) 0 2px 6px,     rgba(0,0,0,0.10) 0 4px 8px   ] Buttons: height 48dp, padding H:24 V:14, font size 16, weight 500. Input fields: height 56dp, 1px #DDDDDD border, 2px #222222 on focus. Images: loaded from local assets (assets/images/). No network images. State management: GetX. No StatefulWidget — use Obx()+GetxController. Architecture: Feature-first. Every module lives in lib/features/<module>/.

=== ProfileController ===
Rx<UserModel> currentUser = MockDataService.users.first.obs;
RxList<AddressModel> addresses from MockDataService (2 sample).
TextEditingControllers: nameCtrl, emailCtrl, phoneCtrl, dobCtrl.
RxBool notificationsEnabled = true.obs;
void logout() => Get.offAllNamed(AppRoutes.login);
void updateProfile() { simulate update, Get.back(), show snackbar 'Profile updated' }
void addAddress(AddressModel a) => addresses.add(a);
void deleteAddress(String id) => addresses.removeWhere((a)=>a.id==id);
void setDefaultAddress(String id) { for each address set isDefault if id matches }

=== ProfileScreen ===
AppBar: title 'My Profile', actions: [IconButton settings => AppRoutes.settings].
Body: Column([
  ProfileHeader (avatar, name, email, edit button),
  SizedBox(h:16),
  ProfileMenuSection('Account') [
    ProfileMenuTile(icon:person, 'Edit Profile', => editProfile),
    ProfileMenuTile(icon:location_on, 'My Addresses', => addresses),
    ProfileMenuTile(icon:shopping_bag, 'My Orders', => orders),
    ProfileMenuTile(icon:favorite, 'Wishlist', count: wishlist.items.length, => wishlist),
  ],
  ProfileMenuSection('Support') [
    ProfileMenuTile(icon:help_outline, 'Help & FAQ'),
    ProfileMenuTile(icon:policy, 'Privacy Policy'),
    ProfileMenuTile(icon:description, 'Terms of Service'),
  ],
  ProfileMenuSection('Danger') [
    ProfileMenuTile(icon:logout, 'Sign Out', color:error, => confirmLogout dialog),
  ],
]).

=== ProfileHeader ===
Container: bg surfSoft, padding:24.
Row: Stack[
  CircleAvatar(radius:44, backgroundImage: AssetImage(user.profileImage)),
  Positioned bottom:0 right:0: CircleAvatar(radius:14, bg:primary,
    child: Icon(edit, white, 12)) — GestureDetector => editProfile,
],
SizedBox(w:16),
Column [Text(user.fullName, displaySM ink), Text(user.email, bodySM muted)].

=== ProfileMenuTile ===
ListTile: leading CircleAvatar(bg:surfSoft radius:18, child:Icon(icon, size:18, color:ink)),
  title: Text(label, bodyMD ink),
  if count!=null: trailing Badge(count),
  else: trailing Icon(chevron_right, muted),
  onTap: action.
Color override for danger items.

=== EditProfileScreen ===
AppBar: title 'Edit Profile', actions: [TextButton('Save', => updateProfile)].
Body: SingleChildScrollView, Padding H:24.
Center: Stack[CircleAvatar(radius:56, image), Positioned camera icon badge].
SizedBox(h:32).
AuthTextField for: Full Name, Email, Phone Number.
SizedBox(h:16). AuthTextField for Date of Birth (read-only, show DatePicker on tap).

=== AddressesScreen ===
AppBar: title 'My Addresses', actions: [IconButton add => addAddress].
Body: Obx(()=>ListView of AddressCard + FloatingActionButton add).

=== AddressCard ===
Container: margin H:16 V:6, padding:16, decoration cardDecoration.
Row: Icon(location_on, primary, 20), SizedBox(w:12),
  Expanded(Column [
    Row[Text(label, titleSM bold), if default: SizedBox(w:8), defaultBadge],
    Text(street, bodySM body), Text(city+country, bodySM muted),
  ]),
  PopupMenuButton([Edit, Set as Default, Delete]).

=== AddAddressScreen ===
AppBar: 'Add Address'.
Fields: Label (Home/Office/Other chips selector), Street, City, State, Postal Code, Country.
Save button => addAddress, Get.back().

=== SettingsScreen ===
AppBar: 'Settings'.
ListTile sections:
  SwitchListTile('Push Notifications', notificationsEnabled, onChanged),
  SwitchListTile('Email Notifications', ...).
  ListTile('App Version', trailing: Text('1.0.0', muted)),
  ListTile('Clear Cache', trailing: Icon(delete_outline)),

Generate all files with complete Dart code.

MODULE 11  |  Write Review · Rating · Review List
Reviews Module

Overview
Write review screen (stars + title + body), and ReviewsController that manages adding reviews to MockDataService in-memory list. Review like functionality.

Files
lib/features/reviews/
  controllers/review_controller.dart
  screens/write_review_screen.dart
  widgets/review_card.dart             ← already created in Module 5, reuse
  widgets/rating_summary_card.dart

Detailed Prompt — Module 11
📋  PROMPT — Copy this exactly to your AI assistant
You are building MODULE 11: Reviews for the BookStore Flutter app.

DESIGN SYSTEM (apply to every widget — no exceptions): Font: Google Fonts Inter (closest substitute for Airbnb Cereal VF per DESIGN.md). Colors:   - Primary/Rausch:    #FF385C  → all primary CTAs, FABs, active icons   - Canvas/Background: #FFFFFF  → scaffold, cards   - Surface Soft:      #F7F7F7  → section backgrounds, disabled fields   - Surface Strong:    #F2F2F2  → circular icon buttons   - Ink:               #222222  → all headings, primary text   - Body text:         #3F3F3F  → paragraphs, descriptions   - Muted:             #6A6A6A  → labels, captions, hints   - Hairline/Border:   #DDDDDD  → dividers, card outlines   - Error:             #C13515  → form errors Border radii:   - Cards:    BorderRadius.circular(14)   - Buttons:  BorderRadius.circular(8)   - Pills:    BorderRadius.circular(999)   - Inputs:   BorderRadius.circular(8) Spacing: xs=4, sm=8, md=12, base=16, lg=24, xl=32, xxl=48, section=64 Shadow (cards on hover): BoxShadow [     rgba(0,0,0,0.02) spread 1px blur 0,     rgba(0,0,0,0.04) 0 2px 6px,     rgba(0,0,0,0.10) 0 4px 8px   ] Buttons: height 48dp, padding H:24 V:14, font size 16, weight 500. Input fields: height 56dp, 1px #DDDDDD border, 2px #222222 on focus. Images: loaded from local assets (assets/images/). No network images. State management: GetX. No StatefulWidget — use Obx()+GetxController. Architecture: Feature-first. Every module lives in lib/features/<module>/.

=== ReviewController ===
RxMap<String, List<ReviewModel>> reviewsByBook = {}.obs;
onInit: load all reviews from MockDataService grouped by bookId.
List<ReviewModel> getReviews(String bookId) => reviewsByBook[bookId] ?? [];
void submitReview(String bookId, double rating, String title, String body) {
  final review = ReviewModel(id: UniqueKey, bookId: bookId,
    userId: 'current_user', userName: currentUser.fullName,
    userPhotoImage: currentUser.profileImage,
    rating: rating, title: title, body: body,
    isVerifiedPurchase: _checkVerified(bookId),
    likeCount: 0, createdAt: DateTime.now());
  reviewsByBook[bookId] = [...getReviews(bookId), review];
  reviewsByBook.refresh();
  Get.back(); Get.snackbar('Review submitted!', '');
}
void toggleLike(String reviewId, String bookId) {
  // Toggle like count on the review in memory
}

=== WriteReviewScreen ===
Receives bookId as Get.arguments.
AppBar: 'Write a Review'.
Body: SingleChildScrollView, Padding H:24.

Book mini-card at top: Row[Image.asset cover w:50 h:65 radius:8, SizedBox(w:12),
  Column[title titleSM, authors bodySM muted]].
Divider. SizedBox(h:16).

Star rating selector:
  Text('Your Rating', caption muted).
  SizedBox(h:8).
  FlutterRatingBar.builder(initialRating:0, minRating:1, itemCount:5,
    itemBuilder:(ctx,i)=>Icon(Icons.star, color:AppColors.starRating),
    onRatingUpdate:(r)=>ctrl.selectedRating.value=r).
  Obx(()=>Text(['','Terrible','Poor','Average','Good','Excellent'][ctrl.selectedRating.round()],
    style:bodyMD color:primary bold, center)).

SizedBox(h:24).
Text('Review Title (optional)', caption muted).
AuthTextField(hint:'Summarize your experience in one line', controller:titleCtrl).
SizedBox(h:16).
Text('Your Review', caption muted).
TextField(controller:bodyCtrl, maxLines:6, minLines:4,
  decoration: InputDecoration(hintText:'Share your thoughts about this book...',
    border: OutlineInputBorder(radius:8, color:hairline))),
SizedBox(h:24).
ElevatedButton('Submit Review', fullWidth, h:52,
  onPressed: Obx(()=>ctrl.selectedRating>0?submit:null)).

=== RatingSummaryCard ===
Used at top of Reviews tab in BookDetail.
Row: Left side — big Text(book.averageRating, style:ratingDisplay 64px ink),
  below: FlutterRatingBarIndicator, Text('${reviewCount} reviews' bodySM muted).
Right side — rating bar breakdown (5★ to 1★), each:
  Row [Text('5', captionSM), SizedBox(w:4), Expanded(LinearProgressIndicator
    value: percent, color:starRating, bg:hairline), SizedBox(w:4),
  Text(count, captionSM)].

Generate all files completely.

MODULE 12  |  Dashboard · Books CRUD · Orders · Users
Admin Module

Overview
Complete admin panel accessible via Profile → Admin (shown only if user.role=='admin'). Dashboard with summary cards and chart, books management with add/edit/delete, orders list with status update, users list.

Files
lib/features/admin/
  controllers/admin_controller.dart
  screens/admin_dashboard_screen.dart
  screens/admin_books_screen.dart
  screens/admin_book_edit_screen.dart
  screens/admin_orders_screen.dart
  screens/admin_order_detail_screen.dart
  screens/admin_users_screen.dart
  screens/admin_reviews_screen.dart
  widgets/stat_card.dart
  widgets/admin_book_tile.dart
  widgets/admin_order_tile.dart
  widgets/admin_user_tile.dart
  widgets/revenue_chart.dart

Detailed Prompt — Module 12
📋  PROMPT — Copy this exactly to your AI assistant
You are building MODULE 12: Admin Panel for the BookStore Flutter app.
Admin accessible only if user.role == 'admin'. All data from MockDataService.
Admin uses a DIFFERENT AppBar color: #0A2540 (dark navy).

DESIGN SYSTEM (apply to every widget — no exceptions): Font: Google Fonts Inter (closest substitute for Airbnb Cereal VF per DESIGN.md). Colors:   - Primary/Rausch:    #FF385C  → all primary CTAs, FABs, active icons   - Canvas/Background: #FFFFFF  → scaffold, cards   - Surface Soft:      #F7F7F7  → section backgrounds, disabled fields   - Surface Strong:    #F2F2F2  → circular icon buttons   - Ink:               #222222  → all headings, primary text   - Body text:         #3F3F3F  → paragraphs, descriptions   - Muted:             #6A6A6A  → labels, captions, hints   - Hairline/Border:   #DDDDDD  → dividers, card outlines   - Error:             #C13515  → form errors Border radii:   - Cards:    BorderRadius.circular(14)   - Buttons:  BorderRadius.circular(8)   - Pills:    BorderRadius.circular(999)   - Inputs:   BorderRadius.circular(8) Spacing: xs=4, sm=8, md=12, base=16, lg=24, xl=32, xxl=48, section=64 Shadow (cards on hover): BoxShadow [     rgba(0,0,0,0.02) spread 1px blur 0,     rgba(0,0,0,0.04) 0 2px 6px,     rgba(0,0,0,0.10) 0 4px 8px   ] Buttons: height 48dp, padding H:24 V:14, font size 16, weight 500. Input fields: height 56dp, 1px #DDDDDD border, 2px #222222 on focus. Images: loaded from local assets (assets/images/). No network images. State management: GetX. No StatefulWidget — use Obx()+GetxController. Architecture: Feature-first. Every module lives in lib/features/<module>/.
OVERRIDE: Admin AppBar backgroundColor = Color(0xFF0A2540), foreground white.

=== AdminController ===
RxList<BookModel> books from MockDataService.
RxList<OrderModel> orders from MockDataService.
RxList<UserModel> users from MockDataService.
RxList<ReviewModel> reviews from MockDataService.

Statistics (computed getters):
  int get totalBooks => books.length;
  int get totalUsers => users.length;
  int get totalOrders => orders.length;
  double get totalRevenue => orders.where(o=>o.paymentStatus=='paid')
    .fold(0.0, (s,o)=>s+o.totalAmount);
  int get pendingOrders => orders.where(o=>o.status=='pending').length;

Book CRUD:
  void addBook(BookModel b) => books.add(b);
  void updateBook(BookModel b) { int i=books.indexWhere(x=>x.id==b.id); books[i]=b; }
  void deleteBook(String id) { books.removeWhere(b=>b.id==id); show snackbar. }
  void toggleFeatured(String id) { find book, toggle isFeatured, update. }
  void toggleBestseller(String id) { same for isBestseller. }

Order management:
  void updateOrderStatus(String orderId, String newStatus) {
    update order in list, add TrackingEntry, refresh.
  }

User management:
  void toggleUserActive(String userId) { toggle isActive. }

Review management:
  void deleteReview(String reviewId) { remove from list. }

Monthly revenue data (static for chart):
  List<FlSpot> get monthlyRevenue => 12 static FlSpot values (month, revenue).

=== AdminDashboardScreen ===
AppBar: 'Admin Dashboard' bg #0A2540 white text.
Drawer: Admin navigation drawer — links to Dashboard, Books, Orders, Users, Reviews.
Body: SingleChildScrollView, Padding all:16.

Row 1 (2 per row): StatCard('Total Books', totalBooks, icon:menu_book, color:blue),
  StatCard('Total Users', totalUsers, icon:people, color:green).
Row 2: StatCard('Total Orders', totalOrders, icon:shopping_bag, color:orange),
  StatCard('Revenue', 'Rs X', icon:attach_money, color:primary).
Row 3: StatCard('Pending', pendingOrders, icon:pending, color:warning).

StatCard: Container: h:100, decoration cardDecoration, padding:16.
  Row: Expanded(Column[Text(label, captionSM muted), Text(value, displayMD ink bold)]),
  Container(radius:full, bg:color.withOpacity(0.1), p:12,
    child: Icon(icon, color:color, size:24)).

SizedBox(h:24).
Text('Monthly Revenue', displaySM). SizedBox(h:12).
RevenueChart (LineChart from fl_chart).

SizedBox(h:24).
Text('Recent Orders', displaySM). SizedBox(h:8).
Column of last 5 orders: AdminOrderTile compact.

=== RevenueChart ===
fl_chart LineChart.
LineChartData: spots from ctrl.monthlyRevenue,
  lineColor: AppColors.primary, width:2.5,
  belowBarData: BarAreaData(show:true, color: primary.withOpacity(0.1)),
  dotData: FlDotData(show:false).
leftTitles: show Rs amounts. bottomTitles: month abbreviations Jan-Dec.
Grid: horizontal lines hairline color.
Height: 220. bg white.

=== AdminBooksScreen ===
AppBar: 'Manage Books', actions: [IconButton add => adminBookEdit(null)].
Search TextField at top for filtering books.
ListView of AdminBookTile.

AdminBookTile: Row [Image.asset cover w:55 h:70 radius:8, SizedBox(w:12),
  Expanded(Column [title titleSM, authorsNames bodySM muted,
    Row [Text('Rs ${price}', caption primary), SizedBox(w:8),
    if isBestseller: badge, if isFeatured: badge, stock chip]]),
  SizedBox(w:8),
  Column [IconButton(edit, ink), IconButton(delete, error)]].
Divider. Long press: PopupMenu [Edit, Toggle Featured, Toggle Bestseller, Delete].

=== AdminBookEditScreen ===
Receives BookModel? book (null = add new).
AppBar: 'Add Book' or 'Edit Book'.
Form with fields: Title, ISBN, Description (multiline),
  Price, Discount Price (optional), Stock Quantity, Publisher, Language, Pages, Published Date.
Genre selector: MultiSelect chips.
Author selector: MultiSelect chips.
Toggles: isFeatured switch, isBestseller switch, isNewArrival switch.
Cover Image: Row [Container w:100 h:130 border dashed hairline radius:8
  (show existing image or + Add Image placeholder), ElevatedButton('Choose Image')].
Note: image picker returns local asset path from a predefined list of book assets.
Save button: calls addBook or updateBook, Get.back().

=== AdminOrdersScreen ===
AppBar: 'Manage Orders'.
Tab bar: All | Pending | Confirmed | Shipped | Delivered | Cancelled.
Each tab: ListView of AdminOrderTile.

AdminOrderTile: Container card. Row [
  Column [Text(orderNumber, titleSM bold), Text(userName, bodySM muted),
    Text(date, captionSM muted)],
  Spacer,
  Column [StatusChip(status), SizedBox(h:4), Text('Rs ${totalAmount}', titleSM primary bold)].
] Tap => adminOrderDetail.

AdminOrderDetailScreen: same as user OrderDetailScreen PLUS
  'Update Status' button at bottom => show dialog with RadioList of statuses.
  Confirm => ctrl.updateOrderStatus(id, newStatus).

=== AdminUsersScreen ===
AppBar: 'Manage Users'.
ListView of AdminUserTile.
AdminUserTile: ListTile:
  leading: CircleAvatar(image:AssetImage(user.profileImage), radius:22),
  title: Text(user.fullName, titleSM),
  subtitle: Text(user.email, bodySM muted),
  trailing: Row [
    Chip(user.role, bg: role=admin?primary:surfSoft, textColor),
    SizedBox(w:8),
    Obx(()=>Switch(value:user.isActive, onChanged:toggleActive, activeColor:primary)),
  ].

=== AdminReviewsScreen ===
AppBar: 'Manage Reviews'.
ListView of ReviewCard (reuse from Module 5) with extra delete icon trailing.
Delete: show confirmation dialog => ctrl.deleteReview(id).

=== Admin Drawer ===
Drawer bg: Color(0xFF0A2540).
DrawerHeader: BookStore logo + 'Admin Panel' in white.
ListTile items: Dashboard, Books, Orders, Users, Reviews, Divider, Back to Store.
ListTile text: white, icons: white, selectedTile: primary.withOpacity(0.2).

Generate ALL admin files with complete Dart code. No placeholder implementations.

Integration Checklist (After All Modules)
After completing all 12 modules, verify the following:
Routing
•	All GetPages in app_pages.dart point to real Screen classes (not placeholders)
•	Every Get.toNamed / Get.offNamed uses AppRoutes constants — no hardcoded strings
•	Back navigation works correctly on all screens
Global Controllers
•	CartController registered in InitialBinding — accessible everywhere via Get.find()
•	WishlistController registered in InitialBinding
•	OrderController registered in InitialBinding
Design Consistency
•	All screens use AppColors, AppTextStyles, AppSpacing — no hardcoded Color/TextStyle values
•	Every button height 48dp, radius 8
•	Every card radius 14, hairline border 1px
•	Google Fonts Inter applied globally via ThemeData
Static Data
•	MockDataService has 20 books, 6 authors, 8 genres, 15 reviews, 3 orders, 5 users
•	All local image paths correctly reference assets/images/...
•	pubspec.yaml declares all asset folders
Phase 2 Ready
•	All mock service calls are isolated in MockDataService — easy to swap for Firebase
•	Models are clean (no Firebase-specific code in models yet)
•	Repository pattern ready: each feature has a clear data access boundary

Phase 2 Preview — Firebase Integration
After Phase 1 is complete and tested, Phase 2 replaces MockDataService with real Firebase. Only the Data layer changes — Screens and Controllers stay the same.
•	Firebase Auth replaces AuthController mock login
•	Firestore replaces MockDataService static lists
•	Firebase Storage replaces local assets for book covers and profile images
•	FCM replaces static order success snackbar
•	Cloud Functions handle coupon validation and review rating updates

End of Document — BookStore Flutter Module-Wise Prompt Guide
