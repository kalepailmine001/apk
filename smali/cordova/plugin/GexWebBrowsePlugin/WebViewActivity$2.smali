.class Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2;
.super Ljava/lang/Object;
.source "WebViewActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 121
    iput-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 126
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$000(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object p1

    .line 128
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cookie: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebView Page"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/blankj/utilcode/util/LogUtils;->i([Ljava/lang/Object;)V

    .line 131
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {v0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$000(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Landroid/webkit/WebView;

    move-result-object v0

    new-instance v1, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2$1;

    invoke-direct {v1, p0, p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2$1;-><init>(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2;Ljava/lang/String;)V

    const-string p1, "(function() { var html = document.getElementById(\'__NEXT_DATA__\').textContent;var pattern = /\"imsId\":\"(.*?)\"/; var match = html.match(pattern); if (match) {   var imsId = match[1];  return imsId } })()"

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method
