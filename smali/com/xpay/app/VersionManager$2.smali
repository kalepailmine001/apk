.class Lcom/xpay/app/VersionManager$2;
.super Ljava/lang/Object;
.source "VersionManager.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xpay/app/VersionManager;->showSuggestionDownload(Landroid/content/Context;Lcom/xpay/face/VersionBean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$bean:Lcom/xpay/face/VersionBean;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/xpay/face/VersionBean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 102
    iput-object p1, p0, Lcom/xpay/app/VersionManager$2;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/xpay/app/VersionManager$2;->val$bean:Lcom/xpay/face/VersionBean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 105
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1e

    if-lt p1, p2, :cond_2

    .line 106
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result p1

    if-nez p1, :cond_1

    .line 107
    sget-object p1, Lcom/xpay/app/VersionManager;->dialog:Landroid/app/Dialog;

    if-eqz p1, :cond_0

    .line 108
    sget-object p1, Lcom/xpay/app/VersionManager;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    const/4 p1, 0x0

    .line 109
    sput-object p1, Lcom/xpay/app/VersionManager;->dialog:Landroid/app/Dialog;

    .line 111
    :cond_0
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object p2, p0, Lcom/xpay/app/VersionManager$2;->val$context:Landroid/content/Context;

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p2, "\u63d0\u793a"

    .line 112
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "\u8bf7\u5f00\u542f\u6587\u4ef6\u8bbf\u95ee\u6743\u9650\uff0c\u5426\u5219\u65e0\u6cd5\u6b63\u5e38\u4f7f\u7528\u672c\u5e94\u7528\uff01"

    .line 113
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/xpay/app/VersionManager$2$2;

    invoke-direct {p2, p0}, Lcom/xpay/app/VersionManager$2$2;-><init>(Lcom/xpay/app/VersionManager$2;)V

    .line 114
    const-string v0, "\u53d6\u6d88"

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/xpay/app/VersionManager$2$1;

    invoke-direct {p2, p0}, Lcom/xpay/app/VersionManager$2$1;-><init>(Lcom/xpay/app/VersionManager$2;)V

    .line 120
    const-string v0, "\u786e\u5b9a"

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 127
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    sput-object p1, Lcom/xpay/app/VersionManager;->dialog:Landroid/app/Dialog;

    .line 128
    sget-object p1, Lcom/xpay/app/VersionManager;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    .line 130
    sput-boolean p1, Lcom/xpay/app/VersionManager;->havePermission:Z

    .line 132
    iget-object p2, p0, Lcom/xpay/app/VersionManager$2;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/xpay/app/VersionManager$2;->val$bean:Lcom/xpay/face/VersionBean;

    invoke-virtual {v0}, Lcom/xpay/face/VersionBean;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0, p1}, Lcom/xpay/app/VersionManager;->downloadApk(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_0

    .line 135
    :cond_2
    new-instance p1, Lcom/tbruyelle/rxpermissions2/RxPermissions;

    iget-object p2, p0, Lcom/xpay/app/VersionManager$2;->val$context:Landroid/content/Context;

    check-cast p2, Landroid/app/Activity;

    invoke-direct {p1, p2}, Lcom/tbruyelle/rxpermissions2/RxPermissions;-><init>(Landroid/app/Activity;)V

    .line 136
    const-string p2, "android.permission.WRITE_EXTERNAL_STORAGE"

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/tbruyelle/rxpermissions2/RxPermissions;->request([Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcom/xpay/app/VersionManager$2$3;

    invoke-direct {p2, p0}, Lcom/xpay/app/VersionManager$2$3;-><init>(Lcom/xpay/app/VersionManager$2;)V

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    :goto_0
    return-void
.end method
