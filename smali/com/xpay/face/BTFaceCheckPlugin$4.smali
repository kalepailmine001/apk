.class Lcom/xpay/face/BTFaceCheckPlugin$4;
.super Ljava/lang/Object;
.source "BTFaceCheckPlugin.java"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xpay/face/BTFaceCheckPlugin;->selectContact()V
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


# direct methods
.method constructor <init>(Lcom/xpay/face/BTFaceCheckPlugin;)V
    .locals 0

    .line 224
    iput-object p1, p0, Lcom/xpay/face/BTFaceCheckPlugin$4;->this$0:Lcom/xpay/face/BTFaceCheckPlugin;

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

    .line 227
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 235
    iget-object p1, p0, Lcom/xpay/face/BTFaceCheckPlugin$4;->this$0:Lcom/xpay/face/BTFaceCheckPlugin;

    invoke-static {p1}, Lcom/xpay/face/BTFaceCheckPlugin;->access$200(Lcom/xpay/face/BTFaceCheckPlugin;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    goto :goto_0

    .line 237
    :cond_0
    const-string p1, "Permissions detection failed.Please check permissions settings for application."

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

    .line 224
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/xpay/face/BTFaceCheckPlugin$4;->accept(Ljava/lang/Boolean;)V

    return-void
.end method
