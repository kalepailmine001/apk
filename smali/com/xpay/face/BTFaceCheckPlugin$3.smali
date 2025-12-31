.class Lcom/xpay/face/BTFaceCheckPlugin$3;
.super Ljava/lang/Object;
.source "BTFaceCheckPlugin.java"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xpay/face/BTFaceCheckPlugin;->callPhone(Ljava/lang/String;)V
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

.field final synthetic val$phone:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/xpay/face/BTFaceCheckPlugin;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 182
    iput-object p1, p0, Lcom/xpay/face/BTFaceCheckPlugin$3;->this$0:Lcom/xpay/face/BTFaceCheckPlugin;

    iput-object p2, p0, Lcom/xpay/face/BTFaceCheckPlugin$3;->val$phone:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Boolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 186
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 188
    iget-object p1, p0, Lcom/xpay/face/BTFaceCheckPlugin$3;->val$phone:Ljava/lang/String;

    invoke-static {p1}, Lcom/blankj/utilcode/util/PhoneUtils;->dial(Ljava/lang/String;)V

    goto :goto_0

    .line 190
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

    .line 182
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/xpay/face/BTFaceCheckPlugin$3;->accept(Ljava/lang/Boolean;)V

    return-void
.end method
