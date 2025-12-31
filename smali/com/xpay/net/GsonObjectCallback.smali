.class public abstract Lcom/xpay/net/GsonObjectCallback;
.super Lcom/xpay/net/BaseGsonCallBack;
.source "GsonObjectCallback.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/xpay/net/BaseGsonCallBack<",
        "TT;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/xpay/net/BaseGsonCallBack;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/xpay/net/INetWork;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/xpay/net/BaseGsonCallBack;-><init>(Lcom/xpay/net/INetWork;)V

    return-void
.end method


# virtual methods
.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .locals 3

    .line 39
    const-string p1, "code"

    :try_start_0
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p2

    invoke-virtual {p2}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p2

    .line 40
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 44
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 45
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 46
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_2

    .line 47
    invoke-virtual {p0, v0}, Lcom/xpay/net/GsonObjectCallback;->getMsg(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    .line 48
    invoke-virtual {p0}, Lcom/xpay/net/GsonObjectCallback;->createSelfGson()Lcom/google/gson/Gson;

    move-result-object v0

    .line 49
    const-class v1, Lcom/xpay/net/ExecResult;

    invoke-virtual {v0, p2, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/xpay/net/ExecResult;

    .line 50
    iget-object p2, p2, Lcom/xpay/net/ExecResult;->data:Ljava/lang/Object;

    invoke-virtual {v0, p2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 51
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 52
    invoke-virtual {v1}, Ljava/lang/Class;->getGenericSuperclass()Ljava/lang/reflect/Type;

    move-result-object v2

    instance-of v2, v2, Ljava/lang/reflect/ParameterizedType;

    if-eqz v2, :cond_1

    .line 53
    invoke-virtual {v1}, Ljava/lang/Class;->getGenericSuperclass()Ljava/lang/reflect/Type;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/ParameterizedType;

    .line 54
    invoke-interface {v1}, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;

    move-result-object v1

    const/4 v2, 0x0

    .line 55
    aget-object v1, v1, v2

    check-cast v1, Ljava/lang/Class;

    .line 56
    invoke-virtual {v0, p2, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    .line 57
    iget-object v0, p0, Lcom/xpay/net/GsonObjectCallback;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/xpay/net/GsonObjectCallback$1;

    invoke-direct {v1, p0, p2, p1}, Lcom/xpay/net/GsonObjectCallback$1;-><init>(Lcom/xpay/net/GsonObjectCallback;Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 68
    :cond_1
    iget-object p2, p0, Lcom/xpay/net/GsonObjectCallback;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/xpay/net/GsonObjectCallback$2;

    invoke-direct {v0, p0, p1}, Lcom/xpay/net/GsonObjectCallback$2;-><init>(Lcom/xpay/net/GsonObjectCallback;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 77
    :cond_2
    iget-object p1, p0, Lcom/xpay/net/GsonObjectCallback;->handler:Landroid/os/Handler;

    new-instance p2, Lcom/xpay/net/GsonObjectCallback$3;

    invoke-direct {p2, p0, v0}, Lcom/xpay/net/GsonObjectCallback$3;-><init>(Lcom/xpay/net/GsonObjectCallback;Lorg/json/JSONObject;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 93
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 94
    iget-object p2, p0, Lcom/xpay/net/GsonObjectCallback;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/xpay/net/GsonObjectCallback$4;

    invoke-direct {v0, p0, p1}, Lcom/xpay/net/GsonObjectCallback$4;-><init>(Lcom/xpay/net/GsonObjectCallback;Ljava/lang/Exception;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_3
    :goto_0
    return-void
.end method

.method public abstract onSuccess(Ljava/lang/Object;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation
.end method
