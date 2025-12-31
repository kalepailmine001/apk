.class Lcom/xpay/net/GsonObjectCallback$3;
.super Ljava/lang/Object;
.source "GsonObjectCallback.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xpay/net/GsonObjectCallback;->onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xpay/net/GsonObjectCallback;

.field final synthetic val$resultObj:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lcom/xpay/net/GsonObjectCallback;Lorg/json/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 77
    iput-object p1, p0, Lcom/xpay/net/GsonObjectCallback$3;->this$0:Lcom/xpay/net/GsonObjectCallback;

    iput-object p2, p0, Lcom/xpay/net/GsonObjectCallback$3;->val$resultObj:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 81
    :try_start_0
    iget-object v0, p0, Lcom/xpay/net/GsonObjectCallback$3;->val$resultObj:Lorg/json/JSONObject;

    const-string v1, "msg"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 82
    iget-object v1, p0, Lcom/xpay/net/GsonObjectCallback$3;->val$resultObj:Lorg/json/JSONObject;

    const-string v2, "code"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 83
    iget-object v2, p0, Lcom/xpay/net/GsonObjectCallback$3;->this$0:Lcom/xpay/net/GsonObjectCallback;

    invoke-virtual {v2, v0, v1}, Lcom/xpay/net/GsonObjectCallback;->onIntenalDealFailed(Ljava/lang/String;I)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 85
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 86
    iget-object v1, p0, Lcom/xpay/net/GsonObjectCallback$3;->this$0:Lcom/xpay/net/GsonObjectCallback;

    invoke-virtual {v0}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/xpay/net/GsonObjectCallback;->onError(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
