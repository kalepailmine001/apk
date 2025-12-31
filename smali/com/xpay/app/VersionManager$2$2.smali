.class Lcom/xpay/app/VersionManager$2$2;
.super Ljava/lang/Object;
.source "VersionManager.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xpay/app/VersionManager$2;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xpay/app/VersionManager$2;


# direct methods
.method constructor <init>(Lcom/xpay/app/VersionManager$2;)V
    .locals 0

    .line 114
    iput-object p1, p0, Lcom/xpay/app/VersionManager$2$2;->this$0:Lcom/xpay/app/VersionManager$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 117
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
