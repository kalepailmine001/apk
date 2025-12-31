.class public Lcom/xpay/app/VersionManager;
.super Ljava/lang/Object;
.source "VersionManager.java"


# static fields
.field static bar:Landroid/widget/ProgressBar; = null

.field static dialog:Landroid/app/Dialog; = null

.field public static havePermission:Z = false

.field static mBuilder:Landroid/app/AlertDialog$Builder;

.field private static progressLayout:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Lcom/xpay/face/VersionBean;)V
    .locals 0

    .line 45
    invoke-static {p0, p1}, Lcom/xpay/app/VersionManager;->showForceDownload(Landroid/content/Context;Lcom/xpay/face/VersionBean;)V

    return-void
.end method

.method static synthetic access$100(Landroid/content/Context;Lcom/xpay/face/VersionBean;)V
    .locals 0

    .line 45
    invoke-static {p0, p1}, Lcom/xpay/app/VersionManager;->showSuggestionDownload(Landroid/content/Context;Lcom/xpay/face/VersionBean;)V

    return-void
.end method

.method static synthetic access$200(Landroid/content/Context;II)V
    .locals 0

    .line 45
    invoke-static {p0, p1, p2}, Lcom/xpay/app/VersionManager;->showProgress(Landroid/content/Context;II)V

    return-void
.end method

.method public static downloadApk(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 4

    .line 237
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 239
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v1

    const-string v2, "mounted"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 240
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    .line 244
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 245
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    .line 246
    invoke-virtual {v2}, Ljava/io/File;->mkdir()Z

    .line 248
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_v.apk"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 249
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 250
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 251
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 254
    :cond_1
    invoke-static {}, Lcom/liulishuo/filedownloader/FileDownloader;->getImpl()Lcom/liulishuo/filedownloader/FileDownloader;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/liulishuo/filedownloader/FileDownloader;->create(Ljava/lang/String;)Lcom/liulishuo/filedownloader/BaseDownloadTask;

    move-result-object p1

    .line 255
    invoke-interface {p1, v0}, Lcom/liulishuo/filedownloader/BaseDownloadTask;->setPath(Ljava/lang/String;)Lcom/liulishuo/filedownloader/BaseDownloadTask;

    move-result-object p1

    new-instance v1, Lcom/xpay/app/VersionManager$4;

    invoke-direct {v1, p2, p0, v0}, Lcom/xpay/app/VersionManager$4;-><init>(ZLandroid/content/Context;Ljava/lang/String;)V

    .line 256
    invoke-interface {p1, v1}, Lcom/liulishuo/filedownloader/BaseDownloadTask;->setListener(Lcom/liulishuo/filedownloader/FileDownloadListener;)Lcom/liulishuo/filedownloader/BaseDownloadTask;

    move-result-object p0

    .line 313
    invoke-interface {p0}, Lcom/liulishuo/filedownloader/BaseDownloadTask;->start()I

    :cond_2
    return-void
.end method

.method public static getAppVisonCode(Landroid/content/Context;)V
    .locals 1

    .line 48
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/blankj/utilcode/util/LogUtils;->d([Ljava/lang/Object;)V

    .line 55
    invoke-static {p0}, Lcom/xpay/net/OkHttp3Utils;->tag(Ljava/lang/Object;)Lcom/xpay/net/OkHttp3Utils;

    new-instance v0, Lcom/xpay/app/VersionManager$1;

    invoke-direct {v0, p0}, Lcom/xpay/app/VersionManager$1;-><init>(Landroid/content/Context;)V

    const-string p0, "https://mzbk.oss-cn-hangzhou.aliyuncs.com/app-mzh/release/api/update.json"

    invoke-static {p0, v0}, Lcom/xpay/net/OkHttp3Utils;->doGet(Ljava/lang/String;Lcom/xpay/net/BtbCallBack;)V

    return-void
.end method

.method private static showForceDownload(Landroid/content/Context;Lcom/xpay/face/VersionBean;)V
    .locals 2

    .line 155
    const-string v0, "showForceDownload"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/blankj/utilcode/util/LogUtils;->d([Ljava/lang/Object;)V

    .line 156
    new-instance v0, Lcom/xpay/dialog/DialogModel;

    const-string v1, "The current version is too low to work properly, please download the latest version"

    invoke-direct {v0, v1}, Lcom/xpay/dialog/DialogModel;-><init>(Ljava/lang/String;)V

    const-string v1, "Tip"

    .line 158
    invoke-virtual {v0, v1}, Lcom/xpay/dialog/DialogModel;->setTitle(Ljava/lang/String;)Lcom/xpay/dialog/DialogModel;

    move-result-object v0

    const-string v1, "Confirm"

    .line 160
    invoke-virtual {v0, v1}, Lcom/xpay/dialog/DialogModel;->setSureText(Ljava/lang/String;)Lcom/xpay/dialog/DialogModel;

    move-result-object v0

    new-instance v1, Lcom/xpay/app/VersionManager$3;

    invoke-direct {v1, p0, p1}, Lcom/xpay/app/VersionManager$3;-><init>(Landroid/content/Context;Lcom/xpay/face/VersionBean;)V

    .line 161
    invoke-virtual {v0, v1}, Lcom/xpay/dialog/DialogModel;->setSureClickListen(Landroid/content/DialogInterface$OnClickListener;)Lcom/xpay/dialog/DialogModel;

    move-result-object p1

    .line 156
    invoke-static {p0, p1}, Lcom/xpay/dialog/DialogUtils;->showDialog(Landroid/content/Context;Lcom/xpay/dialog/DialogModel;)V

    return-void
.end method

.method private static showProgress(Landroid/content/Context;II)V
    .locals 2

    .line 219
    sget-object v0, Lcom/xpay/app/VersionManager;->progressLayout:Landroid/view/View;

    if-nez v0, :cond_0

    .line 220
    sget v0, Lcom/penguin/pay/app/R$layout;->progress_view:I

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    sput-object v0, Lcom/xpay/app/VersionManager;->progressLayout:Landroid/view/View;

    .line 221
    sget v1, Lcom/penguin/pay/app/R$id;->progress_view_pb:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    sput-object v0, Lcom/xpay/app/VersionManager;->bar:Landroid/widget/ProgressBar;

    .line 222
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/xpay/app/VersionManager;->mBuilder:Landroid/app/AlertDialog$Builder;

    .line 223
    sget-object p0, Lcom/xpay/app/VersionManager;->progressLayout:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 224
    sget-object p0, Lcom/xpay/app/VersionManager;->mBuilder:Landroid/app/AlertDialog$Builder;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 225
    sget-object p0, Lcom/xpay/app/VersionManager;->mBuilder:Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    sput-object p0, Lcom/xpay/app/VersionManager;->dialog:Landroid/app/Dialog;

    .line 226
    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    .line 228
    :cond_0
    sget-object p0, Lcom/xpay/app/VersionManager;->bar:Landroid/widget/ProgressBar;

    if-eqz p0, :cond_1

    .line 229
    sget-object p0, Lcom/xpay/app/VersionManager;->dialog:Landroid/app/Dialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    .line 230
    sget-object p0, Lcom/xpay/app/VersionManager;->bar:Landroid/widget/ProgressBar;

    mul-int/lit8 p1, p1, 0x64

    div-int/2addr p1, p2

    invoke-virtual {p0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_1
    return-void
.end method

.method private static showSuggestionDownload(Landroid/content/Context;Lcom/xpay/face/VersionBean;)V
    .locals 3

    .line 97
    new-instance v0, Lcom/xpay/dialog/DialogModel;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "V"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/xpay/face/VersionBean;->getVersionCode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "The version has been updated, please download the latest version to experience"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/xpay/dialog/DialogModel;-><init>(Ljava/lang/String;)V

    const-string v1, "Confirm"

    .line 99
    invoke-virtual {v0, v1}, Lcom/xpay/dialog/DialogModel;->setSureText(Ljava/lang/String;)Lcom/xpay/dialog/DialogModel;

    move-result-object v0

    const-string v1, "Tip"

    .line 100
    invoke-virtual {v0, v1}, Lcom/xpay/dialog/DialogModel;->setTitle(Ljava/lang/String;)Lcom/xpay/dialog/DialogModel;

    move-result-object v0

    const-string v1, "Cancel"

    .line 101
    invoke-virtual {v0, v1}, Lcom/xpay/dialog/DialogModel;->setCancelText(Ljava/lang/String;)Lcom/xpay/dialog/DialogModel;

    move-result-object v0

    new-instance v1, Lcom/xpay/app/VersionManager$2;

    invoke-direct {v1, p0, p1}, Lcom/xpay/app/VersionManager$2;-><init>(Landroid/content/Context;Lcom/xpay/face/VersionBean;)V

    .line 102
    invoke-virtual {v0, v1}, Lcom/xpay/dialog/DialogModel;->setSureClickListen(Landroid/content/DialogInterface$OnClickListener;)Lcom/xpay/dialog/DialogModel;

    move-result-object p1

    .line 97
    invoke-static {p0, p1}, Lcom/xpay/dialog/DialogUtils;->showDialog(Landroid/content/Context;Lcom/xpay/dialog/DialogModel;)V

    return-void
.end method
