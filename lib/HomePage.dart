import 'dart:async';
import 'dart:io';
import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:condolences_2026/utils/pass_data_between_screens.dart';
import 'CondolencesPoemScreen.dart';
import 'AdManager/ad_helper.dart';
import 'AdManager/ad_manager.dart';
import 'Enums/project_routes_enum.dart';
import 'Singleton/project_manager.dart';
import 'widgets/CustomBannerWidget2.dart';
import 'widgets/ImageTextHorizontalWidget2.dart';
import 'widgets/QuotesDesign3.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'data/Gifs.dart';
import 'data/Images.dart';
import 'data/Messages.dart';
import 'data/Strings.dart';
import 'widgets/AppStoreAppsItemWidget1.dart';
import 'widgets/AppStoreItemWidget2.dart';
import 'widgets/CustomFullCard.dart';
import 'utils/SizeConfig.dart';
import 'MyDrawer.dart';
import 'widgets/CustomTextOnlyWidget.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'widgets/DesignerContainer.dart';

// Height = 8.96
// Width = 4.14


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    implements ProjectListener, AdListener {
  String _authStatus = 'Unknown';

  BannerAd? _bannerAd;
  ProjectManager projectManager = ProjectManager.instance;
  AdManager adManager = AdManager.instance;

  @override
  void initState() {
    super.initState();

    // Hook up singletons synchronously.
    projectManager.listener = this;
    adManager.adListener = this;
    projectManager.startApp();

    // ATT + MobileAds must run AFTER the first frame or iOS silently denies
    // the ATT prompt and ads crash in release mode on real devices.
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      try {
        await initPlugin();
      } catch (e) {
        debugPrint('ATT init failed: $e');
      }
      try {
        adManager.loadAdsInAdManager();
      } catch (e) {
        debugPrint('Ad manager init failed: $e');
      }
    });
  }

  BannerAd loadBannerAd() {
    return BannerAd(
      adUnitId: AdHelper.bannerAdUnitId,
      request: const AdRequest(),
      size: AdSize.banner,
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          setState(() {
            _bannerAd = ad as BannerAd;
          });
        },
        onAdFailedToLoad: (ad, err) {
          debugPrint('Failed to load a banner ad: ${err.message}');
          ad.dispose();
        },
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();

    debugPrint("Home Page: Dispose Called");
    projectManager.listener = null;
    adManager.adListener = null;
  }

  // Platform messages are asynchronous, so we initialize in an async method.
Future<void> initPlugin() async {
    final TrackingStatus status =
        await AppTrackingTransparency.trackingAuthorizationStatus;
    setState(() => _authStatus = '$status');
    // If the system can show an authorization request dialog
    if (status == TrackingStatus.notDetermined) {
      // Show a custom explainer dialog before the system dialog
      await showCustomTrackingDialog(context);
      // Wait for dialog popping animation
      await Future.delayed(const Duration(milliseconds: 200));
      // Request system's tracking authorization dialog
      final TrackingStatus status =
          await AppTrackingTransparency.requestTrackingAuthorization();
      setState(() => _authStatus = '$status');
    }

    final uuid = await AppTrackingTransparency.getAdvertisingIdentifier();
    print("UUID: $uuid");
  }

  Future<void> showCustomTrackingDialog(
    BuildContext context,
  ) async => await showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      title: const Text('Dear User'),
      content: Text(
        'We care about your privacy and data security. We keep this app free by showing ads. '
        'Can we continue to use your data to tailor ads for you?\n\nYou can change your choice anytime in the app settings. '
        'Our partners will collect data and use a unique identifier on your device to show you ads.',
        style: Theme.of(context).textTheme.bodySmall,

      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Continue',        style: Theme.of(context).textTheme.bodySmall,
),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text(
        
          "Home",
          style: Theme.of(context).appBarTheme.toolbarTextStyle,
        ),
      ),
      body: SafeArea(
        child: Stack(
          children: <Widget>[
            SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.all(SizeConfig.width(8)),
                    child: Center(
                      child: Text("Select Option",
                          style: Theme.of(context).textTheme.headlineSmall),
                    ),
                  ),
        
                  const Divider(),
                  // Messages Start
                  Column(
                    children: [
                      DesignerContainer(
                        isLeft: true,
                        child: Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: Center(
                            child: Text("Choose Message Language:",
                                style: Theme.of(context).textTheme.headlineSmall),
                          ),
                        ),
                      ),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8.0)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              InkWell(
                                child: CustomTextOnlyWidget(
                                  language: "English",
                                  size: size,
                                  text: Messages.englishData[2],
                                  color: Colors.pinkAccent,
                                ),
                                onTap: () {
                                  debugPrint("English Message Clicked");
                                  ProjectManager.instance.clickOnButton(
                                        ProjectRoutes.messagesList.toString(),
                                        PassDataBetweenScreens("1", "1"),
                                      );
                                },
                              ),
                              InkWell(
                                child: CustomTextOnlyWidget(
                                  size: size,
                                  language: "हिन्दी",
                                  text: Messages.hindiData[1],
                                  color: Colors.cyanAccent,
                                ),
                                onTap: () {
                                  debugPrint("Hindi Clicked");
                                  ProjectManager.instance.clickOnButton(
                                            ProjectRoutes.messagesList
                                                .toString(),
                                            PassDataBetweenScreens("4", "1"),
                                          );
                                },
                              ),
                              InkWell(
                                child: CustomTextOnlyWidget(
                                  size: size,
                                  language: "Deutsche",
                                  text: Messages.germanData[8],
                                  color: Colors.redAccent,
                                ),
                                onTap: () {
                                  debugPrint("German Clicked");
                                  ProjectManager.instance.clickOnButton(
                                            ProjectRoutes.messagesList
                                                .toString(),
                                            PassDataBetweenScreens("3", "3"),
                                          );
                                },
                              ),
                              InkWell(
                                onTap: (() {
                                  debugPrint("français Clicked");
                                  ProjectManager.instance.clickOnButton(
                                            ProjectRoutes.messagesList
                                                .toString(),
                                            PassDataBetweenScreens("2", "2"),
                                          );
                                }),
                                child: CustomTextOnlyWidget(
                                  size: size,
                                  language: "français",
                                  text: Messages.frenchData[7],
                                  color: Colors.tealAccent,
                                ),
                              ),
                              InkWell(
                                onTap: (() {
                                  debugPrint("Italian Clicked");
                                  ProjectManager.instance.clickOnButton(
                                            ProjectRoutes.messagesList
                                                .toString(),
                                            PassDataBetweenScreens("5", "5"),
                                          );
                                }),
                                child: CustomTextOnlyWidget(
                                  size: size,
                                  language: "Italiano",
                                  text: Messages.italyData[0],
                                  color: Colors.yellowAccent,
                                ),
                              ),
                              InkWell(
                                child: CustomTextOnlyWidget(
                                  size: size,
                                  language: "Português",
                                  text: Messages.portugalData[0],
                                  color: Colors.yellowAccent,
                                ),
                                onTap: () {
                                  debugPrint("Portuguese Clicked");
                                  ProjectManager.instance.clickOnButton(
                                            ProjectRoutes.messagesList
                                                .toString(),
                                            PassDataBetweenScreens("6", "6"),
                                          );
                                },
                              ),
                              InkWell(
                                child: CustomTextOnlyWidget(
                                  size: size,
                                  language: "Español",
                                  text: Messages.spanishData[6],
                                  color: Colors.deepOrangeAccent,
                                ),
                                onTap: () {
                                  debugPrint("For All Clicked");
                                  ProjectManager.instance.clickOnButton(
                                            ProjectRoutes.messagesList
                                                .toString(),
                                            PassDataBetweenScreens("7", "7"),
                                          );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  // Messages End
                  const Divider(),
        
                  DesignerContainer(
                    isLeft: false,
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: Text("👋,Games For You | 👗 🆙 | 🫣 🔍 | 🧩🤔",
                              style: Theme.of(context).textTheme.headlineSmall),
                        ),
                        Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: const SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                AppStoreItemWidget2(
                                  appTitle: "",
                                  imageUrl:
                                      "https://is5-ssl.mzstatic.com/image/thumb/Purple112/v4/4a/8c/62/4a8c6201-b787-d4fa-e1d0-4b585454c47c/AppIcon-0-0-1x_U007emarketing-0-0-0-7-0-0-sRGB-0-0-0-GLES2_U002c0-512MB-85-220-0-0.png/460x0w.png",
                                  appUrl:
                                      "https://apps.apple.com/us/app/puzzle-games-jigsaw-puzzles/id1660034531",
                                ),
                                AppStoreItemWidget2(
                                  appTitle: "",
                                  imageUrl:
                                      "https://is3-ssl.mzstatic.com/image/thumb/Purple112/v4/88/77/c6/8877c63f-7403-9b49-d575-578d80075271/AppIcon-0-0-1x_U007emarketing-0-0-0-7-0-0-sRGB-0-0-0-GLES2_U002c0-512MB-85-220-0-0.png/460x0w.png",
                                  appUrl:
                                      "https://apps.apple.com/us/app/christmas-game-dressup-girl-hd/id6443515715",
                                ),
                                AppStoreItemWidget2(
                                  appTitle: "",
                                  imageUrl:
                                      "https://is1-ssl.mzstatic.com/image/thumb/Purple112/v4/a2/4c/bf/a24cbfec-774f-8ef4-7901-95857d34e6a1/AppIcon-0-0-1x_U007emarketing-0-0-0-7-0-0-sRGB-0-0-0-GLES2_U002c0-512MB-85-220-0-0.png/460x0w.png",
                                  appUrl:
                                      "https://apps.apple.com/us/app/christmas-hidden-objects-brain/id1542868606",
                                ),
                                AppStoreItemWidget2(
                                  appTitle: "",
                                  imageUrl:
                                      "https://is1-ssl.mzstatic.com/image/thumb/Purple122/v4/ff/3b/6e/ff3b6e42-cd15-99ef-e566-18250123f049/AppIcon-0-0-1x_U007emarketing-0-0-0-7-0-0-sRGB-0-0-0-GLES2_U002c0-512MB-85-220-0-0.png/460x0w.png",
                                  appUrl:
                                      "https://apps.apple.com/us/app/christmas-decoration-makeover/id1660383621",
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
        
                    //banner
                  ),
        
                  const Divider(),
        
                  // Shayari start
                  Column(
                    children: [
                      DesignerContainer(
                        isLeft: true,
                        child: Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Condolences Quotes",
                                  style: Theme.of(context).textTheme.headlineSmall),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(SizeConfig.width(8)),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: InkWell(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                QuotesDesign3(
                                    size: size,
                                    color: Colors.cyan,
                                    bodyText:
                                        "Sadness gives depth. Happiness gives height. Sadness gives roots. Happiness gives branches. Happiness is like a tree going into the sky, and sadness is like the roots going down into the womb of the earth. Both are needed, and the higher a tree goes, the deeper it goes, simultaneously. The bigger the tree, the bigger will be its roots. In fact, it is always in proportion. That’s its balance.",
                                    footerText: "~ Osho",
                                    curvedBorder: true,
                                    borderColor: Colors.black,
                                    ontap: () {}),
                                SizedBox(width: SizeConfig.width(8)),
                                QuotesDesign3(
                                    size: size,
                                    color: Colors.purpleAccent,
                                    bodyText:
                                        "Everything that has a beginning has an ending. Make your peace with that and all will be well.",
                                    footerText: "– Buddhist saying",
                                    curvedBorder: true,
                                    borderColor: Colors.black,
                                    ontap: () {}),
                                SizedBox(width: SizeConfig.width(8)),
                                QuotesDesign3(
                                    size: size,
                                    color: Colors.amberAccent,
                                    borderColor: Colors.redAccent,
                                    bodyText:
                                        "The world is so empty if one thinks only of mountains, rivers and cities; but to know someone who thinks and feels with us, and who, though distant, is close to us in spirit, this makes the earth for us an inhabited garden.",
                                    footerText: "– Johann Wolfgang Von Goethe",
                                    curvedBorder: true,
                                    ontap: () {}),
                              ],
                            ),
                            onTap: () {
                              debugPrint("Quotes Clicked");
                              ProjectManager.instance.clickOnButton(
                                ProjectRoutes.quotesList.toString(),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  // Shayari end
        
                  const Divider(),
        
                  // Quotes Start
                  DesignerContainer(
                    isLeft: false,
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: Text("Condolences Shayari",
                              style: Theme.of(context).textTheme.headlineSmall),
                        ),
                        Padding(
                            padding: EdgeInsets.all(SizeConfig.width(8)),
                            child: InkWell(
                              child: CustomBannerWidget2(
                                size: size,
                                imagePath: Images.imagesPath[8],
                                topText: "50+ Latest Shayari",
                                middleText:
                                    "दुःख कितना भी बड़ा क्यों ना हो\nधैर्य और संतुलन रखिये\nसमय आपको हारने नहीं देगा..",
                                bottomText: "in Hindi Font",
                                buttonText: "Explore Now",
                                ontap: () {},
                              ),
                              onTap: () {
                                debugPrint("Shayari Clicked");
                                ProjectManager.instance.clickOnButton(
                                ProjectRoutes.shayariList.toString(),
                              );
                              },
                            )),
                      ],
                    ),
                  ),
                  // Quotes End
        
                  
        
                  const Divider(),
                  /*DesignerContainer(
                      isLeft: true,
                      child: Column(children: [
                        Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: Text("✋ Need Your HELP? 😊",
                              style: Theme.of(context).textTheme.headlineSmall),
                        ),
                        Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: Text(
                              "Your suggestions are very important to improve your experience in next APP Update. Let me know how our team can improve. Thanks! and click the BUTTON Below 👇🏻 to RATE this app.",
                              style: Theme.of(context).textTheme.headlineSmall),
                        ),
                        ElevatedButton(
                            onPressed: () {
                              Strings.RateNReview();
                            },
                            child: const Text("⬇️ Rate & Review ⬇️"))
                      ])),
        
                  const Divider(),*/
        
                  //Gifs Start
                  DesignerContainer(
                    isLeft: false,
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: Text("Explore Gifs",
                              style: Theme.of(context).textTheme.headlineSmall),
                        ),
                        Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: InkWell(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                ImageTextHorizontalWidget2(
                                    context: context,
                                    imageUrl:
                                        Gifs.gifsPath[23],
                                    title: "Condolences\nGifs Collection",
                                    subTitle: "45+ Images"),
                              ],
                            ),
                            onTap: () {
                              debugPrint("Gifs Clicked");
                              ProjectManager.instance.clickOnButton(
                                ProjectRoutes.gifsList.toString(),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Gifs End
        
                  const Divider(),
        
                  //Image Start
        
                  Column(
                    children: [
                      DesignerContainer(
                        isLeft: true,
                        child: Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Explore Images",
                                  style: Theme.of(context).textTheme.headlineSmall),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(SizeConfig.width(8)),
                        child: InkWell(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              ImageTextHorizontalWidget2(
                                context: context,
                                imageUrl:
                                    Images.imagesPath[9],
                                title: "Condolences\nJPG Collection",
                                subTitle: "60+ Images",
                              ),
                            ],
                          ),
                          onTap: () {
                            debugPrint("Images Clicked");
                            ProjectManager.instance.clickOnButton(
                                ProjectRoutes.imagesList.toString(),
                              );
                          },
                        ),
                      ),
                    ],
                  ),
                  // Image End
        
                  
        
                  const Divider(),
        
                  // Wish Creator Start
                  Column(
                    children: [
                      DesignerContainer(
                        isLeft: false,
                        child: Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Create Greeting Card & Meme",
                                  style: Theme.of(context).textTheme.headlineSmall),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(SizeConfig.width(8)),
                        child: InkWell(
                            child: CustomBannerWidget2(
                              size: MediaQuery.of(context).size,
                              imagePath: Gifs.gifsPath[4],
                              buttonText: "Try It",
                              topText: "Send Condolences Card",
                              middleText: "Create It Now.",
                              bottomText: "Share It With Your Friends",
                              ontap: () {},
                            ),
                            onTap: () {
                              debugPrint("Meme Clicked");
                              ProjectManager.instance.clickOnButton(
                                ProjectRoutes.memeGenerator.toString(),
                              );
                            }),
                      ),
                    ],
                  ),
                  // Wish Creator End
                  const Divider(),
        
                  DesignerContainer(
                    isLeft: true,
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: Text("Play Game \"Sell Rakhi\"",
                              style: Theme.of(context).textTheme.headlineSmall),
                        ),
                        CustomFullCard(
                          size: MediaQuery.of(context).size,
                          imageUrl: "assets/rakhi_game.jpeg", onTap: () {
                            if (Platform.isAndroid) {
                                // Android-specific code
                                debugPrint("More Button Clicked");
                                launchUrlString(
                                    "https://play.google.com/store/apps/developer?id=Festival+Messages+SMS");
                              } else if (Platform.isIOS) {
                                // iOS-specific code
                                debugPrint("More Button Clicked");
                                launchUrlString(
                                    "https://apps.apple.com/us/app/-/id1434054710");
                              }
                            },
                          
                        ),
                      ],
                    ),
                  ),
        
                  const Divider(),
        
                  Padding(
                    padding: EdgeInsets.all(SizeConfig.width(8)),
                    child: Text("Apps From Developer",
                        style: Theme.of(context).textTheme.headlineSmall),
                  ),
        
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Padding(
                      padding: EdgeInsets.all(SizeConfig.width(8)),
                      child: Row(
                        children: <Widget>[
                          //Column1
                          const Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              AppStoreAppsItemWidget1(
                                  imageUrl:
                                      "https://is1-ssl.mzstatic.com/image/thumb/Purple117/v4/8f/e7/b5/8fe7b5bc-03eb-808c-2b9e-fc2c12112a45/mzl.jivuavtz.png/292x0w.jpg",
                                  appTitle: "Good Morning Images & Messages",
                                  appUrl:
                                      "https://apps.apple.com/us/app/good-morning-images-messages-to-wish-greet-gm/id1232993917"),
                              Divider(),
                              AppStoreAppsItemWidget1(
                                  imageUrl:
                                      "https://is4-ssl.mzstatic.com/image/thumb/Purple114/v4/44/e0/fd/44e0fdb5-667b-5468-7b2f-53638cba539e/AppIcon-1x_U007emarketing-0-7-0-0-85-220.png/292x0w.jpg",
                                  appTitle: "Birthday Status Wishes Quotes",
                                  appUrl:
                                      "https://apps.apple.com/us/app/birthday-status-wishes-quotes/id1522542709"),
                              Divider(),
                              AppStoreAppsItemWidget1(
                                  imageUrl:
                                      "https://is4-ssl.mzstatic.com/image/thumb/Purple114/v4/1a/58/a4/1a58a480-a0ae-1940-2cf3-38524430f66b/AppIcon-0-1x_U007emarketing-0-0-GLES2_U002c0-512MB-sRGB-0-0-0-85-220-0-0-0-7.png/292x0w.jpg",
                                  appTitle: "Astrology Horoscope Lal Kitab",
                                  appUrl:
                                      "https://apps.apple.com/us/app/astrology-horoscope-lal-kitab/id1448343526"),
                            ],
                          ),
                          SizedBox(width: SizeConfig.width(3)),
                          //Column2
                          const Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              AppStoreAppsItemWidget1(
                                  imageUrl:
                                      "https://is2-ssl.mzstatic.com/image/thumb/Purple124/v4/e9/96/64/e99664d3-1083-5fac-6a0c-61718ee209fd/AppIcon-0-1x_U007emarketing-0-0-GLES2_U002c0-512MB-sRGB-0-0-0-85-220-0-0-0-7.png/292x0w.jpg",
                                  appTitle: "Weight Loss My Diet Coach Tips",
                                  appUrl:
                                      "https://apps.apple.com/us/app/weight-loss-my-diet-coach-tips/id1448343218"),
                               Divider(),
                              AppStoreAppsItemWidget1(
                                  imageUrl:
                                      "https://is2-ssl.mzstatic.com/image/thumb/Purple127/v4/5f/7c/45/5f7c45c7-fb75-ea39-feaa-a698b0e4b09e/pr_source.jpg/292x0w.jpg",
                                  appTitle: "English Speaking Course Grammar",
                                  appUrl:
                                      "https://apps.apple.com/us/app/english-speaking-course-learn-grammar-vocabulary/id1233093288"),
                               Divider(),
                              AppStoreAppsItemWidget1(
                                  imageUrl:
                                      "https://is4-ssl.mzstatic.com/image/thumb/Purple128/v4/50/ad/82/50ad82d9-0d82-5007-fcdd-cc47c439bfd0/AppIcon-0-1x_U007emarketing-0-85-220-10.png/292x0w.jpg",
                                  appTitle: "English Hindi Language Diction",
                                  appUrl:
                                      "https://apps.apple.com/us/app/english-hindi-language-diction/id1441243874"),
                            ],
                          ),
                          SizedBox(width: SizeConfig.width(3)),
                          //Column3
        
                          const Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              /*AppStoreAppsItemWidget1(
                                  imageUrl:
                                      "https://is3-ssl.mzstatic.com/image/thumb/Purple118/v4/17/f5/0c/17f50c4d-431b-72c6-b9f4-d1706da59394/AppIcon-0-1x_U007emarketing-0-0-85-220-7.png/292x0w.jpg",
                                  appTitle: "Celebrate Happy New Year 2019",
                                  appUrl:
                                      "https://apps.apple.com/us/app/celebrate-happy-new-year-2019/id1447735210"),
                              const Divider(),*/
                              AppStoreAppsItemWidget1(
                                  imageUrl:
                                      "https://is1-ssl.mzstatic.com/image/thumb/Purple118/v4/79/1e/61/791e61de-500c-6c97-3947-8abbc6b887e3/AppIcon-0-1x_U007emarketing-0-0-GLES2_U002c0-512MB-sRGB-0-0-0-85-220-0-0-0-7.png/292x0w.jpg",
                                  appTitle: "Bangladesh Passport Visa Biman",
                                  appUrl:
                                      "https://apps.apple.com/us/app/bangladesh-passport-visa-biman/id1443074171"),
                              Divider(),
                              AppStoreAppsItemWidget1(
                                  imageUrl:
                                      "https://is1-ssl.mzstatic.com/image/thumb/Purple126/v4/dd/34/c3/dd34c3e8-5c9f-51aa-a3eb-3a203f5fd49b/AppIcon-0-1x_U007emarketing-0-0-GLES2_U002c0-512MB-sRGB-0-0-0-85-220-0-0-0-10.png/292x0w.jpg",
                                  appTitle: "Complete Spoken English Course",
                                  appUrl:
                                      "https://apps.apple.com/us/app/complete-spoken-english-course/id1440118617"),
                            ],
                          ),
                          SizedBox(width: SizeConfig.width(3)),
        
                          //Column4
                          const Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              AppStoreAppsItemWidget1(
                                  imageUrl:
                                      "https://is4-ssl.mzstatic.com/image/thumb/Purple128/v4/bd/00/ee/bd00ee3b-43af-6b07-62a6-28c68373a8b5/AppIcon-1x_U007emarketing-85-220-0-9.png/292x0w.jpg",
                                  appTitle:
                                      "Happy Thanksgiving Day Greeting SMS",
                                  appUrl:
                                      "https://apps.apple.com/us/app/happy-merry_christmas-greeting-sms/id1435157874"),
                              Divider(),
                              /*AppStoreAppsItemWidget1(
                                  imageUrl:
                                      "https://is4-ssl.mzstatic.com/image/thumb/Purple91/v4/f0/84/d7/f084d764-79a8-f6d1-3778-1cb27fabb8bd/pr_source.png/292x0w.jpg",
                                  appTitle: "Egg Recipes 100+ Recipes",
                                  appUrl:
                                      "https://apps.apple.com/us/app/egg-recipes-100-recipes-collection-for-eggetarian/id1232736881"),
                              const Divider(),*/
                              AppStoreAppsItemWidget1(
                                  imageUrl:
                                      "https://is1-ssl.mzstatic.com/image/thumb/Purple114/v4/0f/d6/f4/0fd6f410-9664-94a5-123f-38d787bf28c6/AppIcon-1x_U007emarketing-0-7-0-0-85-220.png/292x0w.jpg",
                                  appTitle: "Rakshabandhan Images Greetings",
                                  appUrl:
                                      "https://apps.apple.com/us/app/rakshabandhan-images-greetings/id1523619788"),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      drawer: MyDrawer(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const CondolencesPoemScreen(),
            ),
          );
        },
        icon: const Icon(Icons.edit_note),
        label: const Text('AI Message'),
        backgroundColor: const Color(0xFF4A5568),
        foregroundColor: Colors.white,
      ),
    );
  }

// ✅ ROUTING — CORRECT
  @override
  void moveToScreen(String s, [PassDataBetweenScreens? object]) {
    Navigator.of(context).pushNamed(s, arguments: object);
  }

  @override
  void moveToScreenAfterAd(String s, [PassDataBetweenScreens? object]) {
    Navigator.of(context).pushNamed(s, arguments: object);
  }

  @override
  void showAd(String s, [PassDataBetweenScreens? object]) {
    AdManager.instance.showInterstitialAd(s, object);
  }
}
