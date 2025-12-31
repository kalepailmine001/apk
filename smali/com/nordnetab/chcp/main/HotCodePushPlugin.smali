.class public Lcom/nordnetab/chcp/main/HotCodePushPlugin;
.super Lorg/apache/cordova/CordovaPlugin;
.source "HotCodePushPlugin.java"


# static fields
.field private static final FILE_PREFIX:Ljava/lang/String; = "file://"

.field private static final LOCAL_ASSETS_FOLDER:Ljava/lang/String; = "file:///android_asset/www"

.field private static final WWW_FOLDER:Ljava/lang/String; = "www"


# instance fields
.field private appConfigStorage:Lcom/nordnetab/chcp/main/storage/IObjectFileStorage;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/nordnetab/chcp/main/storage/IObjectFileStorage<",
            "Lcom/nordnetab/chcp/main/config/ApplicationConfig;",
            ">;"
        }
    .end annotation
.end field

.field private chcpXmlConfig:Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;

.field private defaultCallbackStoredResults:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/cordova/PluginResult;",
            ">;"
        }
    .end annotation
.end field

.field private defaultFetchUpdateOptions:Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;

.field private dontReloadOnStart:Z

.field private downloadJsCallback:Lorg/apache/cordova/CallbackContext;

.field private fileStructure:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

.field private handler:Landroid/os/Handler;

.field private installJsCallback:Lorg/apache/cordova/CallbackContext;

.field private isPluginReadyForWork:Z

.field private jsDefaultCallback:Lorg/apache/cordova/CallbackContext;

.field private pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

.field private pluginInternalPrefsStorage:Lcom/nordnetab/chcp/main/storage/IObjectPreferenceStorage;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/nordnetab/chcp/main/storage/IObjectPreferenceStorage<",
            "Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;",
            ">;"
        }
    .end annotation
.end field

.field private startingPage:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 64
    invoke-direct {p0}, Lorg/apache/cordova/CordovaPlugin;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/nordnetab/chcp/main/HotCodePushPlugin;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->redirectToLocalStorageIndexPage()V

    return-void
.end method

.method private cleanupFileSystemFromOldReleases()V
    .locals 4

    .line 925
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getCurrentReleaseVersionName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 929
    :cond_0
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->cordova:Lorg/apache/cordova/CordovaInterface;

    invoke-interface {v0}, Lorg/apache/cordova/CordovaInterface;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    .line 930
    invoke-virtual {v1}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getCurrentReleaseVersionName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    .line 931
    invoke-virtual {v2}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getPreviousReleaseVersionName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    .line 932
    invoke-virtual {v3}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getReadyForInstallationReleaseVersionName()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    .line 929
    invoke-static {v0, v1}, Lcom/nordnetab/chcp/main/utils/CleanUpHelper;->removeReleaseFolders(Landroid/content/Context;[Ljava/lang/String;)V

    return-void
.end method

.method private dispatchDefaultCallbackStoredResults()V
    .locals 2

    .line 290
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->defaultCallbackStoredResults:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->jsDefaultCallback:Lorg/apache/cordova/CallbackContext;

    if-nez v0, :cond_0

    goto :goto_1

    .line 294
    :cond_0
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->defaultCallbackStoredResults:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/cordova/PluginResult;

    .line 295
    invoke-direct {p0, v1}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->sendMessageToDefaultCallback(Lorg/apache/cordova/PluginResult;)Z

    goto :goto_0

    .line 298
    :cond_1
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->defaultCallbackStoredResults:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    :cond_2
    :goto_1
    return-void
.end method

.method private fetchUpdate()V
    .locals 2

    .line 470
    new-instance v0, Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;

    invoke-direct {v0}, Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;-><init>()V

    const/4 v1, 0x0

    invoke-direct {p0, v1, v0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->fetchUpdate(Lorg/apache/cordova/CallbackContext;Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;)V

    return-void
.end method

.method private fetchUpdate(Lorg/apache/cordova/CallbackContext;Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;)V
    .locals 4

    .line 480
    iget-boolean v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->isPluginReadyForWork:Z

    if-nez v0, :cond_0

    return-void

    .line 485
    :cond_0
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->chcpXmlConfig:Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;->getConfigUrl()Ljava/lang/String;

    move-result-object v0

    if-nez p2, :cond_1

    .line 487
    iget-object p2, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->defaultFetchUpdateOptions:Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;

    :cond_1
    const/4 v1, 0x0

    if-eqz p2, :cond_2

    .line 490
    invoke-virtual {p2}, Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;->getRequestHeaders()Ljava/util/Map;

    move-result-object v2

    .line 491
    invoke-virtual {p2}, Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;->getConfigURL()Ljava/lang/String;

    move-result-object p2

    .line 492
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    move-object v0, p2

    goto :goto_0

    :cond_2
    move-object v2, v1

    .line 497
    :cond_3
    :goto_0
    iget-object p2, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->cordova:Lorg/apache/cordova/CordovaInterface;

    invoke-interface {p2}, Lorg/apache/cordova/CordovaInterface;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object p2

    invoke-static {p2}, Lcom/nordnetab/chcp/main/updater/UpdateDownloadRequest;->builder(Landroid/content/Context;)Lcom/nordnetab/chcp/main/updater/UpdateDownloadRequest$Builder;

    move-result-object p2

    .line 498
    invoke-virtual {p2, v0}, Lcom/nordnetab/chcp/main/updater/UpdateDownloadRequest$Builder;->setConfigURL(Ljava/lang/String;)Lcom/nordnetab/chcp/main/updater/UpdateDownloadRequest$Builder;

    move-result-object p2

    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->chcpXmlConfig:Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;

    .line 499
    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;->getNativeInterfaceVersion()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/nordnetab/chcp/main/updater/UpdateDownloadRequest$Builder;->setCurrentNativeVersion(I)Lcom/nordnetab/chcp/main/updater/UpdateDownloadRequest$Builder;

    move-result-object p2

    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    .line 500
    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getCurrentReleaseVersionName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/nordnetab/chcp/main/updater/UpdateDownloadRequest$Builder;->setCurrentReleaseVersion(Ljava/lang/String;)Lcom/nordnetab/chcp/main/updater/UpdateDownloadRequest$Builder;

    move-result-object p2

    .line 501
    invoke-virtual {p2, v2}, Lcom/nordnetab/chcp/main/updater/UpdateDownloadRequest$Builder;->setRequestHeaders(Ljava/util/Map;)Lcom/nordnetab/chcp/main/updater/UpdateDownloadRequest$Builder;

    move-result-object p2

    .line 502
    invoke-virtual {p2}, Lcom/nordnetab/chcp/main/updater/UpdateDownloadRequest$Builder;->build()Lcom/nordnetab/chcp/main/updater/UpdateDownloadRequest;

    move-result-object p2

    .line 504
    invoke-static {p2}, Lcom/nordnetab/chcp/main/updater/UpdatesLoader;->downloadUpdate(Lcom/nordnetab/chcp/main/updater/UpdateDownloadRequest;)Lcom/nordnetab/chcp/main/model/ChcpError;

    move-result-object p2

    .line 505
    sget-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->NONE:Lcom/nordnetab/chcp/main/model/ChcpError;

    if-eq p2, v0, :cond_5

    if-eqz p1, :cond_4

    .line 507
    const-string v0, "chcp_updateLoadFailed"

    invoke-static {v0, v1, p2}, Lcom/nordnetab/chcp/main/js/PluginResultHelper;->createPluginResult(Ljava/lang/String;Ljava/util/Map;Lcom/nordnetab/chcp/main/model/ChcpError;)Lorg/apache/cordova/PluginResult;

    move-result-object p2

    .line 508
    invoke-virtual {p1, p2}, Lorg/apache/cordova/CallbackContext;->sendPluginResult(Lorg/apache/cordova/PluginResult;)V

    :cond_4
    return-void

    :cond_5
    if-eqz p1, :cond_6

    .line 514
    iput-object p1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->downloadJsCallback:Lorg/apache/cordova/CallbackContext;

    :cond_6
    return-void
.end method

.method private getStartingPage()Ljava/lang/String;
    .locals 3

    .line 639
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->startingPage:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 640
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->startingPage:Ljava/lang/String;

    return-object v0

    .line 643
    :cond_0
    new-instance v0, Lorg/apache/cordova/ConfigXmlParser;

    invoke-direct {v0}, Lorg/apache/cordova/ConfigXmlParser;-><init>()V

    .line 644
    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->cordova:Lorg/apache/cordova/CordovaInterface;

    invoke-interface {v1}, Lorg/apache/cordova/CordovaInterface;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/cordova/ConfigXmlParser;->parse(Landroid/content/Context;)V

    .line 645
    invoke-virtual {v0}, Lorg/apache/cordova/ConfigXmlParser;->getLaunchUrl()Ljava/lang/String;

    move-result-object v0

    .line 647
    const-string v1, "file:///android_asset/www"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->startingPage:Ljava/lang/String;

    return-object v0
.end method

.method private installUpdate(Lorg/apache/cordova/CallbackContext;)V
    .locals 3

    .line 525
    iget-boolean v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->isPluginReadyForWork:Z

    if-nez v0, :cond_0

    return-void

    .line 529
    :cond_0
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->cordova:Lorg/apache/cordova/CordovaInterface;

    invoke-interface {v0}, Lorg/apache/cordova/CordovaInterface;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v1}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getReadyForInstallationReleaseVersionName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v2}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getCurrentReleaseVersionName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/nordnetab/chcp/main/updater/UpdatesInstaller;->install(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/nordnetab/chcp/main/model/ChcpError;

    move-result-object v0

    .line 530
    sget-object v1, Lcom/nordnetab/chcp/main/model/ChcpError;->NONE:Lcom/nordnetab/chcp/main/model/ChcpError;

    if-eq v0, v1, :cond_2

    if-eqz p1, :cond_1

    .line 532
    const-string v1, "chcp_updateInstallFailed"

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Lcom/nordnetab/chcp/main/js/PluginResultHelper;->createPluginResult(Ljava/lang/String;Ljava/util/Map;Lcom/nordnetab/chcp/main/model/ChcpError;)Lorg/apache/cordova/PluginResult;

    move-result-object v0

    .line 533
    invoke-virtual {p1, v0}, Lorg/apache/cordova/CallbackContext;->sendPluginResult(Lorg/apache/cordova/PluginResult;)V

    :cond_1
    return-void

    :cond_2
    if-eqz p1, :cond_3

    .line 540
    iput-object p1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->installJsCallback:Lorg/apache/cordova/CallbackContext;

    :cond_3
    return-void
.end method

.method private installWwwFolder()V
    .locals 3

    const/4 v0, 0x0

    .line 583
    iput-boolean v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->isPluginReadyForWork:Z

    .line 586
    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v1}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->isWwwFolderInstalled()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 587
    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v1, v0}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->setWwwFolderInstalled(Z)V

    .line 588
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->setReadyForInstallationReleaseVersionName(Ljava/lang/String;)V

    .line 589
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v0, v1}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->setPreviousReleaseVersionName(Ljava/lang/String;)V

    .line 591
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->cordova:Lorg/apache/cordova/CordovaInterface;

    invoke-interface {v0}, Lorg/apache/cordova/CordovaInterface;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    const-string v1, "chcp.json"

    invoke-static {v0, v1}, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->configFromAssets(Landroid/content/Context;Ljava/lang/String;)Lcom/nordnetab/chcp/main/config/ApplicationConfig;

    move-result-object v0

    .line 592
    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->getContentConfig()Lcom/nordnetab/chcp/main/config/ContentConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/ContentConfig;->getReleaseVersion()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->setCurrentReleaseVersionName(Ljava/lang/String;)V

    .line 594
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefsStorage:Lcom/nordnetab/chcp/main/storage/IObjectPreferenceStorage;

    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-interface {v0, v1}, Lcom/nordnetab/chcp/main/storage/IObjectPreferenceStorage;->storeInPreference(Ljava/lang/Object;)Z

    .line 597
    :cond_0
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->cordova:Lorg/apache/cordova/CordovaInterface;

    invoke-interface {v0}, Lorg/apache/cordova/CordovaInterface;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->fileStructure:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    invoke-virtual {v1}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->getWwwFolder()Ljava/lang/String;

    move-result-object v1

    const-string v2, "www"

    invoke-static {v0, v2, v1}, Lcom/nordnetab/chcp/main/utils/AssetsHelper;->copyAssetDirectoryToAppDirectory(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private isApplicationHasBeenUpdated()Z
    .locals 2

    .line 576
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getAppBuildVersion()I

    move-result v0

    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->cordova:Lorg/apache/cordova/CordovaInterface;

    invoke-interface {v1}, Lorg/apache/cordova/CordovaInterface;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v1

    invoke-static {v1}, Lcom/nordnetab/chcp/main/utils/VersionHelper;->applicationVersionCode(Landroid/content/Context;)I

    move-result v1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isPluginReadyForWork()Z
    .locals 3

    .line 554
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->isWwwFolderExists()Z

    move-result v0

    .line 555
    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v1}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->isWwwFolderInstalled()Z

    move-result v1

    .line 556
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->isApplicationHasBeenUpdated()Z

    move-result v2

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    if-nez v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isWwwFolderExists()Z
    .locals 2

    .line 567
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->fileStructure:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    invoke-virtual {v1}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->getWwwFolder()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    return v0
.end method

.method private jsFetchUpdate(Lorg/apache/cordova/CallbackContext;Lorg/apache/cordova/CordovaArgs;)V
    .locals 2

    .line 336
    iget-boolean v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->isPluginReadyForWork:Z

    if-nez v0, :cond_0

    .line 337
    const-string p2, "chcp_updateLoadFailed"

    invoke-direct {p0, p2, p1}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->sendPluginNotReadyToWork(Ljava/lang/String;Lorg/apache/cordova/CallbackContext;)V

    return-void

    .line 343
    :cond_0
    :try_start_0
    new-instance v0, Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;

    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Lorg/apache/cordova/CordovaArgs;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p2

    invoke-direct {v0, p2}, Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;-><init>(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 347
    :goto_0
    invoke-direct {p0, p1, v0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->fetchUpdate(Lorg/apache/cordova/CallbackContext;Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;)V

    return-void
.end method

.method private jsGetVersionInfo(Lorg/apache/cordova/CallbackContext;)V
    .locals 4

    .line 456
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->cordova:Lorg/apache/cordova/CordovaInterface;

    invoke-interface {v0}, Lorg/apache/cordova/CordovaInterface;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    .line 457
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 458
    iget-object v2, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v2}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getCurrentReleaseVersionName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "currentWebVersion"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 459
    iget-object v2, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v2}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getReadyForInstallationReleaseVersionName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "readyToInstallWebVersion"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 460
    iget-object v2, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v2}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getPreviousReleaseVersionName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "previousWebVersion"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 461
    const-string v2, "appVersion"

    invoke-static {v0}, Lcom/nordnetab/chcp/main/utils/VersionHelper;->applicationVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 462
    invoke-static {v0}, Lcom/nordnetab/chcp/main/utils/VersionHelper;->applicationVersionCode(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v2, "buildVersion"

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x0

    .line 464
    invoke-static {v0, v1, v0}, Lcom/nordnetab/chcp/main/js/PluginResultHelper;->createPluginResult(Ljava/lang/String;Ljava/util/Map;Lcom/nordnetab/chcp/main/model/ChcpError;)Lorg/apache/cordova/PluginResult;

    move-result-object v0

    .line 465
    invoke-virtual {p1, v0}, Lorg/apache/cordova/CallbackContext;->sendPluginResult(Lorg/apache/cordova/PluginResult;)V

    return-void
.end method

.method private jsInit(Lorg/apache/cordova/CallbackContext;)V
    .locals 1

    .line 307
    iput-object p1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->jsDefaultCallback:Lorg/apache/cordova/CallbackContext;

    .line 308
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->dispatchDefaultCallbackStoredResults()V

    .line 314
    iget-object p1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/nordnetab/chcp/main/HotCodePushPlugin$1;

    invoke-direct {v0, p0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin$1;-><init>(Lcom/nordnetab/chcp/main/HotCodePushPlugin;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 323
    iget-object p1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->chcpXmlConfig:Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;

    invoke-virtual {p1}, Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;->isAutoDownloadIsAllowed()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 324
    invoke-static {}, Lcom/nordnetab/chcp/main/updater/UpdatesInstaller;->isInstalling()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {}, Lcom/nordnetab/chcp/main/updater/UpdatesLoader;->isExecuting()Z

    move-result p1

    if-nez p1, :cond_0

    .line 325
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->fetchUpdate()V

    :cond_0
    return-void
.end method

.method private jsInstallUpdate(Lorg/apache/cordova/CallbackContext;)V
    .locals 1

    .line 357
    iget-boolean v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->isPluginReadyForWork:Z

    if-nez v0, :cond_0

    .line 358
    const-string v0, "chcp_updateInstallFailed"

    invoke-direct {p0, v0, p1}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->sendPluginNotReadyToWork(Ljava/lang/String;Lorg/apache/cordova/CallbackContext;)V

    return-void

    .line 362
    :cond_0
    invoke-direct {p0, p1}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->installUpdate(Lorg/apache/cordova/CallbackContext;)V

    return-void
.end method

.method private jsIsUpdateAvailableForInstallation(Lorg/apache/cordova/CallbackContext;)V
    .locals 4

    .line 437
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getReadyForInstallationReleaseVersionName()Ljava/lang/String;

    move-result-object v0

    .line 438
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 439
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 440
    const-string v3, "readyToInstallVersion"

    invoke-interface {v1, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 441
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getCurrentReleaseVersionName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "currentVersion"

    invoke-interface {v1, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, v2

    goto :goto_0

    .line 443
    :cond_0
    sget-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->NOTHING_TO_INSTALL:Lcom/nordnetab/chcp/main/model/ChcpError;

    move-object v1, v2

    .line 446
    :goto_0
    invoke-static {v2, v1, v0}, Lcom/nordnetab/chcp/main/js/PluginResultHelper;->createPluginResult(Ljava/lang/String;Ljava/util/Map;Lcom/nordnetab/chcp/main/model/ChcpError;)Lorg/apache/cordova/PluginResult;

    move-result-object v0

    .line 447
    invoke-virtual {p1, v0}, Lorg/apache/cordova/CallbackContext;->sendPluginResult(Lorg/apache/cordova/PluginResult;)V

    return-void
.end method

.method private jsRequestAppUpdate(Lorg/apache/cordova/CordovaArgs;Lorg/apache/cordova/CallbackContext;)V
    .locals 3

    .line 408
    iget-boolean v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->isPluginReadyForWork:Z

    if-nez v0, :cond_0

    .line 409
    const-string p1, ""

    invoke-direct {p0, p1, p2}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->sendPluginNotReadyToWork(Ljava/lang/String;Lorg/apache/cordova/CallbackContext;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 415
    :try_start_0
    invoke-virtual {p1, v0}, Lorg/apache/cordova/CordovaArgs;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 417
    const-string v0, "CHCP"

    const-string v1, "Dialog message is not set"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    .line 420
    :goto_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 424
    :cond_1
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->appConfigStorage:Lcom/nordnetab/chcp/main/storage/IObjectFileStorage;

    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->fileStructure:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    invoke-virtual {v1}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->getWwwFolder()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/nordnetab/chcp/main/storage/IObjectFileStorage;->loadFromFolder(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nordnetab/chcp/main/config/ApplicationConfig;

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->getStoreUrl()Ljava/lang/String;

    move-result-object v0

    .line 426
    new-instance v1, Lcom/nordnetab/chcp/main/view/AppUpdateRequestDialog;

    iget-object v2, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->cordova:Lorg/apache/cordova/CordovaInterface;

    invoke-interface {v2}, Lorg/apache/cordova/CordovaInterface;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v2

    invoke-direct {v1, v2, p1, v0, p2}, Lcom/nordnetab/chcp/main/view/AppUpdateRequestDialog;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lorg/apache/cordova/CallbackContext;)V

    invoke-virtual {v1}, Lcom/nordnetab/chcp/main/view/AppUpdateRequestDialog;->show()V

    return-void
.end method

.method private jsSetPluginOptions(Lorg/apache/cordova/CordovaArgs;Lorg/apache/cordova/CallbackContext;)V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 385
    iget-boolean v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->isPluginReadyForWork:Z

    if-nez v0, :cond_0

    .line 386
    const-string p1, ""

    invoke-direct {p0, p1, p2}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->sendPluginNotReadyToWork(Ljava/lang/String;Lorg/apache/cordova/CallbackContext;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 391
    :try_start_0
    invoke-virtual {p1, v0}, Lorg/apache/cordova/CordovaArgs;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/json/JSONObject;

    .line 392
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->chcpXmlConfig:Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;

    invoke-virtual {v0, p1}, Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;->mergeOptionsFromJs(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 395
    const-string v0, "CHCP"

    const-string v1, "Failed to process plugin options, received from JS."

    invoke-static {v0, v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 398
    :goto_0
    invoke-virtual {p2}, Lorg/apache/cordova/CallbackContext;->success()V

    return-void
.end method

.method private loadPluginInternalPreferences()V
    .locals 2

    .line 223
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    if-eqz v0, :cond_0

    return-void

    .line 227
    :cond_0
    new-instance v0, Lcom/nordnetab/chcp/main/storage/PluginInternalPreferencesStorage;

    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->cordova:Lorg/apache/cordova/CordovaInterface;

    invoke-interface {v1}, Lorg/apache/cordova/CordovaInterface;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/nordnetab/chcp/main/storage/PluginInternalPreferencesStorage;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefsStorage:Lcom/nordnetab/chcp/main/storage/IObjectPreferenceStorage;

    .line 228
    invoke-interface {v0}, Lcom/nordnetab/chcp/main/storage/IObjectPreferenceStorage;->loadFromPreference()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    if-eqz v0, :cond_1

    .line 229
    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getCurrentReleaseVersionName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 230
    :cond_1
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->cordova:Lorg/apache/cordova/CordovaInterface;

    invoke-interface {v0}, Lorg/apache/cordova/CordovaInterface;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->createDefault(Landroid/content/Context;)Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    move-result-object v0

    .line 231
    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefsStorage:Lcom/nordnetab/chcp/main/storage/IObjectPreferenceStorage;

    invoke-interface {v1, v0}, Lcom/nordnetab/chcp/main/storage/IObjectPreferenceStorage;->storeInPreference(Ljava/lang/Object;)Z

    .line 233
    :cond_2
    iput-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    return-void
.end method

.method private parseCordovaConfigXml()V
    .locals 1

    .line 209
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->chcpXmlConfig:Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;

    if-eqz v0, :cond_0

    return-void

    .line 213
    :cond_0
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->cordova:Lorg/apache/cordova/CordovaInterface;

    invoke-interface {v0}, Lorg/apache/cordova/CordovaInterface;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;->loadFromCordovaConfig(Landroid/content/Context;)Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->chcpXmlConfig:Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;

    return-void
.end method

.method private redirectToLocalStorageIndexPage()V
    .locals 6

    .line 604
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->getStartingPage()Ljava/lang/String;

    move-result-object v0

    .line 609
    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v3, "?"

    const/4 v4, 0x0

    if-nez v2, :cond_1

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, v0

    goto :goto_1

    .line 610
    :cond_1
    :goto_0
    invoke-virtual {v0, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_2

    .line 612
    invoke-virtual {v0, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 614
    :cond_2
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    .line 615
    invoke-virtual {v0, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 620
    :goto_1
    iget-object v2, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->fileStructure:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    invoke-virtual {v2}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->getWwwFolder()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/nordnetab/chcp/main/utils/Paths;->get([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 621
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    const-string v2, "CHCP"

    if-nez v1, :cond_3

    .line 622
    const-string v0, "External starting page not found. Aborting page change."

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 627
    :cond_3
    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->fileStructure:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    invoke-virtual {v1}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->getWwwFolder()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/nordnetab/chcp/main/utils/Paths;->get([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 628
    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->webView:Lorg/apache/cordova/CordovaWebView;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "file://"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3, v4}, Lorg/apache/cordova/CordovaWebView;->loadUrlIntoView(Ljava/lang/String;Z)V

    .line 630
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Loading external page: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private rollbackIfCorrupted(Lcom/nordnetab/chcp/main/model/ChcpError;)V
    .locals 1

    .line 947
    sget-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->LOCAL_VERSION_OF_APPLICATION_CONFIG_NOT_FOUND:Lcom/nordnetab/chcp/main/model/ChcpError;

    if-eq p1, v0, :cond_0

    sget-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->LOCAL_VERSION_OF_MANIFEST_NOT_FOUND:Lcom/nordnetab/chcp/main/model/ChcpError;

    if-eq p1, v0, :cond_0

    return-void

    .line 952
    :cond_0
    iget-object p1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {p1}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getPreviousReleaseVersionName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const-string v0, "CHCP"

    if-lez p1, :cond_1

    .line 953
    const-string p1, "Current release is corrupted, trying to rollback to the previous one"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 954
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->rollbackToPreviousRelease()V

    goto :goto_0

    .line 956
    :cond_1
    const-string p1, "Current release is corrupted, reinstalling www folder from assets"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 957
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->installWwwFolder()V

    :goto_0
    return-void
.end method

.method private rollbackToPreviousRelease()V
    .locals 2

    .line 965
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getPreviousReleaseVersionName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->setCurrentReleaseVersionName(Ljava/lang/String;)V

    .line 966
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->setPreviousReleaseVersionName(Ljava/lang/String;)V

    .line 967
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v0, v1}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->setReadyForInstallationReleaseVersionName(Ljava/lang/String;)V

    .line 968
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefsStorage:Lcom/nordnetab/chcp/main/storage/IObjectPreferenceStorage;

    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-interface {v0, v1}, Lcom/nordnetab/chcp/main/storage/IObjectPreferenceStorage;->storeInPreference(Ljava/lang/Object;)Z

    .line 970
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->fileStructure:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v1}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getCurrentReleaseVersionName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->switchToRelease(Ljava/lang/String;)V

    .line 972
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/nordnetab/chcp/main/HotCodePushPlugin$3;

    invoke-direct {v1, p0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin$3;-><init>(Lcom/nordnetab/chcp/main/HotCodePushPlugin;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private sendMessageToDefaultCallback(Lorg/apache/cordova/PluginResult;)Z
    .locals 2

    .line 275
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->jsDefaultCallback:Lorg/apache/cordova/CallbackContext;

    if-nez v0, :cond_0

    .line 276
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->defaultCallbackStoredResults:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 v0, 0x1

    .line 280
    invoke-virtual {p1, v0}, Lorg/apache/cordova/PluginResult;->setKeepCallback(Z)V

    .line 281
    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->jsDefaultCallback:Lorg/apache/cordova/CallbackContext;

    invoke-virtual {v1, p1}, Lorg/apache/cordova/CallbackContext;->sendPluginResult(Lorg/apache/cordova/PluginResult;)V

    return v0
.end method

.method private sendPluginNotReadyToWork(Ljava/lang/String;Lorg/apache/cordova/CallbackContext;)V
    .locals 2

    const/4 v0, 0x0

    .line 373
    sget-object v1, Lcom/nordnetab/chcp/main/model/ChcpError;->ASSETS_FOLDER_IN_NOT_YET_INSTALLED:Lcom/nordnetab/chcp/main/model/ChcpError;

    invoke-static {p1, v0, v1}, Lcom/nordnetab/chcp/main/js/PluginResultHelper;->createPluginResult(Ljava/lang/String;Ljava/util/Map;Lcom/nordnetab/chcp/main/model/ChcpError;)Lorg/apache/cordova/PluginResult;

    move-result-object p1

    .line 374
    invoke-virtual {p2, p1}, Lorg/apache/cordova/CallbackContext;->sendPluginResult(Lorg/apache/cordova/PluginResult;)V

    return-void
.end method


# virtual methods
.method public execute(Ljava/lang/String;Lorg/apache/cordova/CordovaArgs;Lorg/apache/cordova/CallbackContext;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 243
    const-string v0, "jsInitPlugin"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 244
    invoke-direct {p0, p3}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->jsInit(Lorg/apache/cordova/CallbackContext;)V

    goto :goto_0

    .line 245
    :cond_0
    const-string v0, "jsFetchUpdate"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 246
    invoke-direct {p0, p3, p2}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->jsFetchUpdate(Lorg/apache/cordova/CallbackContext;Lorg/apache/cordova/CordovaArgs;)V

    goto :goto_0

    .line 247
    :cond_1
    const-string v0, "jsInstallUpdate"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 248
    invoke-direct {p0, p3}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->jsInstallUpdate(Lorg/apache/cordova/CallbackContext;)V

    goto :goto_0

    .line 249
    :cond_2
    const-string v0, "jsConfigure"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 250
    invoke-direct {p0, p2, p3}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->jsSetPluginOptions(Lorg/apache/cordova/CordovaArgs;Lorg/apache/cordova/CallbackContext;)V

    goto :goto_0

    .line 251
    :cond_3
    const-string v0, "jsRequestAppUpdate"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 252
    invoke-direct {p0, p2, p3}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->jsRequestAppUpdate(Lorg/apache/cordova/CordovaArgs;Lorg/apache/cordova/CallbackContext;)V

    goto :goto_0

    .line 253
    :cond_4
    const-string p2, "jsIsUpdateAvailableForInstallation"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 254
    invoke-direct {p0, p3}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->jsIsUpdateAvailableForInstallation(Lorg/apache/cordova/CallbackContext;)V

    goto :goto_0

    .line 255
    :cond_5
    const-string p2, "jsGetVersionInfo"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 256
    invoke-direct {p0, p3}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->jsGetVersionInfo(Lorg/apache/cordova/CallbackContext;)V

    :goto_0
    const/4 p1, 0x1

    goto :goto_1

    :cond_6
    const/4 p1, 0x0

    :goto_1
    return p1
.end method

.method public getDefaultFetchUpdateOptions()Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;
    .locals 1

    .line 196
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->defaultFetchUpdateOptions:Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;

    return-object v0
.end method

.method public initialize(Lorg/apache/cordova/CordovaInterface;Lorg/apache/cordova/CordovaWebView;)V
    .locals 1

    .line 92
    invoke-super {p0, p1, p2}, Lorg/apache/cordova/CordovaPlugin;->initialize(Lorg/apache/cordova/CordovaInterface;Lorg/apache/cordova/CordovaWebView;)V

    .line 94
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->parseCordovaConfigXml()V

    .line 95
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->loadPluginInternalPreferences()V

    .line 97
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Currently running release version "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getCurrentReleaseVersionName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "CHCP"

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->cleanupFileSystemFromOldReleases()V

    .line 102
    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2}, Landroid/os/Handler;-><init>()V

    iput-object p2, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->handler:Landroid/os/Handler;

    .line 103
    new-instance p2, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    invoke-interface {p1}, Lorg/apache/cordova/CordovaInterface;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getCurrentReleaseVersionName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, p1, v0}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->fileStructure:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    .line 104
    new-instance p1, Lcom/nordnetab/chcp/main/storage/ApplicationConfigStorage;

    invoke-direct {p1}, Lcom/nordnetab/chcp/main/storage/ApplicationConfigStorage;-><init>()V

    iput-object p1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->appConfigStorage:Lcom/nordnetab/chcp/main/storage/IObjectFileStorage;

    .line 105
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->defaultCallbackStoredResults:Ljava/util/List;

    return-void
.end method

.method public onEvent(Lcom/nordnetab/chcp/main/events/AssetsInstallationErrorEvent;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    .end annotation

    .line 705
    const-string v0, "CHCP"

    const-string v1, "Can\'t install assets on device. Continue to work with default bundle"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 707
    invoke-static {p1}, Lcom/nordnetab/chcp/main/js/PluginResultHelper;->pluginResultFromEvent(Lcom/nordnetab/chcp/main/events/IPluginEvent;)Lorg/apache/cordova/PluginResult;

    move-result-object p1

    .line 708
    invoke-direct {p0, p1}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->sendMessageToDefaultCallback(Lorg/apache/cordova/PluginResult;)Z

    return-void
.end method

.method public onEvent(Lcom/nordnetab/chcp/main/events/AssetsInstalledEvent;)V
    .locals 3
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    .end annotation

    .line 678
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->cordova:Lorg/apache/cordova/CordovaInterface;

    invoke-interface {v1}, Lorg/apache/cordova/CordovaInterface;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v1

    invoke-static {v1}, Lcom/nordnetab/chcp/main/utils/VersionHelper;->applicationVersionCode(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->setAppBuildVersion(I)V

    .line 679
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->setWwwFolderInstalled(Z)V

    .line 680
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefsStorage:Lcom/nordnetab/chcp/main/storage/IObjectPreferenceStorage;

    iget-object v2, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-interface {v0, v2}, Lcom/nordnetab/chcp/main/storage/IObjectPreferenceStorage;->storeInPreference(Ljava/lang/Object;)Z

    .line 682
    iput-boolean v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->isPluginReadyForWork:Z

    .line 684
    invoke-static {p1}, Lcom/nordnetab/chcp/main/js/PluginResultHelper;->pluginResultFromEvent(Lcom/nordnetab/chcp/main/events/IPluginEvent;)Lorg/apache/cordova/PluginResult;

    move-result-object p1

    .line 685
    invoke-direct {p0, p1}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->sendMessageToDefaultCallback(Lorg/apache/cordova/PluginResult;)Z

    .line 687
    iget-object p1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->chcpXmlConfig:Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;

    invoke-virtual {p1}, Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;->isAutoDownloadIsAllowed()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 688
    invoke-static {}, Lcom/nordnetab/chcp/main/updater/UpdatesInstaller;->isInstalling()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {}, Lcom/nordnetab/chcp/main/updater/UpdatesLoader;->isExecuting()Z

    move-result p1

    if-nez p1, :cond_0

    .line 689
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->fetchUpdate()V

    :cond_0
    return-void
.end method

.method public onEvent(Lcom/nordnetab/chcp/main/events/BeforeAssetsInstalledEvent;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    .end annotation

    .line 659
    const-string v0, "CHCP"

    const-string v1, "Dispatching before assets installed event"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 660
    invoke-static {p1}, Lcom/nordnetab/chcp/main/js/PluginResultHelper;->pluginResultFromEvent(Lcom/nordnetab/chcp/main/events/IPluginEvent;)Lorg/apache/cordova/PluginResult;

    move-result-object p1

    .line 662
    invoke-direct {p0, p1}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->sendMessageToDefaultCallback(Lorg/apache/cordova/PluginResult;)Z

    return-void
.end method

.method public onEvent(Lcom/nordnetab/chcp/main/events/BeforeInstallEvent;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    .end annotation

    .line 784
    const-string v0, "CHCP"

    const-string v1, "Dispatching Before install event"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 786
    invoke-static {p1}, Lcom/nordnetab/chcp/main/js/PluginResultHelper;->pluginResultFromEvent(Lcom/nordnetab/chcp/main/events/IPluginEvent;)Lorg/apache/cordova/PluginResult;

    move-result-object p1

    .line 788
    invoke-direct {p0, p1}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->sendMessageToDefaultCallback(Lorg/apache/cordova/PluginResult;)Z

    return-void
.end method

.method public onEvent(Lcom/nordnetab/chcp/main/events/NothingToInstallEvent;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    .end annotation

    .line 907
    const-string v0, "CHCP"

    const-string v1, "Nothing to install"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 909
    invoke-static {p1}, Lcom/nordnetab/chcp/main/js/PluginResultHelper;->pluginResultFromEvent(Lcom/nordnetab/chcp/main/events/IPluginEvent;)Lorg/apache/cordova/PluginResult;

    move-result-object p1

    .line 912
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->installJsCallback:Lorg/apache/cordova/CallbackContext;

    if-eqz v0, :cond_0

    .line 913
    invoke-virtual {v0, p1}, Lorg/apache/cordova/CallbackContext;->sendPluginResult(Lorg/apache/cordova/PluginResult;)V

    const/4 v0, 0x0

    .line 914
    iput-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->installJsCallback:Lorg/apache/cordova/CallbackContext;

    .line 917
    :cond_0
    invoke-direct {p0, p1}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->sendMessageToDefaultCallback(Lorg/apache/cordova/PluginResult;)Z

    return-void
.end method

.method public onEvent(Lcom/nordnetab/chcp/main/events/NothingToUpdateEvent;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    .end annotation

    .line 760
    const-string v0, "CHCP"

    const-string v1, "Nothing to update"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 762
    invoke-static {p1}, Lcom/nordnetab/chcp/main/js/PluginResultHelper;->pluginResultFromEvent(Lcom/nordnetab/chcp/main/events/IPluginEvent;)Lorg/apache/cordova/PluginResult;

    move-result-object p1

    .line 765
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->downloadJsCallback:Lorg/apache/cordova/CallbackContext;

    if-eqz v0, :cond_0

    .line 766
    invoke-virtual {v0, p1}, Lorg/apache/cordova/CallbackContext;->sendPluginResult(Lorg/apache/cordova/PluginResult;)V

    const/4 v0, 0x0

    .line 767
    iput-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->downloadJsCallback:Lorg/apache/cordova/CallbackContext;

    .line 770
    :cond_0
    invoke-direct {p0, p1}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->sendMessageToDefaultCallback(Lorg/apache/cordova/PluginResult;)Z

    return-void
.end method

.method public onEvent(Lcom/nordnetab/chcp/main/events/UpdateDownloadErrorEvent;)V
    .locals 3
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    .end annotation

    .line 802
    const-string v0, "Failed to update"

    const-string v1, "CHCP"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 804
    invoke-virtual {p1}, Lcom/nordnetab/chcp/main/events/UpdateDownloadErrorEvent;->error()Lcom/nordnetab/chcp/main/model/ChcpError;

    move-result-object v0

    .line 805
    sget-object v2, Lcom/nordnetab/chcp/main/model/ChcpError;->LOCAL_VERSION_OF_APPLICATION_CONFIG_NOT_FOUND:Lcom/nordnetab/chcp/main/model/ChcpError;

    if-eq v0, v2, :cond_0

    sget-object v2, Lcom/nordnetab/chcp/main/model/ChcpError;->LOCAL_VERSION_OF_MANIFEST_NOT_FOUND:Lcom/nordnetab/chcp/main/model/ChcpError;

    if-ne v0, v2, :cond_1

    .line 806
    :cond_0
    const-string v0, "Can\'t load application config from installation folder. Reinstalling external folder"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 807
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->installWwwFolder()V

    .line 810
    :cond_1
    invoke-static {p1}, Lcom/nordnetab/chcp/main/js/PluginResultHelper;->pluginResultFromEvent(Lcom/nordnetab/chcp/main/events/IPluginEvent;)Lorg/apache/cordova/PluginResult;

    move-result-object v0

    .line 813
    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->downloadJsCallback:Lorg/apache/cordova/CallbackContext;

    if-eqz v1, :cond_2

    .line 814
    invoke-virtual {v1, v0}, Lorg/apache/cordova/CallbackContext;->sendPluginResult(Lorg/apache/cordova/PluginResult;)V

    const/4 v1, 0x0

    .line 815
    iput-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->downloadJsCallback:Lorg/apache/cordova/CallbackContext;

    .line 818
    :cond_2
    invoke-direct {p0, v0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->sendMessageToDefaultCallback(Lorg/apache/cordova/PluginResult;)Z

    .line 820
    invoke-virtual {p1}, Lcom/nordnetab/chcp/main/events/UpdateDownloadErrorEvent;->error()Lcom/nordnetab/chcp/main/model/ChcpError;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->rollbackIfCorrupted(Lcom/nordnetab/chcp/main/model/ChcpError;)V

    return-void
.end method

.method public onEvent(Lcom/nordnetab/chcp/main/events/UpdateInstallationErrorEvent;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    .end annotation

    .line 881
    const-string v0, "CHCP"

    const-string v1, "Failed to install"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 883
    invoke-static {p1}, Lcom/nordnetab/chcp/main/js/PluginResultHelper;->pluginResultFromEvent(Lcom/nordnetab/chcp/main/events/IPluginEvent;)Lorg/apache/cordova/PluginResult;

    move-result-object v0

    .line 886
    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->installJsCallback:Lorg/apache/cordova/CallbackContext;

    if-eqz v1, :cond_0

    .line 887
    invoke-virtual {v1, v0}, Lorg/apache/cordova/CallbackContext;->sendPluginResult(Lorg/apache/cordova/PluginResult;)V

    const/4 v1, 0x0

    .line 888
    iput-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->installJsCallback:Lorg/apache/cordova/CallbackContext;

    .line 891
    :cond_0
    invoke-direct {p0, v0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->sendMessageToDefaultCallback(Lorg/apache/cordova/PluginResult;)Z

    .line 893
    invoke-virtual {p1}, Lcom/nordnetab/chcp/main/events/UpdateInstallationErrorEvent;->error()Lcom/nordnetab/chcp/main/model/ChcpError;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->rollbackIfCorrupted(Lcom/nordnetab/chcp/main/model/ChcpError;)V

    return-void
.end method

.method public onEvent(Lcom/nordnetab/chcp/main/events/UpdateInstalledEvent;)V
    .locals 3
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    .end annotation

    .line 838
    const-string v0, "CHCP"

    const-string v1, "Update is installed"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 840
    invoke-virtual {p1}, Lcom/nordnetab/chcp/main/events/UpdateInstalledEvent;->applicationConfig()Lcom/nordnetab/chcp/main/config/ApplicationConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->getContentConfig()Lcom/nordnetab/chcp/main/config/ContentConfig;

    move-result-object v0

    .line 843
    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v1}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getCurrentReleaseVersionName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->setPreviousReleaseVersionName(Ljava/lang/String;)V

    .line 844
    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/ContentConfig;->getReleaseVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->setCurrentReleaseVersionName(Ljava/lang/String;)V

    .line 845
    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    const-string v2, ""

    invoke-virtual {v1, v2}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->setReadyForInstallationReleaseVersionName(Ljava/lang/String;)V

    .line 846
    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefsStorage:Lcom/nordnetab/chcp/main/storage/IObjectPreferenceStorage;

    iget-object v2, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-interface {v1, v2}, Lcom/nordnetab/chcp/main/storage/IObjectPreferenceStorage;->storeInPreference(Ljava/lang/Object;)Z

    .line 848
    new-instance v1, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    iget-object v2, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->cordova:Lorg/apache/cordova/CordovaInterface;

    invoke-interface {v2}, Lorg/apache/cordova/CordovaInterface;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v2

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/ContentConfig;->getReleaseVersion()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->fileStructure:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    .line 850
    invoke-static {p1}, Lcom/nordnetab/chcp/main/js/PluginResultHelper;->pluginResultFromEvent(Lcom/nordnetab/chcp/main/events/IPluginEvent;)Lorg/apache/cordova/PluginResult;

    move-result-object p1

    .line 852
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->installJsCallback:Lorg/apache/cordova/CallbackContext;

    if-eqz v0, :cond_0

    .line 853
    invoke-virtual {v0, p1}, Lorg/apache/cordova/CallbackContext;->sendPluginResult(Lorg/apache/cordova/PluginResult;)V

    const/4 v0, 0x0

    .line 854
    iput-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->installJsCallback:Lorg/apache/cordova/CallbackContext;

    .line 857
    :cond_0
    invoke-direct {p0, p1}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->sendMessageToDefaultCallback(Lorg/apache/cordova/PluginResult;)Z

    .line 860
    iget-object p1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/nordnetab/chcp/main/HotCodePushPlugin$2;

    invoke-direct {v0, p0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin$2;-><init>(Lcom/nordnetab/chcp/main/HotCodePushPlugin;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 867
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->cleanupFileSystemFromOldReleases()V

    return-void
.end method

.method public onEvent(Lcom/nordnetab/chcp/main/events/UpdateIsReadyToInstallEvent;)V
    .locals 3
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    .end annotation

    .line 726
    invoke-virtual {p1}, Lcom/nordnetab/chcp/main/events/UpdateIsReadyToInstallEvent;->applicationConfig()Lcom/nordnetab/chcp/main/config/ApplicationConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->getContentConfig()Lcom/nordnetab/chcp/main/config/ContentConfig;

    move-result-object v0

    .line 727
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Update is ready for installation: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/ContentConfig;->getReleaseVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CHCP"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 729
    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/ContentConfig;->getReleaseVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->setReadyForInstallationReleaseVersionName(Ljava/lang/String;)V

    .line 730
    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefsStorage:Lcom/nordnetab/chcp/main/storage/IObjectPreferenceStorage;

    iget-object v2, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-interface {v1, v2}, Lcom/nordnetab/chcp/main/storage/IObjectPreferenceStorage;->storeInPreference(Ljava/lang/Object;)Z

    .line 732
    invoke-static {p1}, Lcom/nordnetab/chcp/main/js/PluginResultHelper;->pluginResultFromEvent(Lcom/nordnetab/chcp/main/events/IPluginEvent;)Lorg/apache/cordova/PluginResult;

    move-result-object p1

    .line 735
    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->downloadJsCallback:Lorg/apache/cordova/CallbackContext;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 736
    invoke-virtual {v1, p1}, Lorg/apache/cordova/CallbackContext;->sendPluginResult(Lorg/apache/cordova/PluginResult;)V

    .line 737
    iput-object v2, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->downloadJsCallback:Lorg/apache/cordova/CallbackContext;

    .line 740
    :cond_0
    invoke-direct {p0, p1}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->sendMessageToDefaultCallback(Lorg/apache/cordova/PluginResult;)Z

    .line 743
    iget-object p1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->chcpXmlConfig:Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;

    invoke-virtual {p1}, Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;->isAutoInstallIsAllowed()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/ContentConfig;->getUpdateTime()Lcom/nordnetab/chcp/main/model/UpdateTime;

    move-result-object p1

    sget-object v0, Lcom/nordnetab/chcp/main/model/UpdateTime;->NOW:Lcom/nordnetab/chcp/main/model/UpdateTime;

    if-ne p1, v0, :cond_1

    .line 744
    invoke-direct {p0, v2}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->installUpdate(Lorg/apache/cordova/CallbackContext;)V

    :cond_1
    return-void
.end method

.method public onResume(Z)V
    .locals 2

    .line 143
    invoke-super {p0, p1}, Lorg/apache/cordova/CordovaPlugin;->onResume(Z)V

    .line 145
    iget-boolean p1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->isPluginReadyForWork:Z

    if-nez p1, :cond_0

    return-void

    .line 149
    :cond_0
    iget-object p1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->chcpXmlConfig:Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;

    invoke-virtual {p1}, Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;->isAutoInstallIsAllowed()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 150
    invoke-static {}, Lcom/nordnetab/chcp/main/updater/UpdatesInstaller;->isInstalling()Z

    move-result p1

    if-nez p1, :cond_4

    .line 151
    invoke-static {}, Lcom/nordnetab/chcp/main/updater/UpdatesLoader;->isExecuting()Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    .line 152
    invoke-virtual {p1}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getReadyForInstallationReleaseVersionName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 156
    :cond_1
    new-instance p1, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->cordova:Lorg/apache/cordova/CordovaInterface;

    invoke-interface {v0}, Lorg/apache/cordova/CordovaInterface;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {v1}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getReadyForInstallationReleaseVersionName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 157
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->appConfigStorage:Lcom/nordnetab/chcp/main/storage/IObjectFileStorage;

    invoke-virtual {p1}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->getDownloadFolder()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/nordnetab/chcp/main/storage/IObjectFileStorage;->loadFromFolder(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/nordnetab/chcp/main/config/ApplicationConfig;

    if-nez p1, :cond_2

    return-void

    .line 162
    :cond_2
    invoke-virtual {p1}, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->getContentConfig()Lcom/nordnetab/chcp/main/config/ContentConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/nordnetab/chcp/main/config/ContentConfig;->getUpdateTime()Lcom/nordnetab/chcp/main/model/UpdateTime;

    move-result-object p1

    .line 163
    sget-object v0, Lcom/nordnetab/chcp/main/model/UpdateTime;->ON_RESUME:Lcom/nordnetab/chcp/main/model/UpdateTime;

    if-eq p1, v0, :cond_3

    sget-object v0, Lcom/nordnetab/chcp/main/model/UpdateTime;->NOW:Lcom/nordnetab/chcp/main/model/UpdateTime;

    if-ne p1, v0, :cond_4

    :cond_3
    const/4 p1, 0x0

    .line 164
    invoke-direct {p0, p1}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->installUpdate(Lorg/apache/cordova/CallbackContext;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public onStart()V
    .locals 2

    .line 110
    invoke-super {p0}, Lorg/apache/cordova/CordovaPlugin;->onStart()V

    .line 112
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    .line 113
    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->isRegistered(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 114
    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 119
    :cond_0
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->isPluginReadyForWork()Z

    move-result v0

    iput-boolean v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->isPluginReadyForWork:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 121
    iput-boolean v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->dontReloadOnStart:Z

    .line 122
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->installWwwFolder()V

    return-void

    .line 127
    :cond_1
    iget-boolean v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->dontReloadOnStart:Z

    if-nez v0, :cond_2

    .line 128
    iput-boolean v1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->dontReloadOnStart:Z

    .line 129
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->redirectToLocalStorageIndexPage()V

    .line 133
    :cond_2
    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->chcpXmlConfig:Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;->isAutoInstallIsAllowed()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 134
    invoke-static {}, Lcom/nordnetab/chcp/main/updater/UpdatesInstaller;->isInstalling()Z

    move-result v0

    if-nez v0, :cond_3

    .line 135
    invoke-static {}, Lcom/nordnetab/chcp/main/updater/UpdatesLoader;->isExecuting()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->pluginInternalPrefs:Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    .line 136
    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->getReadyForInstallationReleaseVersionName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const/4 v0, 0x0

    .line 137
    invoke-direct {p0, v0}, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->installUpdate(Lorg/apache/cordova/CallbackContext;)V

    :cond_3
    return-void
.end method

.method public onStop()V
    .locals 1

    .line 170
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 172
    invoke-super {p0}, Lorg/apache/cordova/CordovaPlugin;->onStop()V

    return-void
.end method

.method public setDefaultFetchUpdateOptions(Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lcom/nordnetab/chcp/main/HotCodePushPlugin;->defaultFetchUpdateOptions:Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;

    return-void
.end method
