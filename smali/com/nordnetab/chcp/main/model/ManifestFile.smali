.class public Lcom/nordnetab/chcp/main/model/ManifestFile;
.super Ljava/lang/Object;
.source "ManifestFile.java"


# instance fields
.field public final hash:Ljava/lang/String;

.field public final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/nordnetab/chcp/main/model/ManifestFile;->name:Ljava/lang/String;

    .line 29
    iput-object p2, p0, Lcom/nordnetab/chcp/main/model/ManifestFile;->hash:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 38
    :cond_0
    instance-of v1, p1, Lcom/nordnetab/chcp/main/model/ManifestFile;

    if-nez v1, :cond_1

    .line 39
    invoke-super {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 42
    :cond_1
    check-cast p1, Lcom/nordnetab/chcp/main/model/ManifestFile;

    .line 44
    iget-object v1, p1, Lcom/nordnetab/chcp/main/model/ManifestFile;->name:Ljava/lang/String;

    iget-object v2, p0, Lcom/nordnetab/chcp/main/model/ManifestFile;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object p1, p1, Lcom/nordnetab/chcp/main/model/ManifestFile;->hash:Ljava/lang/String;

    iget-object v1, p0, Lcom/nordnetab/chcp/main/model/ManifestFile;->hash:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method public hashCode()I
    .locals 1

    .line 49
    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method
