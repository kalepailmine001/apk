.class Lcom/nordnetab/chcp/main/view/AppUpdateRequestDialog$2;
.super Ljava/lang/Object;
.source "AppUpdateRequestDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nordnetab/chcp/main/view/AppUpdateRequestDialog;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nordnetab/chcp/main/view/AppUpdateRequestDialog;


# direct methods
.method constructor <init>(Lcom/nordnetab/chcp/main/view/AppUpdateRequestDialog;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/nordnetab/chcp/main/view/AppUpdateRequestDialog$2;->this$0:Lcom/nordnetab/chcp/main/view/AppUpdateRequestDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 59
    iget-object p1, p0, Lcom/nordnetab/chcp/main/view/AppUpdateRequestDialog$2;->this$0:Lcom/nordnetab/chcp/main/view/AppUpdateRequestDialog;

    invoke-static {p1}, Lcom/nordnetab/chcp/main/view/AppUpdateRequestDialog;->access$000(Lcom/nordnetab/chcp/main/view/AppUpdateRequestDialog;)Lorg/apache/cordova/CallbackContext;

    move-result-object p1

    const-string p2, ""

    invoke-virtual {p1, p2}, Lorg/apache/cordova/CallbackContext;->error(Ljava/lang/String;)V

    return-void
.end method
