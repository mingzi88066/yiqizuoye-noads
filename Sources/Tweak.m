// SPDX-License-Identifier: MIT
// 一起作业 (com.17zuoye.homework) 去广告插件。详见与用户沟通记录。

#import <UIKit/UIKit.h>
#import <os/log.h>
#import <objc/runtime.h>
#import <substrate.h>

static os_log_t YQTweakLog(void) {
    static os_log_t log;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        log = os_log_create(APELIN_PACKAGE_ID, "tweak");
    });
    return log;
}

static void HookInstance(Class cls, SEL sel, IMP hook, IMP *original) {
    if (cls == Nil || sel == NULL) return;
    if (class_getInstanceMethod(cls, sel) == NULL) return;
    MSHookMessageEx(cls, sel, hook, original);
}

static void HookClassMethod(Class cls, SEL sel, IMP hook, IMP *original) {
    if (cls == Nil || sel == NULL) return;
    if (class_getClassMethod(cls, sel) == NULL) return;
    MSHookMessageEx(object_getClass(cls), sel, hook, original);
}

#pragma mark - App-level splash trigger

static IMP orig_startSplash;
static void hook_startSplash(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[AppDelegate startSplash]");
}

static IMP orig_hotShowSplashScreen;
static void hook_hotShowSplashScreen(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[AppDelegate hotShowSplashScreen]");
}

static IMP orig_newSplashWelcome;
static BOOL hook_newSplashWelcome(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[AppDelegate newSplashWelcome] -> NO");
    return NO;
}

static IMP orig_splashScreen;
static BOOL hook_splashScreen(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[AppDelegate splashScreen] -> NO");
    return NO;
}

static IMP orig_loadTopOnSplashAd;
static void hook_loadTopOnSplashAd(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[AppDelegate loadTopOnSplashAd]");
}

static IMP orig_showToponSplashAd;
static void hook_showToponSplashAd(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[AppDelegate showToponSplashAd]");
}

static IMP orig_loadTobidSplashAd;
static void hook_loadTobidSplashAd(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[AppDelegate loadTobidSplashAd]");
}

static IMP orig_entryAdScenario;
static void hook_entryAdScenario(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[AppDelegate entryAdScenario]");
}

static IMP orig_showAd;
static void hook_showAd(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[AppDelegate showAd]");
}

static IMP orig_checkShowSplash;
static BOOL hook_checkShowSplash(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[YQSplashView checkShowSplash] -> NO");
    return NO;
}

static IMP orig_showActiveGuidPage;
static BOOL hook_showActiveGuidPage(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[YQSplashView showActiveGuidPage] -> NO");
    return NO;
}

static IMP orig_jgAdActive;
static BOOL hook_jgAdActive(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[YQSplashView jgAdActive] -> NO");
    return NO;
}

static IMP orig_requestImage;
static void hook_requestImage(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[YQSplashView requestImage]");
}

static IMP orig_showEntryInWindow;
static void hook_showEntryInWindow(id self, SEL _cmd, id window) {
    os_log(YQTweakLog(), "[YQNoAds] block -[YQSplashAdFeedbackPresenter showEntryInWindow:]");
}

#pragma mark - CJMobileAd

static IMP orig_CJ_showSplashAd;
static void hook_CJ_showSplashAd(id self, SEL _cmd, id arg0, id arg1, id arg2) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CJShowManager showSplashAd:adInstance:baseAdInfo:]");
}

static IMP orig_CJ_showAdRoot;
static void hook_CJ_showAdRoot(id self, SEL _cmd, id arg0, id arg1, long arg2) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CJShowManager showAdRootViewController:adInstance:adtype:]");
}

static IMP orig_CJ_showReward;
static void hook_CJ_showReward(id self, SEL _cmd, id arg0, id arg1) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CJShowManager showRewardVideoRootViewController:reward:]");
}

static IMP orig_CJ_showInterstitial;
static void hook_CJ_showInterstitial(id self, SEL _cmd, id arg0, id arg1) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CJShowManager showInterstitialRootViewController:interstitial:]");
}

static IMP orig_CJ_showFullscreen;
static void hook_CJ_showFullscreen(id self, SEL _cmd, id arg0, id arg1) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CJShowManager showFullscreenVideoRootViewController:fullscreen:]");
}

static IMP orig_CJ_splashShow;
static void hook_CJ_splashShow(id self, SEL _cmd, id window) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CJSplashAd showSplashAdToWindow:]");
}

static IMP orig_CJ_splashLoad;
static void hook_CJ_splashLoad(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CJSplashAd loadAdData]");
}

static IMP orig_CJ_splashViewShow;
static void hook_CJ_splashViewShow(id self, SEL _cmd, id window, id bottom) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CJSplashView showToWindowSplash:bottom:]");
}

static IMP orig_CJ_splashViewLoad;
static void hook_CJ_splashViewLoad(id self, SEL _cmd, id a, id b, id c, id d) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CJSplashView loadAdData:adKey:appKey:timestamp:]");
}

static IMP orig_CJ_adViewModelRequest;
static void hook_CJ_adViewModelRequest(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CJADViewModel requestAdSortData]");
}

static IMP orig_CJ_loadSplashAd;
static void hook_CJ_loadSplashAd(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CJNaiveADRequest loadSplashAd]");
}

static IMP orig_CJ_loadInterstitial;
static void hook_CJ_loadInterstitial(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CJNaiveADRequest loadInterstitalAd]");
}

static IMP orig_CJ_loadReward;
static void hook_CJ_loadReward(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CJNaiveADRequest loadRewardVideoAd]");
}

static IMP orig_CJ_rewardLoad;
static void hook_CJ_rewardLoad(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CJRewardVideoAd loadAdData]");
}

static IMP orig_CJ_rewardShow;
static void hook_CJ_rewardShow(id self, SEL _cmd, id vc) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CJRewardVideoAd showFromRootViewController:]");
}

static IMP orig_CJ_interstitialLoad;
static void hook_CJ_interstitialLoad(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CJInterstitialAd loadAdData]");
}

static IMP orig_CJ_interstitialShow;
static void hook_CJ_interstitialShow(id self, SEL _cmd, id vc) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CJInterstitialAd showFromRootViewController:]");
}

static IMP orig_CJ_fullscreenLoad;
static void hook_CJ_fullscreenLoad(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CJFullscreenVideoAd loadAdData]");
}

static IMP orig_CJ_fullscreenShow;
static void hook_CJ_fullscreenShow(id self, SEL _cmd, id vc) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CJFullscreenVideoAd showFromRootViewController:]");
}

static IMP orig_CJ_base_loadReward;
static void hook_CJ_base_loadReward(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CJBaseSceneController loadRewardVideoAd]");
}

static IMP orig_CJ_base_loadInterstitial;
static void hook_CJ_base_loadInterstitial(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CJBaseSceneController loadInterstitialAd]");
}

#pragma mark - Third-party mediation splash show

static IMP orig_WM_showAdInWindow;
static void hook_WM_showAdInWindow(id self, SEL _cmd, id window) {
    os_log(YQTweakLog(), "[YQNoAds] block -[WindMillSplashAdManager showAdInWindow:]");
}

static IMP orig_WM_splashShowFromRoot;
static void hook_WM_splashShowFromRoot(id self, SEL _cmd, id vc, id a, id b) {
    os_log(YQTweakLog(), "[YQNoAds] block -[WindMillSplashAdManager showSplashAdFromRootViewController:adapter:nativeAds:]");
}

static IMP orig_HX_showSplash;
static void hook_HX_showSplash(id self, SEL _cmd, id window, id bottom) {
    os_log(YQTweakLog(), "[YQNoAds] block -[HXSplashAd showAdToWindow:bottomView:]");
}

static IMP orig_HX_showAdToWindow;
static void hook_HX_showAdToWindow(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[HXSplashAd showAdToWindow:]");
}

static IMP orig_AT_showSplash;
static void hook_AT_showSplash(Class cls, SEL _cmd, id placement, id scene, id window, id delegate) {
    os_log(YQTweakLog(), "[YQNoAds] block +[ATAdManager showSplashWithPlacementID:scene:window:delegate:]");
}

static IMP orig_MV_showSplash;
static void hook_MV_showSplash(id self, SEL _cmd, id window) {
    os_log(YQTweakLog(), "[YQNoAds] block -[MVlionSplashAd showSplashAdInWindow:]");
}

static IMP orig_BZ_showSplash;
static void hook_BZ_showSplash(id self, SEL _cmd, id window) {
    os_log(YQTweakLog(), "[YQNoAds] block -[BeiZiSplash BeiZi_showSplashAdWithWindow:]");
}

static IMP orig_CXH_showSplashInWindow;
static void hook_CXH_showSplashInWindow(id self, SEL _cmd, id window) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CXHAdSDKSplashAd showSplashAdInWindow:]");
}

static IMP orig_CXH_showSplashInWindowBottom;
static void hook_CXH_showSplashInWindowBottom(id self, SEL _cmd, id window, id bottom) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CXHAdSDKSplashAd showSplashInWindow:bottomView:]");
}

static IMP orig_Menta_showSplash;
static void hook_Menta_showSplash(id self, SEL _cmd, id window) {
    os_log(YQTweakLog(), "[YQNoAds] block -[MentaVL45SplashAd showAdInWindow:]");
}

static IMP orig_Flink_showSplash;
static void hook_Flink_showSplash(id self, SEL _cmd, id window, id bottom) {
    os_log(YQTweakLog(), "[YQNoAds] block -[FLinkS2SSplashManager showSplashAdInWindow:withBottomView:]");
}

static IMP orig_LY_showSplash;
static void hook_LY_showSplash(id self, SEL _cmd, id window) {
    os_log(YQTweakLog(), "[YQNoAds] block -[LY_XAdSplashAd showAdInWindow:]");
}

static IMP orig_RM_showSplash;
static void hook_RM_showSplash(id self, SEL _cmd, id window) {
    os_log(YQTweakLog(), "[YQNoAds] block -[RichmobSplashAdManger showAdInWindowWithWindow:]");
}

static IMP orig_RM_showSplashVC;
static void hook_RM_showSplashVC(id self, SEL _cmd, id vc) {
    os_log(YQTweakLog(), "[YQNoAds] block -[RichmobSplashAdManger showAdInControllerWithViewController:]");
}

static IMP orig_UBiX_showSplash;
static void hook_UBiX_showSplash(id self, SEL _cmd, id window, id bottom) {
    os_log(YQTweakLog(), "[YQNoAds] block -[UBiXSplashAd showAdToWindow:bottomView:]");
}

static IMP orig_CSJ_showSplash;
static void hook_CSJ_showSplash(id self, SEL _cmd, id vc) {
    os_log(YQTweakLog(), "[YQNoAds] block -[CSJSplashAd showSplashViewInRootViewController:]");
}

static IMP orig_YT_showSplash;
static void hook_YT_showSplash(id self, SEL _cmd, id window) {
    os_log(YQTweakLog(), "[YQNoAds] block -[YTSplashAd showAdInWindow:]");
}

static IMP orig_Menta47Splash_show;
static void hook_Menta47Splash_show(id self, SEL _cmd, id window, id param) {
    os_log(YQTweakLog(), "[YQNoAds] block -[MentaVL47FSplashAdapter showSplashAdInWindow:parameter:]");
}

static IMP orig_GMSplash_show;
static void hook_GMSplash_show(id self, SEL _cmd, id vc) {
    os_log(YQTweakLog(), "[YQNoAds] block -[GMSplashAd showSplashViewInRootViewController:]");
}

static IMP orig_FancySplash_show;
static void hook_FancySplash_show(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[FancySplashAd showSplashAd]");
}

static IMP orig_ADSuyiSplash;
static void hook_ADSuyiSplash(id self, SEL _cmd, id window) {
    os_log(YQTweakLog(), "[YQNoAds] block -[ADSuyiADNative showSplashAdWithWindow:]");
}


#pragma mark - 首页广告

static IMP orig_home_checkAndShowAd;
static BOOL hook_home_checkAndShowAd(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[TStydyViewController checkAndShowAd] -> NO");
    return NO;
}

static IMP orig_home_showAD;
static void hook_home_showAD(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[TStydyViewController showAD]");
}

static IMP orig_home_requestFuchuang;
static void hook_home_requestFuchuang(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[TStydyViewController requestFuchuangAD]");
}

static IMP orig_home_setupFuchuang;
static void hook_home_setupFuchuang(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[TStydyViewController setupFuchuangAdView]");
}

static IMP orig_home_showPopMsg;
static void hook_home_showPopMsg(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[TStydyViewController showPopMsg]");
}

static IMP orig_home_getAD;
static void hook_home_getAD(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[TStydyViewController getAD]");
}

static IMP orig_PSPopup_showPopMsg;
static void hook_PSPopup_showPopMsg(id self, SEL _cmd) {
    os_log(YQTweakLog(), "[YQNoAds] block -[PSPopup showPopMsg]");
}

#pragma mark - Initialize

__attribute__((constructor)) static void TweakInitialize(void) {
    os_log(YQTweakLog(), "ApelinLoaded %{public}s in %{public}s", APELIN_BUILD_ID, getprogname());

    Class app = objc_getClass("AppDelegate");
    if (app != Nil) {
        HookInstance(app, sel_registerName("startSplash"), (IMP)hook_startSplash, &orig_startSplash);
        HookInstance(app, sel_registerName("hotShowSplashScreen"), (IMP)hook_hotShowSplashScreen, &orig_hotShowSplashScreen);
        HookInstance(app, sel_registerName("newSplashWelcome"), (IMP)hook_newSplashWelcome, &orig_newSplashWelcome);
        HookInstance(app, sel_registerName("splashScreen"), (IMP)hook_splashScreen, &orig_splashScreen);
        HookInstance(app, sel_registerName("loadTopOnSplashAd"), (IMP)hook_loadTopOnSplashAd, &orig_loadTopOnSplashAd);
        HookInstance(app, sel_registerName("showToponSplashAd"), (IMP)hook_showToponSplashAd, &orig_showToponSplashAd);
        HookInstance(app, sel_registerName("loadTobidSplashAd"), (IMP)hook_loadTobidSplashAd, &orig_loadTobidSplashAd);
        HookInstance(app, sel_registerName("entryAdScenario"), (IMP)hook_entryAdScenario, &orig_entryAdScenario);
        HookInstance(app, sel_registerName("showAd"), (IMP)hook_showAd, &orig_showAd);
    }

    Class home = objc_getClass("TStydyViewController");
    if (home != Nil) {
        HookInstance(home, sel_registerName("checkAndShowAd"), (IMP)hook_home_checkAndShowAd, &orig_home_checkAndShowAd);
        HookInstance(home, sel_registerName("showAD"), (IMP)hook_home_showAD, &orig_home_showAD);
        HookInstance(home, sel_registerName("requestFuchuangAD"), (IMP)hook_home_requestFuchuang, &orig_home_requestFuchuang);
        HookInstance(home, sel_registerName("setupFuchuangAdView"), (IMP)hook_home_setupFuchuang, &orig_home_setupFuchuang);
        HookInstance(home, sel_registerName("showPopMsg"), (IMP)hook_home_showPopMsg, &orig_home_showPopMsg);
        HookInstance(home, sel_registerName("getAD"), (IMP)hook_home_getAD, &orig_home_getAD);
    }
    Class pspop = objc_getClass("PSPopup");
    if (pspop != Nil) {
        HookInstance(pspop, sel_registerName("showPopMsg"), (IMP)hook_PSPopup_showPopMsg, &orig_PSPopup_showPopMsg);
    }

    Class splashView = objc_getClass("YQSplashView");
    if (splashView != Nil) {
        HookInstance(splashView, sel_registerName("checkShowSplash"), (IMP)hook_checkShowSplash, &orig_checkShowSplash);
        HookInstance(splashView, sel_registerName("showActiveGuidPage"), (IMP)hook_showActiveGuidPage, &orig_showActiveGuidPage);
        HookInstance(splashView, sel_registerName("jgAdActive"), (IMP)hook_jgAdActive, &orig_jgAdActive);
        HookInstance(splashView, sel_registerName("requestImage"), (IMP)hook_requestImage, &orig_requestImage);
    }
    Class feedback = objc_getClass("YQSplashAdFeedbackPresenter");
    if (feedback != Nil) {
        HookInstance(feedback, sel_registerName("showEntryInWindow:"), (IMP)hook_showEntryInWindow, &orig_showEntryInWindow);
    }

    Class cjShow = objc_getClass("CJShowManager");
    if (cjShow != Nil) {
        HookInstance(cjShow, sel_registerName("showSplashAd:adInstance:baseAdInfo:"), (IMP)hook_CJ_showSplashAd, &orig_CJ_showSplashAd);
        HookInstance(cjShow, sel_registerName("showAdRootViewController:adInstance:adtype:"), (IMP)hook_CJ_showAdRoot, &orig_CJ_showAdRoot);
        HookInstance(cjShow, sel_registerName("showRewardVideoRootViewController:reward:"), (IMP)hook_CJ_showReward, &orig_CJ_showReward);
        HookInstance(cjShow, sel_registerName("showInterstitialRootViewController:interstitial:"), (IMP)hook_CJ_showInterstitial, &orig_CJ_showInterstitial);
        HookInstance(cjShow, sel_registerName("showFullscreenVideoRootViewController:fullscreen:"), (IMP)hook_CJ_showFullscreen, &orig_CJ_showFullscreen);
    }
    Class cjSplashAd = objc_getClass("CJSplashAd");
    if (cjSplashAd != Nil) {
        HookInstance(cjSplashAd, sel_registerName("showSplashAdToWindow:"), (IMP)hook_CJ_splashShow, &orig_CJ_splashShow);
        HookInstance(cjSplashAd, sel_registerName("loadAdData"), (IMP)hook_CJ_splashLoad, &orig_CJ_splashLoad);
    }
    Class cjSplashView = objc_getClass("CJSplashView");
    if (cjSplashView != Nil) {
        HookInstance(cjSplashView, sel_registerName("showToWindowSplash:bottom:"), (IMP)hook_CJ_splashViewShow, &orig_CJ_splashViewShow);
        HookInstance(cjSplashView, sel_registerName("loadAdData:adKey:appKey:timestamp:"), (IMP)hook_CJ_splashViewLoad, &orig_CJ_splashViewLoad);
    }
    Class cjViewModel = objc_getClass("CJADViewModel");
    if (cjViewModel != Nil) {
        HookInstance(cjViewModel, sel_registerName("requestAdSortData"), (IMP)hook_CJ_adViewModelRequest, &orig_CJ_adViewModelRequest);
    }
    Class cjNativeReq = objc_getClass("CJNaiveADRequest");
    if (cjNativeReq != Nil) {
        HookInstance(cjNativeReq, sel_registerName("loadSplashAd"), (IMP)hook_CJ_loadSplashAd, &orig_CJ_loadSplashAd);
        HookInstance(cjNativeReq, sel_registerName("loadInterstitalAd"), (IMP)hook_CJ_loadInterstitial, &orig_CJ_loadInterstitial);
        HookInstance(cjNativeReq, sel_registerName("loadRewardVideoAd"), (IMP)hook_CJ_loadReward, &orig_CJ_loadReward);
    }
    Class cjReward = objc_getClass("CJRewardVideoAd");
    if (cjReward != Nil) {
        HookInstance(cjReward, sel_registerName("loadAdData"), (IMP)hook_CJ_rewardLoad, &orig_CJ_rewardLoad);
        HookInstance(cjReward, sel_registerName("showFromRootViewController:"), (IMP)hook_CJ_rewardShow, &orig_CJ_rewardShow);
    }
    Class cjInter = objc_getClass("CJInterstitialAd");
    if (cjInter != Nil) {
        HookInstance(cjInter, sel_registerName("loadAdData"), (IMP)hook_CJ_interstitialLoad, &orig_CJ_interstitialLoad);
        HookInstance(cjInter, sel_registerName("showFromRootViewController:"), (IMP)hook_CJ_interstitialShow, &orig_CJ_interstitialShow);
    }
    Class cjFull = objc_getClass("CJFullscreenVideoAd");
    if (cjFull != Nil) {
        HookInstance(cjFull, sel_registerName("loadAdData"), (IMP)hook_CJ_fullscreenLoad, &orig_CJ_fullscreenLoad);
        HookInstance(cjFull, sel_registerName("showFromRootViewController:"), (IMP)hook_CJ_fullscreenShow, &orig_CJ_fullscreenShow);
    }
    Class cjScene = objc_getClass("CJBaseSceneController");
    if (cjScene != Nil) {
        HookInstance(cjScene, sel_registerName("loadRewardVideoAd"), (IMP)hook_CJ_base_loadReward, &orig_CJ_base_loadReward);
        HookInstance(cjScene, sel_registerName("loadInterstitialAd"), (IMP)hook_CJ_base_loadInterstitial, &orig_CJ_base_loadInterstitial);
    }

    Class wmSplash = objc_getClass("WindMillSplashAdManager");
    if (wmSplash != Nil) {
        HookInstance(wmSplash, sel_registerName("showAdInWindow:"), (IMP)hook_WM_showAdInWindow, &orig_WM_showAdInWindow);
        HookInstance(wmSplash, sel_registerName("showSplashAdFromRootViewController:adapter:nativeAds:"), (IMP)hook_WM_splashShowFromRoot, &orig_WM_splashShowFromRoot);
    }
    Class hxSplash = objc_getClass("HXSplashAd");
    if (hxSplash != Nil) {
        HookInstance(hxSplash, sel_registerName("showAdToWindow:bottomView:"), (IMP)hook_HX_showSplash, &orig_HX_showSplash);
        HookInstance(hxSplash, sel_registerName("showAdToWindow:"), (IMP)hook_HX_showAdToWindow, &orig_HX_showAdToWindow);
    }
    Class atManager = objc_getClass("ATAdManager");
    if (atManager != Nil) {
        HookClassMethod(atManager, sel_registerName("showSplashWithPlacementID:scene:window:delegate:"), (IMP)hook_AT_showSplash, &orig_AT_showSplash);
    }
    Class mvSplash = objc_getClass("MVlionSplashAd");
    if (mvSplash != Nil) {
        HookInstance(mvSplash, sel_registerName("showSplashAdInWindow:"), (IMP)hook_MV_showSplash, &orig_MV_showSplash);
    }
    Class bzSplash = objc_getClass("BeiZiSplash");
    if (bzSplash != Nil) {
        HookInstance(bzSplash, sel_registerName("BeiZi_showSplashAdWithWindow:"), (IMP)hook_BZ_showSplash, &orig_BZ_showSplash);
    }
    Class cxhSplash = objc_getClass("CXHAdSDKSplashAd");
    if (cxhSplash != Nil) {
        HookInstance(cxhSplash, sel_registerName("showSplashAdInWindow:"), (IMP)hook_CXH_showSplashInWindow, &orig_CXH_showSplashInWindow);
        HookInstance(cxhSplash, sel_registerName("showSplashInWindow:bottomView:"), (IMP)hook_CXH_showSplashInWindowBottom, &orig_CXH_showSplashInWindowBottom);
    }
    Class mentaSplash = objc_getClass("MentaVL45SplashAd");
    if (mentaSplash != Nil) {
        HookInstance(mentaSplash, sel_registerName("showAdInWindow:"), (IMP)hook_Menta_showSplash, &orig_Menta_showSplash);
    }
    Class flinkSplash = objc_getClass("FLinkS2SSplashManager");
    if (flinkSplash != Nil) {
        HookInstance(flinkSplash, sel_registerName("showSplashAdInWindow:withBottomView:"), (IMP)hook_Flink_showSplash, &orig_Flink_showSplash);
    }
    Class lySplash = objc_getClass("LY_XAdSplashAd");
    if (lySplash != Nil) {
        HookInstance(lySplash, sel_registerName("showAdInWindow:"), (IMP)hook_LY_showSplash, &orig_LY_showSplash);
    }
    Class rmSplash = objc_getClass("RichmobSplashAdManger");
    if (rmSplash != Nil) {
        HookInstance(rmSplash, sel_registerName("showAdInWindowWithWindow:"), (IMP)hook_RM_showSplash, &orig_RM_showSplash);
        HookInstance(rmSplash, sel_registerName("showAdInControllerWithViewController:"), (IMP)hook_RM_showSplashVC, &orig_RM_showSplashVC);
    }
    Class ubixSplash = objc_getClass("UBiXSplashAd");
    if (ubixSplash != Nil) {
        HookInstance(ubixSplash, sel_registerName("showAdToWindow:bottomView:"), (IMP)hook_UBiX_showSplash, &orig_UBiX_showSplash);
    }
    Class csjSplash = objc_getClass("CSJSplashAd");
    if (csjSplash != Nil) {
        HookInstance(csjSplash, sel_registerName("showSplashViewInRootViewController:"), (IMP)hook_CSJ_showSplash, &orig_CSJ_showSplash);
    }
    Class ytSplash = objc_getClass("YTSplashAd");
    if (ytSplash != Nil) {
        HookInstance(ytSplash, sel_registerName("showAdInWindow:"), (IMP)hook_YT_showSplash, &orig_YT_showSplash);
    }
    Class menta47 = objc_getClass("MentaVL47FSplashAdapter");
    if (menta47 != Nil) {
        HookInstance(menta47, sel_registerName("showSplashAdInWindow:parameter:"), (IMP)hook_Menta47Splash_show, &orig_Menta47Splash_show);
    }
    Class gmSplash = objc_getClass("GMSplashAd");
    if (gmSplash != Nil) {
        HookInstance(gmSplash, sel_registerName("showSplashViewInRootViewController:"), (IMP)hook_GMSplash_show, &orig_GMSplash_show);
    }
    Class fancySplash = objc_getClass("FancySplashAd");
    if (fancySplash != Nil) {
        HookInstance(fancySplash, sel_registerName("showSplashAd"), (IMP)hook_FancySplash_show, &orig_FancySplash_show);
    }
    Class adsuyi = objc_getClass("ADSuyiADNative");
    if (adsuyi != Nil) {
        HookInstance(adsuyi, sel_registerName("showSplashAdWithWindow:"), (IMP)hook_ADSuyiSplash, &orig_ADSuyiSplash);
    }
}
