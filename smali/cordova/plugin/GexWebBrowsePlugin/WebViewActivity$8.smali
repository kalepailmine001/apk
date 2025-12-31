.class Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;
.super Ljava/lang/Object;
.source "WebViewActivity.java"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->openImageChooserActivity()V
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
.field final synthetic this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

.field final synthetic val$items:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 647
    iput-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    iput-object p2, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;->val$items:[Ljava/lang/String;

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

    .line 650
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 651
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 652
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;->val$items:[Ljava/lang/String;

    new-instance v1, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8$1;

    invoke-direct {v1, p0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8$1;-><init>(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;)V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/4 v0, 0x0

    .line 670
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_0

    .line 673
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

    .line 647
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;->accept(Ljava/lang/Boolean;)V

    return-void
.end method
