.class abstract Lcom/nordnetab/chcp/main/network/JsonDownloader;
.super Ljava/lang/Object;
.source "JsonDownloader.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final downloadUrl:Ljava/lang/String;

.field private final requestHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/nordnetab/chcp/main/network/JsonDownloader;->downloadUrl:Ljava/lang/String;

    .line 40
    iput-object p2, p0, Lcom/nordnetab/chcp/main/network/JsonDownloader;->requestHeaders:Ljava/util/Map;

    return-void
.end method

.method private downloadJson()Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 68
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u6b63\u5728\u4e0b\u8f7d\u7684\u6587\u4ef6:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/nordnetab/chcp/main/network/JsonDownloader;->downloadUrl:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 69
    iget-object v1, p0, Lcom/nordnetab/chcp/main/network/JsonDownloader;->downloadUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/nordnetab/chcp/main/network/JsonDownloader;->requestHeaders:Ljava/util/Map;

    invoke-static {v1, v2}, Lcom/nordnetab/chcp/main/utils/URLConnectionHelper;->createConnectionToURL(Ljava/lang/String;Ljava/util/Map;)Ljava/net/URLConnection;

    move-result-object v1

    .line 70
    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 71
    new-instance v1, Ljava/io/BufferedReader;

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    const/16 v2, 0x400

    .line 73
    new-array v2, v2, [C

    .line 75
    :goto_0
    invoke-virtual {v1, v2}, Ljava/io/BufferedReader;->read([C)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    const/4 v4, 0x0

    .line 76
    invoke-virtual {v0, v2, v4, v3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 78
    :cond_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 80
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method protected abstract createInstance(Ljava/lang/String;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation
.end method

.method public download()Lcom/nordnetab/chcp/main/network/DownloadResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/nordnetab/chcp/main/network/DownloadResult<",
            "TT;>;"
        }
    .end annotation

    .line 53
    :try_start_0
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/network/JsonDownloader;->downloadJson()Ljava/lang/String;

    move-result-object v0

    .line 54
    invoke-virtual {p0, v0}, Lcom/nordnetab/chcp/main/network/JsonDownloader;->createInstance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 56
    new-instance v1, Lcom/nordnetab/chcp/main/network/DownloadResult;

    invoke-direct {v1, v0}, Lcom/nordnetab/chcp/main/network/DownloadResult;-><init>(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 58
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 60
    new-instance v1, Lcom/nordnetab/chcp/main/network/DownloadResult;

    invoke-direct {v1, v0}, Lcom/nordnetab/chcp/main/network/DownloadResult;-><init>(Ljava/lang/Exception;)V

    :goto_0
    return-object v1
.end method
