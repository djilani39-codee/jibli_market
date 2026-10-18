# Graph Report - market  (2026-10-14)

## Corpus Check
- 330 files · ~396,524 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 70 file(s) not represented in the graph (top: (none) 12, .xml 9, .plist 8)

## Summary
- 2114 nodes · 3549 edges · 149 communities (116 shown, 33 thin omitted)
- Extraction: 99% EXTRACTED · 1% INFERRED · 0% AMBIGUOUS · INFERRED: 28 edges (avg confidence: 0.84)
- Token cost: 40,807 input · 0 output

## Community Hubs (Navigation)
- iOS Runner & Plugins
- Product Screen & Cart Add
- Generated DI Registrations
- Push Notifications (FCM)
- Cart Checkout Screen
- Wheel of Luck Screen
- Market Bloc (Legacy)
- Product/Settings Remote Sources
- Linux Plugin Registrant
- Exceptions Union (freezed)
- User & Wheel Models
- Market Model & UI Helpers
- Paged State
- Dio Custom Interceptor
- Auth & Category Services
- Offer Bloc (Legacy)
- Order Model
- Exception Variants (generated)
- Address/Category Remote Sources
- Market Model Fields
- Market Categories Sliver List
- DI Module & Locator
- Product & Category Models
- Order History Cubit/VM
- Cart Utils (Hive)
- GoRouter Routes
- Order Tile UI
- Location Bloc
- Product Order Bloc
- Discount Bloc (Legacy)
- App Theme
- Dotted Line Widget
- Auth Local Data Source
- API Service & Error Handler
- Tap Effect Widget
- Order Bloc (Legacy)
- Onboarding Indicator
- Cart Icon & Profile Tab
- Market Category Remote Source
- Categories List Widget
- Signup & Toast Dialogs
- Auth Repository (Legacy)
- Discount Repository
- Location Controller & Delivery
- Sticky Header Category Section
- Market Category Model
- Edit Profile Screen
- Complete Phone Screen
- Markets List View
- BaseState Cubit Pattern
- Windows Win32 Window
- Windows Flutter Window
- OTP Verification View
- Settings Bloc (Legacy)
- Cart Bloc (Legacy)
- Option Model
- Order Remote Source & Repo
- Delivery Cost Remote Source
- Media Model
- Market Details View
- Product Order Model
- Theme Cubit (Hydrated)
- Discount Local Storage
- Delivery Fee Bloc
- Error State Widget
- Project Docs & Config
- App Root Widget
- Category Bloc (Legacy)
- Category Model
- Main/Profile View States
- Order Service
- Windows Entry Point
- Icon Button Widget
- Auth Events
- Misc Widgets
- Responsive Page
- Text Styles
- Address Model
- Login View
- Legacy Exceptions
- UI Constants & Toasts
- Splash Screen
- Parallax Flow Delegate
- Option Group Model
- Delivery Cost Service
- Roll Button
- Win32 Window Class
- Web Manifest
- Location Controller Math
- Add Order Request
- Auth Remote Source
- Storage Keys
- Delivery Price Model
- Favorite Model
- Win32 DPI Helpers
- Theme Style
- Sticky Header Colors
- Custom Clippers
- Windows Plugin Registrant
- Color Palette
- Failure Model
- Market Hours Model
- Market Tile
- Offers Slider
- Alignment Selector
- Loading Widget
- Theme Extensions
- Reward/Gift Model
- Auth Data Source (Hive)
- Address Service
- Login Request
- Simple Page & Cart Total
- Payment Model
- App Config
- API URLs
- Push Notification Model
- Order Status Model
- Win32 Point
- Win32 Size
- Android MainActivity
- Exception Handler
- Jibli Logo Files
- Jibli Logo Variants
- Wheel Graphics
- Splash Images
- graphify Rules
- Progress Painter
- Locale Data Keys
- Google Icon
- Background Image
- Background Photo
- Promo Image
- Launcher Icon Copy
- Launcher Icon
- Markets Banner
- Orders Banner
- README

## God Nodes (most connected - your core abstractions)
1. `_` - 27 edges
2. `Win32Window` - 21 edges
3. `PagedState` - 15 edges
4. `AuthUtils` - 14 edges
5. `DiscountBloc` - 13 edges
6. `BaseState` - 12 edges
7. `SendOtpViewModel` - 12 edges
8. `UpdateProfileVM` - 12 edges
9. `LocalDataSource` - 11 edges
10. `Market` - 11 edges

## Surprising Connections (you probably didn't know these)
- `wWinMain()` --calls--> `CreateAndAttachConsole()`  [INFERRED]
  windows/runner/main.cpp → windows/runner/utils.cpp
- `market pubspec (v4.8.18+104)` --conceptually_related_to--> `Jibli Market (JibliMarketApp)`  [INFERRED]
  pubspec.yaml → CLAUDE.md
- `market pubspec (v4.8.18+104)` --references--> `easy_localization (ar/en/fr, RTL)`  [INFERRED]
  pubspec.yaml → CLAUDE.md
- `market pubspec (v4.8.18+104)` --references--> `FCM + local notifications`  [INFERRED]
  pubspec.yaml → CLAUDE.md
- `graphify skill trigger` --references--> `graphify knowledge graph rules`  [EXTRACTED]
  .claude/CLAUDE.md → CLAUDE.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Jibli app core architecture** — claude_md_current_data_state_stack, claude_md_di_get_it_injectable, claude_md_go_router_routing, claude_md_auth_session [INFERRED 0.75]
- **Jibli brand logo variants** — assets_img_logo_logo, assets_img_logo_red_bg_logo, assets_img_jibli_logo_11kb_logo, assets_img_ic_launcher_icon [INFERRED 0.75]

## Communities (149 total, 33 thin omitted)

### Community 0 - "iOS Runner & Plugins"
Cohesion: 0.05
Nodes (25): Cocoa, device_info_plus, firebase_core, firebase_messaging, Flutter, flutter_local_notifications, flutter_secure_storage_macos, FlutterMacOS (+17 more)

### Community 1 - "Product Screen & Cart Add"
Cohesion: 0.05
Nodes (31): build, addProductToCart, build, _buildCartButton, _buildDescriptionSection, _buildOptionItem, _buildOptionsSection, createState (+23 more)

### Community 2 - "Generated DI Registrations"
Cohesion: 0.06
Nodes (20): _, GetItInjectableX, init, AuthUtils, CartUtils, _box, clear, init (+12 more)

### Community 3 - "Push Notifications (FCM)"
Cohesion: 0.07
Nodes (20): controller, firebaseMessagingBackgroundHandler, init, initEasyLocation, initializeApp, initTranslation, loadTranslations, NotificationSetUp (+12 more)

### Community 4 - "Cart Checkout Screen"
Cohesion: 0.06
Nodes (30): addOrderVm, args, build, _buildAddressSection, _buildCouponSection, _buildLoadedSection, _buildNoteSection, buildProductPriceText (+22 more)

### Community 5 - "Wheel of Luck Screen"
Cohesion: 0.07
Nodes (16): build, colors, _controllerCenter, drawStar, _getMessageFromIndex, giftIndex, _saveRewards, _showDialog (+8 more)

### Community 6 - "Market Bloc (Legacy)"
Cohesion: 0.12
Nodes (21): MarketBloc, _marketRepository, _categoryRepository, MarketCategoryBloc, ResponseMarketCategory, copyWith, error, MarketError (+13 more)

### Community 7 - "Product/Settings Remote Sources"
Cohesion: 0.08
Nodes (16): ProductRemoteDataSource, _client, getSettings, SettingsRemoteDataSource, _categoryRemoteDataSource, CategoryRepository, getCategoriesOfMarket, _productsRemoteDataSource (+8 more)

### Community 8 - "Linux Plugin Registrant"
Cohesion: 0.09
Nodes (13): fl_register_plugins(), main(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 9 - "Exceptions Union (freezed)"
Cohesion: 0.09
Nodes (26): invalidCode, invalidConfirmationCode, invalidInput, locationServiceNotEnabled, packageDenied, phoneInvalid, unAuthorized, _ (+18 more)

### Community 10 - "User & Wheel Models"
Cohesion: 0.07
Nodes (27): address, apiToken, code, copyWith, Deserialize, email, fromJson, id (+19 more)

### Community 11 - "Market Model & UI Helpers"
Cohesion: 0.07
Nodes (16): SizeHelper, Market, backgroundColor, categories, collapsedHeight, context, expandedHeight, FAppBar (+8 more)

### Community 12 - "Paged State"
Cohesion: 0.12
Nodes (26): empty, error, initial, lastPageLoaded, loading, loadingMore, newPageError, _Empty (+18 more)

### Community 13 - "Dio Custom Interceptor"
Cohesion: 0.08
Nodes (15): CustomInterceptor, onError, onRequest, onResponse, build, build, createState, dispose (+7 more)

### Community 14 - "Auth & Category Services"
Cohesion: 0.07
Nodes (21): dio, fromJson, loginService, loginWithAppleService, result, sendOtpService, signUpService, updateProfileService (+13 more)

### Community 15 - "Offer Bloc (Legacy)"
Cohesion: 0.13
Nodes (20): OfferBloc, _productRepository, ProductBloc, _productRepository, ProductRepository, copyWith, GetAllOffers, OfferEvent (+12 more)

### Community 16 - "Order Model"
Cohesion: 0.07
Nodes (22): active, clientHint, data, date, dateTime, deliveryAddress, deliveryFee, fromJSON (+14 more)

### Community 17 - "Exception Variants (generated)"
Cohesion: 0.11
Nodes (25): InvalidCode, InvalidConfirmationCode, PackageDenied, PhoneInvalid, _unAuthorized, InvalidCode, InvalidConfirmationCode, _invalidInput (+17 more)

### Community 18 - "Address/Category Remote Sources"
Cohesion: 0.10
Nodes (16): addAddress, AddressRemoteDataSource, client, getUserAddresses, CategoryRemoteDataSource, _client, getCategories, _client (+8 more)

### Community 19 - "Market Model Fields"
Cohesion: 0.08
Nodes (23): address, addressAr, addressEn, closed, deliveryFee, description, distance, _extractDescription (+15 more)

### Community 20 - "Market Categories Sliver List"
Cohesion: 0.08
Nodes (22): animateAndScrollTo, buildAppBar, buildBody, buildCategoryItem, buildSliverScrollView, categories, collapsedHeight, createState (+14 more)

### Community 21 - "DI Module & Locator"
Cohesion: 0.09
Nodes (10): box, configureDependencies, dio, flutterSecureStorage, internetConnectionChecker, localDataSource, prettryLogger, RegisterModule (+2 more)

### Community 22 - "Product & Category Models"
Cohesion: 0.08
Nodes (22): category, copyWith, _currentLangCode, deliverable, description, descriptionAr, descriptionEn, discountPrice (+14 more)

### Community 23 - "Order History Cubit/VM"
Cohesion: 0.10
Nodes (11): HistoryOrderVm, build, _buildErrorWidget, _buildLoadingWidget, _buildOrdersList, createState, HistoryOrderViews, _HistoryOrderViewsState (+3 more)

### Community 24 - "Cart Utils (Hive)"
Cohesion: 0.08
Nodes (21): addOption, addProduct, clearCart, count, decreaseQuantity, getProduct, increaseQuantity, isEmpty (+13 more)

### Community 25 - "GoRouter Routes"
Cohesion: 0.09
Nodes (6): _buildPage, name, path, rootNavigatorKey, router, Routes

### Community 26 - "Order Tile UI"
Cohesion: 0.09
Nodes (17): OrderM, boxColor, build, _controller, createState, dispose, _getDateString, _getOptionsPrice (+9 more)

### Community 27 - "Location Bloc"
Cohesion: 0.14
Nodes (18): checkPermission, _deliveryCostRemoteDataSource, distanceBetween, getCurrentAddress, getDeliveryPrice, LocationBloc, market, permission (+10 more)

### Community 28 - "Product Order Bloc"
Cohesion: 0.17
Nodes (20): product, isOptionSelected, _optionPrice, ProductOrderBloc, product, options, price, quantity (+12 more)

### Community 29 - "Discount Bloc (Legacy)"
Cohesion: 0.20
Nodes (18): DiscountBloc, _discountRepository, points, reward, points, reward, _buildProductOrderSection, copyWith (+10 more)

### Community 30 - "App Theme"
Cohesion: 0.09
Nodes (19): AppTheme, black, cupertinoLightTheme, discountColor, grey, grey2, grey3, grey5 (+11 more)

### Community 31 - "Dotted Line Widget"
Cohesion: 0.10
Nodes (19): build, _buildDash, _buildDashGap, _calculateDashAndDashGapCount, _calculateGradientColor, dashColor, dashGapColor, dashGapGradient (+11 more)

### Community 32 - "Auth Local Data Source"
Cohesion: 0.10
Nodes (17): AuthLocalDataSource, getGoogleId, getSignedUser, isLogged, removeSignedUser, saveGoogleId, saveSignedUser, _secureStorage (+9 more)

### Community 33 - "API Service & Error Handler"
Cohesion: 0.10
Nodes (14): ErrorHandler, invalidCode, invalidConfirmationCode, invalidInput, locationServiceNotEnabled, packageDenied, phoneInvalid, unAuthorized (+6 more)

### Community 34 - "Tap Effect Widget"
Cohesion: 0.10
Nodes (19): animation, animation2, behavior, build, buildChild, child, controller, createState (+11 more)

### Community 35 - "Order Bloc (Legacy)"
Cohesion: 0.19
Nodes (17): applyCoupon, OrderBloc, _orderRepository, address, copyWith, deliveryFee, msg, note (+9 more)

### Community 36 - "Onboarding Indicator"
Cohesion: 0.11
Nodes (16): AnimatedIndicator, _AnimatedIndicatorState, animation, build, callback, color, controller, createState (+8 more)

### Community 37 - "Cart Icon & Profile Tab"
Cohesion: 0.13
Nodes (4): createState, build, offer, OfferTile

### Community 38 - "Market Category Remote Source"
Cohesion: 0.11
Nodes (11): _client, getCategories, MarketCategoryRemoteDataSource, _secureStorage, getMarketCategories, _marketCategoryRemoteDataSource, MarketCategoryRepository, phoneNumber (+3 more)

### Community 39 - "Categories List Widget"
Cohesion: 0.11
Nodes (15): _animationController, categories, createState, dispose, HomeCategoriesListWidget, _HomeCategoriesListWidgetState, initState, maxExtent (+7 more)

### Community 40 - "Signup & Toast Dialogs"
Cohesion: 0.12
Nodes (14): _buildEmptySection, _showSuccessDialog, build, createState, dispose, emailController, formKsy, googleSignInAccount (+6 more)

### Community 41 - "Auth Repository (Legacy)"
Cohesion: 0.10
Nodes (16): _authLocalDataSource, _authRemoteDataSource, AuthRepository, getSignedUser, _googleSignIn, _internetConnectionChecker, isLogged, sendOtp (+8 more)

### Community 42 - "Discount Repository"
Cohesion: 0.12
Nodes (11): MarketRemoteDataSource, deleteReward, _discountLocalDataSource, DiscountRepository, getPoints, getReward, saveReward, getAllMarkets (+3 more)

### Community 43 - "Location Controller & Delivery"
Cohesion: 0.15
Nodes (7): DeliveryInfo, LocationController, DeliveryFeeState, deliveryInfo, fetchDeliveryFee, freeDelivery, setFreeDelivery

### Community 44 - "Sticky Header Category Section"
Cohesion: 0.11
Nodes (13): build, _buildFoodImage, _buildFoodTileList, _buildPriceAndQuantitySection, _buildSectionTileHeader, category, CategorySection, _CategorySectionState (+5 more)

### Community 45 - "Market Category Model"
Cohesion: 0.11
Nodes (16): coverUrl, data, description, ErrorHelper, exceptions, fromJson, helper, id (+8 more)

### Community 46 - "Edit Profile Screen"
Cohesion: 0.11
Nodes (15): build, _buildNameField, _buildPhoneField, createState, dispose, EditProfileView, _EditProfileViewState, initialName (+7 more)

### Community 47 - "Complete Phone Screen"
Cohesion: 0.12
Nodes (15): _onSubmit, build, _buildPhoneField, CompletePhoneView, _CompletePhoneViewState, createState, dispose, initialPhone (+7 more)

### Community 48 - "Markets List View"
Cohesion: 0.13
Nodes (9): GetAllMarketsViewModel, build, _buildLoadingWidget, createState, dispose, initState, _MarketsTabState, MarketsViews (+1 more)

### Community 49 - "BaseState Cubit Pattern"
Cohesion: 0.13
Nodes (11): BaseState, BaseViewModel, copyWith, data, exception, isLoading, isSuccess, props (+3 more)

### Community 50 - "Windows Win32 Window"
Cohesion: 0.18
Nodes (5): Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 51 - "Windows Flutter Window"
Cohesion: 0.12
Nodes (4): FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_

### Community 52 - "OTP Verification View"
Cohesion: 0.13
Nodes (13): build, createState, dispose, _formKey, name, otpController, OtpView, _OtpViewState (+5 more)

### Community 53 - "Settings Bloc (Legacy)"
Cohesion: 0.18
Nodes (13): SettingsBloc, _settingsRepository, appName, fromJSON, Settings, toMap, copyWith, GetSettingsRequested (+5 more)

### Community 54 - "Cart Bloc (Legacy)"
Cohesion: 0.24
Nodes (15): CartEvent, CartState, CartStates, copyWith, OnCartUpdated, OnInitializeCart, OnProductOrderAddRequested, OnProductOrderRemoveRequested (+7 more)

### Community 55 - "Option Model"
Cohesion: 0.11
Nodes (17): checked, copyWith, description, fromJSON, hashCode, id, image, localizedName (+9 more)

### Community 56 - "Order Remote Source & Repo"
Cohesion: 0.12
Nodes (10): addOrder, _client, getOrders, getOrderStatus, OrderRemoteDataSource, addOrder, _authLocalDataSource, getOrders (+2 more)

### Community 57 - "Delivery Cost Remote Source"
Cohesion: 0.12
Nodes (16): address, _client, DeliveryCostRemoteDataSource, deliveryFee, distance, fromJson, getDeliveryCost, getDeliveryFee (+8 more)

### Community 58 - "Media Model"
Cohesion: 0.12
Nodes (15): _defaultImage, empty, fromJSON, hashCode, icon, id, Media, name (+7 more)

### Community 59 - "Market Details View"
Cohesion: 0.14
Nodes (11): GetMarketDetailsViewModel, build, _buildEmptyWidget, _buildErrorWidget, _buildLoadingWidget, createState, initState, market (+3 more)

### Community 60 - "Product Order Model"
Cohesion: 0.12
Nodes (14): copyWith, dateTime, fromJSON, getTotalPrice, id, options, price, product (+6 more)

### Community 61 - "Theme Cubit (Hydrated)"
Cohesion: 0.13
Nodes (10): darkTheme, defaultTheme, fromJson, lightTheme, setTheme, theme, ThemeCubit, _themeData (+2 more)

### Community 62 - "Discount Local Storage"
Cohesion: 0.12
Nodes (12): _androidOptions, deleteReward, DiscountStorageController, getPoints, getReward, getSpinDate, savePoints, saveReward (+4 more)

### Community 63 - "Delivery Fee Bloc"
Cohesion: 0.22
Nodes (11): address, _deliveryCostRemoteDataSource, DeliveryFeeBloc, copyWith, deliveryinfo, DeliveryState, DeliveryStates, hashCode (+3 more)

### Community 64 - "Error State Widget"
Cohesion: 0.13
Nodes (11): _base, build, buttonText, empty, _ErrorStateType, message, network, onRetry (+3 more)

### Community 65 - "Project Docs & Config"
Cohesion: 0.14
Nodes (12): Auth/session via Hive box and query-param token, build_runner codegen (freezed, injectable), DI with get_it + injectable (sl locator), go_router routing with Routes enum, Jibli Market (JibliMarketApp), easy_localization (ar/en/fr, RTL), FCM + local notifications, PHP backend API (foodwood.site/jibli) (+4 more)

### Community 66 - "App Root Widget"
Cohesion: 0.14
Nodes (7): build, CustomUpgraderMessages, findLanguageCode, JibliMarketApp, languageCode, MarketApp, message

### Community 67 - "Category Bloc (Legacy)"
Cohesion: 0.27
Nodes (10): CategoryBloc, _categoryRepository, categories, CategoryEvent, CategoryState, CategoryStates, copyWith, market (+2 more)

### Community 68 - "Category Model"
Cohesion: 0.14
Nodes (10): copyWithFoods, foods, fromJson, id, image, nam, name, nameAr (+2 more)

### Community 69 - "Main/Profile View States"
Cohesion: 0.20
Nodes (10): ProfileView, _ProfileViewState, MainView, _MainViewState, CategoriesList, _CategoriesListState, OnboardingScreen, _OnboardingScreenState (+2 more)

### Community 70 - "Order Service"
Cohesion: 0.15
Nodes (11): addOrderService, currentAddress, dio, fetchHistoryOrders, fromJSON, getOrderStatus, newOrder, orderStatus (+3 more)

### Community 72 - "Windows Entry Point"
Cohesion: 0.19
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 73 - "Icon Button Widget"
Cohesion: 0.15
Nodes (11): backgroundColor, build, buildPlatformWrapper, FIconButton, icon, iconColor, onLongPress, onPressed (+3 more)

### Community 74 - "Auth Events"
Cohesion: 0.38
Nodes (11): AuthEvent, CheckSignedUser, name, OnUpdateProfile, phone, points, SignInRequested, SignInSignUpAppleRequested (+3 more)

### Community 75 - "Misc Widgets"
Cohesion: 0.15
Nodes (11): CartIcon, ProgressButton, Slide, _Step, DecreaseButton, FoodTile, IncreaseButton, DottedLine (+3 more)

### Community 76 - "Responsive Page"
Cohesion: 0.17
Nodes (8): OnPressed, breakpoint, build, child, ResponsivePage, transformationCurve, transformDuration, width

### Community 77 - "Text Styles"
Cohesion: 0.17
Nodes (9): _baseStyle, body, bold14, caption, _fontFamily, header, postTitle, TextStyles (+1 more)

### Community 78 - "Address Model"
Cohesion: 0.17
Nodes (10): copyWith, description, id, isDefault, isUnknown, latitude, longitude, position (+2 more)

### Community 79 - "Login View"
Cohesion: 0.21
Nodes (6): build, createState, LoginView, _LoginViewState, route, LoginViewModel

### Community 80 - "Legacy Exceptions"
Cohesion: 0.27
Nodes (8): AppClosedException, CacheException, cause, ResponseException, ServerException, UserNotFoundException, Exceptions, Exceptions

### Community 81 - "UI Constants & Toasts"
Cohesion: 0.18
Nodes (4): animationDuration, kBorder, kPadding, kPaddingIns

### Community 82 - "Splash Screen"
Cohesion: 0.20
Nodes (7): build, createState, initState, mounted, route, SplashScreen, _SplashScreenState

### Community 84 - "Parallax Flow Delegate"
Cohesion: 0.18
Nodes (7): bgImageKey, getConstraintsForChild, listItemContext, paintChildren, ParallaxFlowDelegate, scrollable, shouldRepaint

### Community 85 - "Option Group Model"
Cohesion: 0.18
Nodes (9): fromJSON, hashCode, id, name, operator, OptionGroup, toJson, toMap (+1 more)

### Community 86 - "Delivery Cost Service"
Cohesion: 0.18
Nodes (6): dio, fromJson, getDeliveryFeeService, getDeliveryPricesService, parsed, response

### Community 87 - "Roll Button"
Cohesion: 0.18
Nodes (8): build, IntCallback, items, onPressed, roll, RollButton, RollButtonWithPreview, selected

### Community 88 - "Win32 Window Class"
Cohesion: 0.24
Nodes (4): Win32Window, child_content_, quit_on_close_, window_handle_

### Community 89 - "Web Manifest"
Cohesion: 0.18
Nodes (10): background_color, description, display, icons, name, orientation, prefer_related_applications, short_name (+2 more)

### Community 90 - "Location Controller Math"
Cohesion: 0.20
Nodes (5): _checkPermission, distanceBetween, getCurrentAddress, getDeliveryPrice, _toRadians

### Community 91 - "Add Order Request"
Cohesion: 0.20
Nodes (8): AddOrderRequest, address, deliveryFee, note, products, reward, serviceFee, Address

### Community 92 - "Auth Remote Source"
Cohesion: 0.20
Nodes (8): AuthRemoteDataSource, httpClient, sendOtp, signIn, signInUpApple, signUp, update, validateResponse

### Community 93 - "Storage Keys"
Cohesion: 0.20
Nodes (8): AdminPhone, date, googleId, Keys, points, reward, userSecureStorageKey, WheelPoints

### Community 94 - "Delivery Price Model"
Cohesion: 0.20
Nodes (9): delivery_max_distance, DeliveryCost, DeliveryPrice, free_delivery, from, msg_out_max_delivery, price, prices (+1 more)

### Community 95 - "Favorite Model"
Cohesion: 0.20
Nodes (7): Favorite, id, options, product, toMap, userId, Offer

### Community 97 - "Theme Style"
Cohesion: 0.22
Nodes (4): dark, light, _pageTransitionsTheme, Style

### Community 98 - "Sticky Header Colors"
Cohesion: 0.22
Nodes (3): scheme, shouldReclip, main

### Community 99 - "Custom Clippers"
Cohesion: 0.25
Nodes (6): CustomShape, getClip, position, radius, shouldReclip, TicketClipper

### Community 101 - "Color Palette"
Cohesion: 0.22
Nodes (8): blackAccentColor, blackPrimaryColor, darkAccentColor, darkBackgroundColor, darkPrimaryColor, lightAccentColor, lightBgColor, lightPrimaryColor

### Community 102 - "Failure Model"
Cohesion: 0.39
Nodes (8): AppClosed, cause, ConnectionFailure, Failure, PermissionFailure, ServerFailure, SignInFailure, StorageFailure

### Community 103 - "Market Hours Model"
Cohesion: 0.22
Nodes (8): closingHour, closingMinute, isOpen, openingHour, openingMinute, Timer, toMap, toString

### Community 104 - "Market Tile"
Cohesion: 0.22
Nodes (3): build, market, MarketItem

### Community 105 - "Offers Slider"
Cohesion: 0.25
Nodes (5): build, createState, offers, OffersSlider, _OffersSliderState

### Community 106 - "Alignment Selector"
Cohesion: 0.25
Nodes (5): AlignmentCallback, AlignmentSelector, build, onChanged, selected

### Community 107 - "Loading Widget"
Cohesion: 0.25
Nodes (4): build, color, LoadingWidget, size

### Community 108 - "Theme Extensions"
Cohesion: 0.25
Nodes (6): getDimention, height, ripple, StringHelper, takeOnly, width

### Community 109 - "Reward/Gift Model"
Cohesion: 0.25
Nodes (6): Reward, RewardType, title, toString, type, value

### Community 110 - "Auth Data Source (Hive)"
Cohesion: 0.25
Nodes (4): saveUser, saveUserData, signOut, userIsContentPhone

### Community 111 - "Address Service"
Cohesion: 0.29
Nodes (4): addAddressService, dio, fromJSON, response

### Community 112 - "Login Request"
Cohesion: 0.29
Nodes (6): email, id, LoginRequest, name, password, phone

### Community 113 - "Simple Page & Cart Total"
Cohesion: 0.29
Nodes (5): CartTotal, build, SimplePage, title, widgets

### Community 114 - "Payment Model"
Cohesion: 0.33
Nodes (5): id, method, Payment, status, toMap

### Community 116 - "API URLs"
Cohesion: 0.40
Nodes (3): apiBaseUrl, baseUrl, Url

### Community 117 - "Push Notification Model"
Cohesion: 0.50
Nodes (3): body, PushNotification, title

### Community 118 - "Order Status Model"
Cohesion: 0.50
Nodes (3): id, OrderStatus, status

### Community 119 - "Win32 Point"
Cohesion: 0.50
Nodes (3): Point, x, y

### Community 120 - "Win32 Size"
Cohesion: 0.50
Nodes (3): Size, height, width

## Knowledge Gaps
- **982 isolated node(s):** `languageCode`, `build`, `message`, `findLanguageCode`, `_categoryRepository` (+977 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1257 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **33 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `LocalDataSource` connect `Generated DI Registrations` to `Wheel of Luck Screen`, `Dio Custom Interceptor`, `Auth Data Source (Hive)`, `Auth & Category Services`, `Cart Utils (Hive)`, `GoRouter Routes`?**
  _High betweenness centrality (0.012) - this node is a cross-community bridge._
- **What connects `languageCode`, `build`, `message` to the rest of the system?**
  _982 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `iOS Runner & Plugins` be split into smaller, more focused modules?**
  _Cohesion score 0.051207729468599035 - nodes in this community are weakly interconnected._
- **Why does `_` connect `Generated DI Registrations` to `Auth Local Data Source`, `API Service & Error Handler`, `Cart Icon & Profile Tab`, `Discount Repository`, `Location Controller & Delivery`, `Auth & Category Services`, `DI Module & Locator`, `Delivery Cost Service`, `Discount Local Storage`?**
  _High betweenness centrality (0.009) - this node is a cross-community bridge._
- **Should `Product Screen & Cart Add` be split into smaller, more focused modules?**
  _Cohesion score 0.052854122621564484 - nodes in this community are weakly interconnected._
- **Why does `Offer` connect `Favorite Model` to `Product Screen & Cart Add`, `Cart Icon & Profile Tab`, `Sticky Header Category Section`, `Product Order Model`, `Address/Category Remote Sources`, `Cart Bloc (Legacy)`, `Product & Category Models`, `Product Order Bloc`?**
  _High betweenness centrality (0.009) - this node is a cross-community bridge._
- **Should `Generated DI Registrations` be split into smaller, more focused modules?**
  _Cohesion score 0.0620782726045884 - nodes in this community are weakly interconnected._