.class Lcom/xpay/face/BTFaceCheckPlugin$5;
.super Ljava/lang/Object;
.source "BTFaceCheckPlugin.java"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xpay/face/BTFaceCheckPlugin;->saveImageDataToLibrary(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Consumer<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xpay/face/BTFaceCheckPlugin;

.field final synthetic val$bmp:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/xpay/face/BTFaceCheckPlugin;Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 322
    iput-object p1, p0, Lcom/xpay/face/BTFaceCheckPlugin$5;->this$0:Lcom/xpay/face/BTFaceCheckPlugin;

    iput-object p2, p0, Lcom/xpay/face/BTFaceCheckPlugin$5;->val$bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Boolean;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 325
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 327
    iget-object p1, p0, Lcom/xpay/face/BTFaceCheckPlugin$5;->this$0:Lcom/xpay/face/BTFaceCheckPlugin;

    iget-object v0, p0, Lcom/xpay/face/BTFaceCheckPlugin$5;->val$bmp:Landroid/graphics/Bitmap;

    invoke-static {p1, v0}, Lcom/xpay/face/BTFaceCheckPlugin;->access$300(Lcom/xpay/face/BTFaceCheckPlugin;Landroid/graphics/Bitmap;)Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_0

    .line 329
    iget-object p1, p0, Lcom/xpay/face/BTFaceCheckPlugin$5;->this$0:Lcom/xpay/face/BTFaceCheckPlugin;

    invoke-static {p1}, Lcom/xpay/face/BTFaceCheckPlugin;->access$000(Lcom/xpay/face/BTFaceCheckPlugin;)Lorg/apache/cordova/CallbackContext;

    move-result-object p1

    const-string v0, "Error while saving image"

    invoke-virtual {p1, v0}, Lorg/apache/cordova/CallbackContext;->error(Ljava/lang/String;)V

    return-void

    .line 333
    :cond_0
    iget-object v0, p0, Lcom/xpay/face/BTFaceCheckPlugin$5;->this$0:Lcom/xpay/face/BTFaceCheckPlugin;

    invoke-static {v0, p1}, Lcom/xpay/face/BTFaceCheckPlugin;->access$400(Lcom/xpay/face/BTFaceCheckPlugin;Ljava/io/File;)V

    .line 334
    iget-object v0, p0, Lcom/xpay/face/BTFaceCheckPlugin$5;->this$0:Lcom/xpay/face/BTFaceCheckPlugin;

    invoke-static {v0}, Lcom/xpay/face/BTFaceCheckPlugin;->access$000(Lcom/xpay/face/BTFaceCheckPlugin;)Lorg/apache/cordova/CallbackContext;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/cordova/CallbackContext;->success(Ljava/lang/String;)V

    goto :goto_0

    .line 336
    :cond_1
    const-string p1, "Permissions detection failed.Please check permissions settings for application. "

    invoke-static {p1}, Lcom/blankj/utilcode/util/ToastUtils;->showLong(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method public bridge synthetic accept(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 322
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/xpay/face/BTFaceCheckPlugin$5;->accept(Ljava/lang/Boolean;)V

    return-void
.end method
