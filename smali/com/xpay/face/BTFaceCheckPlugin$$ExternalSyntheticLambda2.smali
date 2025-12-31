.class public final synthetic Lcom/xpay/face/BTFaceCheckPlugin$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/xpay/face/BTFaceCheckPlugin;

.field public final synthetic f$1:Lorg/json/JSONArray;


# direct methods
.method public synthetic constructor <init>(Lcom/xpay/face/BTFaceCheckPlugin;Lorg/json/JSONArray;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xpay/face/BTFaceCheckPlugin$$ExternalSyntheticLambda2;->f$0:Lcom/xpay/face/BTFaceCheckPlugin;

    iput-object p2, p0, Lcom/xpay/face/BTFaceCheckPlugin$$ExternalSyntheticLambda2;->f$1:Lorg/json/JSONArray;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/xpay/face/BTFaceCheckPlugin$$ExternalSyntheticLambda2;->f$0:Lcom/xpay/face/BTFaceCheckPlugin;

    iget-object v1, p0, Lcom/xpay/face/BTFaceCheckPlugin$$ExternalSyntheticLambda2;->f$1:Lorg/json/JSONArray;

    invoke-virtual {v0, v1}, Lcom/xpay/face/BTFaceCheckPlugin;->lambda$execute$2$com-xpay-face-BTFaceCheckPlugin(Lorg/json/JSONArray;)V

    return-void
.end method
