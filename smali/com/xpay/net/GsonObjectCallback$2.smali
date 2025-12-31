.class Lcom/xpay/net/GsonObjectCallback$2;
.super Ljava/lang/Object;
.source "GsonObjectCallback.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xpay/net/GsonObjectCallback;->onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xpay/net/GsonObjectCallback;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/xpay/net/GsonObjectCallback;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 68
    iput-object p1, p0, Lcom/xpay/net/GsonObjectCallback$2;->this$0:Lcom/xpay/net/GsonObjectCallback;

    iput-object p2, p0, Lcom/xpay/net/GsonObjectCallback$2;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 71
    iget-object v0, p0, Lcom/xpay/net/GsonObjectCallback$2;->this$0:Lcom/xpay/net/GsonObjectCallback;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/xpay/net/GsonObjectCallback$2;->val$msg:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/xpay/net/GsonObjectCallback;->onSuccess(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
