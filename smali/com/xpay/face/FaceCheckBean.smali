.class public Lcom/xpay/face/FaceCheckBean;
.super Ljava/lang/Object;
.source "FaceCheckBean.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private livenessId:Ljava/lang/String;

.field private type:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getLivenessId()Ljava/lang/String;
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/xpay/face/FaceCheckBean;->livenessId:Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .locals 1

    .line 14
    iget v0, p0, Lcom/xpay/face/FaceCheckBean;->type:I

    return v0
.end method

.method public setLivenessId(Ljava/lang/String;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/xpay/face/FaceCheckBean;->livenessId:Ljava/lang/String;

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 18
    iput p1, p0, Lcom/xpay/face/FaceCheckBean;->type:I

    return-void
.end method
