# Graph Report - market  (2026-11-05)

## Corpus Check
- 230 files · ~396,006 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 70 file(s) not represented in the graph (top: (none) 12, .xml 9, .plist 8)

## Summary
- 2130 nodes · 3600 edges · 146 communities (114 shown, 32 thin omitted)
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
- markets_view.dart
- category_repository.dart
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
- discount_local_data_source.dart
- Exceptions?
- ftap_effect.dart
- order_bloc.dart
- animated_indicator.dart
- ../../../app/locator.dart
- marketCategory_repository.dart
- categories_list_widget.dart
- signup_view.dart
- auth_repository.dart
- package:injectable/injectable.dart
- get_delivery_fee_view_model.dart
- category_section.dart
- package:easy_localization/easy_localization.dart
- edit_profile.dart
- complete_phone.dart
- product_screen.dart
- base_state.dart
- win32_window.cpp
- FlutterWindow
- otp_view.dart
- settings_bloc.dart
- State
- option.dart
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
- static const
- theme/colors.dart
- alignment_selector.dart
- delivery_price.dart
- favorite.dart
- .MessageHandler
- style.dart
- package:flutter/material.dart
- LocationBloc
- _
- failure.dart
- timer.dart
- cart_bloc.dart
- app_config.dart
- url.dart
- package:flutter_screenutil/flutter_screenutil.dart
- extension.dart
- ../../../models/market.dart
- ticket_clipper.dart
- gift.dart
- auth_request.dart
- Size
- string
- wheel_state.dart
- Routes.cart
- simple_page.dart
- Point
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

## Communities (146 total, 32 thin omitted)

### Community 0 - "GeneratedPluginRegistrant.swift"
Cohesion: 0.05
Nodes (26): Cocoa, device_info_plus, firebase_core, firebase_messaging, Flutter, flutter_local_notifications, flutter_secure_storage_macos, FlutterMacOS (+18 more)

### Community 1 - "offer_screen.dart"
Cohesion: 0.10
Nodes (15): addProductToCart, _buildCartButton, _buildDescriptionSection, _buildFoodImageSection, _buildOptionItem, _buildOptionsSection, _buildPriceAndQuantitySection, createState (+7 more)

### Community 2 - "main_view.dart"
Cohesion: 0.08
Nodes (17): _box, clear, init, LocalDataSource, LocalDataSourceImpl, build, createState, dispose (+9 more)

### Community 3 - "core/notification.dart"
Cohesion: 0.06
Nodes (24): _body, controller, firebaseMessagingBackgroundHandler, init, initEasyLocation, initializeApp, _initialized, initTranslation (+16 more)

### Community 4 - "cart_screen.dart"
Cohesion: 0.06
Nodes (29): addOrderVm, args, build, _buildAddressSection, _buildCouponSection, _buildEmptySection, _buildLoadedSection, _buildNoteSection (+21 more)

### Community 5 - "wheel_screen.dart"
Cohesion: 0.10
Nodes (12): build, UpdateProfileVM, build, _buildTheWheel, colors, _controllerCenter, drawStar, _getMessageFromIndex (+4 more)

### Community 6 - "markets_view.dart"
Cohesion: 0.13
Nodes (7): GetAllMarketsViewModel, build, _buildLoadingWidget, createState, dispose, initState, build

### Community 7 - "category_repository.dart"
Cohesion: 0.06
Nodes (22): CategoryRemoteDataSource, _client, getCategories, MarketRemoteDataSource, ProductRemoteDataSource, _categoryRemoteDataSource, CategoryRepository, getCategoriesOfMarket (+14 more)

### Community 8 - "my_application.cc"
Cohesion: 0.08
Nodes (13): fl_register_plugins(), main(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 9 - "core/exceptions/exceptions.dart"
Cohesion: 0.11
Nodes (15): invalidCode, invalidConfirmationCode, invalidInput, locationServiceNotEnabled, packageDenied, phoneInvalid, unAuthorized, _ (+7 more)

### Community 10 - "lib/models/user.dart"
Cohesion: 0.10
Nodes (20): address, apiToken, code, copyWith, Deserialize, email, fromJson, id (+12 more)

### Community 11 - "fap_bar.dart"
Cohesion: 0.11
Nodes (10): backgroundColor, categories, collapsedHeight, context, expandedHeight, FAppBar, isCollapsed, market (+2 more)

### Community 12 - "paged_state.dart"
Cohesion: 0.12
Nodes (26): empty, error, initial, lastPageLoaded, loading, loadingMore, newPageError, _Empty (+18 more)

### Community 13 - "onboarding_screen.dart"
Cohesion: 0.12
Nodes (11): build, build, createState, dispose, hero, initState, nextPage, onNext (+3 more)

### Community 14 - "category_service.dart"
Cohesion: 0.07
Nodes (23): dio, fromJson, loginService, loginWithAppleService, result, saveTokenService, sendOtpService, signUpService (+15 more)

### Community 15 - "product_bloc.dart"
Cohesion: 0.08
Nodes (31): _categoryRepository, MarketCategoryBloc, OfferBloc, _productRepository, ProductBloc, _productRepository, ProductRepository, ResponseMarketCategory (+23 more)

### Community 16 - "order.dart"
Cohesion: 0.07
Nodes (22): active, clientHint, data, date, dateTime, deliveryAddress, deliveryFee, fromJSON (+14 more)

### Community 17 - "helpers/exceptions/exceptions.dart"
Cohesion: 0.08
Nodes (28): invalidCode, invalidConfirmationCode, invalidInput, locationServiceNotEnabled, packageDenied, phoneInvalid, unAuthorized, _ (+20 more)

### Community 18 - "auth_remote_datasource.dart"
Cohesion: 0.07
Nodes (25): addAddress, AddressRemoteDataSource, client, getUserAddresses, AuthRemoteDataSource, httpClient, sendOtp, signIn (+17 more)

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
Cohesion: 0.09
Nodes (12): HistoryOrderVm, AddOrderVm, build, _buildErrorWidget, _buildLoadingWidget, _buildOrdersList, createState, HistoryOrderViews (+4 more)

### Community 24 - "cart_Utils.dart"
Cohesion: 0.07
Nodes (25): saveUser, saveUserData, signOut, userIsContentPhone, addOption, addProduct, clearCart, count (+17 more)

### Community 25 - "router.dart"
Cohesion: 0.06
Nodes (10): _buildPage, name, path, rootNavigatorKey, router, Routes, CustomInterceptor, onError (+2 more)

### Community 26 - "order_tile.dart"
Cohesion: 0.09
Nodes (17): OrderM, boxColor, build, _controller, createState, dispose, _getDateString, _getOptionsPrice (+9 more)

### Community 27 - "location_bloc.dart"
Cohesion: 0.13
Nodes (14): checkPermission, _deliveryCostRemoteDataSource, distanceBetween, getCurrentAddress, getDeliveryPrice, market, permission, _toRadians (+6 more)

### Community 28 - "product_order_bloc.dart"
Cohesion: 0.17
Nodes (20): product, isOptionSelected, _optionPrice, ProductOrderBloc, product, options, price, quantity (+12 more)

### Community 29 - "discount_bloc.dart"
Cohesion: 0.18
Nodes (20): DiscountBloc, _discountRepository, points, reward, points, reward, _buildProductOrderSection, CartScreen (+12 more)

### Community 30 - "theme.dart"
Cohesion: 0.09
Nodes (19): AppTheme, black, cupertinoLightTheme, discountColor, grey, grey2, grey3, grey5 (+11 more)

### Community 31 - "dotted_line.dart"
Cohesion: 0.10
Nodes (19): build, _buildDash, _buildDashGap, _calculateDashAndDashGapCount, _calculateGradientColor, dashColor, dashGapColor, dashGapGradient (+11 more)

### Community 32 - "discount_local_data_source.dart"
Cohesion: 0.08
Nodes (24): getGoogleId, getSignedUser, isLogged, removeSignedUser, saveGoogleId, saveSignedUser, _secureStorage, deleteReward (+16 more)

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

### Community 37 - "../../../app/locator.dart"
Cohesion: 0.10
Nodes (6): createState, ProfileView, _ProfileViewState, build, offer, OfferTile

### Community 38 - "marketCategory_repository.dart"
Cohesion: 0.11
Nodes (11): _client, getCategories, MarketCategoryRemoteDataSource, _secureStorage, getMarketCategories, _marketCategoryRemoteDataSource, MarketCategoryRepository, phoneNumber (+3 more)

### Community 39 - "categories_list_widget.dart"
Cohesion: 0.12
Nodes (13): _animationController, categories, createState, dispose, initState, maxExtent, minExtent, _scale (+5 more)

### Community 40 - "signup_view.dart"
Cohesion: 0.13
Nodes (12): build, createState, dispose, emailController, formKsy, googleSignInAccount, initState, _nameController (+4 more)

### Community 41 - "auth_repository.dart"
Cohesion: 0.09
Nodes (16): _authLocalDataSource, _authRemoteDataSource, AuthRepository, getSignedUser, _googleSignIn, _internetConnectionChecker, isLogged, sendOtp (+8 more)

### Community 42 - "package:injectable/injectable.dart"
Cohesion: 0.15
Nodes (8): deleteReward, _discountLocalDataSource, DiscountRepository, getPoints, getReward, saveReward, Constants, fortuneValues

### Community 43 - "get_delivery_fee_view_model.dart"
Cohesion: 0.16
Nodes (7): DeliveryInfo, LocationController, DeliveryFeeState, deliveryInfo, fetchDeliveryFee, freeDelivery, setFreeDelivery

### Community 44 - "category_section.dart"
Cohesion: 0.07
Nodes (15): build, createState, offers, build, _buildFoodImage, _buildFoodTileList, _buildPriceAndQuantitySection, _buildSectionTileHeader (+7 more)

### Community 45 - "package:easy_localization/easy_localization.dart"
Cohesion: 0.09
Nodes (16): coverUrl, data, description, ErrorHelper, exceptions, fromJson, helper, id (+8 more)

### Community 46 - "edit_profile.dart"
Cohesion: 0.11
Nodes (15): build, _buildNameField, _buildPhoneField, createState, dispose, EditProfileView, _EditProfileViewState, initialName (+7 more)

### Community 47 - "complete_phone.dart"
Cohesion: 0.12
Nodes (15): _onSubmit, build, _buildPhoneField, CompletePhoneView, _CompletePhoneViewState, createState, dispose, initialPhone (+7 more)

### Community 48 - "product_screen.dart"
Cohesion: 0.12
Nodes (12): addProductToCart, _buildCartButton, _buildDescriptionSection, _buildOptionItem, _buildOptionsSection, createState, initState, marketID (+4 more)

### Community 49 - "base_state.dart"
Cohesion: 0.12
Nodes (9): ErrorHandler, BaseViewModel, copyWith, data, exception, isLoading, isSuccess, props (+1 more)

### Community 50 - "win32_window.cpp"
Cohesion: 0.18
Nodes (5): Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 51 - "FlutterWindow"
Cohesion: 0.12
Nodes (4): FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_

### Community 52 - "otp_view.dart"
Cohesion: 0.15
Nodes (9): createState, dispose, _formKey, name, otpController, OtpView, _OtpViewState, phoneNumber (+1 more)

### Community 53 - "settings_bloc.dart"
Cohesion: 0.17
Nodes (13): SettingsBloc, _settingsRepository, appName, fromJSON, Settings, toMap, copyWith, GetSettingsRequested (+5 more)

### Community 54 - "State"
Cohesion: 0.14
Nodes (16): CategoriesList, _CategoriesListState, _MarketsTabState, MarketsViews, HomeCategoriesListWidget, _HomeCategoriesListWidgetState, OffersSlider, _OffersSliderState (+8 more)

### Community 55 - "option.dart"
Cohesion: 0.11
Nodes (17): checked, copyWith, description, fromJSON, hashCode, id, image, localizedName (+9 more)

### Community 56 - "category_bloc.dart"
Cohesion: 0.27
Nodes (10): CategoryBloc, _categoryRepository, categories, CategoryEvent, CategoryState, CategoryStates, copyWith, market (+2 more)

### Community 57 - "delivery_cost_remote_data_source.dart"
Cohesion: 0.12
Nodes (16): address, _client, DeliveryCostRemoteDataSource, deliveryFee, distance, fromJson, getDeliveryCost, getDeliveryFee (+8 more)

### Community 58 - "media.dart"
Cohesion: 0.12
Nodes (15): _defaultImage, empty, fromJSON, hashCode, icon, id, Media, name (+7 more)

### Community 59 - "market_details_view.dart"
Cohesion: 0.14
Nodes (11): GetMarketDetailsViewModel, build, _buildEmptyWidget, _buildErrorWidget, _buildLoadingWidget, createState, initState, market (+3 more)

### Community 60 - "List"
Cohesion: 0.12
Nodes (15): CartTotal, copyWith, dateTime, fromJSON, getTotalPrice, id, options, price (+7 more)

### Community 61 - "theme_cubit.dart"
Cohesion: 0.13
Nodes (10): darkTheme, defaultTheme, fromJson, lightTheme, setTheme, theme, ThemeCubit, _themeData (+2 more)

### Community 62 - "address.dart"
Cohesion: 0.15
Nodes (10): copyWith, description, id, isDefault, isUnknown, latitude, longitude, position (+2 more)

### Community 63 - "delivery_bloc.dart"
Cohesion: 0.24
Nodes (11): address, _deliveryCostRemoteDataSource, DeliveryFeeBloc, copyWith, deliveryinfo, DeliveryState, DeliveryStates, hashCode (+3 more)

### Community 64 - "error_state_widget.dart"
Cohesion: 0.13
Nodes (11): _base, build, buttonText, empty, _ErrorStateType, message, network, onRetry (+3 more)

### Community 65 - "market pubspec (v4.8.18+104)"
Cohesion: 0.14
Nodes (12): Auth/session via Hive box and query-param token, build_runner codegen (freezed, injectable), DI with get_it + injectable (sl locator), go_router routing with Routes enum, Jibli Market (JibliMarketApp), easy_localization (ar/en/fr, RTL), FCM + local notifications, PHP backend API (foodwood.site/jibli) (+4 more)

### Community 66 - "app.dart"
Cohesion: 0.17
Nodes (7): build, CustomUpgraderMessages, findLanguageCode, JibliMarketApp, languageCode, MarketApp, message

### Community 67 - "market_bloc.dart"
Cohesion: 0.32
Nodes (10): MarketBloc, _marketRepository, copyWith, error, MarketError, MarketEvent, MarketLoading, markets (+2 more)

### Community 68 - "category.dart"
Cohesion: 0.14
Nodes (10): copyWithFoods, foods, fromJson, id, image, nam, name, nameAr (+2 more)

### Community 69 - "StatelessWidget"
Cohesion: 0.20
Nodes (9): CartIcon, ProgressButton, Slide, _Step, DecreaseButton, FoodTile, IncreaseButton, DottedLine (+1 more)

### Community 70 - "order_service.dart"
Cohesion: 0.05
Nodes (34): AuthLocalDataSource, addOrder, _client, getOrders, getOrderStatus, OrderRemoteDataSource, addOrder, _authLocalDataSource (+26 more)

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
Cohesion: 0.17
Nodes (9): _baseStyle, body, bold14, caption, _fontFamily, header, postTitle, TextStyles (+1 more)

### Community 78 - "market_tile.dart"
Cohesion: 0.20
Nodes (3): build, market, MarketItem

### Community 79 - "login_view.dart"
Cohesion: 0.15
Nodes (10): BaseState, GetCategoryViewModel, build, createState, LoginView, _LoginViewState, route, token (+2 more)

### Community 80 - "Exception"
Cohesion: 0.27
Nodes (8): AppClosedException, CacheException, cause, ResponseException, ServerException, UserNotFoundException, Exceptions, Exceptions

### Community 81 - "ui.dart"
Cohesion: 0.25
Nodes (4): animationDuration, kBorder, kPadding, kPaddingIns

### Community 82 - "splash_screen.dart"
Cohesion: 0.22
Nodes (7): build, createState, initState, mounted, route, SplashScreen, _SplashScreenState

### Community 84 - "parallax_flow_delegate.dart"
Cohesion: 0.18
Nodes (7): bgImageKey, getConstraintsForChild, listItemContext, paintChildren, ParallaxFlowDelegate, scrollable, shouldRepaint

### Community 85 - "option_group.dart"
Cohesion: 0.18
Nodes (9): fromJSON, hashCode, id, name, operator, OptionGroup, toJson, toMap (+1 more)

### Community 86 - "delivery_cost_service.dart"
Cohesion: 0.20
Nodes (6): dio, fromJson, getDeliveryFeeService, getDeliveryPricesService, parsed, response

### Community 87 - "roll_button.dart"
Cohesion: 0.18
Nodes (8): build, IntCallback, items, onPressed, roll, RollButton, RollButtonWithPreview, selected

### Community 88 - "Win32Window"
Cohesion: 0.18
Nodes (5): RegisterPlugins(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 89 - "manifest.json"
Cohesion: 0.18
Nodes (10): background_color, description, display, icons, name, orientation, prefer_related_applications, short_name (+2 more)

### Community 90 - "location_controller.dart"
Cohesion: 0.18
Nodes (6): _checkPermission, distanceBetween, getCurrentAddress, getDeliveryPrice, _reverseGeocode, _toRadians

### Community 91 - "static const"
Cohesion: 0.20
Nodes (8): AdminPhone, date, googleId, Keys, points, reward, userSecureStorageKey, WheelPoints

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
Cohesion: 0.17
Nodes (5): scheme, shouldReclip, build, ErrorScreen, main

### Community 99 - "LocationBloc"
Cohesion: 0.60
Nodes (4): LocationBloc, isFreeDelivery, LocationEvent, OnLocationRequested

### Community 101 - "_"
Cohesion: 0.21
Nodes (7): DiscountLocalDataSource, _, GetItInjectableX, init, AuthUtils, CartUtils, DiscountStorageController

### Community 102 - "failure.dart"
Cohesion: 0.39
Nodes (8): AppClosed, cause, ConnectionFailure, Failure, PermissionFailure, ServerFailure, SignInFailure, StorageFailure

### Community 103 - "timer.dart"
Cohesion: 0.22
Nodes (8): closingHour, closingMinute, isOpen, openingHour, openingMinute, Timer, toMap, toString

### Community 104 - "cart_bloc.dart"
Cohesion: 0.24
Nodes (15): CartEvent, CartState, CartStates, copyWith, OnCartUpdated, OnInitializeCart, OnProductOrderAddRequested, OnProductOrderRemoveRequested (+7 more)

### Community 106 - "url.dart"
Cohesion: 0.40
Nodes (3): apiBaseUrl, baseUrl, Url

### Community 107 - "package:flutter_screenutil/flutter_screenutil.dart"
Cohesion: 0.25
Nodes (4): build, color, LoadingWidget, size

### Community 108 - "extension.dart"
Cohesion: 0.25
Nodes (6): getDimention, height, ripple, StringHelper, takeOnly, width

### Community 109 - "../../../models/market.dart"
Cohesion: 0.22
Nodes (5): SizeHelper, build, context, HeaderClip, market

### Community 110 - "ticket_clipper.dart"
Cohesion: 0.25
Nodes (6): CustomShape, getClip, position, radius, shouldReclip, TicketClipper

### Community 111 - "gift.dart"
Cohesion: 0.25
Nodes (6): Reward, RewardType, title, toString, type, value

### Community 112 - "auth_request.dart"
Cohesion: 0.25
Nodes (7): email, id, LoginRequest, name, password, phone, token

### Community 113 - "Size"
Cohesion: 0.50
Nodes (3): Size, height, width

### Community 114 - "string"
Cohesion: 0.14
Nodes (10): body, PushNotification, title, id, status, id, method, Payment (+2 more)

### Community 115 - "wheel_state.dart"
Cohesion: 0.25
Nodes (7): WheelDeserialize, WheelSerialize, active, fromJson, points, toJson, WheelState

### Community 116 - "Routes.cart"
Cohesion: 0.40
Nodes (4): build, build, build, build

### Community 117 - "simple_page.dart"
Cohesion: 0.40
Nodes (4): build, SimplePage, title, widgets

### Community 119 - "Point"
Cohesion: 0.50
Nodes (3): Point, x, y

## Knowledge Gaps
- **991 isolated node(s):** `languageCode`, `build`, `message`, `findLanguageCode`, `_categoryRepository` (+986 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1272 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **32 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32Window` to `.MessageHandler`, `Size`, `win32_window.cpp`, `flutter_window.h`, `FlutterWindow`, `Point`?**
  _High betweenness centrality (0.023) - this node is a cross-community bridge._
- **What connects `languageCode`, `build`, `message` to the rest of the system?**
  _991 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `GeneratedPluginRegistrant.swift` be split into smaller, more focused modules?**
  _Cohesion score 0.04995374653098982 - nodes in this community are weakly interconnected._
- **Should `offer_screen.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.1 - nodes in this community are weakly interconnected._
- **Should `main_view.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.07586206896551724 - nodes in this community are weakly interconnected._
- **Should `core/notification.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.05609756097560976 - nodes in this community are weakly interconnected._
- **Should `cart_screen.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.05873015873015873 - nodes in this community are weakly interconnected._