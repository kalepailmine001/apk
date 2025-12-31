.class Lcom/xpay/face/BTFaceCheckPlugin$2;
.super Ljava/lang/Object;
.source "BTFaceCheckPlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xpay/face/BTFaceCheckPlugin;->execute(Ljava/lang/String;Lorg/json/JSONArray;Lorg/apache/cordova/CallbackContext;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xpay/face/BTFaceCheckPlugin;

.field final synthetic val$args:Lorg/json/JSONArray;


# direct methods
.method constructor <init>(Lcom/xpay/face/BTFaceCheckPlugin;Lorg/json/JSONArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 130
    iput-object p1, p0, Lcom/xpay/face/BTFaceCheckPlugin$2;->this$0:Lcom/xpay/face/BTFaceCheckPlugin;

    iput-object p2, p0, Lcom/xpay/face/BTFaceCheckPlugin$2;->val$args:Lorg/json/JSONArray;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 134
    :try_start_0
    iget-object v0, p0, Lcom/xpay/face/BTFaceCheckPlugin$2;->this$0:Lcom/xpay/face/BTFaceCheckPlugin;

    iget-object v1, p0, Lcom/xpay/face/BTFaceCheckPlugin$2;->val$args:Lorg/json/JSONArray;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/xpay/face/BTFaceCheckPlugin;->access$100(Lcom/xpay/face/BTFaceCheckPlugin;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 136
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-void
.end method
