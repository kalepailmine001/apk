.class Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$7;
.super Ljava/lang/Object;
.source "WebViewActivity.java"

# interfaces
.implements Lcom/xpay/net/BtbCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->downloadApk(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

.field final synthetic val$apkLocalPath:Ljava/lang/String;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 585
    iput-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$7;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    iput-object p2, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$7;->val$apkLocalPath:Ljava/lang/String;

    iput-object p3, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$7;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public NetworkUnavailable()V
    .locals 0

    return-void
.end method

.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .locals 0

    .line 592
    const-string p1, "Failed to download file!"

    invoke-static {p1}, Lcom/blankj/utilcode/util/ToastUtils;->showLong(Ljava/lang/CharSequence;)V

    .line 593
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 600
    :try_start_0
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$7;->val$apkLocalPath:Ljava/lang/String;

    invoke-static {p1}, Lcom/xpay/net/OkHttp3Utils;->isExistDir(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 602
    new-instance p2, Ljava/io/File;

    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$7;->val$url:Ljava/lang/String;

    invoke-static {v0}, Lcom/xpay/net/OkHttp3Utils;->getNameFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 606
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 607
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 608
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$7;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$7;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    .line 609
    invoke-virtual {v2}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".fileprovider"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 608
    invoke-static {v0, v1, p2}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p2

    .line 610
    const-string v0, "application/vnd.android.package-archive"

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p2, 0x10000000

    .line 611
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 613
    iget-object p2, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$7;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-virtual {p2, p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 615
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method
