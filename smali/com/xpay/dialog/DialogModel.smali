.class public Lcom/xpay/dialog/DialogModel;
.super Ljava/lang/Object;
.source "DialogModel.java"


# instance fields
.field cancelClickListen:Landroid/content/DialogInterface$OnClickListener;

.field cancelText:Ljava/lang/String;

.field cancelable:Z

.field layoutID:Ljava/lang/String;

.field mOnCancelListener:Landroid/content/DialogInterface$OnCancelListener;

.field message:Ljava/lang/String;

.field otherClickListen:Landroid/content/DialogInterface$OnClickListener;

.field otherText:Ljava/lang/String;

.field sureClickListen:Landroid/content/DialogInterface$OnClickListener;

.field sureText:Ljava/lang/String;

.field title:Ljava/lang/String;

.field view:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    invoke-virtual {p0, p1}, Lcom/xpay/dialog/DialogModel;->setMessage(Ljava/lang/String;)Lcom/xpay/dialog/DialogModel;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    invoke-virtual {p0, p1}, Lcom/xpay/dialog/DialogModel;->setMessage(Ljava/lang/String;)Lcom/xpay/dialog/DialogModel;

    .line 32
    invoke-virtual {p0, p2}, Lcom/xpay/dialog/DialogModel;->setSureClickListen(Landroid/content/DialogInterface$OnClickListener;)Lcom/xpay/dialog/DialogModel;

    return-void
.end method


# virtual methods
.method public getCancelClickListen()Landroid/content/DialogInterface$OnClickListener;
    .locals 1

    .line 154
    iget-object v0, p0, Lcom/xpay/dialog/DialogModel;->cancelClickListen:Landroid/content/DialogInterface$OnClickListener;

    return-object v0
.end method

.method public getCancelText()Ljava/lang/String;
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/xpay/dialog/DialogModel;->cancelText:Ljava/lang/String;

    return-object v0
.end method

.method public getLayoutID()Ljava/lang/String;
    .locals 1

    .line 136
    iget-object v0, p0, Lcom/xpay/dialog/DialogModel;->layoutID:Ljava/lang/String;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/xpay/dialog/DialogModel;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getOnCancelListener()Landroid/content/DialogInterface$OnCancelListener;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/xpay/dialog/DialogModel;->mOnCancelListener:Landroid/content/DialogInterface$OnCancelListener;

    return-object v0
.end method

.method public getOtherClickListen()Landroid/content/DialogInterface$OnClickListener;
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/xpay/dialog/DialogModel;->otherClickListen:Landroid/content/DialogInterface$OnClickListener;

    return-object v0
.end method

.method public getOtherText()Ljava/lang/String;
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/xpay/dialog/DialogModel;->otherText:Ljava/lang/String;

    return-object v0
.end method

.method public getSureClickListen()Landroid/content/DialogInterface$OnClickListener;
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/xpay/dialog/DialogModel;->sureClickListen:Landroid/content/DialogInterface$OnClickListener;

    return-object v0
.end method

.method public getSureText()Ljava/lang/String;
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/xpay/dialog/DialogModel;->sureText:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/xpay/dialog/DialogModel;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getView()Landroid/view/View;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/xpay/dialog/DialogModel;->view:Landroid/view/View;

    return-object v0
.end method

.method public isCancelable()Z
    .locals 1

    .line 63
    iget-boolean v0, p0, Lcom/xpay/dialog/DialogModel;->cancelable:Z

    return v0
.end method

.method public setCancelClickListen(Landroid/content/DialogInterface$OnClickListener;)Lcom/xpay/dialog/DialogModel;
    .locals 0

    .line 158
    iput-object p1, p0, Lcom/xpay/dialog/DialogModel;->cancelClickListen:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public setCancelText(Ljava/lang/String;)Lcom/xpay/dialog/DialogModel;
    .locals 0

    .line 113
    iput-object p1, p0, Lcom/xpay/dialog/DialogModel;->cancelText:Ljava/lang/String;

    return-object p0
.end method

.method public setCancelable(Z)Lcom/xpay/dialog/DialogModel;
    .locals 0

    .line 67
    iput-boolean p1, p0, Lcom/xpay/dialog/DialogModel;->cancelable:Z

    return-object p0
.end method

.method public setLayoutID(Ljava/lang/String;)Lcom/xpay/dialog/DialogModel;
    .locals 0

    .line 140
    iput-object p1, p0, Lcom/xpay/dialog/DialogModel;->layoutID:Ljava/lang/String;

    return-object p0
.end method

.method public setMessage(Ljava/lang/String;)Lcom/xpay/dialog/DialogModel;
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/xpay/dialog/DialogModel;->message:Ljava/lang/String;

    return-object p0
.end method

.method public setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Lcom/xpay/dialog/DialogModel;
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/xpay/dialog/DialogModel;->mOnCancelListener:Landroid/content/DialogInterface$OnCancelListener;

    return-object p0
.end method

.method public setOtherClickListen(Landroid/content/DialogInterface$OnClickListener;)Lcom/xpay/dialog/DialogModel;
    .locals 0

    .line 167
    iput-object p1, p0, Lcom/xpay/dialog/DialogModel;->otherClickListen:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public setOtherText(Ljava/lang/String;)Lcom/xpay/dialog/DialogModel;
    .locals 0

    .line 122
    iput-object p1, p0, Lcom/xpay/dialog/DialogModel;->otherText:Ljava/lang/String;

    return-object p0
.end method

.method public setSureClickListen(Landroid/content/DialogInterface$OnClickListener;)Lcom/xpay/dialog/DialogModel;
    .locals 0

    .line 149
    iput-object p1, p0, Lcom/xpay/dialog/DialogModel;->sureClickListen:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public setSureText(Ljava/lang/String;)Lcom/xpay/dialog/DialogModel;
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/xpay/dialog/DialogModel;->sureText:Ljava/lang/String;

    return-object p0
.end method

.method public setTitle(Ljava/lang/String;)Lcom/xpay/dialog/DialogModel;
    .locals 0

    .line 131
    iput-object p1, p0, Lcom/xpay/dialog/DialogModel;->title:Ljava/lang/String;

    return-object p0
.end method

.method public setView(Landroid/view/View;)Lcom/xpay/dialog/DialogModel;
    .locals 0

    .line 95
    iput-object p1, p0, Lcom/xpay/dialog/DialogModel;->view:Landroid/view/View;

    return-object p0
.end method
