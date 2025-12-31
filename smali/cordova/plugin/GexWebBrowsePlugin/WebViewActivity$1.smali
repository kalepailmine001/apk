.class Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$1;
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

    .line 115
    iput-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$1;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 117
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$1;->this$0:Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-virtual {p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->backPressed()V

    return-void
.end method
