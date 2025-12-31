.class Lcom/nordnetab/chcp/main/config/ChcpXmlConfigParser;
.super Lorg/apache/cordova/ConfigXmlParser;
.source "ChcpXmlConfigParser.java"


# instance fields
.field private chcpConfig:Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;

.field private didParseChcpBlock:Z

.field private isInsideChcpBlock:Z


# direct methods
.method constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Lorg/apache/cordova/ConfigXmlParser;-><init>()V

    return-void
.end method

.method private processAutoDownloadBlock(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 2

    const/4 v0, 0x0

    .line 101
    const-string v1, "enabled"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "true"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 102
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ChcpXmlConfigParser;->chcpConfig:Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;

    invoke-virtual {v0, p1}, Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;->allowUpdatesAutoDownload(Z)V

    return-void
.end method

.method private processAutoInstallationBlock(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 2

    const/4 v0, 0x0

    .line 106
    const-string v1, "enabled"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "true"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 107
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ChcpXmlConfigParser;->chcpConfig:Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;

    invoke-virtual {v0, p1}, Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;->allowUpdatesAutoInstall(Z)V

    return-void
.end method

.method private processConfigFileBlock(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 2

    const/4 v0, 0x0

    .line 95
    const-string v1, "url"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 97
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ChcpXmlConfigParser;->chcpConfig:Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;

    invoke-virtual {v0, p1}, Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;->setConfigUrl(Ljava/lang/String;)V

    return-void
.end method

.method private processNativeInterfaceBlock(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 2

    const/4 v0, 0x0

    .line 111
    const-string v1, "version"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 112
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 114
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ChcpXmlConfigParser;->chcpConfig:Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;

    invoke-virtual {v0, p1}, Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;->setNativeInterfaceVersion(I)V

    return-void
.end method


# virtual methods
.method public handleEndTag(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 1

    .line 83
    iget-boolean v0, p0, Lcom/nordnetab/chcp/main/config/ChcpXmlConfigParser;->didParseChcpBlock:Z

    if-eqz v0, :cond_0

    return-void

    .line 87
    :cond_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p1

    .line 88
    const-string v0, "chcp"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    .line 89
    iput-boolean p1, p0, Lcom/nordnetab/chcp/main/config/ChcpXmlConfigParser;->didParseChcpBlock:Z

    const/4 p1, 0x0

    .line 90
    iput-boolean p1, p0, Lcom/nordnetab/chcp/main/config/ChcpXmlConfigParser;->isInsideChcpBlock:Z

    :cond_1
    return-void
.end method

.method public handleStartTag(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 2

    .line 42
    iget-boolean v0, p0, Lcom/nordnetab/chcp/main/config/ChcpXmlConfigParser;->didParseChcpBlock:Z

    if-eqz v0, :cond_0

    return-void

    .line 46
    :cond_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    .line 47
    const-string v1, "chcp"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p1, 0x1

    .line 48
    iput-boolean p1, p0, Lcom/nordnetab/chcp/main/config/ChcpXmlConfigParser;->isInsideChcpBlock:Z

    return-void

    .line 53
    :cond_1
    iget-boolean v1, p0, Lcom/nordnetab/chcp/main/config/ChcpXmlConfigParser;->isInsideChcpBlock:Z

    if-nez v1, :cond_2

    return-void

    .line 58
    :cond_2
    const-string v1, "config-file"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 59
    invoke-direct {p0, p1}, Lcom/nordnetab/chcp/main/config/ChcpXmlConfigParser;->processConfigFileBlock(Lorg/xmlpull/v1/XmlPullParser;)V

    return-void

    .line 64
    :cond_3
    const-string v1, "auto-download"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 65
    invoke-direct {p0, p1}, Lcom/nordnetab/chcp/main/config/ChcpXmlConfigParser;->processAutoDownloadBlock(Lorg/xmlpull/v1/XmlPullParser;)V

    return-void

    .line 70
    :cond_4
    const-string v1, "auto-install"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 71
    invoke-direct {p0, p1}, Lcom/nordnetab/chcp/main/config/ChcpXmlConfigParser;->processAutoInstallationBlock(Lorg/xmlpull/v1/XmlPullParser;)V

    return-void

    .line 76
    :cond_5
    const-string v1, "native-interface"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 77
    invoke-direct {p0, p1}, Lcom/nordnetab/chcp/main/config/ChcpXmlConfigParser;->processNativeInterfaceBlock(Lorg/xmlpull/v1/XmlPullParser;)V

    :cond_6
    return-void
.end method

.method public parse(Landroid/content/Context;Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;)V
    .locals 0

    .line 32
    iput-object p2, p0, Lcom/nordnetab/chcp/main/config/ChcpXmlConfigParser;->chcpConfig:Lcom/nordnetab/chcp/main/config/ChcpXmlConfig;

    const/4 p2, 0x0

    .line 34
    iput-boolean p2, p0, Lcom/nordnetab/chcp/main/config/ChcpXmlConfigParser;->isInsideChcpBlock:Z

    .line 35
    iput-boolean p2, p0, Lcom/nordnetab/chcp/main/config/ChcpXmlConfigParser;->didParseChcpBlock:Z

    .line 37
    invoke-super {p0, p1}, Lorg/apache/cordova/ConfigXmlParser;->parse(Landroid/content/Context;)V

    return-void
.end method
