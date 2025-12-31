.class Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;
.super Ljava/lang/Object;
.source "ProgressWarpperOkHttp.java"

# interfaces
.implements Lcom/xpay/net/BtbCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xpay/net/ProgressWarpperOkHttp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ProgressCallback"
.end annotation


# instance fields
.field private callback:Lcom/xpay/net/BtbCallBack;

.field private progressCancel:Z

.field final synthetic this$0:Lcom/xpay/net/ProgressWarpperOkHttp;


# direct methods
.method public constructor <init>(Lcom/xpay/net/ProgressWarpperOkHttp;Lcom/xpay/net/BtbCallBack;)V
    .locals 4

    .line 81
    iput-object p1, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;->this$0:Lcom/xpay/net/ProgressWarpperOkHttp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 79
    iput-boolean v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;->progressCancel:Z

    .line 82
    iput-object p2, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;->callback:Lcom/xpay/net/BtbCallBack;

    .line 84
    invoke-static {p1}, Lcom/xpay/net/ProgressWarpperOkHttp;->access$400(Lcom/xpay/net/ProgressWarpperOkHttp;)Z

    move-result p2

    iput-boolean p2, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;->progressCancel:Z

    .line 85
    iget-object p2, p1, Lcom/xpay/net/ProgressWarpperOkHttp;->showProgress:Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;

    iget-boolean v1, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;->progressCancel:Z

    invoke-virtual {p2, v1}, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;->setCanCancel(Z)V

    .line 86
    iget-object p2, p1, Lcom/xpay/net/ProgressWarpperOkHttp;->handler:Landroid/os/Handler;

    iget-object v1, p1, Lcom/xpay/net/ProgressWarpperOkHttp;->showProgress:Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;

    const-wide/16 v2, 0x3e8

    invoke-virtual {p2, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 87
    invoke-static {p1, v0}, Lcom/xpay/net/ProgressWarpperOkHttp;->access$402(Lcom/xpay/net/ProgressWarpperOkHttp;Z)Z

    const/4 p2, 0x0

    .line 88
    invoke-static {p1, p2}, Lcom/xpay/net/ProgressWarpperOkHttp;->access$502(Lcom/xpay/net/ProgressWarpperOkHttp;Z)Z

    return-void
.end method


# virtual methods
.method public NetworkUnavailable()V
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;->this$0:Lcom/xpay/net/ProgressWarpperOkHttp;

    invoke-static {v0}, Lcom/xpay/net/ProgressWarpperOkHttp;->access$600(Lcom/xpay/net/ProgressWarpperOkHttp;)V

    .line 94
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;->callback:Lcom/xpay/net/BtbCallBack;

    invoke-interface {v0}, Lcom/xpay/net/BtbCallBack;->NetworkUnavailable()V

    return-void
.end method

.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;->this$0:Lcom/xpay/net/ProgressWarpperOkHttp;

    invoke-static {v0}, Lcom/xpay/net/ProgressWarpperOkHttp;->access$600(Lcom/xpay/net/ProgressWarpperOkHttp;)V

    .line 100
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;->callback:Lcom/xpay/net/BtbCallBack;

    invoke-interface {v0, p1, p2}, Lcom/xpay/net/BtbCallBack;->onFailure(Lokhttp3/Call;Ljava/io/IOException;)V

    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 105
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;->this$0:Lcom/xpay/net/ProgressWarpperOkHttp;

    invoke-static {v0}, Lcom/xpay/net/ProgressWarpperOkHttp;->access$600(Lcom/xpay/net/ProgressWarpperOkHttp;)V

    .line 106
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;->callback:Lcom/xpay/net/BtbCallBack;

    invoke-interface {v0, p1, p2}, Lcom/xpay/net/BtbCallBack;->onResponse(Lokhttp3/Call;Lokhttp3/Response;)V

    return-void
.end method
