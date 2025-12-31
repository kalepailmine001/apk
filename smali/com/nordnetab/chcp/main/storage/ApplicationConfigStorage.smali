.class public Lcom/nordnetab/chcp/main/storage/ApplicationConfigStorage;
.super Lcom/nordnetab/chcp/main/storage/FileStorageAbs;
.source "ApplicationConfigStorage.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/nordnetab/chcp/main/storage/FileStorageAbs<",
        "Lcom/nordnetab/chcp/main/config/ApplicationConfig;",
        ">;"
    }
.end annotation


# instance fields
.field private final fileName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/storage/FileStorageAbs;-><init>()V

    .line 23
    const-string v0, "chcp.json"

    iput-object v0, p0, Lcom/nordnetab/chcp/main/storage/ApplicationConfigStorage;->fileName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected createInstance(Ljava/lang/String;)Lcom/nordnetab/chcp/main/config/ApplicationConfig;
    .locals 0

    .line 28
    invoke-static {p1}, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->fromJson(Ljava/lang/String;)Lcom/nordnetab/chcp/main/config/ApplicationConfig;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic createInstance(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 15
    invoke-virtual {p0, p1}, Lcom/nordnetab/chcp/main/storage/ApplicationConfigStorage;->createInstance(Ljava/lang/String;)Lcom/nordnetab/chcp/main/config/ApplicationConfig;

    move-result-object p1

    return-object p1
.end method

.method protected getFullPathForFileInFolder(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/nordnetab/chcp/main/storage/ApplicationConfigStorage;->fileName:Ljava/lang/String;

    filled-new-array {p1, v0}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/nordnetab/chcp/main/utils/Paths;->get([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic loadFromFolder(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 15
    invoke-super {p0, p1}, Lcom/nordnetab/chcp/main/storage/FileStorageAbs;->loadFromFolder(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic storeInFolder(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 0

    .line 15
    invoke-super {p0, p1, p2}, Lcom/nordnetab/chcp/main/storage/FileStorageAbs;->storeInFolder(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
