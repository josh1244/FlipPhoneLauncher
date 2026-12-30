.class Lcom/android/mms/util/DownloadManager$5;
.super Ljava/lang/Object;
.source "DownloadManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/util/DownloadManager;->showErrorCodeToast(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/util/DownloadManager;

.field final synthetic val$errorStr:I


# direct methods
.method constructor <init>(Lcom/android/mms/util/DownloadManager;I)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/util/DownloadManager$5;->this$0:Lcom/android/mms/util/DownloadManager;

    iput p2, p0, Lcom/android/mms/util/DownloadManager$5;->val$errorStr:I

    .line 245
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 248
    :try_start_0
    iget-object v0, p0, Lcom/android/mms/util/DownloadManager$5;->this$0:Lcom/android/mms/util/DownloadManager;

    invoke-static {v0}, Lcom/android/mms/util/DownloadManager;->-get1(Lcom/android/mms/util/DownloadManager;)Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/android/mms/util/DownloadManager$5;->val$errorStr:I

    invoke-static {v0, v1}, Lcom/android/mms/util/ToastUtil;->showToast(Landroid/content/Context;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 252
    :goto_0
    return-void

    .line 249
    :catch_0
    move-exception v0

    .line 250
    const-string/jumbo v0, "Mms"

    const-string/jumbo v1, "Caught an exception in showErrorCodeToast"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method
