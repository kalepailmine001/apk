.class public Lcom/xpay/app/MyApplication;
.super Landroid/app/Application;
.source "MyApplication.java"


# static fields
.field public static mActivityList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static myApplication:Lcom/xpay/app/MyApplication;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 50
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/xpay/app/MyApplication;->mActivityList:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method

.method public static addCurrentActivity(Landroid/app/Activity;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 55
    sget-object v0, Lcom/xpay/app/MyApplication;->mActivityList:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public static clearActivityList()V
    .locals 2

    const/4 v0, 0x0

    .line 74
    :goto_0
    sget-object v1, Lcom/xpay/app/MyApplication;->mActivityList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 75
    sget-object v1, Lcom/xpay/app/MyApplication;->mActivityList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    .line 76
    invoke-virtual {v1}, Landroid/app/Activity;->finish()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 78
    :cond_0
    sget-object v0, Lcom/xpay/app/MyApplication;->mActivityList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public static exit()V
    .locals 1

    const/4 v0, 0x0

    .line 47
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    return-void
.end method

.method public static getActivity(Ljava/lang/Class;)Landroid/app/Activity;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/app/Activity;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 94
    sget-object v0, Lcom/xpay/app/MyApplication;->mActivityList:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 95
    sget-object v0, Lcom/xpay/app/MyApplication;->mActivityList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    if-eqz v1, :cond_0

    .line 96
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-ne v2, p0, :cond_0

    return-object v1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getCurrentActivity()Landroid/app/Activity;
    .locals 2

    .line 67
    sget-object v0, Lcom/xpay/app/MyApplication;->mActivityList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 68
    sget-object v0, Lcom/xpay/app/MyApplication;->mActivityList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getInstance()Lcom/xpay/app/MyApplication;
    .locals 1

    .line 26
    sget-object v0, Lcom/xpay/app/MyApplication;->myApplication:Lcom/xpay/app/MyApplication;

    return-object v0
.end method

.method public static removeActivity(Landroid/app/Activity;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 62
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 63
    :cond_0
    sget-object v0, Lcom/xpay/app/MyApplication;->mActivityList:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public static removeActivity(Ljava/lang/Class;)V
    .locals 3

    .line 82
    sget-object v0, Lcom/xpay/app/MyApplication;->mActivityList:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 83
    sget-object v0, Lcom/xpay/app/MyApplication;->mActivityList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    if-eqz v1, :cond_0

    .line 84
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-ne v2, p0, :cond_0

    .line 85
    invoke-static {v1}, Lcom/xpay/app/MyApplication;->removeActivity(Landroid/app/Activity;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 4

    .line 31
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 32
    sput-object p0, Lcom/xpay/app/MyApplication;->myApplication:Lcom/xpay/app/MyApplication;

    .line 33
    invoke-static {p0}, Lcom/blankj/utilcode/util/Utils;->init(Landroid/app/Application;)V

    .line 34
    invoke-static {p0}, Lcom/xpay/utils/SharedPreferencesUtil;->init(Landroid/content/Context;)V

    .line 37
    invoke-static {p0}, Lcom/xpay/net/OkHttp3Utils;->init(Landroid/content/Context;)V

    .line 38
    invoke-static {p0}, Lcom/liulishuo/filedownloader/FileDownloader;->setupOnApplicationOnCreate(Landroid/app/Application;)Lcom/liulishuo/filedownloader/services/DownloadMgrInitialParams$InitCustomMaker;

    move-result-object v0

    new-instance v1, Lcom/liulishuo/filedownloader/connection/FileDownloadUrlConnection$Creator;

    new-instance v2, Lcom/liulishuo/filedownloader/connection/FileDownloadUrlConnection$Configuration;

    invoke-direct {v2}, Lcom/liulishuo/filedownloader/connection/FileDownloadUrlConnection$Configuration;-><init>()V

    const/16 v3, 0x3a98

    .line 41
    invoke-virtual {v2, v3}, Lcom/liulishuo/filedownloader/connection/FileDownloadUrlConnection$Configuration;->connectTimeout(I)Lcom/liulishuo/filedownloader/connection/FileDownloadUrlConnection$Configuration;

    move-result-object v2

    .line 42
    invoke-virtual {v2, v3}, Lcom/liulishuo/filedownloader/connection/FileDownloadUrlConnection$Configuration;->readTimeout(I)Lcom/liulishuo/filedownloader/connection/FileDownloadUrlConnection$Configuration;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/liulishuo/filedownloader/connection/FileDownloadUrlConnection$Creator;-><init>(Lcom/liulishuo/filedownloader/connection/FileDownloadUrlConnection$Configuration;)V

    .line 39
    invoke-virtual {v0, v1}, Lcom/liulishuo/filedownloader/services/DownloadMgrInitialParams$InitCustomMaker;->connectionCreator(Lcom/liulishuo/filedownloader/util/FileDownloadHelper$ConnectionCreator;)Lcom/liulishuo/filedownloader/services/DownloadMgrInitialParams$InitCustomMaker;

    move-result-object v0

    .line 44
    invoke-virtual {v0}, Lcom/liulishuo/filedownloader/services/DownloadMgrInitialParams$InitCustomMaker;->commit()V

    return-void
.end method
