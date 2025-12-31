.class Lcom/xpay/net/ProgressWarpperOkHttp$1;
.super Ljava/lang/Object;
.source "ProgressWarpperOkHttp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xpay/net/ProgressWarpperOkHttp;->hideProgress()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xpay/net/ProgressWarpperOkHttp;


# direct methods
.method constructor <init>(Lcom/xpay/net/ProgressWarpperOkHttp;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lcom/xpay/net/ProgressWarpperOkHttp$1;->this$0:Lcom/xpay/net/ProgressWarpperOkHttp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 114
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp$1;->this$0:Lcom/xpay/net/ProgressWarpperOkHttp;

    invoke-static {v0}, Lcom/xpay/net/ProgressWarpperOkHttp;->access$100(Lcom/xpay/net/ProgressWarpperOkHttp;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v0

    if-gtz v0, :cond_0

    .line 115
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp$1;->this$0:Lcom/xpay/net/ProgressWarpperOkHttp;

    iget-object v0, v0, Lcom/xpay/net/ProgressWarpperOkHttp;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/xpay/net/ProgressWarpperOkHttp$1;->this$0:Lcom/xpay/net/ProgressWarpperOkHttp;

    iget-object v1, v1, Lcom/xpay/net/ProgressWarpperOkHttp;->showProgress:Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 116
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp$1;->this$0:Lcom/xpay/net/ProgressWarpperOkHttp;

    invoke-static {v0}, Lcom/xpay/net/ProgressWarpperOkHttp;->access$100(Lcom/xpay/net/ProgressWarpperOkHttp;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 117
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp$1;->this$0:Lcom/xpay/net/ProgressWarpperOkHttp;

    invoke-static {v0}, Lcom/xpay/net/ProgressWarpperOkHttp;->access$300(Lcom/xpay/net/ProgressWarpperOkHttp;)Lcom/afollestad/materialdialogs/MaterialDialog;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 118
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp$1;->this$0:Lcom/xpay/net/ProgressWarpperOkHttp;

    invoke-static {v0}, Lcom/xpay/net/ProgressWarpperOkHttp;->access$300(Lcom/xpay/net/ProgressWarpperOkHttp;)Lcom/afollestad/materialdialogs/MaterialDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/afollestad/materialdialogs/MaterialDialog;->dismiss()V

    :cond_0
    return-void
.end method
