.class Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;
.super Ljava/lang/Object;
.source "ProgressWarpperOkHttp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xpay/net/ProgressWarpperOkHttp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ProgressRunnalbe"
.end annotation


# instance fields
.field private canCancel:Z

.field final synthetic this$0:Lcom/xpay/net/ProgressWarpperOkHttp;


# direct methods
.method private constructor <init>(Lcom/xpay/net/ProgressWarpperOkHttp;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;->this$0:Lcom/xpay/net/ProgressWarpperOkHttp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    .line 44
    iput-boolean p1, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;->canCancel:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/xpay/net/ProgressWarpperOkHttp;Lcom/xpay/net/ProgressWarpperOkHttp$1;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;-><init>(Lcom/xpay/net/ProgressWarpperOkHttp;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 53
    :try_start_0
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;->this$0:Lcom/xpay/net/ProgressWarpperOkHttp;

    invoke-static {v0}, Lcom/xpay/net/ProgressWarpperOkHttp;->access$100(Lcom/xpay/net/ProgressWarpperOkHttp;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v0

    if-nez v0, :cond_0

    .line 54
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;->this$0:Lcom/xpay/net/ProgressWarpperOkHttp;

    invoke-static {v0}, Lcom/xpay/net/ProgressWarpperOkHttp;->access$200(Lcom/xpay/net/ProgressWarpperOkHttp;)Lcom/afollestad/materialdialogs/MaterialDialog$Builder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;->canCancel:Z

    invoke-virtual {v0, v1}, Lcom/afollestad/materialdialogs/MaterialDialog$Builder;->cancelable(Z)Lcom/afollestad/materialdialogs/MaterialDialog$Builder;

    .line 55
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;->this$0:Lcom/xpay/net/ProgressWarpperOkHttp;

    invoke-static {v0}, Lcom/xpay/net/ProgressWarpperOkHttp;->access$200(Lcom/xpay/net/ProgressWarpperOkHttp;)Lcom/afollestad/materialdialogs/MaterialDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/afollestad/materialdialogs/MaterialDialog$Builder;->build()Lcom/afollestad/materialdialogs/MaterialDialog;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/xpay/net/ProgressWarpperOkHttp;->access$302(Lcom/xpay/net/ProgressWarpperOkHttp;Lcom/afollestad/materialdialogs/MaterialDialog;)Lcom/afollestad/materialdialogs/MaterialDialog;

    .line 57
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;->this$0:Lcom/xpay/net/ProgressWarpperOkHttp;

    invoke-static {v0}, Lcom/xpay/net/ProgressWarpperOkHttp;->access$300(Lcom/xpay/net/ProgressWarpperOkHttp;)Lcom/afollestad/materialdialogs/MaterialDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/afollestad/materialdialogs/MaterialDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 59
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;->this$0:Lcom/xpay/net/ProgressWarpperOkHttp;

    invoke-static {v0}, Lcom/xpay/net/ProgressWarpperOkHttp;->access$300(Lcom/xpay/net/ProgressWarpperOkHttp;)Lcom/afollestad/materialdialogs/MaterialDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/afollestad/materialdialogs/MaterialDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V

    .line 60
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;->this$0:Lcom/xpay/net/ProgressWarpperOkHttp;

    invoke-static {v0}, Lcom/xpay/net/ProgressWarpperOkHttp;->access$300(Lcom/xpay/net/ProgressWarpperOkHttp;)Lcom/afollestad/materialdialogs/MaterialDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/afollestad/materialdialogs/MaterialDialog;->show()V

    .line 62
    iget-object v0, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;->this$0:Lcom/xpay/net/ProgressWarpperOkHttp;

    invoke-static {v0}, Lcom/xpay/net/ProgressWarpperOkHttp;->access$300(Lcom/xpay/net/ProgressWarpperOkHttp;)Lcom/afollestad/materialdialogs/MaterialDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/afollestad/materialdialogs/MaterialDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/high16 v1, 0x42480000    # 50.0f

    .line 63
    invoke-static {v1}, Lcom/xpay/utils/ScreenUtils;->convertDip2Px(F)I

    move-result v2

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 64
    invoke-static {v1}, Lcom/xpay/utils/ScreenUtils;->convertDip2Px(F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 65
    iget-object v1, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;->this$0:Lcom/xpay/net/ProgressWarpperOkHttp;

    invoke-static {v1}, Lcom/xpay/net/ProgressWarpperOkHttp;->access$300(Lcom/xpay/net/ProgressWarpperOkHttp;)Lcom/afollestad/materialdialogs/MaterialDialog;

    move-result-object v1

    invoke-virtual {v1}, Lcom/afollestad/materialdialogs/MaterialDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 68
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public setCanCancel(Z)V
    .locals 0

    .line 47
    iput-boolean p1, p0, Lcom/xpay/net/ProgressWarpperOkHttp$ProgressRunnalbe;->canCancel:Z

    return-void
.end method
