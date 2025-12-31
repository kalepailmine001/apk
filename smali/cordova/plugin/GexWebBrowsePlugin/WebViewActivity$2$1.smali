.class Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2$1;
.super Ljava/lang/Object;
.source "WebViewActivity.java"

# interfaces
.implements Landroid/webkit/ValueCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/webkit/ValueCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2;

.field final synthetic val$cookies:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 138
    iput-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2$1;->this$1:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2;

    iput-object p2, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2$1;->val$cookies:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onReceiveValue(Ljava/lang/Object;)V
    .locals 0

    .line 138
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2$1;->onReceiveValue(Ljava/lang/String;)V

    return-void
.end method

.method public onReceiveValue(Ljava/lang/String;)V
    .locals 2

    .line 141
    const-string v0, "cookies = "

    if-eqz p1, :cond_2

    .line 143
    const-string v1, "null"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "undefined"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 144
    :cond_0
    const-string p1, "\"VjAxI2UzMThkYWRiLWRiOTctNDk3NS1iNTNiLWQxMDg5Y2UzOTg2Zg\""

    .line 146
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2$1;->val$cookies:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "&imsId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 147
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2$1;->this$1:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2;

    iget-object v0, v0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {v0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$100(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;->sendCallBackMessage(Ljava/lang/String;)V

    goto :goto_0

    .line 150
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2$1;->val$cookies:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "&imsId = \"VjAxI2UzMThkYWRiLWRiOTctNDk3NS1iNTNiLWQxMDg5Y2UzOTg2Zg\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 151
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2$1;->this$1:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2;

    iget-object v0, v0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {v0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$100(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;->sendCallBackMessage(Ljava/lang/String;)V

    .line 153
    :goto_0
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2$1;->this$1:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2;

    iget-object p1, p1, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-virtual {p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->finish()V

    return-void
.end method
