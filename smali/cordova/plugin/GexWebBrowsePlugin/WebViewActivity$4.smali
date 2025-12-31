.class Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$4;
.super Ljava/lang/Object;
.source "WebViewActivity.java"

# interfaces
.implements Landroid/webkit/DownloadListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->initWebView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;


# direct methods
.method constructor <init>(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)V
    .locals 0

    .line 327
    iput-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$4;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDownloadStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 0

    .line 331
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object p2

    const-string p3, "mounted"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 332
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    .line 336
    new-instance p3, Ljava/io/File;

    invoke-direct {p3, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 337
    invoke-virtual {p3}, Ljava/io/File;->exists()Z

    move-result p4

    if-nez p4, :cond_0

    .line 338
    invoke-virtual {p3}, Ljava/io/File;->mkdir()Z

    .line 340
    :cond_0
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    sget-object p3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "xpay"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 341
    new-instance p3, Lcom/tbruyelle/rxpermissions2/RxPermissions;

    iget-object p4, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$4;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-direct {p3, p4}, Lcom/tbruyelle/rxpermissions2/RxPermissions;-><init>(Landroid/app/Activity;)V

    .line 342
    const-string p4, "android.permission.WRITE_EXTERNAL_STORAGE"

    filled-new-array {p4}, [Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Lcom/tbruyelle/rxpermissions2/RxPermissions;->request([Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p3

    new-instance p4, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$4$1;

    invoke-direct {p4, p0, p1, p2}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$4$1;-><init>(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$4;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p3, p4}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    :cond_1
    return-void
.end method
