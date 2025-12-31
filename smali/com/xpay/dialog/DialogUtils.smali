.class public Lcom/xpay/dialog/DialogUtils;
.super Ljava/lang/Object;
.source "DialogUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDefaultStyleMsgTV(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;
    .locals 1

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 115
    :cond_0
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 116
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p0, 0xa

    .line 117
    invoke-virtual {v0, p0, p0, p0, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 118
    const-string p0, "#000000"

    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p0, 0x11

    .line 119
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p0, 0x41900000    # 18.0f

    .line 120
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    return-object v0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getDialog(Landroid/content/Context;Lcom/xpay/dialog/DialogModel;)Landroid/app/AlertDialog;
    .locals 3

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 52
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 53
    invoke-virtual {p1}, Lcom/xpay/dialog/DialogModel;->isCancelable()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 55
    invoke-virtual {p1}, Lcom/xpay/dialog/DialogModel;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 56
    invoke-virtual {p1}, Lcom/xpay/dialog/DialogModel;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    goto :goto_0

    .line 58
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/penguin/pay/app/R$string;->warm_prompt:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 60
    :goto_0
    invoke-virtual {p1}, Lcom/xpay/dialog/DialogModel;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 61
    invoke-virtual {p1}, Lcom/xpay/dialog/DialogModel;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 64
    :cond_2
    invoke-virtual {p1}, Lcom/xpay/dialog/DialogModel;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 65
    invoke-virtual {p1}, Lcom/xpay/dialog/DialogModel;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 68
    :cond_3
    invoke-virtual {p1}, Lcom/xpay/dialog/DialogModel;->getSureText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 69
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v1, Lcom/penguin/pay/app/R$string;->sure:I

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/xpay/dialog/DialogModel;->setSureText(Ljava/lang/String;)Lcom/xpay/dialog/DialogModel;

    .line 72
    :cond_4
    invoke-virtual {p1}, Lcom/xpay/dialog/DialogModel;->getOnCancelListener()Landroid/content/DialogInterface$OnCancelListener;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 73
    invoke-virtual {p1}, Lcom/xpay/dialog/DialogModel;->getOnCancelListener()Landroid/content/DialogInterface$OnCancelListener;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    .line 76
    :cond_5
    invoke-virtual {p1}, Lcom/xpay/dialog/DialogModel;->getSureClickListen()Landroid/content/DialogInterface$OnClickListener;

    move-result-object p0

    if-eqz p0, :cond_6

    .line 77
    invoke-virtual {p1}, Lcom/xpay/dialog/DialogModel;->getSureText()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/xpay/dialog/DialogModel;->getSureClickListen()Landroid/content/DialogInterface$OnClickListener;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_1

    .line 79
    :cond_6
    invoke-virtual {p1}, Lcom/xpay/dialog/DialogModel;->getSureText()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Lcom/xpay/dialog/DialogUtils$1;

    invoke-direct {v1}, Lcom/xpay/dialog/DialogUtils$1;-><init>()V

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 87
    :goto_1
    invoke-virtual {p1}, Lcom/xpay/dialog/DialogModel;->getCancelText()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_7

    .line 88
    invoke-virtual {p1}, Lcom/xpay/dialog/DialogModel;->getCancelText()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/xpay/dialog/DialogModel;->getCancelClickListen()Landroid/content/DialogInterface$OnClickListener;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_2

    .line 90
    :cond_7
    invoke-virtual {p1}, Lcom/xpay/dialog/DialogModel;->getCancelText()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Lcom/xpay/dialog/DialogUtils$2;

    invoke-direct {v1}, Lcom/xpay/dialog/DialogUtils$2;-><init>()V

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 98
    :goto_2
    invoke-virtual {p1}, Lcom/xpay/dialog/DialogModel;->getOtherText()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_8

    .line 99
    invoke-virtual {p1}, Lcom/xpay/dialog/DialogModel;->getOtherText()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/xpay/dialog/DialogModel;->getOtherClickListen()Landroid/content/DialogInterface$OnClickListener;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_3

    .line 101
    :cond_8
    invoke-virtual {p1}, Lcom/xpay/dialog/DialogModel;->getOtherText()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Lcom/xpay/dialog/DialogUtils$3;

    invoke-direct {p1}, Lcom/xpay/dialog/DialogUtils$3;-><init>()V

    invoke-virtual {v0, p0, p1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 108
    :goto_3
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    return-object p0
.end method

.method public static showDialog(Landroid/content/Context;Landroid/app/AlertDialog;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    .line 39
    :cond_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    const/4 v0, -0x1

    .line 40
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 41
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/penguin/pay/app/R$color;->font_color:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    :cond_1
    const/4 v0, -0x2

    .line 43
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 44
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lcom/penguin/pay/app/R$color;->font_gray:I

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setTextColor(I)V

    :cond_2
    return-void
.end method

.method public static showDialog(Landroid/content/Context;Lcom/xpay/dialog/DialogModel;)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    .line 27
    :cond_0
    invoke-static {p0, p1}, Lcom/xpay/dialog/DialogUtils;->getDialog(Landroid/content/Context;Lcom/xpay/dialog/DialogModel;)Landroid/app/AlertDialog;

    move-result-object p1

    .line 28
    invoke-static {p0, p1}, Lcom/xpay/dialog/DialogUtils;->showDialog(Landroid/content/Context;Landroid/app/AlertDialog;)V

    return-void
.end method
