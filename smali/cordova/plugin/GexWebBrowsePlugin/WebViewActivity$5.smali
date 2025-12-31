.class Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$5;
.super Landroid/webkit/WebChromeClient;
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

    .line 356
    iput-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$5;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onConsoleMessage(Ljava/lang/String;ILjava/lang/String;)V
    .locals 3

    .line 379
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "MyApplication = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " -- From line "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 382
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebChromeClient;->onConsoleMessage(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public onConsoleMessage(Landroid/webkit/ConsoleMessage;)Z
    .locals 3

    .line 371
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "MyApplication = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/webkit/ConsoleMessage;->message()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " -- From line "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 372
    invoke-virtual {p1}, Landroid/webkit/ConsoleMessage;->lineNumber()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 373
    invoke-virtual {p1}, Landroid/webkit/ConsoleMessage;->sourceId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 371
    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 374
    invoke-super {p0, p1}, Landroid/webkit/WebChromeClient;->onConsoleMessage(Landroid/webkit/ConsoleMessage;)Z

    move-result p1

    return p1
.end method

.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .locals 0

    .line 362
    invoke-super {p0, p1, p2}, Landroid/webkit/WebChromeClient;->onProgressChanged(Landroid/webkit/WebView;I)V

    .line 363
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$5;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$400(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Landroid/widget/ProgressBar;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setProgress(I)V

    const/16 p1, 0x64

    if-ne p2, p1, :cond_0

    .line 365
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$5;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$400(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Landroid/widget/ProgressBar;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 358
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$5;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$300(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onShowFileChooser(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/WebView;",
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;",
            "Landroid/webkit/WebChromeClient$FileChooserParams;",
            ")Z"
        }
    .end annotation

    .line 408
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$5;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {p1, p2}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$702(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;

    .line 409
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$5;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$600(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)V

    const/4 p1, 0x1

    return p1
.end method

.method public openFileChooser(Landroid/webkit/ValueCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/ValueCallback<",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    .line 389
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$5;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {v0, p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$502(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;

    .line 390
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$5;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$600(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)V

    return-void
.end method

.method public openFileChooser(Landroid/webkit/ValueCallback;Ljava/lang/String;)V
    .locals 0

    .line 395
    iget-object p2, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$5;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {p2, p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$502(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;

    .line 396
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$5;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$600(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)V

    return-void
.end method

.method public openFileChooser(Landroid/webkit/ValueCallback;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/ValueCallback<",
            "Landroid/net/Uri;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 401
    iget-object p2, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$5;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {p2, p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$502(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;

    .line 402
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$5;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$600(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)V

    return-void
.end method
