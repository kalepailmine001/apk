.class public Lcom/nordnetab/chcp/main/config/ContentConfig;
.super Ljava/lang/Object;
.source "ContentConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nordnetab/chcp/main/config/ContentConfig$JsonKeys;
    }
.end annotation


# instance fields
.field private contentUrl:Ljava/lang/String;

.field private jsonNode:Lcom/fasterxml/jackson/databind/JsonNode;

.field private minimumNativeVersion:I

.field private releaseVersion:Ljava/lang/String;

.field private updateTime:Lcom/nordnetab/chcp/main/model/UpdateTime;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fromJson(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/nordnetab/chcp/main/config/ContentConfig;
    .locals 6

    .line 33
    const-string v0, "update"

    const-string v1, "min_native_interface"

    const-string v2, "content_url"

    const-string v3, "release"

    new-instance v4, Lcom/nordnetab/chcp/main/config/ContentConfig;

    invoke-direct {v4}, Lcom/nordnetab/chcp/main/config/ContentConfig;-><init>()V

    .line 35
    :try_start_0
    invoke-virtual {p0, v3}, Lcom/fasterxml/jackson/databind/JsonNode;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 36
    invoke-virtual {p0, v3}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v3

    invoke-virtual {v3}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v3}, Lcom/nordnetab/chcp/main/config/ContentConfig;->setReleaseVersion(Ljava/lang/String;)V

    .line 39
    :cond_0
    invoke-virtual {p0, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 40
    invoke-virtual {p0, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v2}, Lcom/nordnetab/chcp/main/config/ContentConfig;->setContentUrl(Ljava/lang/String;)V

    .line 44
    :cond_1
    invoke-virtual {p0, v1}, Lcom/fasterxml/jackson/databind/JsonNode;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 45
    invoke-virtual {p0, v1}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/JsonNode;->asInt()I

    move-result v1

    invoke-direct {v4, v1}, Lcom/nordnetab/chcp/main/config/ContentConfig;->setMinimumNativeVersion(I)V

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    .line 47
    invoke-direct {v4, v1}, Lcom/nordnetab/chcp/main/config/ContentConfig;->setMinimumNativeVersion(I)V

    .line 51
    :goto_0
    invoke-virtual {p0, v0}, Lcom/fasterxml/jackson/databind/JsonNode;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 52
    invoke-virtual {p0, v0}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/nordnetab/chcp/main/model/UpdateTime;->fromString(Ljava/lang/String;)Lcom/nordnetab/chcp/main/model/UpdateTime;

    move-result-object p0

    invoke-direct {v4, p0}, Lcom/nordnetab/chcp/main/config/ContentConfig;->setUpdateTime(Lcom/nordnetab/chcp/main/model/UpdateTime;)V

    goto :goto_1

    .line 54
    :cond_3
    sget-object p0, Lcom/nordnetab/chcp/main/model/UpdateTime;->ON_START:Lcom/nordnetab/chcp/main/model/UpdateTime;

    invoke-direct {v4, p0}, Lcom/nordnetab/chcp/main/config/ContentConfig;->setUpdateTime(Lcom/nordnetab/chcp/main/model/UpdateTime;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 57
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-object v4
.end method

.method private generateJson()Lcom/fasterxml/jackson/databind/JsonNode;
    .locals 4

    .line 146
    sget-object v0, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->instance:Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;

    .line 148
    invoke-virtual {v0}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->objectNode()Lcom/fasterxml/jackson/databind/node/ObjectNode;

    move-result-object v1

    .line 149
    iget-object v2, p0, Lcom/nordnetab/chcp/main/config/ContentConfig;->contentUrl:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->textNode(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/TextNode;

    move-result-object v2

    const-string v3, "content_url"

    invoke-virtual {v1, v3, v2}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->set(Ljava/lang/String;Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/JsonNode;

    .line 150
    iget v2, p0, Lcom/nordnetab/chcp/main/config/ContentConfig;->minimumNativeVersion:I

    invoke-virtual {v0, v2}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->numberNode(I)Lcom/fasterxml/jackson/databind/node/NumericNode;

    move-result-object v2

    const-string v3, "min_native_interface"

    invoke-virtual {v1, v3, v2}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->set(Ljava/lang/String;Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/JsonNode;

    .line 151
    iget-object v2, p0, Lcom/nordnetab/chcp/main/config/ContentConfig;->releaseVersion:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->textNode(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/TextNode;

    move-result-object v2

    const-string v3, "release"

    invoke-virtual {v1, v3, v2}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->set(Ljava/lang/String;Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/JsonNode;

    .line 152
    iget-object v2, p0, Lcom/nordnetab/chcp/main/config/ContentConfig;->updateTime:Lcom/nordnetab/chcp/main/model/UpdateTime;

    invoke-virtual {v2}, Lcom/nordnetab/chcp/main/model/UpdateTime;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->textNode(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/TextNode;

    move-result-object v0

    const-string v2, "update"

    invoke-virtual {v1, v2, v0}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->set(Ljava/lang/String;Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/JsonNode;

    return-object v1
.end method

.method private setContentUrl(Ljava/lang/String;)V
    .locals 0

    .line 138
    iput-object p1, p0, Lcom/nordnetab/chcp/main/config/ContentConfig;->contentUrl:Ljava/lang/String;

    return-void
.end method

.method private setMinimumNativeVersion(I)V
    .locals 0

    .line 134
    iput p1, p0, Lcom/nordnetab/chcp/main/config/ContentConfig;->minimumNativeVersion:I

    return-void
.end method

.method private setReleaseVersion(Ljava/lang/String;)V
    .locals 0

    .line 130
    iput-object p1, p0, Lcom/nordnetab/chcp/main/config/ContentConfig;->releaseVersion:Ljava/lang/String;

    return-void
.end method

.method private setUpdateTime(Lcom/nordnetab/chcp/main/model/UpdateTime;)V
    .locals 0

    .line 142
    iput-object p1, p0, Lcom/nordnetab/chcp/main/config/ContentConfig;->updateTime:Lcom/nordnetab/chcp/main/model/UpdateTime;

    return-void
.end method


# virtual methods
.method public getContentUrl()Ljava/lang/String;
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ContentConfig;->contentUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getMinimumNativeVersion()I
    .locals 1

    .line 90
    iget v0, p0, Lcom/nordnetab/chcp/main/config/ContentConfig;->minimumNativeVersion:I

    return v0
.end method

.method public getReleaseVersion()Ljava/lang/String;
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ContentConfig;->releaseVersion:Ljava/lang/String;

    return-object v0
.end method

.method public getUpdateTime()Lcom/nordnetab/chcp/main/model/UpdateTime;
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ContentConfig;->updateTime:Lcom/nordnetab/chcp/main/model/UpdateTime;

    return-object v0
.end method

.method toJson()Lcom/fasterxml/jackson/databind/JsonNode;
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ContentConfig;->jsonNode:Lcom/fasterxml/jackson/databind/JsonNode;

    if-nez v0, :cond_0

    .line 121
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/config/ContentConfig;->generateJson()Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    iput-object v0, p0, Lcom/nordnetab/chcp/main/config/ContentConfig;->jsonNode:Lcom/fasterxml/jackson/databind/JsonNode;

    .line 124
    :cond_0
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ContentConfig;->jsonNode:Lcom/fasterxml/jackson/databind/JsonNode;

    return-object v0
.end method
