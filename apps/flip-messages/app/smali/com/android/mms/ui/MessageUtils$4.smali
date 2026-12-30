.class final Lcom/android/mms/ui/MessageUtils$4;
.super Ljava/lang/Object;
.source "MessageUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/MessageUtils;->resizeImageAsync(Landroid/content/Context;Landroid/net/Uri;ILandroid/os/Handler;Lcom/android/mms/ui/MessageUtils$ResizeImageResultCallback;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/MessageUtils$4;->val$context:Landroid/content/Context;

    .line 1366
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 1370
    new-instance v0, Lcom/android/mms/util/ToastUtil;

    iget-object v1, p0, Lcom/android/mms/ui/MessageUtils$4;->val$context:Landroid/content/Context;

    const v2, 0x7f0a005f

    invoke-direct {v0, v1, v2}, Lcom/android/mms/util/ToastUtil;-><init>(Landroid/content/Context;I)V

    invoke-static {v0}, Lcom/android/mms/ui/MessageUtils;->-set2(Lcom/android/mms/util/ToastUtil;)Lcom/android/mms/util/ToastUtil;

    .line 1371
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->-get2()Lcom/android/mms/util/ToastUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/util/ToastUtil;->show()V

    .line 1374
    return-void
.end method
