.class public Lcom/android/mms/util/ToastUtil;
.super Landroid/widget/Toast;
.source "ToastUtil.java"


# static fields
.field private static toast:Landroid/widget/Toast;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 20
    invoke-direct {p0, p1}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    .line 22
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f04005b

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 23
    const v0, 0x7f0f0150

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 24
    invoke-virtual {p1, p2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 25
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0xdc

    const/16 v4, 0x36

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 26
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 27
    const/16 v0, 0x50

    const/16 v2, 0x28

    invoke-virtual {p0, v0, v5, v2}, Lcom/android/mms/util/ToastUtil;->setGravity(III)V

    .line 28
    invoke-virtual {p0, v1}, Lcom/android/mms/util/ToastUtil;->setView(Landroid/view/View;)V

    .line 29
    invoke-virtual {p0, v5}, Lcom/android/mms/util/ToastUtil;->setDuration(I)V

    .line 30
    return-void
.end method

.method public static showToast(Landroid/content/Context;I)V
    .locals 1

    .prologue
    .line 42
    sget-object v0, Lcom/android/mms/util/ToastUtil;->toast:Landroid/widget/Toast;

    if-nez v0, :cond_0

    .line 43
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    sput-object v0, Lcom/android/mms/util/ToastUtil;->toast:Landroid/widget/Toast;

    .line 47
    :goto_0
    sget-object v0, Lcom/android/mms/util/ToastUtil;->toast:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 48
    return-void

    .line 45
    :cond_0
    sget-object v0, Lcom/android/mms/util/ToastUtil;->toast:Landroid/widget/Toast;

    invoke-virtual {v0, p1}, Landroid/widget/Toast;->setText(I)V

    goto :goto_0
.end method

.method public static showToast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 33
    sget-object v0, Lcom/android/mms/util/ToastUtil;->toast:Landroid/widget/Toast;

    if-nez v0, :cond_0

    .line 34
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    sput-object v0, Lcom/android/mms/util/ToastUtil;->toast:Landroid/widget/Toast;

    .line 38
    :goto_0
    sget-object v0, Lcom/android/mms/util/ToastUtil;->toast:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 39
    return-void

    .line 36
    :cond_0
    sget-object v0, Lcom/android/mms/util/ToastUtil;->toast:Landroid/widget/Toast;

    invoke-virtual {v0, p1}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method
