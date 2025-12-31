.class Lcom/xpay/app/VersionManager$1;
.super Lcom/xpay/net/CustomGsonCallback;
.source "VersionManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xpay/app/VersionManager;->getAppVisonCode(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/xpay/app/VersionManager$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Lcom/xpay/net/CustomGsonCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailed(Ljava/lang/String;I)V
    .locals 0

    return-void
.end method

.method protected onSuccessJson(Ljava/lang/String;)V
    .locals 3

    .line 60
    :try_start_0
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    const-class v1, Lcom/xpay/face/VersionRootBean;

    invoke-virtual {v0, p1, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/xpay/face/VersionRootBean;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 62
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_0

    return-void

    .line 67
    :cond_0
    invoke-virtual {p1}, Lcom/xpay/face/VersionRootBean;->getAndroid()Lcom/xpay/face/VersionBean;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 72
    :cond_1
    invoke-static {}, Lcom/blankj/utilcode/util/AppUtils;->getAppVersionName()Ljava/lang/String;

    move-result-object v0

    .line 73
    invoke-virtual {p1}, Lcom/xpay/face/VersionBean;->getVersionCode()Ljava/lang/String;

    move-result-object v1

    .line 74
    invoke-virtual {p1}, Lcom/xpay/face/VersionBean;->getOptional()Ljava/lang/String;

    move-result-object v2

    .line 76
    invoke-static {v2, v0}, Lcom/xpay/utils/VersionUtils;->compareVersion(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_2

    .line 78
    iget-object v0, p0, Lcom/xpay/app/VersionManager$1;->val$context:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/xpay/app/VersionManager;->access$000(Landroid/content/Context;Lcom/xpay/face/VersionBean;)V

    return-void

    .line 81
    :cond_2
    invoke-static {v1, v0}, Lcom/xpay/utils/VersionUtils;->compareVersion(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_3

    .line 82
    iget-object v0, p0, Lcom/xpay/app/VersionManager$1;->val$context:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/xpay/app/VersionManager;->access$100(Landroid/content/Context;Lcom/xpay/face/VersionBean;)V

    :cond_3
    return-void
.end method
