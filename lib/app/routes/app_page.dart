import 'package:walleria/modules/about/about_page.dart';
import 'package:walleria/modules/account/account_page.dart';
import 'package:walleria/modules/addAccount/addAccount_page.dart';
import 'package:walleria/modules/auth/login/login_page.dart';
import 'package:walleria/modules/auth/register/register_page.dart';
import 'package:walleria/modules/bottom_nav/bottom_nav_page.dart';
import 'package:walleria/modules/collections/collections_page.dart';
import 'package:walleria/modules/photoDetails/photoDetails_page.dart';
import 'package:walleria/modules/photos/photos_page.dart';
import 'package:walleria/modules/search/search_page.dart';
import 'package:walleria/modules/settings/settings_page.dart';
import 'package:walleria/modules/splash/splash_page.dart';
import 'package:walleria/modules/topics/topics_page.dart';

import '../../modules/upload/upload_page.dart';

class AppPage {
  static final pages = [
    ...SplashPage.routes,
    ...LoginPage.routes,
    ...RegisterPage.routes,
    ...BottomNavPage.routes,
    ...PhotosPage.routes,
    ...CollectionsPage.routes,
    ...TopicsPage.routes,
    ...AccountPage.routes,
    ...AboutPage.routes,
    ...SettingsPage.routes,
    ...AddAccountPage.routes,
    ...SearchPage.routes,
    ...PhotodetailsPage.routes,
    ...UploadPage.routes,
  ];
}
