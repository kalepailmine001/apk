.class Lcom/xpay/app/VersionManager$3;
.super Ljava/lang/Object;
.source "VersionManager.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xpay/app/VersionManager;->showForceDownload(Landroid/content/Context;Lcom/xpay/face/VersionBean;)V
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

    .line 161
    iput-object p1, p0, Lcom/xpay/app/VersionManager$3;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/xpay/app/VersionManager$3;->val$bean:Lcom/xpay/face/VersionBean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 165
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1e

    if-lt p1, p2, :cond_2

    .line 166
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result p1

    if-nez p1, :cond_1

    .line 167
    sget-object p1, Lcom/xpay/app/VersionManager;->dialog:Landroid/app/Dialog;

    if-eqz p1, :cond_0

    .line 168
    sget-object p1, Lcom/xpay/app/VersionManager;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    const/4 p1, 0x0

    .line 169
    sput-object p1, Lcom/xpay/app/VersionManager;->dialog:Landroid/app/Dialog;

    .line 171
    :cond_0
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object p2, p0, Lcom/xpay/app/VersionManager$3;->val$context:Landroid/content/Context;

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p2, "Tip"

    .line 172
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "Please turn on the file access permission, otherwise you can\'t use this application properly!"

    .line 173
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/xpay/app/VersionManager$3$2;

    invoke-direct {p2, p0}, Lcom/xpay/app/VersionManager$3$2;-><init>(Lcom/xpay/app/VersionManager$3;)V

    .line 174
    const-string v0, "Cancel"

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/xpay/app/VersionManager$3$1;

    invoke-direct {p2, p0}, Lcom/xpay/app/VersionManager$3$1;-><init>(Lcom/xpay/app/VersionManager$3;)V

    .line 180
    const-string v0, "Confirm"

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 187
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    sput-object p1, Lcom/xpay/app/VersionManager;->dialog:Landroid/app/Dialog;

    .line 188
    sget-object p1, Lcom/xpay/app/VersionManager;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    .line 190
    sput-boolean p1, Lcom/xpay/app/VersionManager;->havePermission:Z

    .line 192
    iget-object p2, p0, Lcom/xpay/app/VersionManager$3;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/xpay/app/VersionManager$3;->val$bean:Lcom/xpay/face/VersionBean;

    invoke-virtual {v0}, Lcom/xpay/face/VersionBean;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0, p1}, Lcom/xpay/app/VersionManager;->downloadApk(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_0

    .line 195
    :cond_2
    new-instance p1, Lcom/tbruyelle/rxpermissions2/RxPermissions;

    iget-object p2, p0, Lcom/xpay/app/VersionManager$3;->val$context:Landroid/content/Context;

    check-cast p2, Landroid/app/Activity;

    invoke-direct {p1, p2}, Lcom/tbruyelle/rxpermissions2/RxPermissions;-><init>(Landroid/app/Activity;)V

    .line 196
    const-string p2, "android.permission.WRITE_EXTERNAL_STORAGE"

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/tbruyelle/rxpermissions2/RxPermissions;->request([Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcom/xpay/app/VersionManager$3$3;

    invoke-direct {p2, p0}, Lcom/xpay/app/VersionManager$3$3;-><init>(Lcom/xpay/app/VersionManager$3;)V

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    :goto_0
    return-void
.end method
