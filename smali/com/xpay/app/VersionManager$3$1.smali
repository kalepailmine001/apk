.class Lcom/xpay/app/VersionManager$3$1;
.super Ljava/lang/Object;
.source "VersionManager.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xpay/app/VersionManager$3;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xpay/app/VersionManager$3;


# direct methods
.method constructor <init>(Lcom/xpay/app/VersionManager$3;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lcom/xpay/app/VersionManager$3$1;->this$0:Lcom/xpay/app/VersionManager$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 183
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 184
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 185
    iget-object p2, p0, Lcom/xpay/app/VersionManager$3$1;->this$0:Lcom/xpay/app/VersionManager$3;

    iget-object p2, p2, Lcom/xpay/app/VersionManager$3;->val$context:Landroid/content/Context;

    invoke-virtual {p2, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
