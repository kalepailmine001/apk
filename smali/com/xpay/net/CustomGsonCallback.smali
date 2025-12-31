.class public abstract Lcom/xpay/net/CustomGsonCallback;
.super Lcom/xpay/net/GsonObjectCallback;
.source "CustomGsonCallback.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Lcom/xpay/net/GsonObjectCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .locals 1

    .line 24
    :try_start_0
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 26
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    const/4 p1, 0x0

    .line 29
    :goto_0
    iget-object p2, p0, Lcom/xpay/net/CustomGsonCallback;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/xpay/net/CustomGsonCallback$1;

    invoke-direct {v0, p0, p1}, Lcom/xpay/net/CustomGsonCallback$1;-><init>(Lcom/xpay/net/CustomGsonCallback;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method protected abstract onSuccessJson(Ljava/lang/String;)V
.end method
