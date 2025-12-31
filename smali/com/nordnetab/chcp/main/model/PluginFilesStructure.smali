.class public Lcom/nordnetab/chcp/main/model/PluginFilesStructure;
.super Ljava/lang/Object;
.source "PluginFilesStructure.java"


# static fields
.field public static final CONFIG_FILE_NAME:Ljava/lang/String; = "chcp.json"

.field private static final DOWNLOAD_FOLDER:Ljava/lang/String; = "update"

.field private static final MAIN_CONTENT_FOLDER:Ljava/lang/String; = "www"

.field public static final MANIFEST_FILE_NAME:Ljava/lang/String; = "chcp.manifest"

.field private static final PLUGIN_FOLDER:Ljava/lang/String; = "cordova-hot-code-push-plugin"


# instance fields
.field private contentFolder:Ljava/lang/String;

.field private downloadFolder:Ljava/lang/String;

.field private wwwFolder:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const-string v0, "cordova-hot-code-push-plugin"

    filled-new-array {p1, v0, p2}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/nordnetab/chcp/main/utils/Paths;->get([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->contentFolder:Ljava/lang/String;

    return-void
.end method

.method public static getPluginRootFolder(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 41
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    const-string v0, "cordova-hot-code-push-plugin"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/nordnetab/chcp/main/utils/Paths;->get([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getContentFolder()Ljava/lang/String;
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->contentFolder:Ljava/lang/String;

    return-object v0
.end method

.method public getDownloadFolder()Ljava/lang/String;
    .locals 2

    .line 99
    iget-object v0, p0, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->downloadFolder:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 100
    invoke-virtual {p0}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->getContentFolder()Ljava/lang/String;

    move-result-object v0

    const-string v1, "update"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/nordnetab/chcp/main/utils/Paths;->get([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->downloadFolder:Ljava/lang/String;

    .line 103
    :cond_0
    iget-object v0, p0, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->downloadFolder:Ljava/lang/String;

    return-object v0
.end method

.method public getWwwFolder()Ljava/lang/String;
    .locals 2

    .line 86
    iget-object v0, p0, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->wwwFolder:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 87
    invoke-virtual {p0}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->getContentFolder()Ljava/lang/String;

    move-result-object v0

    const-string v1, "www"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/nordnetab/chcp/main/utils/Paths;->get([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->wwwFolder:Ljava/lang/String;

    .line 90
    :cond_0
    iget-object v0, p0, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->wwwFolder:Ljava/lang/String;

    return-object v0
.end method

.method public switchToRelease(Ljava/lang/String;)V
    .locals 3

    .line 63
    iget-object v0, p0, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->contentFolder:Ljava/lang/String;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    .line 64
    iget-object v1, p0, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->contentFolder:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/nordnetab/chcp/main/utils/Paths;->get([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->contentFolder:Ljava/lang/String;

    const/4 p1, 0x0

    .line 67
    iput-object p1, p0, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->wwwFolder:Ljava/lang/String;

    .line 68
    iput-object p1, p0, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->downloadFolder:Ljava/lang/String;

    return-void
.end method
