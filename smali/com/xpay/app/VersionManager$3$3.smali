.class Lcom/xpay/app/VersionManager$3$3;
.super Ljava/lang/Object;
.source "VersionManager.java"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xpay/app/VersionManager$3;->onClick(Landroid/content/DialogInterface;I)V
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
.field final synthetic this$0:Lcom/xpay/app/VersionManager$3;


# direct methods
.method constructor <init>(Lcom/xpay/app/VersionManager$3;)V
    .locals 0

    .line 196
    iput-object p1, p0, Lcom/xpay/app/VersionManager$3$3;->this$0:Lcom/xpay/app/VersionManager$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Boolean;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "aBoolean"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/blankj/utilcode/util/LogUtils;->d([Ljava/lang/Object;)V

    .line 200
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 202
    iget-object p1, p0, Lcom/xpay/app/VersionManager$3$3;->this$0:Lcom/xpay/app/VersionManager$3;

    iget-object p1, p1, Lcom/xpay/app/VersionManager$3;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/xpay/app/VersionManager$3$3;->this$0:Lcom/xpay/app/VersionManager$3;

    iget-object v0, v0, Lcom/xpay/app/VersionManager$3;->val$bean:Lcom/xpay/face/VersionBean;

    invoke-virtual {v0}, Lcom/xpay/face/VersionBean;->getUrl()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/xpay/app/VersionManager;->downloadApk(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_0

    .line 204
    :cond_0
    iget-object p1, p0, Lcom/xpay/app/VersionManager$3$3;->this$0:Lcom/xpay/app/VersionManager$3;

    iget-object p1, p1, Lcom/xpay/app/VersionManager$3;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/xpay/app/VersionManager$3$3;->this$0:Lcom/xpay/app/VersionManager$3;

    iget-object v0, v0, Lcom/xpay/app/VersionManager$3;->val$bean:Lcom/xpay/face/VersionBean;

    invoke-static {p1, v0}, Lcom/xpay/app/VersionManager;->access$000(Landroid/content/Context;Lcom/xpay/face/VersionBean;)V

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

    .line 196
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/xpay/app/VersionManager$3$3;->accept(Ljava/lang/Boolean;)V

    return-void
.end method
