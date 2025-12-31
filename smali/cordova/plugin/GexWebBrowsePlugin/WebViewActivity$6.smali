.class Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$6;
.super Landroid/webkit/WebViewClient;
.source "WebViewActivity.java"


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

    .line 417
    iput-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$6;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public doUpdateVisitedHistory(Landroid/webkit/WebView;Ljava/lang/String;Z)V
    .locals 0

    .line 429
    invoke-virtual {p1}, Landroid/webkit/WebView;->copyBackForwardList()Landroid/webkit/WebBackForwardList;

    .line 430
    const-string p1, "file:///"

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 431
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$6;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    iget-object p1, p1, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->historyUrls:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 432
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$6;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-virtual {p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->finish()V

    .line 433
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$6;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    iget-object p1, p1, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->historyUrls:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 435
    :cond_0
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$6;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    iget-object p1, p1, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->historyUrls:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 4

    .line 444
    const-string v0, "xpayapp:"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 446
    :try_start_0
    const-string v0, "utf-8"

    invoke-static {p2, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 447
    iget-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$6;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {v1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$100(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;->sendCallBackMessage(Ljava/lang/String;)V

    .line 448
    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 451
    iget-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$6;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {v1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$100(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;

    move-result-object v1

    invoke-virtual {v1, p2}, Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;->sendCallBackMessage(Ljava/lang/String;)V

    .line 452
    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V

    .line 453
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 457
    :cond_0
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$6;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    iget-object v0, v0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->bankList:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 459
    invoke-virtual {p2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 464
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 567
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 568
    invoke-virtual {p1}, Landroid/webkit/WebView;->getTitle()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 570
    iget-object p2, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$6;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {p2}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$300(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 575
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 561
    invoke-super {p0, p1, p2, p3, p4}, Landroid/webkit/WebViewClient;->onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 0

    .line 423
    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->proceed()V

    return-void
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 0

    .line 580
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 5

    .line 468
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "shouldOverrideUrlLoading"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 469
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 470
    const-string v1, "url"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/blankj/utilcode/util/LogUtils;->i([Ljava/lang/Object;)V

    .line 472
    const-string v1, "bankList"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/blankj/utilcode/util/LogUtils;->i([Ljava/lang/Object;)V

    .line 473
    iget-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$6;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    iget-object v1, v1, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->bankList:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .line 475
    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 482
    :cond_0
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 7

    .line 500
    const-string v0, "xpayapp:"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 502
    :try_start_0
    const-string v0, "utf-8"

    invoke-static {p2, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 503
    iget-object v2, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$6;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {v2}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$100(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;->sendCallBackMessage(Ljava/lang/String;)V

    .line 504
    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    move-exception v0

    .line 507
    iget-object v2, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$6;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {v2}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$100(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;

    move-result-object v2

    invoke-virtual {v2, p2}, Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;->sendCallBackMessage(Ljava/lang/String;)V

    .line 508
    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V

    .line 509
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return v1

    .line 513
    :cond_0
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$6;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    iget-object v0, v0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->blackList:[Ljava/lang/String;

    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v5, v0, v4

    .line 514
    invoke-virtual {p2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    return v3

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 518
    :cond_2
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$6;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    iget-object v0, v0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->whiteList:[Ljava/lang/String;

    array-length v2, v0

    move v4, v3

    :goto_1
    if-ge v4, v2, :cond_4

    aget-object v5, v0, v4

    .line 520
    invoke-virtual {p2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 522
    :try_start_1
    invoke-static {p2, v1}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v5

    .line 523
    const-string v6, "android.intent.category.BROWSABLE"

    invoke-virtual {v5, v6}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 524
    iget-object v6, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$6;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-virtual {v6, v5}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return v1

    :catch_1
    move-exception v5

    .line 527
    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 532
    :cond_4
    invoke-virtual {p1}, Landroid/webkit/WebView;->getHitTestResult()Landroid/webkit/WebView$HitTestResult;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 534
    invoke-virtual {v0}, Landroid/webkit/WebView$HitTestResult;->getType()I

    move-result v0

    if-eqz v0, :cond_7

    .line 537
    const-string v0, "tel:"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "sms:"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    .line 543
    :cond_5
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$6;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {v0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$400(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 544
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$6;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {v0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$400(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 545
    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return v1

    .line 538
    :cond_6
    :goto_2
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    .line 539
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-direct {p1, v0, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 540
    iget-object p2, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$6;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-virtual {p2, p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->startActivity(Landroid/content/Intent;)V

    return v1

    :cond_7
    return v3
.end method
