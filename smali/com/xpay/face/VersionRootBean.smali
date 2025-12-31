.class public Lcom/xpay/face/VersionRootBean;
.super Ljava/lang/Object;
.source "VersionRootBean.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field android:Lcom/xpay/face/VersionBean;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAndroid()Lcom/xpay/face/VersionBean;
    .locals 1

    .line 14
    iget-object v0, p0, Lcom/xpay/face/VersionRootBean;->android:Lcom/xpay/face/VersionBean;

    return-object v0
.end method

.method public setAndroid(Lcom/xpay/face/VersionBean;)V
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/xpay/face/VersionRootBean;->android:Lcom/xpay/face/VersionBean;

    return-void
.end method
