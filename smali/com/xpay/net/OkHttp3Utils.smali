.class public Lcom/xpay/net/OkHttp3Utils;
.super Ljava/lang/Object;
.source "OkHttp3Utils.java"


# static fields
.field private static mHandler:Landroid/os/Handler;

.field private static okHttp3Utils:Lcom/xpay/net/OkHttp3Utils;

.field private static okHttpInterface:Lcom/xpay/net/OkHttpInterface;

.field private static sharedPreferencesUtil:Lcom/xpay/utils/SharedPreferencesUtil;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    invoke-static {}, Lcom/xpay/utils/SharedPreferencesUtil;->getInstance()Lcom/xpay/utils/SharedPreferencesUtil;

    move-result-object v0

    sput-object v0, Lcom/xpay/net/OkHttp3Utils;->sharedPreferencesUtil:Lcom/xpay/utils/SharedPreferencesUtil;

    const/4 v0, 0x0

    .line 37
    sput-object v0, Lcom/xpay/net/OkHttp3Utils;->okHttp3Utils:Lcom/xpay/net/OkHttp3Utils;

    .line 62
    sput-object v0, Lcom/xpay/net/OkHttp3Utils;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected static appendParams(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    .line 267
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 270
    :cond_0
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object p0

    .line 271
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 272
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 273
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 274
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 275
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    goto :goto_0

    .line 277
    :cond_1
    invoke-virtual {p0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_2
    :goto_1
    return-object p0
.end method

.method public static cancelTag(Ljava/lang/Object;)V
    .locals 1

    .line 203
    sget-object v0, Lcom/xpay/net/OkHttp3Utils;->okHttpInterface:Lcom/xpay/net/OkHttpInterface;

    if-eqz v0, :cond_0

    .line 204
    invoke-interface {v0, p0}, Lcom/xpay/net/OkHttpInterface;->cancel(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static doDelete(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation

    .line 158
    sget-object v0, Lcom/xpay/net/OkHttp3Utils;->okHttpInterface:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p0, p1, p2}, Lcom/xpay/net/OkHttpInterface;->doDelete(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    return-void
.end method

.method public static doGet(Ljava/lang/String;Lcom/xpay/net/BtbCallBack;)V
    .locals 1

    .line 95
    sget-object v0, Lcom/xpay/net/OkHttp3Utils;->okHttpInterface:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p0, p1}, Lcom/xpay/net/OkHttpInterface;->doGet(Ljava/lang/String;Lcom/xpay/net/BtbCallBack;)V

    return-void
.end method

.method public static doGet(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation

    .line 106
    sget-object v0, Lcom/xpay/net/OkHttp3Utils;->okHttpInterface:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p0, p1, p2}, Lcom/xpay/net/OkHttpInterface;->doGet(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    return-void
.end method

.method public static doGetHeadParams(Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation

    .line 118
    sget-object v0, Lcom/xpay/net/OkHttp3Utils;->okHttpInterface:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p0, p1, p2, p3}, Lcom/xpay/net/OkHttpInterface;->doGetHeadParams(Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    return-void
.end method

.method public static doPost(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation

    .line 137
    sget-object v0, Lcom/xpay/net/OkHttp3Utils;->okHttpInterface:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p0, p1, p2}, Lcom/xpay/net/OkHttpInterface;->doPost(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    return-void
.end method

.method public static doPostAddParamsToUrl(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation

    .line 149
    sget-object v0, Lcom/xpay/net/OkHttp3Utils;->okHttpInterface:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p0, p1, p2, p3}, Lcom/xpay/net/OkHttpInterface;->doPostAddParamsToUrl(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    return-void
.end method

.method public static doPostJson(Ljava/lang/String;Ljava/lang/String;Lcom/xpay/net/BtbCallBack;)V
    .locals 1

    .line 186
    sget-object v0, Lcom/xpay/net/OkHttp3Utils;->okHttpInterface:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p0, p1, p2}, Lcom/xpay/net/OkHttpInterface;->doPostJson(Ljava/lang/String;Ljava/lang/String;Lcom/xpay/net/BtbCallBack;)V

    return-void
.end method

.method public static doPostObject(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation

    .line 128
    sget-object v0, Lcom/xpay/net/OkHttp3Utils;->okHttpInterface:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p0, p1, p2}, Lcom/xpay/net/OkHttpInterface;->doPostObject(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    return-void
.end method

.method public static doPostPic(Ljava/lang/String;Ljava/io/File;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation

    .line 167
    sget-object v0, Lcom/xpay/net/OkHttp3Utils;->okHttpInterface:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p0, p1, p2, p3}, Lcom/xpay/net/OkHttpInterface;->doPostPic(Ljava/lang/String;Ljava/io/File;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    return-void
.end method

.method public static doPostPicOSS(Ljava/lang/String;Ljava/io/File;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation

    .line 176
    sget-object v0, Lcom/xpay/net/OkHttp3Utils;->okHttpInterface:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p0, p1, p2, p3}, Lcom/xpay/net/OkHttpInterface;->doPostPicOSS(Ljava/lang/String;Ljava/io/File;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    return-void
.end method

.method public static download(Ljava/lang/String;Ljava/lang/String;Lcom/xpay/net/BtbCallBack;)V
    .locals 1

    .line 196
    sget-object v0, Lcom/xpay/net/OkHttp3Utils;->okHttpInterface:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p0, p1, p2}, Lcom/xpay/net/OkHttpInterface;->download(Ljava/lang/String;Ljava/lang/String;Lcom/xpay/net/BtbCallBack;)V

    return-void
.end method

.method protected static getCookies()Ljava/lang/String;
    .locals 3

    .line 249
    sget-object v0, Lcom/xpay/net/OkHttp3Utils;->sharedPreferencesUtil:Lcom/xpay/utils/SharedPreferencesUtil;

    const-string v1, "Language"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/xpay/utils/SharedPreferencesUtil;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 250
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "locale="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 253
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 254
    const-string v0, ";"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 256
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static declared-synchronized getHandler()Landroid/os/Handler;
    .locals 2

    const-class v0, Lcom/xpay/net/OkHttp3Utils;

    monitor-enter v0

    .line 65
    :try_start_0
    sget-object v1, Lcom/xpay/net/OkHttp3Utils;->mHandler:Landroid/os/Handler;

    if-nez v1, :cond_0

    .line 66
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    sput-object v1, Lcom/xpay/net/OkHttp3Utils;->mHandler:Landroid/os/Handler;

    .line 69
    :cond_0
    sget-object v1, Lcom/xpay/net/OkHttp3Utils;->mHandler:Landroid/os/Handler;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static getInstance()Lcom/xpay/net/OkHttp3Utils;
    .locals 2

    .line 49
    sget-object v0, Lcom/xpay/net/OkHttp3Utils;->okHttp3Utils:Lcom/xpay/net/OkHttp3Utils;

    if-nez v0, :cond_1

    .line 51
    const-class v0, Lcom/xpay/net/OkHttp3Utils;

    monitor-enter v0

    .line 52
    :try_start_0
    sget-object v1, Lcom/xpay/net/OkHttp3Utils;->okHttp3Utils:Lcom/xpay/net/OkHttp3Utils;

    if-nez v1, :cond_0

    .line 53
    new-instance v1, Lcom/xpay/net/OkHttp3Utils;

    invoke-direct {v1}, Lcom/xpay/net/OkHttp3Utils;-><init>()V

    sput-object v1, Lcom/xpay/net/OkHttp3Utils;->okHttp3Utils:Lcom/xpay/net/OkHttp3Utils;

    .line 55
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 59
    :cond_1
    :goto_0
    sget-object v0, Lcom/xpay/net/OkHttp3Utils;->okHttp3Utils:Lcom/xpay/net/OkHttp3Utils;

    return-object v0
.end method

.method public static getNameFromUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 304
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected static getUserAgent()Ljava/lang/String;
    .locals 6

    .line 227
    :try_start_0
    invoke-static {}, Lcom/xpay/app/MyApplication;->getInstance()Lcom/xpay/app/MyApplication;

    move-result-object v0

    invoke-static {v0}, Landroid/webkit/WebSettings;->getDefaultUserAgent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 229
    :catch_0
    const-string v0, "http.agent"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 234
    :goto_0
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 235
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_2

    .line 236
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x1f

    if-le v4, v5, :cond_1

    const/16 v5, 0x7f

    if-lt v4, v5, :cond_0

    goto :goto_2

    .line 240
    :cond_0
    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_3

    .line 238
    :cond_1
    :goto_2
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "\\u%04x"

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 243
    :cond_2
    const-string v0, "|btb/"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 244
    invoke-static {}, Lcom/xpay/app/MyApplication;->getInstance()Lcom/xpay/app/MyApplication;

    move-result-object v0

    invoke-static {v0}, Lcom/xpay/utils/CommonUtils;->getVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 245
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .locals 0

    .line 44
    invoke-static {}, Lcom/xpay/net/OkHttp3Utils;->getInstance()Lcom/xpay/net/OkHttp3Utils;

    .line 45
    new-instance p0, Lcom/xpay/net/ProgressWarpperOkHttp;

    invoke-direct {p0}, Lcom/xpay/net/ProgressWarpperOkHttp;-><init>()V

    sput-object p0, Lcom/xpay/net/OkHttp3Utils;->okHttpInterface:Lcom/xpay/net/OkHttpInterface;

    return-void
.end method

.method protected static insertHeadParams(Lokhttp3/Request$Builder;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lokhttp3/Request$Builder;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 215
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 217
    :cond_0
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 218
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 219
    invoke-virtual {p0, v1, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method protected static insertHeader(Lokhttp3/Request$Builder;)V
    .locals 3

    .line 209
    sget-object v0, Lcom/xpay/net/OkHttp3Utils;->sharedPreferencesUtil:Lcom/xpay/utils/SharedPreferencesUtil;

    const-string v1, "login_token"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/xpay/utils/SharedPreferencesUtil;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 210
    const-string v1, "appToken"

    invoke-virtual {p0, v1, v0}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    return-void
.end method

.method public static isExistDir(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 287
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mounted"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 289
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 290
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result p0

    if-nez p0, :cond_0

    .line 291
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    .line 293
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static noCancel()Lcom/xpay/net/OkHttp3Utils;
    .locals 2

    .line 85
    sget-object v0, Lcom/xpay/net/OkHttp3Utils;->okHttpInterface:Lcom/xpay/net/OkHttpInterface;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/xpay/net/OkHttpInterface;->setCancel(Z)V

    .line 86
    invoke-static {}, Lcom/xpay/net/OkHttp3Utils;->getInstance()Lcom/xpay/net/OkHttp3Utils;

    move-result-object v0

    return-object v0
.end method

.method public static showLoading()Lcom/xpay/net/OkHttp3Utils;
    .locals 2

    .line 80
    sget-object v0, Lcom/xpay/net/OkHttp3Utils;->okHttpInterface:Lcom/xpay/net/OkHttpInterface;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/xpay/net/OkHttpInterface;->setLoading(Z)V

    .line 81
    invoke-static {}, Lcom/xpay/net/OkHttp3Utils;->getInstance()Lcom/xpay/net/OkHttp3Utils;

    move-result-object v0

    return-object v0
.end method

.method public static tag(Ljava/lang/Object;)Lcom/xpay/net/OkHttp3Utils;
    .locals 1

    .line 75
    sget-object v0, Lcom/xpay/net/OkHttp3Utils;->okHttpInterface:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p0}, Lcom/xpay/net/OkHttpInterface;->tag(Ljava/lang/Object;)V

    .line 76
    invoke-static {}, Lcom/xpay/net/OkHttp3Utils;->getInstance()Lcom/xpay/net/OkHttp3Utils;

    move-result-object p0

    return-object p0
.end method
