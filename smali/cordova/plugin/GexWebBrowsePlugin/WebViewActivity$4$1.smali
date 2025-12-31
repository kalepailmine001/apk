.class Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$4$1;
.super Ljava/lang/Object;
.source "WebViewActivity.java"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$4;->onDownloadStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Consumer<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$4;

.field final synthetic val$apkLocalPath:Ljava/lang/String;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$4;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 342
    iput-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$4$1;->this$1:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$4;

    iput-object p2, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$4$1;->val$url:Ljava/lang/String;

    iput-object p3, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$4$1;->val$apkLocalPath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Boolean;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 345
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 347
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$4$1;->this$1:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$4;

    iget-object p1, p1, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$4;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$4$1;->val$url:Ljava/lang/String;

    iget-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$4$1;->val$apkLocalPath:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$200(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 349
    :cond_0
    const-string p1, "Permission detection failed, please check app permission settings!"

    invoke-static {p1}, Lcom/blankj/utilcode/util/ToastUtils;->showLong(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method public bridge synthetic accept(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 342
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$4$1;->accept(Ljava/lang/Boolean;)V

    return-void
.end method
