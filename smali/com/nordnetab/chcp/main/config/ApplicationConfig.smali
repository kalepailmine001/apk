.class public Lcom/nordnetab/chcp/main/config/ApplicationConfig;
.super Ljava/lang/Object;
.source "ApplicationConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nordnetab/chcp/main/config/ApplicationConfig$JsonKeys;
    }
.end annotation


# static fields
.field private static final MARKET_URL_FORMAT:Ljava/lang/String; = "market://details?id=%s"


# instance fields
.field private contentConfig:Lcom/nordnetab/chcp/main/config/ContentConfig;

.field private jsonString:Ljava/lang/String;

.field private storeIdentifier:Ljava/lang/String;

.field private storeUrl:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static configFromAssets(Landroid/content/Context;Ljava/lang/String;)Lcom/nordnetab/chcp/main/config/ApplicationConfig;
    .locals 5

    .line 75
    const-string v0, "Failed to clear resources after reading chcp.json from the assets"

    const-string v1, "CHCP"

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    .line 76
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 77
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "www/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    .line 80
    :try_start_0
    new-instance v4, Ljava/io/InputStreamReader;

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    invoke-direct {v4, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 81
    new-instance p0, Ljava/io/BufferedReader;

    invoke-direct {p0, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 83
    :goto_0
    :try_start_1
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 84
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 91
    :cond_0
    :try_start_2
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catchall_0
    move-exception p1

    move-object v3, p0

    goto :goto_3

    :catch_0
    move-exception p1

    move-object v3, p0

    goto :goto_1

    :catchall_1
    move-exception p1

    goto :goto_3

    :catch_1
    move-exception p1

    .line 87
    :goto_1
    :try_start_3
    const-string p0, "Failed to read chcp.json from assets"

    invoke-static {v1, p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v3, :cond_1

    .line 91
    :try_start_4
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_2

    :catch_2
    move-exception p0

    .line 94
    invoke-static {v1, v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 98
    :cond_1
    :goto_2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->fromJson(Ljava/lang/String;)Lcom/nordnetab/chcp/main/config/ApplicationConfig;

    move-result-object p0

    return-object p0

    :goto_3
    if-eqz v3, :cond_2

    .line 91
    :try_start_5
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_4

    :catch_3
    move-exception p0

    .line 94
    invoke-static {v1, v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 96
    :cond_2
    :goto_4
    throw p1
.end method

.method public static fromJson(Ljava/lang/String;)Lcom/nordnetab/chcp/main/config/ApplicationConfig;
    .locals 4

    .line 46
    const-string v0, "android_identifier"

    new-instance v1, Lcom/nordnetab/chcp/main/config/ApplicationConfig;

    invoke-direct {v1}, Lcom/nordnetab/chcp/main/config/ApplicationConfig;-><init>()V

    .line 48
    :try_start_0
    new-instance v2, Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-direct {v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;-><init>()V

    invoke-virtual {v2, p0}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    .line 50
    invoke-static {v2}, Lcom/nordnetab/chcp/main/config/ContentConfig;->fromJson(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/nordnetab/chcp/main/config/ContentConfig;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->setContentConfig(Lcom/nordnetab/chcp/main/config/ContentConfig;)V

    .line 53
    invoke-virtual {v2, v0}, Lcom/fasterxml/jackson/databind/JsonNode;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 54
    invoke-virtual {v2, v0}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    invoke-virtual {v0}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->setStoreIdentifier(Ljava/lang/String;)V

    goto :goto_0

    .line 56
    :cond_0
    const-string v0, ""

    invoke-direct {v1, v0}, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->setStoreIdentifier(Ljava/lang/String;)V

    .line 59
    :goto_0
    iput-object p0, v1, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->jsonString:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 61
    const-string v0, "CHCP"

    const-string v1, "Failed to convert json string into application config"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v1, 0x0

    :goto_1
    return-object v1
.end method

.method private generateJson()Ljava/lang/String;
    .locals 3

    .line 160
    sget-object v0, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->instance:Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;

    .line 162
    iget-object v1, p0, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->contentConfig:Lcom/nordnetab/chcp/main/config/ContentConfig;

    invoke-virtual {v1}, Lcom/nordnetab/chcp/main/config/ContentConfig;->toJson()Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    check-cast v1, Lcom/fasterxml/jackson/databind/node/ObjectNode;

    .line 163
    iget-object v2, p0, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->storeIdentifier:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->textNode(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/TextNode;

    move-result-object v0

    const-string v2, "android_identifier"

    invoke-virtual {v1, v2, v0}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->set(Ljava/lang/String;Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/JsonNode;

    .line 165
    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private setContentConfig(Lcom/nordnetab/chcp/main/config/ContentConfig;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->contentConfig:Lcom/nordnetab/chcp/main/config/ContentConfig;

    return-void
.end method

.method private setStoreIdentifier(Ljava/lang/String;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->storeIdentifier:Ljava/lang/String;

    .line 156
    const-string p1, ""

    iput-object p1, p0, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->storeUrl:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getContentConfig()Lcom/nordnetab/chcp/main/config/ContentConfig;
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->contentConfig:Lcom/nordnetab/chcp/main/config/ContentConfig;

    return-object v0
.end method

.method public getStoreUrl()Ljava/lang/String;
    .locals 2

    .line 131
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->storeIdentifier:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 132
    const-string v0, ""

    return-object v0

    .line 135
    :cond_0
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->storeUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 136
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->storeIdentifier:Ljava/lang/String;

    const-string v1, "http://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->storeIdentifier:Ljava/lang/String;

    const-string v1, "https://"

    .line 137
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->storeIdentifier:Ljava/lang/String;

    const-string v1, "market://"

    .line 138
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 141
    :cond_1
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->storeIdentifier:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "market://details?id=%s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->storeUrl:Ljava/lang/String;

    goto :goto_1

    .line 139
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->storeIdentifier:Ljava/lang/String;

    iput-object v0, p0, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->storeUrl:Ljava/lang/String;

    .line 145
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->storeUrl:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->jsonString:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 109
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->generateJson()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->jsonString:Ljava/lang/String;

    .line 112
    :cond_0
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ApplicationConfig;->jsonString:Ljava/lang/String;

    return-object v0
.end method
