.class Lcom/xpay/app/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xpay/app/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xpay/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/xpay/app/MainActivity;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/xpay/app/MainActivity$1;->this$0:Lcom/xpay/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    const/4 v0, 0x0

    .line 88
    invoke-static {v0}, Lcom/xpay/app/MainActivity;->access$002(Z)Z

    return-void
.end method
