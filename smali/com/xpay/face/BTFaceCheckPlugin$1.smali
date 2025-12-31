.class Lcom/xpay/face/BTFaceCheckPlugin$1;
.super Ljava/lang/Object;
.source "BTFaceCheckPlugin.java"

# interfaces
.implements Landroidx/activity/result/ActivityResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xpay/face/BTFaceCheckPlugin;->initialize(Lorg/apache/cordova/CordovaInterface;Lorg/apache/cordova/CordovaWebView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroidx/activity/result/ActivityResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xpay/face/BTFaceCheckPlugin;


# direct methods
.method constructor <init>(Lcom/xpay/face/BTFaceCheckPlugin;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/xpay/face/BTFaceCheckPlugin$1;->this$0:Lcom/xpay/face/BTFaceCheckPlugin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onActivityResult(Ljava/lang/Object;)V
    .locals 0

    .line 88
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/xpay/face/BTFaceCheckPlugin$1;->onActivityResult(Ljava/lang/String;)V

    return-void
.end method

.method public onActivityResult(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 92
    iget-object v0, p0, Lcom/xpay/face/BTFaceCheckPlugin$1;->this$0:Lcom/xpay/face/BTFaceCheckPlugin;

    invoke-static {v0}, Lcom/xpay/face/BTFaceCheckPlugin;->access$000(Lcom/xpay/face/BTFaceCheckPlugin;)Lorg/apache/cordova/CallbackContext;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/cordova/CallbackContext;->success(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
