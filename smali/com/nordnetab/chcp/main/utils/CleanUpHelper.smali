.class public Lcom/nordnetab/chcp/main/utils/CleanUpHelper;
.super Ljava/lang/Object;
.source "CleanUpHelper.java"


# static fields
.field private static isExecuting:Z


# instance fields
.field private final rootFolder:Ljava/io/File;


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/nordnetab/chcp/main/utils/CleanUpHelper;->rootFolder:Ljava/io/File;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Lcom/nordnetab/chcp/main/utils/CleanUpHelper$1;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lcom/nordnetab/chcp/main/utils/CleanUpHelper;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/nordnetab/chcp/main/utils/CleanUpHelper;[Ljava/lang/String;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lcom/nordnetab/chcp/main/utils/CleanUpHelper;->removeFolders([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$202(Z)Z
    .locals 0

    .line 16
    sput-boolean p0, Lcom/nordnetab/chcp/main/utils/CleanUpHelper;->isExecuting:Z

    return p0
.end method

.method private removeFolders([Ljava/lang/String;)V
    .locals 9

    .line 55
    iget-object v0, p0, Lcom/nordnetab/chcp/main/utils/CleanUpHelper;->rootFolder:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 59
    :cond_0
    iget-object v0, p0, Lcom/nordnetab/chcp/main/utils/CleanUpHelper;->rootFolder:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 60
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v4, v0, v3

    .line 62
    array-length v5, p1

    move v6, v2

    :goto_1
    if-ge v6, v5, :cond_3

    aget-object v7, p1, v6

    .line 63
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_1

    goto :goto_2

    .line 67
    :cond_1
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_3

    :cond_2
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 74
    :cond_3
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Deleting old release folder: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "CHCP"

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    invoke-static {v4}, Lcom/nordnetab/chcp/main/utils/FilesUtility;->delete(Ljava/io/File;)V

    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method public static removeReleaseFolders(Landroid/content/Context;[Ljava/lang/String;)V
    .locals 2

    .line 38
    sget-boolean v0, Lcom/nordnetab/chcp/main/utils/CleanUpHelper;->isExecuting:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 41
    sput-boolean v0, Lcom/nordnetab/chcp/main/utils/CleanUpHelper;->isExecuting:Z

    .line 43
    invoke-static {p0}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->getPluginRootFolder(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 45
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/nordnetab/chcp/main/utils/CleanUpHelper$1;

    invoke-direct {v1, p0, p1}, Lcom/nordnetab/chcp/main/utils/CleanUpHelper$1;-><init>(Ljava/lang/String;[Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 51
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
