.class Lcom/xpay/net/GsonObjectCallback$1;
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

.field final synthetic val$t:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/xpay/net/GsonObjectCallback;Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 57
    iput-object p1, p0, Lcom/xpay/net/GsonObjectCallback$1;->this$0:Lcom/xpay/net/GsonObjectCallback;

    iput-object p2, p0, Lcom/xpay/net/GsonObjectCallback$1;->val$t:Ljava/lang/Object;

    iput-object p3, p0, Lcom/xpay/net/GsonObjectCallback$1;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 61
    :try_start_0
    iget-object v0, p0, Lcom/xpay/net/GsonObjectCallback$1;->this$0:Lcom/xpay/net/GsonObjectCallback;

    iget-object v1, p0, Lcom/xpay/net/GsonObjectCallback$1;->val$t:Ljava/lang/Object;

    iget-object v2, p0, Lcom/xpay/net/GsonObjectCallback$1;->val$msg:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/xpay/net/GsonObjectCallback;->onSuccess(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 63
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
