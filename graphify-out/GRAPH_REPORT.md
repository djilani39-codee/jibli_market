# Graph Report - market  (2026-11-05)

## Corpus Check
- 230 files · ~395,815 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 70 file(s) not represented in the graph (top: (none) 12, .xml 9, .plist 8)

## Summary
- 2128 nodes · 3598 edges · 143 communities (113 shown, 30 thin omitted)
- Extraction: 99% EXTRACTED · 1% INFERRED · 0% AMBIGUOUS · INFERRED: 28 edges (avg confidence: 0.84)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `a01db29d`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- GeneratedPluginRegistrant.swift
- offer_screen.dart
- main_view.dart
- core/notification.dart
- cart_screen.dart
- wheel_screen.dart
- ../../../app/locator.dart
- product_remote_datasource.dart
- my_application.cc
- core/exceptions/exceptions.dart
- lib/models/user.dart
- fap_bar.dart
- paged_state.dart
- onboarding_screen.dart
- category_service.dart
- product_bloc.dart
- order.dart
- helpers/exceptions/exceptions.dart
- auth_remote_datasource.dart
- market.dart
- categories_list.dart
- locator.dart
- product.dart
- history_orders_view.dart
- cart_Utils.dart
- router.dart
- order_tile.dart
- location_bloc.dart
- product_order_bloc.dart
- discount_bloc.dart
- theme.dart
- dotted_line.dart
- auth_local_datasource.dart
- Exceptions?
- ftap_effect.dart
- order_bloc.dart
- animated_indicator.dart
- profile_tab.dart
- marketCategory_repository.dart
- categories_list_widget.dart
- signup_view.dart
- auth_repository.dart
- package:injectable/injectable.dart
- get_delivery_fee_view_model.dart
- category_section.dart
- market_category.dart
- edit_profile.dart
- complete_phone.dart
- ../../../core/error/exceptions.dart
- base_state.dart
- win32_window.cpp
- FlutterWindow
- otp_view.dart
- settings_bloc.dart
- State
- order_repository.dart
- category_bloc.dart
- delivery_cost_remote_data_source.dart
- media.dart
- market_details_view.dart
- List
- theme_cubit.dart
- address.dart
- delivery_bloc.dart
- error_state_widget.dart
- market pubspec (v4.8.18+104)
- app.dart
- market_bloc.dart
- category.dart
- StatelessWidget
- order_service.dart
- utils.cpp
- ficon_button.dart
- auth_bloc.dart
- mbutton.dart
- responsive_page.dart
- text_styles.dart
- market_tile.dart
- login_view.dart
- Exception
- ui.dart
- splash_screen.dart
- parallax_flow_delegate.dart
- option_group.dart
- delivery_cost_service.dart
- roll_button.dart
- Win32Window
- manifest.json
- location_controller.dart
- main.dart
- theme/colors.dart
- alignment_selector.dart
- delivery_price.dart
- favorite.dart
- .MessageHandler
- style.dart
- package:flutter/material.dart
- package:market/app/theme/extension.dart
- discount_local_data_source.dart
- _
- failure.dart
- package:easy_localization/easy_localization.dart
- custom_interceptor.dart
- add_order_request.dart
- package:flutter/foundation.dart
- package:flutter_screenutil/flutter_screenutil.dart
- extension.dart
- ../../../models/market.dart
- address_remote_datasource.dart
- auth_data_source.dart
- auth_request.dart
- Point
- string
- payment.dart
- README.md
- MainActivity.kt
- Jibli Logo (copy)
- Jibli Logo
- Spin Wheel Graphic
- Splash Screen Image v2
- graphify skill trigger
- locale_data_keys.dart
- Google Sign-In Icon
- Background Image
- Background Photo
- Generated Promotional Image (May 16, 2026)
- Launcher Icon (variant)
- Jibli Launcher Icon
- Markets Banner Photo
- Orders Banner Photo
- Default Flutter README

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
- `Jibli Logo (copy)` --semantically_similar_to--> `Jibli Logo (11kb)`  [INFERRED] [semantically similar]
  assets/img/jibli_logo_11kb 1.png → assets/img/jibli_logo_11kb.png
- `Jibli Logo` --semantically_similar_to--> `Jibli Logo on Red Background`  [INFERRED] [semantically similar]
  assets/img/logo.png → assets/img/logo_red_bg.png
- `Spin Wheel Graphic` --semantically_similar_to--> `Prize Wheel Photo`  [INFERRED] [semantically similar]
  assets/img/spin_wheel.png → assets/img/wheel.jpg
- `Splash Screen Image v2` --semantically_similar_to--> `Splash Screen Image`  [INFERRED] [semantically similar]
  assets/img/splash_2.png → assets/img/splash.png

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Jibli brand logo variants** — assets_img_logo_logo, assets_img_logo_red_bg_logo, assets_img_jibli_logo_11kb_logo, assets_img_ic_launcher_icon [INFERRED 0.75]
- **Jibli app core architecture** — claude_md_current_data_state_stack, claude_md_di_get_it_injectable, claude_md_go_router_routing, claude_md_auth_session [INFERRED 0.75]

## Communities (143 total, 30 thin omitted)

### Community 0 - "GeneratedPluginRegistrant.swift"
Cohesion: 0.05
Nodes (26): Cocoa, device_info_plus, firebase_core, firebase_messaging, Flutter, flutter_local_notifications, flutter_secure_storage_macos, FlutterMacOS (+18 more)

### Community 1 - "offer_screen.dart"
Cohesion: 0.05
Nodes (31): build, addProductToCart, build, _buildCartButton, _buildDescriptionSection, _buildOptionItem, _buildOptionsSection, createState (+23 more)

### Community 2 - "main_view.dart"
Cohesion: 0.11
Nodes (10): build, createState, dispose, hasRewards, initState, launchUrl, _makePhoneCall, navigationShell (+2 more)

### Community 3 - "core/notification.dart"
Cohesion: 0.11
Nodes (14): _body, controller, firebaseMessagingBackgroundHandler, init, initEasyLocation, initializeApp, _initialized, initTranslation (+6 more)

### Community 4 - "cart_screen.dart"
Cohesion: 0.06
Nodes (32): addOrderVm, args, build, _buildAddressSection, _buildCouponSection, _buildEmptySection, _buildLoadedSection, _buildNoteSection (+24 more)

### Community 5 - "wheel_screen.dart"
Cohesion: 0.11
Nodes (9): build, colors, _controllerCenter, drawStar, _getMessageFromIndex, giftIndex, _saveRewards, _showDialog (+1 more)

### Community 6 - "../../../app/locator.dart"
Cohesion: 0.10
Nodes (11): ErrorHandler, dio, fromJson, loginService, loginWithAppleService, result, saveTokenService, sendOtpService (+3 more)

### Community 7 - "product_remote_datasource.dart"
Cohesion: 0.10
Nodes (14): CategoryRemoteDataSource, _client, getCategories, _client, getFeaturedProductsOfMarket, getOffers, getProduct, getProducts (+6 more)

### Community 8 - "my_application.cc"
Cohesion: 0.06
Nodes (14): fl_register_plugins(), main(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+6 more)

### Community 9 - "core/exceptions/exceptions.dart"
Cohesion: 0.10
Nodes (15): invalidCode, invalidConfirmationCode, invalidInput, locationServiceNotEnabled, packageDenied, phoneInvalid, unAuthorized, _ (+7 more)

### Community 10 - "lib/models/user.dart"
Cohesion: 0.06
Nodes (33): Reward, RewardType, title, toString, type, value, address, apiToken (+25 more)

### Community 11 - "fap_bar.dart"
Cohesion: 0.10
Nodes (11): SizeHelper, backgroundColor, categories, collapsedHeight, context, expandedHeight, FAppBar, isCollapsed (+3 more)

### Community 12 - "paged_state.dart"
Cohesion: 0.12
Nodes (26): empty, error, initial, lastPageLoaded, loading, loadingMore, newPageError, _Empty (+18 more)

### Community 13 - "onboarding_screen.dart"
Cohesion: 0.12
Nodes (13): build, build, createState, dispose, hero, initState, nextPage, OnboardingScreen (+5 more)

### Community 14 - "category_service.dart"
Cohesion: 0.09
Nodes (18): _box, clear, init, LocalDataSource, LocalDataSourceImpl, categories, compute, concurrency (+10 more)

### Community 15 - "product_bloc.dart"
Cohesion: 0.08
Nodes (30): _categoryRepository, MarketCategoryBloc, OfferBloc, _productRepository, ProductBloc, _productRepository, ResponseMarketCategory, categories (+22 more)

### Community 16 - "order.dart"
Cohesion: 0.07
Nodes (22): active, clientHint, data, date, dateTime, deliveryAddress, deliveryFee, fromJSON (+14 more)

### Community 17 - "helpers/exceptions/exceptions.dart"
Cohesion: 0.09
Nodes (28): invalidCode, invalidConfirmationCode, invalidInput, locationServiceNotEnabled, packageDenied, phoneInvalid, unAuthorized, _ (+20 more)

### Community 18 - "auth_remote_datasource.dart"
Cohesion: 0.20
Nodes (8): AuthRemoteDataSource, httpClient, sendOtp, signIn, signInUpApple, signUp, update, validateResponse

### Community 19 - "market.dart"
Cohesion: 0.08
Nodes (23): address, addressAr, addressEn, closed, deliveryFee, description, distance, _extractDescription (+15 more)

### Community 20 - "categories_list.dart"
Cohesion: 0.08
Nodes (22): animateAndScrollTo, buildAppBar, buildBody, buildCategoryItem, buildSliverScrollView, categories, collapsedHeight, createState (+14 more)

### Community 21 - "locator.dart"
Cohesion: 0.10
Nodes (10): box, configureDependencies, dio, flutterSecureStorage, internetConnectionChecker, localDataSource, prettryLogger, RegisterModule (+2 more)

### Community 22 - "product.dart"
Cohesion: 0.08
Nodes (22): category, copyWith, _currentLangCode, deliverable, description, descriptionAr, descriptionEn, discountPrice (+14 more)

### Community 23 - "history_orders_view.dart"
Cohesion: 0.10
Nodes (11): HistoryOrderVm, build, _buildErrorWidget, _buildLoadingWidget, _buildOrdersList, createState, HistoryOrderViews, _HistoryOrderViewsState (+3 more)

### Community 24 - "cart_Utils.dart"
Cohesion: 0.09
Nodes (21): addOption, addProduct, clearCart, count, decreaseQuantity, getProduct, increaseQuantity, isEmpty (+13 more)

### Community 25 - "router.dart"
Cohesion: 0.09
Nodes (6): _buildPage, name, path, rootNavigatorKey, router, Routes

### Community 26 - "order_tile.dart"
Cohesion: 0.07
Nodes (32): OrderM, boxColor, build, _controller, createState, dispose, _getDateString, _getOptionsPrice (+24 more)

### Community 27 - "location_bloc.dart"
Cohesion: 0.13
Nodes (18): checkPermission, _deliveryCostRemoteDataSource, distanceBetween, getCurrentAddress, getDeliveryPrice, LocationBloc, market, permission (+10 more)

### Community 28 - "product_order_bloc.dart"
Cohesion: 0.08
Nodes (37): product, isOptionSelected, _optionPrice, ProductOrderBloc, product, options, price, quantity (+29 more)

### Community 29 - "discount_bloc.dart"
Cohesion: 0.19
Nodes (19): DiscountBloc, _discountRepository, points, reward, points, reward, DiscountRepository, _buildProductOrderSection (+11 more)

### Community 30 - "theme.dart"
Cohesion: 0.09
Nodes (19): AppTheme, black, cupertinoLightTheme, discountColor, grey, grey2, grey3, grey5 (+11 more)

### Community 31 - "dotted_line.dart"
Cohesion: 0.10
Nodes (19): build, _buildDash, _buildDashGap, _calculateDashAndDashGapCount, _calculateGradientColor, dashColor, dashGapColor, dashGapGradient (+11 more)

### Community 32 - "auth_local_datasource.dart"
Cohesion: 0.11
Nodes (16): AuthLocalDataSource, getGoogleId, getSignedUser, isLogged, removeSignedUser, saveGoogleId, saveSignedUser, _secureStorage (+8 more)

### Community 33 - "Exceptions?"
Cohesion: 0.12
Nodes (23): InvalidCode, InvalidConfirmationCode, _invalidInput, LocationServiceNotEnabled, PackageDenied, PhoneInvalid, _unAuthorized, _ (+15 more)

### Community 34 - "ftap_effect.dart"
Cohesion: 0.10
Nodes (19): animation, animation2, behavior, build, buildChild, child, controller, createState (+11 more)

### Community 35 - "order_bloc.dart"
Cohesion: 0.19
Nodes (17): applyCoupon, OrderBloc, _orderRepository, address, copyWith, deliveryFee, msg, note (+9 more)

### Community 36 - "animated_indicator.dart"
Cohesion: 0.11
Nodes (15): animation, build, callback, color, controller, createState, dispose, _drawArc (+7 more)

### Community 37 - "profile_tab.dart"
Cohesion: 0.12
Nodes (5): CartIcon, createState, build, offer, OfferTile

### Community 38 - "marketCategory_repository.dart"
Cohesion: 0.09
Nodes (11): _client, getCategories, MarketCategoryRemoteDataSource, _secureStorage, getMarketCategories, _marketCategoryRemoteDataSource, MarketCategoryRepository, phoneNumber (+3 more)

### Community 39 - "categories_list_widget.dart"
Cohesion: 0.07
Nodes (20): GetAllMarketsViewModel, build, _buildLoadingWidget, createState, dispose, initState, _animationController, build (+12 more)

### Community 40 - "signup_view.dart"
Cohesion: 0.14
Nodes (12): build, createState, dispose, emailController, formKsy, googleSignInAccount, initState, _nameController (+4 more)

### Community 41 - "auth_repository.dart"
Cohesion: 0.10
Nodes (16): _authLocalDataSource, _authRemoteDataSource, AuthRepository, getSignedUser, _googleSignIn, _internetConnectionChecker, isLogged, sendOtp (+8 more)

### Community 42 - "package:injectable/injectable.dart"
Cohesion: 0.14
Nodes (8): DiscountLocalDataSource, deleteReward, _discountLocalDataSource, getPoints, getReward, saveReward, Constants, fortuneValues

### Community 43 - "get_delivery_fee_view_model.dart"
Cohesion: 0.15
Nodes (7): DeliveryInfo, LocationController, DeliveryFeeState, deliveryInfo, fetchDeliveryFee, freeDelivery, setFreeDelivery

### Community 44 - "category_section.dart"
Cohesion: 0.12
Nodes (11): build, _buildFoodImage, _buildFoodTileList, _buildPriceAndQuantitySection, _buildSectionTileHeader, category, createState, food (+3 more)

### Community 45 - "market_category.dart"
Cohesion: 0.11
Nodes (16): coverUrl, data, description, ErrorHelper, exceptions, fromJson, helper, id (+8 more)

### Community 46 - "edit_profile.dart"
Cohesion: 0.11
Nodes (15): build, _buildNameField, _buildPhoneField, createState, dispose, EditProfileView, _EditProfileViewState, initialName (+7 more)

### Community 47 - "complete_phone.dart"
Cohesion: 0.14
Nodes (14): build, _buildPhoneField, CompletePhoneView, _CompletePhoneViewState, createState, dispose, initialPhone, initState (+6 more)

### Community 48 - "../../../core/error/exceptions.dart"
Cohesion: 0.12
Nodes (12): _client, getSettings, SettingsRemoteDataSource, getFeaturedProductsOfMarket, getOffersList, getProduct, getProductsOfMarket, ProductRepository (+4 more)

### Community 49 - "base_state.dart"
Cohesion: 0.13
Nodes (11): BaseState, BaseViewModel, copyWith, data, exception, isLoading, isSuccess, props (+3 more)

### Community 50 - "win32_window.cpp"
Cohesion: 0.20
Nodes (5): Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 51 - "FlutterWindow"
Cohesion: 0.12
Nodes (4): FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_

### Community 52 - "otp_view.dart"
Cohesion: 0.13
Nodes (13): _onSubmit, build, createState, dispose, _formKey, name, otpController, OtpView (+5 more)

### Community 53 - "settings_bloc.dart"
Cohesion: 0.18
Nodes (13): SettingsBloc, _settingsRepository, appName, fromJSON, Settings, toMap, copyWith, GetSettingsRequested (+5 more)

### Community 54 - "State"
Cohesion: 0.12
Nodes (18): ProfileView, _ProfileViewState, MainView, _MainViewState, CategoriesList, _CategoriesListState, _MarketsTabState, MarketsViews (+10 more)

### Community 55 - "order_repository.dart"
Cohesion: 0.12
Nodes (10): addOrder, _client, getOrders, getOrderStatus, OrderRemoteDataSource, addOrder, _authLocalDataSource, getOrders (+2 more)

### Community 56 - "category_bloc.dart"
Cohesion: 0.27
Nodes (10): CategoryBloc, _categoryRepository, categories, CategoryEvent, CategoryState, CategoryStates, copyWith, market (+2 more)

### Community 57 - "delivery_cost_remote_data_source.dart"
Cohesion: 0.12
Nodes (16): address, _client, DeliveryCostRemoteDataSource, deliveryFee, distance, fromJson, getDeliveryCost, getDeliveryFee (+8 more)

### Community 58 - "media.dart"
Cohesion: 0.12
Nodes (14): _defaultImage, empty, fromJSON, hashCode, icon, id, name, operator (+6 more)

### Community 59 - "market_details_view.dart"
Cohesion: 0.14
Nodes (11): GetMarketDetailsViewModel, build, _buildEmptyWidget, _buildErrorWidget, _buildLoadingWidget, createState, initState, market (+3 more)

### Community 60 - "List"
Cohesion: 0.12
Nodes (15): CartTotal, copyWith, dateTime, fromJSON, getTotalPrice, id, options, price (+7 more)

### Community 61 - "theme_cubit.dart"
Cohesion: 0.07
Nodes (20): darkTheme, defaultTheme, fromJson, lightTheme, setTheme, theme, ThemeCubit, _themeData (+12 more)

### Community 62 - "address.dart"
Cohesion: 0.15
Nodes (10): copyWith, description, id, isDefault, isUnknown, latitude, longitude, position (+2 more)

### Community 63 - "delivery_bloc.dart"
Cohesion: 0.24
Nodes (11): address, _deliveryCostRemoteDataSource, DeliveryFeeBloc, copyWith, deliveryinfo, DeliveryState, DeliveryStates, hashCode (+3 more)

### Community 64 - "error_state_widget.dart"
Cohesion: 0.14
Nodes (10): _base, build, buttonText, empty, _ErrorStateType, message, network, onRetry (+2 more)

### Community 65 - "market pubspec (v4.8.18+104)"
Cohesion: 0.14
Nodes (12): Auth/session via Hive box and query-param token, build_runner codegen (freezed, injectable), DI with get_it + injectable (sl locator), go_router routing with Routes enum, Jibli Market (JibliMarketApp), easy_localization (ar/en/fr, RTL), FCM + local notifications, PHP backend API (foodwood.site/jibli) (+4 more)

### Community 66 - "app.dart"
Cohesion: 0.14
Nodes (7): build, CustomUpgraderMessages, findLanguageCode, JibliMarketApp, languageCode, MarketApp, message

### Community 67 - "market_bloc.dart"
Cohesion: 0.32
Nodes (10): MarketBloc, _marketRepository, copyWith, error, MarketError, MarketEvent, MarketLoading, markets (+2 more)

### Community 68 - "category.dart"
Cohesion: 0.13
Nodes (11): copyWithFoods, foods, fromJson, id, image, nam, name, nameAr (+3 more)

### Community 69 - "StatelessWidget"
Cohesion: 0.13
Nodes (13): ProgressButton, Slide, _Step, UtilsStateWidget, DecreaseButton, FoodTile, IncreaseButton, DottedLine (+5 more)

### Community 70 - "order_service.dart"
Cohesion: 0.11
Nodes (15): addAddressService, dio, fromJSON, response, addOrderService, currentAddress, dio, fetchHistoryOrders (+7 more)

### Community 72 - "utils.cpp"
Cohesion: 0.17
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 73 - "ficon_button.dart"
Cohesion: 0.15
Nodes (11): backgroundColor, build, buildPlatformWrapper, FIconButton, icon, iconColor, onLongPress, onPressed (+3 more)

### Community 74 - "auth_bloc.dart"
Cohesion: 0.38
Nodes (11): AuthEvent, CheckSignedUser, name, OnUpdateProfile, phone, points, SignInRequested, SignInSignUpAppleRequested (+3 more)

### Community 75 - "mbutton.dart"
Cohesion: 0.18
Nodes (7): activated, bordered, build, leading, onTap, text, width

### Community 76 - "responsive_page.dart"
Cohesion: 0.17
Nodes (8): OnPressed, breakpoint, build, child, ResponsivePage, transformationCurve, transformDuration, width

### Community 77 - "text_styles.dart"
Cohesion: 0.12
Nodes (12): _baseStyle, body, bold14, caption, _fontFamily, header, postTitle, TextStyles (+4 more)

### Community 78 - "market_tile.dart"
Cohesion: 0.13
Nodes (8): Market, build, market, MarketItem, build, context, HeaderClip, market

### Community 79 - "login_view.dart"
Cohesion: 0.18
Nodes (7): build, createState, LoginView, _LoginViewState, route, token, LoginViewModel

### Community 80 - "Exception"
Cohesion: 0.27
Nodes (8): AppClosedException, CacheException, cause, ResponseException, ServerException, UserNotFoundException, Exceptions, Exceptions

### Community 81 - "ui.dart"
Cohesion: 0.18
Nodes (4): animationDuration, kBorder, kPadding, kPaddingIns

### Community 82 - "splash_screen.dart"
Cohesion: 0.20
Nodes (7): build, createState, initState, mounted, route, SplashScreen, _SplashScreenState

### Community 84 - "parallax_flow_delegate.dart"
Cohesion: 0.18
Nodes (7): bgImageKey, getConstraintsForChild, listItemContext, paintChildren, ParallaxFlowDelegate, scrollable, shouldRepaint

### Community 85 - "option_group.dart"
Cohesion: 0.18
Nodes (9): fromJSON, hashCode, id, name, operator, OptionGroup, toJson, toMap (+1 more)

### Community 86 - "delivery_cost_service.dart"
Cohesion: 0.18
Nodes (6): dio, fromJson, getDeliveryFeeService, getDeliveryPricesService, parsed, response

### Community 87 - "roll_button.dart"
Cohesion: 0.18
Nodes (8): build, IntCallback, items, onPressed, roll, RollButton, RollButtonWithPreview, selected

### Community 88 - "Win32Window"
Cohesion: 0.19
Nodes (4): Win32Window, child_content_, quit_on_close_, window_handle_

### Community 89 - "manifest.json"
Cohesion: 0.18
Nodes (10): background_color, description, display, icons, name, orientation, prefer_related_applications, short_name (+2 more)

### Community 90 - "location_controller.dart"
Cohesion: 0.20
Nodes (5): _checkPermission, distanceBetween, getCurrentAddress, getDeliveryPrice, _toRadians

### Community 91 - "main.dart"
Cohesion: 0.15
Nodes (5): configureDependencies, initializeApp, main, setPreferredOrientations, widgetsBinding

### Community 92 - "theme/colors.dart"
Cohesion: 0.22
Nodes (8): blackAccentColor, blackPrimaryColor, darkAccentColor, darkBackgroundColor, darkPrimaryColor, lightAccentColor, lightBgColor, lightPrimaryColor

### Community 93 - "alignment_selector.dart"
Cohesion: 0.25
Nodes (5): AlignmentCallback, AlignmentSelector, build, onChanged, selected

### Community 94 - "delivery_price.dart"
Cohesion: 0.20
Nodes (9): delivery_max_distance, DeliveryCost, DeliveryPrice, free_delivery, from, msg_out_max_delivery, price, prices (+1 more)

### Community 95 - "favorite.dart"
Cohesion: 0.20
Nodes (7): Favorite, id, options, product, toMap, userId, Offer

### Community 97 - "style.dart"
Cohesion: 0.22
Nodes (4): dark, light, _pageTransitionsTheme, Style

### Community 98 - "package:flutter/material.dart"
Cohesion: 0.10
Nodes (11): scheme, CustomShape, shouldReclip, build, ErrorScreen, getClip, position, radius (+3 more)

### Community 99 - "package:market/app/theme/extension.dart"
Cohesion: 0.17
Nodes (4): build, createState, offers, quantityButton

### Community 100 - "discount_local_data_source.dart"
Cohesion: 0.18
Nodes (10): _androidOptions, deleteReward, DiscountStorageController, getPoints, getReward, getSpinDate, savePoints, saveReward (+2 more)

### Community 101 - "_"
Cohesion: 0.18
Nodes (5): _, GetItInjectableX, init, AuthUtils, CartUtils

### Community 102 - "failure.dart"
Cohesion: 0.39
Nodes (8): AppClosed, cause, ConnectionFailure, Failure, PermissionFailure, ServerFailure, SignInFailure, StorageFailure

### Community 103 - "package:easy_localization/easy_localization.dart"
Cohesion: 0.20
Nodes (8): closingHour, closingMinute, isOpen, openingHour, openingMinute, Timer, toMap, toString

### Community 104 - "custom_interceptor.dart"
Cohesion: 0.22
Nodes (4): CustomInterceptor, onError, onRequest, onResponse

### Community 105 - "add_order_request.dart"
Cohesion: 0.22
Nodes (7): AddOrderRequest, address, deliveryFee, note, products, reward, serviceFee

### Community 106 - "package:flutter/foundation.dart"
Cohesion: 0.22
Nodes (5): android, DefaultFirebaseOptions, ios, macos, web

### Community 107 - "package:flutter_screenutil/flutter_screenutil.dart"
Cohesion: 0.25
Nodes (4): build, color, LoadingWidget, size

### Community 108 - "extension.dart"
Cohesion: 0.25
Nodes (6): getDimention, height, ripple, StringHelper, takeOnly, width

### Community 109 - "../../../models/market.dart"
Cohesion: 0.14
Nodes (8): _client, getMarket, getMarkets, MarketRemoteDataSource, getAllMarkets, _internetConnectionChecker, _marketRemoteDataSource, MarketRepository

### Community 110 - "address_remote_datasource.dart"
Cohesion: 0.25
Nodes (5): addAddress, AddressRemoteDataSource, client, getUserAddresses, Address

### Community 111 - "auth_data_source.dart"
Cohesion: 0.25
Nodes (4): saveUser, saveUserData, signOut, userIsContentPhone

### Community 112 - "auth_request.dart"
Cohesion: 0.25
Nodes (7): email, id, LoginRequest, name, password, phone, token

### Community 113 - "Point"
Cohesion: 0.21
Nodes (6): Point, x, y, Size, height, width

### Community 114 - "string"
Cohesion: 0.22
Nodes (6): body, PushNotification, title, id, OrderStatus, status

### Community 115 - "payment.dart"
Cohesion: 0.33
Nodes (5): id, method, Payment, status, toMap

## Knowledge Gaps
- **990 isolated node(s):** `languageCode`, `build`, `message`, `findLanguageCode`, `_categoryRepository` (+985 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1269 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **30 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `.MessageHandler`, `Point`, `win32_window.cpp`, `flutter_window.h`, `FlutterWindow`?**
  _High betweenness centrality (0.023) - this node is a cross-community bridge._
- **What connects `languageCode`, `build`, `message` to the rest of the system?**
  _990 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `GeneratedPluginRegistrant.swift` be split into smaller, more focused modules?**
  _Cohesion score 0.04995374653098982 - nodes in this community are weakly interconnected._
- **Why does `build` connect `login_view.dart` to `cart_screen.dart`?**
  _High betweenness centrality (0.012) - this node is a cross-community bridge._
- **Should `offer_screen.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.052854122621564484 - nodes in this community are weakly interconnected._
- **Should `main_view.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.10526315789473684 - nodes in this community are weakly interconnected._
- **Should `core/notification.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.1111111111111111 - nodes in this community are weakly interconnected._