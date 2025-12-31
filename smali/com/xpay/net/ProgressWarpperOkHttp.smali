.class public Lcom/xpay/net/ProgressWarpperOkHttp;
.super Ljava/lang/Object;
.source "ProgressWarpperOkHttp.java"

# interfaces
.implements Lcom/xpay/net/OkHttpInterface;
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;,
        Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;
    }
.end annotation


# instance fields
.field private builder:Lcom/afollestad/materialdialogs/MaterialDialog$Builder;

.field private canCancel:Z

.field private context:Landroid/app/Activity;

.field private count:Ljava/util/concurrent/atomic/AtomicInteger;

.field private defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

.field protected handler:Landroid/os/Handler;

.field private progressDialog:Lcom/afollestad/materialdialogs/MaterialDialog;

.field private showLoading:Z

.field final showProgress:Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->count:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v0, 0x1

    .line 32
    iput-boolean v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->canCancel:Z

    .line 35
    invoke-static {}, Lcom/xpay/net/OkHttp3Utils;->getInstance()Lcom/xpay/net/OkHttp3Utils;

    invoke-static {}, Lcom/xpay/net/OkHttp3Utils;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->handler:Landroid/os/Handler;

    .line 41
    new-instance v0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;-><init>(Lcom/xpay/net/ProgressWarpperOkHttp;Lcom/xpay/net/ProgressWarpperOkHttp$1;)V

    iput-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->showProgress:Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;

    .line 38
    new-instance v0, Lcom/xpay/net/DefaultOkHttp;

    invoke-direct {v0}, Lcom/xpay/net/DefaultOkHttp;-><init>()V

    iput-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    return-void
.end method

.method static synthetic access$100(Lcom/xpay/net/ProgressWarpperOkHttp;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->count:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method static synthetic access$200(Lcom/xpay/net/ProgressWarpperOkHttp;)Lcom/afollestad/materialdialogs/MaterialDialog$Builder;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->builder:Lcom/afollestad/materialdialogs/MaterialDialog$Builder;

    return-object p0
.end method

.method static synthetic access$300(Lcom/xpay/net/ProgressWarpperOkHttp;)Lcom/afollestad/materialdialogs/MaterialDialog;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->progressDialog:Lcom/afollestad/materialdialogs/MaterialDialog;

    return-object p0
.end method

.method static synthetic access$302(Lcom/xpay/net/ProgressWarpperOkHttp;Lcom/afollestad/materialdialogs/MaterialDialog;)Lcom/afollestad/materialdialogs/MaterialDialog;
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->progressDialog:Lcom/afollestad/materialdialogs/MaterialDialog;

    return-object p1
.end method

.method static synthetic access$400(Lcom/xpay/net/ProgressWarpperOkHttp;)Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->canCancel:Z

    return p0
.end method

.method static synthetic access$402(Lcom/xpay/net/ProgressWarpperOkHttp;Z)Z
    .locals 0

    .line 27
    iput-boolean p1, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->canCancel:Z

    return p1
.end method

.method static synthetic access$502(Lcom/xpay/net/ProgressWarpperOkHttp;Z)Z
    .locals 0

    .line 27
    iput-boolean p1, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->showLoading:Z

    return p1
.end method

.method static synthetic access$600(Lcom/xpay/net/ProgressWarpperOkHttp;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/xpay/net/ProgressWarpperOkHttp;->hideProgress()V

    return-void
.end method

.method private hideProgress()V
    .locals 2

    .line 111
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/xpay/net/ProgressWarpperOkHttp$1;

    invoke-direct {v1, p0}, Lcom/xpay/net/ProgressWarpperOkHttp$1;-><init>(Lcom/xpay/net/ProgressWarpperOkHttp;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private setContext()V
    .locals 3

    .line 227
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->context:Landroid/app/Activity;

    if-nez v0, :cond_0

    return-void

    .line 230
    :cond_0
    new-instance v0, Lcom/afollestad/materialdialogs/MaterialDialog$Builder;

    iget-object v1, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->context:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/afollestad/materialdialogs/MaterialDialog$Builder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->builder:Lcom/afollestad/materialdialogs/MaterialDialog$Builder;

    const/4 v1, 0x1

    .line 234
    invoke-virtual {v0, v1}, Lcom/afollestad/materialdialogs/MaterialDialog$Builder;->autoDismiss(Z)Lcom/afollestad/materialdialogs/MaterialDialog$Builder;

    .line 235
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->builder:Lcom/afollestad/materialdialogs/MaterialDialog$Builder;

    sget v1, Lcom/penguin/pay/app/R$layout;->layout_progress_view:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/afollestad/materialdialogs/MaterialDialog$Builder;->customView(IZ)Lcom/afollestad/materialdialogs/MaterialDialog$Builder;

    .line 236
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->builder:Lcom/afollestad/materialdialogs/MaterialDialog$Builder;

    invoke-virtual {v0, p0}, Lcom/afollestad/materialdialogs/MaterialDialog$Builder;->cancelListener(Landroid/content/DialogInterface$OnCancelListener;)Lcom/afollestad/materialdialogs/MaterialDialog$Builder;

    return-void
.end method


# virtual methods
.method public cancel(Ljava/lang/Object;)V
    .locals 1

    .line 211
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p1}, Lcom/xpay/net/OkHttpInterface;->cancel(Ljava/lang/Object;)V

    return-void
.end method

.method public doDelete(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation

    .line 175
    iget-boolean v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->showLoading:Z

    if-eqz v0, :cond_0

    .line 176
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    new-instance v1, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;

    invoke-direct {v1, p0, p3}, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;-><init>(Lcom/xpay/net/ProgressWarpperOkHttp;Lcom/xpay/net/BtbCallBack;)V

    invoke-interface {v0, p1, p2, v1}, Lcom/xpay/net/OkHttpInterface;->doDelete(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    goto :goto_0

    .line 178
    :cond_0
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p1, p2, p3}, Lcom/xpay/net/OkHttpInterface;->doDelete(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    :goto_0
    return-void
.end method

.method public doGet(Ljava/lang/String;Lcom/xpay/net/BtbCallBack;)V
    .locals 2

    .line 127
    iget-boolean v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->showLoading:Z

    if-eqz v0, :cond_0

    .line 128
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    new-instance v1, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;

    invoke-direct {v1, p0, p2}, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;-><init>(Lcom/xpay/net/ProgressWarpperOkHttp;Lcom/xpay/net/BtbCallBack;)V

    invoke-interface {v0, p1, v1}, Lcom/xpay/net/OkHttpInterface;->doGet(Ljava/lang/String;Lcom/xpay/net/BtbCallBack;)V

    goto :goto_0

    .line 130
    :cond_0
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p1, p2}, Lcom/xpay/net/OkHttpInterface;->doGet(Ljava/lang/String;Lcom/xpay/net/BtbCallBack;)V

    :goto_0
    return-void
.end method

.method public doGet(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation

    .line 135
    iget-boolean v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->showLoading:Z

    if-eqz v0, :cond_0

    .line 136
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    new-instance v1, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;

    invoke-direct {v1, p0, p3}, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;-><init>(Lcom/xpay/net/ProgressWarpperOkHttp;Lcom/xpay/net/BtbCallBack;)V

    invoke-interface {v0, p1, p2, v1}, Lcom/xpay/net/OkHttpInterface;->doGet(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    goto :goto_0

    .line 138
    :cond_0
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p1, p2, p3}, Lcom/xpay/net/OkHttpInterface;->doGet(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    :goto_0
    return-void
.end method

.method public doGetHeadParams(Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation

    .line 143
    iget-boolean v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->showLoading:Z

    if-eqz v0, :cond_0

    .line 144
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    new-instance v1, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;

    invoke-direct {v1, p0, p4}, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;-><init>(Lcom/xpay/net/ProgressWarpperOkHttp;Lcom/xpay/net/BtbCallBack;)V

    invoke-interface {v0, p1, p2, p3, v1}, Lcom/xpay/net/OkHttpInterface;->doGetHeadParams(Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    goto :goto_0

    .line 146
    :cond_0
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/xpay/net/OkHttpInterface;->doGetHeadParams(Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    :goto_0
    return-void
.end method

.method public doPost(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation

    .line 159
    iget-boolean v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->showLoading:Z

    if-eqz v0, :cond_0

    .line 160
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    new-instance v1, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;

    invoke-direct {v1, p0, p3}, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;-><init>(Lcom/xpay/net/ProgressWarpperOkHttp;Lcom/xpay/net/BtbCallBack;)V

    invoke-interface {v0, p1, p2, v1}, Lcom/xpay/net/OkHttpInterface;->doPost(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    goto :goto_0

    .line 162
    :cond_0
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p1, p2, p3}, Lcom/xpay/net/OkHttpInterface;->doPost(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    :goto_0
    return-void
.end method

.method public doPostAddParamsToUrl(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation

    .line 167
    iget-boolean v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->showLoading:Z

    if-eqz v0, :cond_0

    .line 168
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    new-instance v1, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;

    invoke-direct {v1, p0, p4}, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;-><init>(Lcom/xpay/net/ProgressWarpperOkHttp;Lcom/xpay/net/BtbCallBack;)V

    invoke-interface {v0, p1, p2, p3, v1}, Lcom/xpay/net/OkHttpInterface;->doPostAddParamsToUrl(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    goto :goto_0

    .line 170
    :cond_0
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/xpay/net/OkHttpInterface;->doPostAddParamsToUrl(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    :goto_0
    return-void
.end method

.method public doPostJson(Ljava/lang/String;Ljava/lang/String;Lcom/xpay/net/BtbCallBack;)V
    .locals 2

    .line 183
    iget-boolean v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->showLoading:Z

    if-eqz v0, :cond_0

    .line 184
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    new-instance v1, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;

    invoke-direct {v1, p0, p3}, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;-><init>(Lcom/xpay/net/ProgressWarpperOkHttp;Lcom/xpay/net/BtbCallBack;)V

    invoke-interface {v0, p1, p2, v1}, Lcom/xpay/net/OkHttpInterface;->doPostJson(Ljava/lang/String;Ljava/lang/String;Lcom/xpay/net/BtbCallBack;)V

    goto :goto_0

    .line 186
    :cond_0
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p1, p2, p3}, Lcom/xpay/net/OkHttpInterface;->doPostJson(Ljava/lang/String;Ljava/lang/String;Lcom/xpay/net/BtbCallBack;)V

    :goto_0
    return-void
.end method

.method public doPostObject(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation

    .line 151
    iget-boolean v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->showLoading:Z

    if-eqz v0, :cond_0

    .line 152
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    new-instance v1, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;

    invoke-direct {v1, p0, p3}, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;-><init>(Lcom/xpay/net/ProgressWarpperOkHttp;Lcom/xpay/net/BtbCallBack;)V

    invoke-interface {v0, p1, p2, v1}, Lcom/xpay/net/OkHttpInterface;->doPostObject(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    goto :goto_0

    .line 154
    :cond_0
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p1, p2, p3}, Lcom/xpay/net/OkHttpInterface;->doPostObject(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    :goto_0
    return-void
.end method

.method public doPostPic(Ljava/lang/String;Ljava/io/File;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation

    .line 191
    iget-boolean v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->showLoading:Z

    if-eqz v0, :cond_0

    .line 192
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    new-instance v1, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;

    invoke-direct {v1, p0, p4}, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;-><init>(Lcom/xpay/net/ProgressWarpperOkHttp;Lcom/xpay/net/BtbCallBack;)V

    invoke-interface {v0, p1, p2, p3, v1}, Lcom/xpay/net/OkHttpInterface;->doPostPic(Ljava/lang/String;Ljava/io/File;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    goto :goto_0

    .line 194
    :cond_0
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/xpay/net/OkHttpInterface;->doPostPic(Ljava/lang/String;Ljava/io/File;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    :goto_0
    return-void
.end method

.method public doPostPicOSS(Ljava/lang/String;Ljava/io/File;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation

    .line 198
    iget-boolean v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->showLoading:Z

    if-eqz v0, :cond_0

    .line 199
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    new-instance v1, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;

    invoke-direct {v1, p0, p4}, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;-><init>(Lcom/xpay/net/ProgressWarpperOkHttp;Lcom/xpay/net/BtbCallBack;)V

    invoke-interface {v0, p1, p2, p3, v1}, Lcom/xpay/net/OkHttpInterface;->doPostPicOSS(Ljava/lang/String;Ljava/io/File;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    goto :goto_0

    .line 201
    :cond_0
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/xpay/net/OkHttpInterface;->doPostPicOSS(Ljava/lang/String;Ljava/io/File;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V

    :goto_0
    return-void
.end method

.method public download(Ljava/lang/String;Ljava/lang/String;Lcom/xpay/net/BtbCallBack;)V
    .locals 2

    .line 206
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    new-instance v1, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;

    invoke-direct {v1, p0, p3}, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressCallback;-><init>(Lcom/xpay/net/ProgressWarpperOkHttp;Lcom/xpay/net/BtbCallBack;)V

    invoke-interface {v0, p1, p2, v1}, Lcom/xpay/net/OkHttpInterface;->download(Ljava/lang/String;Ljava/lang/String;Lcom/xpay/net/BtbCallBack;)V

    return-void
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 248
    iget-object p1, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->count:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method public setCancel(Z)V
    .locals 0

    .line 255
    iput-boolean p1, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->canCancel:Z

    return-void
.end method

.method public setLoading(Z)V
    .locals 0

    .line 243
    iput-boolean p1, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->showLoading:Z

    return-void
.end method

.method public tag(Ljava/lang/Object;)V
    .locals 1

    .line 216
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->defaultOkHttp:Lcom/xpay/net/OkHttpInterface;

    invoke-interface {v0, p1}, Lcom/xpay/net/OkHttpInterface;->tag(Ljava/lang/Object;)V

    if-eqz p1, :cond_1

    .line 219
    instance-of v0, p1, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 220
    check-cast p1, Landroid/app/Activity;

    iput-object p1, p0, Lcom/xpay/net/ProgressWarpperOkHttp;->context:Landroid/app/Activity;

    .line 222
    :cond_0
    invoke-direct {p0}, Lcom/xpay/net/ProgressWarpperOkHttp;->setContext()V

    :cond_1
    return-void
.end method
