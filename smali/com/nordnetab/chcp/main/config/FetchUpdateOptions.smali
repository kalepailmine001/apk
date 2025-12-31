.class public Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;
.super Ljava/lang/Object;
.source "FetchUpdateOptions.java"


# static fields
.field private static final CONFIG_URL_JSON_KEY:Ljava/lang/String; = "config-file"

.field private static final REQUEST_HEADERS_JSON_KEY:Ljava/lang/String; = "request-headers"


# instance fields
.field private configURL:Ljava/lang/String;

.field private requestHeaders:Ljava/util/Map;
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
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 24
    invoke-direct {p0, v0, v0}, Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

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

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;->configURL:Ljava/lang/String;

    .line 49
    iput-object p2, p0, Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;->requestHeaders:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_1

    .line 33
    const-string v0, "config-file"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;->configURL:Ljava/lang/String;

    .line 35
    const-string v0, "request-headers"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/json/JSONObject;

    if-eqz p1, :cond_0

    .line 37
    invoke-static {p1}, Lcom/nordnetab/chcp/main/utils/JSONUtils;->toFlatStringMap(Lorg/json/JSONObject;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;->requestHeaders:Ljava/util/Map;

    :cond_0
    return-void

    .line 30
    :cond_1
    new-instance p1, Lorg/json/JSONException;

    const-string v0, "Can\'t parse null json object"

    invoke-direct {p1, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public getConfigURL()Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;->configURL:Ljava/lang/String;

    return-object v0
.end method

.method public getRequestHeaders()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 77
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;->requestHeaders:Ljava/util/Map;

    return-object v0
.end method

.method protected setConfigURL(Ljava/lang/String;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;->configURL:Ljava/lang/String;

    return-void
.end method

.method protected setRequestHeaders(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 87
    iput-object p1, p0, Lcom/nordnetab/chcp/main/config/FetchUpdateOptions;->requestHeaders:Ljava/util/Map;

    return-void
.end method
