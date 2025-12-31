.class Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8$1;
.super Ljava/lang/Object;
.source "WebViewActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;->accept(Ljava/lang/Boolean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;


# direct methods
.method constructor <init>(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;)V
    .locals 0

    .line 652
    iput-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8$1;->this$1:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    if-nez p2, :cond_0

    .line 656
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8$1;->this$1:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;

    iget-object p1, p1, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$800(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    if-ne p2, p1, :cond_1

    .line 658
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8$1;->this$1:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;

    iget-object p1, p1, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$900(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x2

    if-ne p2, p1, :cond_3

    .line 660
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8$1;->this$1:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;

    iget-object p1, p1, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$700(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Landroid/webkit/ValueCallback;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz p1, :cond_2

    .line 661
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8$1;->this$1:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;

    iget-object p1, p1, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$700(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Landroid/webkit/ValueCallback;

    move-result-object p1

    invoke-interface {p1, p2}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 662
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8$1;->this$1:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;

    iget-object p1, p1, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {p1, p2}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$702(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;

    .line 664
    :cond_2
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8$1;->this$1:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;

    iget-object p1, p1, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$500(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Landroid/webkit/ValueCallback;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 665
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8$1;->this$1:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;

    iget-object p1, p1, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$500(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Landroid/webkit/ValueCallback;

    move-result-object p1

    invoke-interface {p1, p2}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 666
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8$1;->this$1:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;

    iget-object p1, p1, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-static {p1, p2}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->access$502(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;

    :cond_3
    :goto_0
    return-void
.end method
