.class public Lcom/xpay/app/MainActivity;
.super Lorg/apache/cordova/CordovaActivity;
.source "MainActivity.java"


# static fields
.field private static final REQUEST_EXTERNAL_STORAGE:I = 0x1

.field private static isReady:Z = true


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Lorg/apache/cordova/CordovaActivity;-><init>()V

    return-void
.end method

.method static synthetic access$002(Z)Z
    .locals 0

    .line 50
    sput-boolean p0, Lcom/xpay/app/MainActivity;->isReady:Z

    return p0
.end method

.method static synthetic lambda$onCreate$0()Z
    .locals 1

    .line 83
    sget-boolean v0, Lcom/xpay/app/MainActivity;->isReady:Z

    return v0
.end method

.method private setStatusBarVisible(Z)V
    .locals 2

    const/16 v0, 0x400

    const/16 v1, 0x800

    if-eqz p1, :cond_0

    .line 128
    invoke-virtual {p0}, Lcom/xpay/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->clearFlags(I)V

    .line 129
    invoke-virtual {p0}, Lcom/xpay/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->addFlags(I)V

    goto :goto_0

    .line 131
    :cond_0
    invoke-virtual {p0}, Lcom/xpay/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 132
    invoke-virtual {p0}, Lcom/xpay/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    :goto_0
    return-void
.end method

.method private setUserAgent()V
    .locals 2

    .line 99
    iget-object v0, p0, Lcom/xpay/app/MainActivity;->appView:Lorg/apache/cordova/CordovaWebView;

    invoke-interface {v0}, Lorg/apache/cordova/CordovaWebView;->getEngine()Lorg/apache/cordova/CordovaWebViewEngine;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/cordova/CordovaWebViewEngine;->getView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 100
    invoke-static {}, Lcom/xpay/utils/CommonUtils;->getUserAgent()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 117
    invoke-super {p0, p1}, Lorg/apache/cordova/CordovaActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 58
    invoke-super {p0, p1}, Lorg/apache/cordova/CordovaActivity;->onCreate(Landroid/os/Bundle;)V

    .line 59
    invoke-static {p0}, Landroidx/core/splashscreen/SplashScreen;->installSplashScreen(Landroid/app/Activity;)Landroidx/core/splashscreen/SplashScreen;

    move-result-object p1

    .line 61
    invoke-virtual {p0}, Lcom/xpay/app/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 62
    const-string v1, "cdvStartInBackground"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 63
    invoke-virtual {p0, v0}, Lcom/xpay/app/MainActivity;->moveTaskToBack(Z)Z

    .line 79
    :cond_0
    iget-object v0, p0, Lcom/xpay/app/MainActivity;->launchUrl:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/xpay/app/MainActivity;->loadUrl(Ljava/lang/String;)V

    .line 82
    new-instance v0, Lcom/xpay/app/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/xpay/app/MainActivity$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, v0}, Landroidx/core/splashscreen/SplashScreen;->setKeepOnScreenCondition(Landroidx/core/splashscreen/SplashScreen$KeepOnScreenCondition;)V

    .line 85
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v0, Lcom/xpay/app/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/xpay/app/MainActivity$1;-><init>(Lcom/xpay/app/MainActivity;)V

    const-wide/16 v1, 0x5dc

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 92
    invoke-direct {p0}, Lcom/xpay/app/MainActivity;->setUserAgent()V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 110
    invoke-super {p0}, Lorg/apache/cordova/CordovaActivity;->onDestroy()V

    .line 111
    invoke-static {p0}, Lcom/xpay/app/MyApplication;->removeActivity(Landroid/app/Activity;)V

    .line 112
    invoke-static {}, Lcom/xpay/app/MyApplication;->clearActivityList()V

    const/4 v0, 0x0

    .line 113
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    .line 154
    invoke-super {p0, p1, p2, p3}, Lorg/apache/cordova/CordovaActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/4 p2, 0x1

    if-eq p1, p2, :cond_0

    return-void

    .line 157
    :cond_0
    array-length p1, p3

    const/4 v0, 0x0

    if-lez p1, :cond_1

    aget p1, p3, v0

    if-nez p1, :cond_1

    .line 158
    sput-boolean p2, Lcom/xpay/app/VersionManager;->havePermission:Z

    .line 159
    invoke-static {p0}, Lcom/xpay/app/VersionManager;->getAppVisonCode(Landroid/content/Context;)V

    goto :goto_0

    .line 161
    :cond_1
    sput-boolean v0, Lcom/xpay/app/VersionManager;->havePermission:Z

    :goto_0
    return-void
.end method

.method public onResume()V
    .locals 0

    .line 104
    invoke-super {p0}, Lorg/apache/cordova/CordovaActivity;->onResume()V

    return-void
.end method

.method protected setStatusBar()V
    .locals 2

    .line 137
    invoke-virtual {p0}, Lcom/xpay/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x500

    .line 140
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 147
    invoke-virtual {p0}, Lcom/xpay/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 148
    invoke-virtual {p0}, Lcom/xpay/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x2400

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method
