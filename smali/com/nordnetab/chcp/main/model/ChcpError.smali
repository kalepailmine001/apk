.class public final enum Lcom/nordnetab/chcp/main/model/ChcpError;
.super Ljava/lang/Enum;
.source "ChcpError.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/nordnetab/chcp/main/model/ChcpError;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/nordnetab/chcp/main/model/ChcpError;

.field public static final enum APPLICATION_BUILD_VERSION_TOO_LOW:Lcom/nordnetab/chcp/main/model/ChcpError;

.field public static final enum ASSETS_FOLDER_IN_NOT_YET_INSTALLED:Lcom/nordnetab/chcp/main/model/ChcpError;

.field public static final enum CANT_DOWNLOAD_UPDATE_WHILE_INSTALLATION_IN_PROGRESS:Lcom/nordnetab/chcp/main/model/ChcpError;

.field public static final enum CANT_INSTALL_WHILE_DOWNLOAD_IN_PROGRESS:Lcom/nordnetab/chcp/main/model/ChcpError;

.field public static final enum DOWNLOAD_ALREADY_IN_PROGRESS:Lcom/nordnetab/chcp/main/model/ChcpError;

.field public static final enum FAILED_TO_COPY_FILES_FROM_PREVIOUS_RELEASE:Lcom/nordnetab/chcp/main/model/ChcpError;

.field public static final enum FAILED_TO_COPY_NEW_CONTENT_FILES:Lcom/nordnetab/chcp/main/model/ChcpError;

.field public static final enum FAILED_TO_DOWNLOAD_APPLICATION_CONFIG:Lcom/nordnetab/chcp/main/model/ChcpError;

.field public static final enum FAILED_TO_DOWNLOAD_CONTENT_MANIFEST:Lcom/nordnetab/chcp/main/model/ChcpError;

.field public static final enum FAILED_TO_DOWNLOAD_UPDATE_FILES:Lcom/nordnetab/chcp/main/model/ChcpError;

.field public static final enum FAILED_TO_INSTALL_ASSETS_ON_EXTERNAL_STORAGE:Lcom/nordnetab/chcp/main/model/ChcpError;

.field public static final enum FAILED_TO_MOVE_LOADED_FILES_TO_INSTALLATION_FOLDER:Lcom/nordnetab/chcp/main/model/ChcpError;

.field public static final enum INSTALLATION_ALREADY_IN_PROGRESS:Lcom/nordnetab/chcp/main/model/ChcpError;

.field public static final enum LOADED_VERSION_OF_APPLICATION_CONFIG_NOT_FOUND:Lcom/nordnetab/chcp/main/model/ChcpError;

.field public static final enum LOADED_VERSION_OF_MANIFEST_NOT_FOUND:Lcom/nordnetab/chcp/main/model/ChcpError;

.field public static final enum LOCAL_VERSION_OF_APPLICATION_CONFIG_NOT_FOUND:Lcom/nordnetab/chcp/main/model/ChcpError;

.field public static final enum LOCAL_VERSION_OF_MANIFEST_NOT_FOUND:Lcom/nordnetab/chcp/main/model/ChcpError;

.field public static final enum NEW_APPLICATION_CONFIG_IS_INVALID:Lcom/nordnetab/chcp/main/model/ChcpError;

.field public static final enum NONE:Lcom/nordnetab/chcp/main/model/ChcpError;

.field public static final enum NOTHING_TO_INSTALL:Lcom/nordnetab/chcp/main/model/ChcpError;

.field public static final enum NOTHING_TO_UPDATE:Lcom/nordnetab/chcp/main/model/ChcpError;

.field public static final enum UPDATE_IS_INVALID:Lcom/nordnetab/chcp/main/model/ChcpError;


# instance fields
.field private errorCode:I

.field private errorDescription:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/nordnetab/chcp/main/model/ChcpError;
    .locals 22

    .line 8
    sget-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->NONE:Lcom/nordnetab/chcp/main/model/ChcpError;

    sget-object v1, Lcom/nordnetab/chcp/main/model/ChcpError;->FAILED_TO_DOWNLOAD_APPLICATION_CONFIG:Lcom/nordnetab/chcp/main/model/ChcpError;

    sget-object v2, Lcom/nordnetab/chcp/main/model/ChcpError;->APPLICATION_BUILD_VERSION_TOO_LOW:Lcom/nordnetab/chcp/main/model/ChcpError;

    sget-object v3, Lcom/nordnetab/chcp/main/model/ChcpError;->FAILED_TO_DOWNLOAD_CONTENT_MANIFEST:Lcom/nordnetab/chcp/main/model/ChcpError;

    sget-object v4, Lcom/nordnetab/chcp/main/model/ChcpError;->FAILED_TO_DOWNLOAD_UPDATE_FILES:Lcom/nordnetab/chcp/main/model/ChcpError;

    sget-object v5, Lcom/nordnetab/chcp/main/model/ChcpError;->FAILED_TO_MOVE_LOADED_FILES_TO_INSTALLATION_FOLDER:Lcom/nordnetab/chcp/main/model/ChcpError;

    sget-object v6, Lcom/nordnetab/chcp/main/model/ChcpError;->UPDATE_IS_INVALID:Lcom/nordnetab/chcp/main/model/ChcpError;

    sget-object v7, Lcom/nordnetab/chcp/main/model/ChcpError;->FAILED_TO_COPY_FILES_FROM_PREVIOUS_RELEASE:Lcom/nordnetab/chcp/main/model/ChcpError;

    sget-object v8, Lcom/nordnetab/chcp/main/model/ChcpError;->FAILED_TO_COPY_NEW_CONTENT_FILES:Lcom/nordnetab/chcp/main/model/ChcpError;

    sget-object v9, Lcom/nordnetab/chcp/main/model/ChcpError;->LOCAL_VERSION_OF_APPLICATION_CONFIG_NOT_FOUND:Lcom/nordnetab/chcp/main/model/ChcpError;

    sget-object v10, Lcom/nordnetab/chcp/main/model/ChcpError;->LOCAL_VERSION_OF_MANIFEST_NOT_FOUND:Lcom/nordnetab/chcp/main/model/ChcpError;

    sget-object v11, Lcom/nordnetab/chcp/main/model/ChcpError;->LOADED_VERSION_OF_APPLICATION_CONFIG_NOT_FOUND:Lcom/nordnetab/chcp/main/model/ChcpError;

    sget-object v12, Lcom/nordnetab/chcp/main/model/ChcpError;->LOADED_VERSION_OF_MANIFEST_NOT_FOUND:Lcom/nordnetab/chcp/main/model/ChcpError;

    sget-object v13, Lcom/nordnetab/chcp/main/model/ChcpError;->FAILED_TO_INSTALL_ASSETS_ON_EXTERNAL_STORAGE:Lcom/nordnetab/chcp/main/model/ChcpError;

    sget-object v14, Lcom/nordnetab/chcp/main/model/ChcpError;->CANT_INSTALL_WHILE_DOWNLOAD_IN_PROGRESS:Lcom/nordnetab/chcp/main/model/ChcpError;

    sget-object v15, Lcom/nordnetab/chcp/main/model/ChcpError;->CANT_DOWNLOAD_UPDATE_WHILE_INSTALLATION_IN_PROGRESS:Lcom/nordnetab/chcp/main/model/ChcpError;

    sget-object v16, Lcom/nordnetab/chcp/main/model/ChcpError;->INSTALLATION_ALREADY_IN_PROGRESS:Lcom/nordnetab/chcp/main/model/ChcpError;

    sget-object v17, Lcom/nordnetab/chcp/main/model/ChcpError;->DOWNLOAD_ALREADY_IN_PROGRESS:Lcom/nordnetab/chcp/main/model/ChcpError;

    sget-object v18, Lcom/nordnetab/chcp/main/model/ChcpError;->ASSETS_FOLDER_IN_NOT_YET_INSTALLED:Lcom/nordnetab/chcp/main/model/ChcpError;

    sget-object v19, Lcom/nordnetab/chcp/main/model/ChcpError;->NEW_APPLICATION_CONFIG_IS_INVALID:Lcom/nordnetab/chcp/main/model/ChcpError;

    sget-object v20, Lcom/nordnetab/chcp/main/model/ChcpError;->NOTHING_TO_INSTALL:Lcom/nordnetab/chcp/main/model/ChcpError;

    sget-object v21, Lcom/nordnetab/chcp/main/model/ChcpError;->NOTHING_TO_UPDATE:Lcom/nordnetab/chcp/main/model/ChcpError;

    filled-new-array/range {v0 .. v21}, [Lcom/nordnetab/chcp/main/model/ChcpError;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 7

    .line 10
    new-instance v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    const/4 v1, 0x0

    const-string v2, ""

    const-string v3, "NONE"

    invoke-direct {v0, v3, v1, v1, v2}, Lcom/nordnetab/chcp/main/model/ChcpError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->NONE:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 14
    new-instance v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    const/4 v1, -0x1

    const-string v2, "Failed to download application configuration file"

    const-string v3, "FAILED_TO_DOWNLOAD_APPLICATION_CONFIG"

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/nordnetab/chcp/main/model/ChcpError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->FAILED_TO_DOWNLOAD_APPLICATION_CONFIG:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 15
    new-instance v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    const/4 v1, -0x2

    const-string v2, "Application build version is too low for this update"

    const-string v3, "APPLICATION_BUILD_VERSION_TOO_LOW"

    const/4 v5, 0x2

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/nordnetab/chcp/main/model/ChcpError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->APPLICATION_BUILD_VERSION_TOO_LOW:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 16
    new-instance v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    const/4 v1, -0x3

    const-string v2, "Failed to download content manifest file"

    const-string v3, "FAILED_TO_DOWNLOAD_CONTENT_MANIFEST"

    const/4 v6, 0x3

    invoke-direct {v0, v3, v6, v1, v2}, Lcom/nordnetab/chcp/main/model/ChcpError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->FAILED_TO_DOWNLOAD_CONTENT_MANIFEST:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 17
    new-instance v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    const/4 v1, -0x4

    const-string v2, "Failed to download update files"

    const-string v3, "FAILED_TO_DOWNLOAD_UPDATE_FILES"

    const/4 v6, 0x4

    invoke-direct {v0, v3, v6, v1, v2}, Lcom/nordnetab/chcp/main/model/ChcpError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->FAILED_TO_DOWNLOAD_UPDATE_FILES:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 18
    new-instance v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    const/4 v1, -0x5

    const-string v2, "Failed to move downloaded files to the installation folder"

    const-string v3, "FAILED_TO_MOVE_LOADED_FILES_TO_INSTALLATION_FOLDER"

    const/4 v6, 0x5

    invoke-direct {v0, v3, v6, v1, v2}, Lcom/nordnetab/chcp/main/model/ChcpError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->FAILED_TO_MOVE_LOADED_FILES_TO_INSTALLATION_FOLDER:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 19
    new-instance v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    const/4 v1, -0x6

    const-string v2, "Update package is broken"

    const-string v3, "UPDATE_IS_INVALID"

    const/4 v6, 0x6

    invoke-direct {v0, v3, v6, v1, v2}, Lcom/nordnetab/chcp/main/model/ChcpError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->UPDATE_IS_INVALID:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 20
    new-instance v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    const/4 v1, -0x7

    const-string v2, "Can\'t copy files from previous release to the new release"

    const-string v3, "FAILED_TO_COPY_FILES_FROM_PREVIOUS_RELEASE"

    const/4 v6, 0x7

    invoke-direct {v0, v3, v6, v1, v2}, Lcom/nordnetab/chcp/main/model/ChcpError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->FAILED_TO_COPY_FILES_FROM_PREVIOUS_RELEASE:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 21
    new-instance v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    const/4 v1, -0x8

    const-string v2, "Failed to copy new files to content directory"

    const-string v3, "FAILED_TO_COPY_NEW_CONTENT_FILES"

    const/16 v6, 0x8

    invoke-direct {v0, v3, v6, v1, v2}, Lcom/nordnetab/chcp/main/model/ChcpError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->FAILED_TO_COPY_NEW_CONTENT_FILES:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 22
    new-instance v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    const/16 v1, -0x9

    const-string v2, "Failed to load current application config"

    const-string v3, "LOCAL_VERSION_OF_APPLICATION_CONFIG_NOT_FOUND"

    const/16 v6, 0x9

    invoke-direct {v0, v3, v6, v1, v2}, Lcom/nordnetab/chcp/main/model/ChcpError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->LOCAL_VERSION_OF_APPLICATION_CONFIG_NOT_FOUND:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 23
    new-instance v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    const/16 v1, -0xa

    const-string v2, "Failed to load current manifest file"

    const-string v3, "LOCAL_VERSION_OF_MANIFEST_NOT_FOUND"

    const/16 v6, 0xa

    invoke-direct {v0, v3, v6, v1, v2}, Lcom/nordnetab/chcp/main/model/ChcpError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->LOCAL_VERSION_OF_MANIFEST_NOT_FOUND:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 24
    new-instance v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    const/16 v1, -0xb

    const-string v2, "Failed to load application config from download folder"

    const-string v3, "LOADED_VERSION_OF_APPLICATION_CONFIG_NOT_FOUND"

    const/16 v6, 0xb

    invoke-direct {v0, v3, v6, v1, v2}, Lcom/nordnetab/chcp/main/model/ChcpError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->LOADED_VERSION_OF_APPLICATION_CONFIG_NOT_FOUND:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 25
    new-instance v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    const/16 v1, -0xc

    const-string v2, "Failed to load content manifest from download folder"

    const-string v3, "LOADED_VERSION_OF_MANIFEST_NOT_FOUND"

    const/16 v6, 0xc

    invoke-direct {v0, v3, v6, v1, v2}, Lcom/nordnetab/chcp/main/model/ChcpError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->LOADED_VERSION_OF_MANIFEST_NOT_FOUND:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 26
    new-instance v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    const/16 v1, -0xd

    const-string v2, "Failed to copy assets from application bundle in to external storage"

    const-string v3, "FAILED_TO_INSTALL_ASSETS_ON_EXTERNAL_STORAGE"

    const/16 v6, 0xd

    invoke-direct {v0, v3, v6, v1, v2}, Lcom/nordnetab/chcp/main/model/ChcpError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->FAILED_TO_INSTALL_ASSETS_ON_EXTERNAL_STORAGE:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 27
    new-instance v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    const/16 v1, -0xe

    const-string v2, "Can\'t launch installation task while download is in progress"

    const-string v3, "CANT_INSTALL_WHILE_DOWNLOAD_IN_PROGRESS"

    const/16 v6, 0xe

    invoke-direct {v0, v3, v6, v1, v2}, Lcom/nordnetab/chcp/main/model/ChcpError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->CANT_INSTALL_WHILE_DOWNLOAD_IN_PROGRESS:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 28
    new-instance v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    const/16 v1, -0xf

    const-string v2, "Can\'t launch download task while installation is in progress"

    const-string v3, "CANT_DOWNLOAD_UPDATE_WHILE_INSTALLATION_IN_PROGRESS"

    const/16 v6, 0xf

    invoke-direct {v0, v3, v6, v1, v2}, Lcom/nordnetab/chcp/main/model/ChcpError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->CANT_DOWNLOAD_UPDATE_WHILE_INSTALLATION_IN_PROGRESS:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 29
    new-instance v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    const/16 v1, -0x10

    const-string v2, "Installation already in progress"

    const-string v3, "INSTALLATION_ALREADY_IN_PROGRESS"

    const/16 v6, 0x10

    invoke-direct {v0, v3, v6, v1, v2}, Lcom/nordnetab/chcp/main/model/ChcpError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->INSTALLATION_ALREADY_IN_PROGRESS:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 30
    new-instance v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    const/16 v1, -0x11

    const-string v2, "Download already in progress"

    const-string v3, "DOWNLOAD_ALREADY_IN_PROGRESS"

    const/16 v6, 0x11

    invoke-direct {v0, v3, v6, v1, v2}, Lcom/nordnetab/chcp/main/model/ChcpError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->DOWNLOAD_ALREADY_IN_PROGRESS:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 31
    new-instance v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    const/16 v1, -0x12

    const-string v2, "API requests are ignored until assets are installed. Please, wait."

    const-string v3, "ASSETS_FOLDER_IN_NOT_YET_INSTALLED"

    const/16 v6, 0x12

    invoke-direct {v0, v3, v6, v1, v2}, Lcom/nordnetab/chcp/main/model/ChcpError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->ASSETS_FOLDER_IN_NOT_YET_INSTALLED:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 32
    new-instance v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    const/16 v1, -0x13

    const-string v2, "Downloaded new application config, but it is not valid"

    const-string v3, "NEW_APPLICATION_CONFIG_IS_INVALID"

    const/16 v6, 0x13

    invoke-direct {v0, v3, v6, v1, v2}, Lcom/nordnetab/chcp/main/model/ChcpError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->NEW_APPLICATION_CONFIG_IS_INVALID:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 37
    new-instance v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    const/16 v1, 0x14

    const-string v2, "Nothing to install"

    const-string v3, "NOTHING_TO_INSTALL"

    invoke-direct {v0, v3, v1, v4, v2}, Lcom/nordnetab/chcp/main/model/ChcpError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->NOTHING_TO_INSTALL:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 38
    new-instance v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    const/16 v1, 0x15

    const-string v2, "Nothing new to load from server"

    const-string v3, "NOTHING_TO_UPDATE"

    invoke-direct {v0, v3, v1, v5, v2}, Lcom/nordnetab/chcp/main/model/ChcpError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->NOTHING_TO_UPDATE:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 8
    invoke-static {}, Lcom/nordnetab/chcp/main/model/ChcpError;->$values()[Lcom/nordnetab/chcp/main/model/ChcpError;

    move-result-object v0

    sput-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->$VALUES:[Lcom/nordnetab/chcp/main/model/ChcpError;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 45
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 46
    iput p3, p0, Lcom/nordnetab/chcp/main/model/ChcpError;->errorCode:I

    .line 47
    iput-object p4, p0, Lcom/nordnetab/chcp/main/model/ChcpError;->errorDescription:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/nordnetab/chcp/main/model/ChcpError;
    .locals 1

    .line 8
    const-class v0, Lcom/nordnetab/chcp/main/model/ChcpError;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/nordnetab/chcp/main/model/ChcpError;

    return-object p0
.end method

.method public static values()[Lcom/nordnetab/chcp/main/model/ChcpError;
    .locals 1

    .line 8
    sget-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->$VALUES:[Lcom/nordnetab/chcp/main/model/ChcpError;

    invoke-virtual {v0}, [Lcom/nordnetab/chcp/main/model/ChcpError;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/nordnetab/chcp/main/model/ChcpError;

    return-object v0
.end method


# virtual methods
.method public getErrorCode()I
    .locals 1

    .line 57
    iget v0, p0, Lcom/nordnetab/chcp/main/model/ChcpError;->errorCode:I

    return v0
.end method

.method public getErrorDescription()Ljava/lang/String;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/nordnetab/chcp/main/model/ChcpError;->errorDescription:Ljava/lang/String;

    return-object v0
.end method
