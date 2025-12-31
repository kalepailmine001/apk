.class Lcom/nordnetab/chcp/main/updater/InstallationWorker;
.super Ljava/lang/Object;
.source "InstallationWorker.java"

# interfaces
.implements Lcom/nordnetab/chcp/main/updater/WorkerTask;


# instance fields
.field private currentReleaseFS:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

.field private manifestDiff:Lcom/nordnetab/chcp/main/model/ManifestDiff;

.field private newAppConfig:Lcom/nordnetab/chcp/main/config/ApplicationConfig;

.field private newReleaseFS:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

.field private resultEvent:Lcom/nordnetab/chcp/main/events/WorkerEvent;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v0, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    invoke-direct {v0, p1, p2}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->newReleaseFS:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    .line 50
    new-instance p2, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    invoke-direct {p2, p1, p3}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->currentReleaseFS:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    return-void
.end method

.method private cleanUpOnFailure()V
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->newReleaseFS:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->getContentFolder()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/nordnetab/chcp/main/utils/FilesUtility;->delete(Ljava/lang/String;)V

    return-void
.end method

.method private cleanUpOnSuccess()V
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->newReleaseFS:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->getDownloadFolder()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/nordnetab/chcp/main/utils/FilesUtility;->delete(Ljava/lang/String;)V

    return-void
.end method

.method private copyFilesFromCurrentReleaseToNewRelease()Z
    .locals 3

    .line 132
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->currentReleaseFS:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    invoke-virtual {v1}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->getWwwFolder()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 133
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->newReleaseFS:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    invoke-virtual {v2}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->getWwwFolder()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 136
    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 137
    invoke-static {v1}, Lcom/nordnetab/chcp/main/utils/FilesUtility;->delete(Ljava/io/File;)V

    .line 140
    :cond_0
    invoke-static {v0, v1}, Lcom/nordnetab/chcp/main/utils/FilesUtility;->copy(Ljava/io/File;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 142
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private deleteUnusedFiles()V
    .locals 4

    .line 167
    iget-object v0, p0, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->manifestDiff:Lcom/nordnetab/chcp/main/model/ManifestDiff;

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/model/ManifestDiff;->deletedFiles()Ljava/util/List;

    move-result-object v0

    .line 168
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/nordnetab/chcp/main/model/ManifestFile;

    .line 169
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->newReleaseFS:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    invoke-virtual {v3}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->getWwwFolder()Ljava/lang/String;

    move-result-object v3

    iget-object v1, v1, Lcom/nordnetab/chcp/main/model/ManifestFile;->name:Ljava/lang/String;

    invoke-direct {v2, v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    invoke-static {v2}, Lcom/nordnetab/chcp/main/utils/FilesUtility;->delete(Ljava/io/File;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private init()Z
    .locals 4

    .line 97
    new-instance v0, Lcom/nordnetab/chcp/main/storage/ApplicationConfigStorage;

    invoke-direct {v0}, Lcom/nordnetab/chcp/main/storage/ApplicationConfigStorage;-><init>()V

    .line 98
    iget-object v1, p0, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->newReleaseFS:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    invoke-virtual {v1}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->getDownloadFolder()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/nordnetab/chcp/main/storage/IObjectFileStorage;->loadFromFolder(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nordnetab/chcp/main/config/ApplicationConfig;

    iput-object v0, p0, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->newAppConfig:Lcom/nordnetab/chcp/main/config/ApplicationConfig;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 100
    sget-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->LOADED_VERSION_OF_APPLICATION_CONFIG_NOT_FOUND:Lcom/nordnetab/chcp/main/model/ChcpError;

    invoke-direct {p0, v0}, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->setResultForError(Lcom/nordnetab/chcp/main/model/ChcpError;)V

    return v1

    .line 105
    :cond_0
    new-instance v0, Lcom/nordnetab/chcp/main/storage/ContentManifestStorage;

    invoke-direct {v0}, Lcom/nordnetab/chcp/main/storage/ContentManifestStorage;-><init>()V

    .line 106
    iget-object v2, p0, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->currentReleaseFS:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    invoke-virtual {v2}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->getWwwFolder()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/nordnetab/chcp/main/storage/IObjectFileStorage;->loadFromFolder(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/nordnetab/chcp/main/config/ContentManifest;

    if-nez v2, :cond_1

    .line 108
    sget-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->LOCAL_VERSION_OF_MANIFEST_NOT_FOUND:Lcom/nordnetab/chcp/main/model/ChcpError;

    invoke-direct {p0, v0}, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->setResultForError(Lcom/nordnetab/chcp/main/model/ChcpError;)V

    return v1

    .line 113
    :cond_1
    iget-object v3, p0, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->newReleaseFS:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    invoke-virtual {v3}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->getDownloadFolder()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Lcom/nordnetab/chcp/main/storage/IObjectFileStorage;->loadFromFolder(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nordnetab/chcp/main/config/ContentManifest;

    if-nez v0, :cond_2

    .line 115
    sget-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->LOADED_VERSION_OF_MANIFEST_NOT_FOUND:Lcom/nordnetab/chcp/main/model/ChcpError;

    invoke-direct {p0, v0}, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->setResultForError(Lcom/nordnetab/chcp/main/model/ChcpError;)V

    return v1

    .line 120
    :cond_2
    invoke-virtual {v2, v0}, Lcom/nordnetab/chcp/main/config/ContentManifest;->calculateDifference(Lcom/nordnetab/chcp/main/config/ContentManifest;)Lcom/nordnetab/chcp/main/model/ManifestDiff;

    move-result-object v0

    iput-object v0, p0, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->manifestDiff:Lcom/nordnetab/chcp/main/model/ManifestDiff;

    const/4 v0, 0x1

    return v0
.end method

.method private isUpdateValid(Ljava/lang/String;Lcom/nordnetab/chcp/main/model/ManifestDiff;)Z
    .locals 4

    .line 200
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 201
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    return v1

    .line 206
    :cond_0
    invoke-virtual {p2}, Lcom/nordnetab/chcp/main/model/ManifestDiff;->getUpdateFiles()Ljava/util/List;

    move-result-object p1

    .line 208
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/nordnetab/chcp/main/model/ManifestFile;

    .line 209
    new-instance v2, Ljava/io/File;

    iget-object v3, p2, Lcom/nordnetab/chcp/main/model/ManifestFile;->name:Ljava/lang/String;

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 212
    :try_start_0
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 213
    invoke-static {v2}, Lcom/nordnetab/chcp/main/utils/FilesUtility;->calculateFileHash(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    iget-object p2, p2, Lcom/nordnetab/chcp/main/model/ManifestFile;->hash:Ljava/lang/String;

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p2, :cond_1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 218
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    :cond_2
    const/4 v1, 0x1

    :cond_3
    :goto_0
    return v1
.end method

.method private moveFilesFromInstallationFolderToWwwFolder()Z
    .locals 2

    .line 181
    :try_start_0
    iget-object v0, p0, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->newReleaseFS:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->getDownloadFolder()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->newReleaseFS:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    invoke-virtual {v1}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->getWwwFolder()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/nordnetab/chcp/main/utils/FilesUtility;->copy(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    .line 185
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method private setResultForError(Lcom/nordnetab/chcp/main/model/ChcpError;)V
    .locals 2

    .line 230
    new-instance v0, Lcom/nordnetab/chcp/main/events/UpdateInstallationErrorEvent;

    iget-object v1, p0, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->newAppConfig:Lcom/nordnetab/chcp/main/config/ApplicationConfig;

    invoke-direct {v0, p1, v1}, Lcom/nordnetab/chcp/main/events/UpdateInstallationErrorEvent;-><init>(Lcom/nordnetab/chcp/main/model/ChcpError;Lcom/nordnetab/chcp/main/config/ApplicationConfig;)V

    iput-object v0, p0, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->resultEvent:Lcom/nordnetab/chcp/main/events/WorkerEvent;

    return-void
.end method

.method private setSuccessResult()V
    .locals 2

    .line 234
    new-instance v0, Lcom/nordnetab/chcp/main/events/UpdateInstalledEvent;

    iget-object v1, p0, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->newAppConfig:Lcom/nordnetab/chcp/main/config/ApplicationConfig;

    invoke-direct {v0, v1}, Lcom/nordnetab/chcp/main/events/UpdateInstalledEvent;-><init>(Lcom/nordnetab/chcp/main/config/ApplicationConfig;)V

    iput-object v0, p0, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->resultEvent:Lcom/nordnetab/chcp/main/events/WorkerEvent;

    return-void
.end method


# virtual methods
.method public result()Lcom/nordnetab/chcp/main/events/WorkerEvent;
    .locals 1

    .line 239
    iget-object v0, p0, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->resultEvent:Lcom/nordnetab/chcp/main/events/WorkerEvent;

    return-object v0
.end method

.method public run()V
    .locals 2

    .line 56
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->init()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 61
    :cond_0
    iget-object v0, p0, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->newReleaseFS:Lcom/nordnetab/chcp/main/model/PluginFilesStructure;

    invoke-virtual {v0}, Lcom/nordnetab/chcp/main/model/PluginFilesStructure;->getDownloadFolder()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->manifestDiff:Lcom/nordnetab/chcp/main/model/ManifestDiff;

    invoke-direct {p0, v0, v1}, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->isUpdateValid(Ljava/lang/String;Lcom/nordnetab/chcp/main/model/ManifestDiff;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 62
    sget-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->UPDATE_IS_INVALID:Lcom/nordnetab/chcp/main/model/ChcpError;

    invoke-direct {p0, v0}, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->setResultForError(Lcom/nordnetab/chcp/main/model/ChcpError;)V

    return-void

    .line 67
    :cond_1
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->copyFilesFromCurrentReleaseToNewRelease()Z

    move-result v0

    if-nez v0, :cond_2

    .line 68
    sget-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->FAILED_TO_COPY_FILES_FROM_PREVIOUS_RELEASE:Lcom/nordnetab/chcp/main/model/ChcpError;

    invoke-direct {p0, v0}, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->setResultForError(Lcom/nordnetab/chcp/main/model/ChcpError;)V

    return-void

    .line 73
    :cond_2
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->deleteUnusedFiles()V

    .line 76
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->moveFilesFromInstallationFolderToWwwFolder()Z

    move-result v0

    if-nez v0, :cond_3

    .line 78
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->cleanUpOnFailure()V

    .line 79
    sget-object v0, Lcom/nordnetab/chcp/main/model/ChcpError;->FAILED_TO_COPY_NEW_CONTENT_FILES:Lcom/nordnetab/chcp/main/model/ChcpError;

    invoke-direct {p0, v0}, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->setResultForError(Lcom/nordnetab/chcp/main/model/ChcpError;)V

    return-void

    .line 84
    :cond_3
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->cleanUpOnSuccess()V

    .line 87
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/updater/InstallationWorker;->setSuccessResult()V

    return-void
.end method
