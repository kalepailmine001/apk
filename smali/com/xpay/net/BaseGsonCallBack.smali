.class public abstract Lcom/xpay/net/BaseGsonCallBack;
.super Ljava/lang/Object;
.source "BaseGsonCallBack.java"

# interfaces
.implements Lcom/xpay/net/BtbCallBack;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/xpay/net/BtbCallBack;"
    }
.end annotation


# instance fields
.field protected handler:Landroid/os/Handler;

.field public mINetWork:Lcom/xpay/net/INetWork;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    invoke-static {}, Lcom/xpay/net/OkHttp3Utils;->getInstance()Lcom/xpay/net/OkHttp3Utils;

    invoke-static {}, Lcom/xpay/net/OkHttp3Utils;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lcom/xpay/net/BaseGsonCallBack;->handler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Lcom/xpay/net/INetWork;)V
    .locals 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    invoke-static {}, Lcom/xpay/net/OkHttp3Utils;->getInstance()Lcom/xpay/net/OkHttp3Utils;

    invoke-static {}, Lcom/xpay/net/OkHttp3Utils;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lcom/xpay/net/BaseGsonCallBack;->handler:Landroid/os/Handler;

    .line 36
    iput-object p1, p0, Lcom/xpay/net/BaseGsonCallBack;->mINetWork:Lcom/xpay/net/INetWork;

    return-void
.end method


# virtual methods
.method public NetworkUnavailable()V
    .locals 2

    .line 94
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/xpay/net/BaseGsonCallBack;->onFailure(Lokhttp3/Call;Ljava/io/IOException;)V

    return-void
.end method

.method public createSelfGson()Lcom/google/gson/Gson;
    .locals 3

    .line 113
    new-instance v0, Lcom/google/gson/GsonBuilder;

    invoke-direct {v0}, Lcom/google/gson/GsonBuilder;-><init>()V

    const-class v1, Ljava/lang/Double;

    new-instance v2, Lcom/xpay/net/BaseGsonCallBack$2;

    invoke-direct {v2, p0}, Lcom/xpay/net/BaseGsonCallBack$2;-><init>(Lcom/xpay/net/BaseGsonCallBack;)V

    .line 114
    invoke-virtual {v0, v1, v2}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    .line 122
    invoke-virtual {v0}, Lcom/google/gson/GsonBuilder;->create()Lcom/google/gson/Gson;

    move-result-object v0

    return-object v0
.end method

.method protected getMsg(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 127
    const-string v0, "msg"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 128
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    .line 130
    :cond_0
    const-string p1, ""

    return-object p1
.end method

.method protected onError(Ljava/lang/String;)V
    .locals 1

    const/16 v0, -0xb

    .line 89
    invoke-virtual {p0, p1, v0}, Lcom/xpay/net/BaseGsonCallBack;->onIntenalDealFailed(Ljava/lang/String;I)V

    return-void
.end method

.method public onFailed(Ljava/lang/String;I)V
    .locals 0

    .line 83
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 84
    invoke-static {p1}, Lcom/blankj/utilcode/util/ToastUtils;->showShort(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .locals 2

    .line 100
    iget-object v0, p0, Lcom/xpay/net/BaseGsonCallBack;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/xpay/net/BaseGsonCallBack$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/xpay/net/BaseGsonCallBack$1;-><init>(Lcom/xpay/net/BaseGsonCallBack;Lokhttp3/Call;Ljava/io/IOException;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onIntenalDealFailed(Ljava/lang/String;I)V
    .locals 2

    const/16 v0, -0xb

    .line 45
    const-string v1, ""

    if-eq p2, v0, :cond_3

    const/16 v0, 0x194

    if-eq p2, v0, :cond_1

    .line 73
    iget-object v0, p0, Lcom/xpay/net/BaseGsonCallBack;->mINetWork:Lcom/xpay/net/INetWork;

    if-eqz v0, :cond_0

    .line 74
    invoke-interface {v0, p1}, Lcom/xpay/net/INetWork;->showFailer(Ljava/lang/String;)V

    .line 76
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/xpay/net/BaseGsonCallBack;->onFailed(Ljava/lang/String;I)V

    goto :goto_0

    .line 48
    :cond_1
    iget-object p1, p0, Lcom/xpay/net/BaseGsonCallBack;->mINetWork:Lcom/xpay/net/INetWork;

    if-eqz p1, :cond_2

    .line 49
    invoke-interface {p1}, Lcom/xpay/net/INetWork;->showNoNetWork()V

    goto :goto_0

    .line 51
    :cond_2
    invoke-virtual {p0, v1, v0}, Lcom/xpay/net/BaseGsonCallBack;->onFailed(Ljava/lang/String;I)V

    goto :goto_0

    .line 63
    :cond_3
    iget-object p1, p0, Lcom/xpay/net/BaseGsonCallBack;->mINetWork:Lcom/xpay/net/INetWork;

    if-eqz p1, :cond_4

    .line 64
    invoke-interface {p1, v1}, Lcom/xpay/net/INetWork;->showFailer(Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method
