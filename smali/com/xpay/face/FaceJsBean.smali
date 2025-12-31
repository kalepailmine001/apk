.class public Lcom/xpay/face/FaceJsBean;
.super Ljava/lang/Object;
.source "FaceJsBean.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field authorization:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "Authorization"
    .end annotation
.end field

.field baseUrl:Ljava/lang/String;

.field hostSource:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "HostSource"
    .end annotation
.end field

.field locale:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "locale"
    .end annotation
.end field

.field userAgent:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "User-Agent"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
