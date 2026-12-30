.class Lcom/android/mms/transaction/PushReceiver$ReceivePushTask$1;
.super Ljava/lang/Object;
.source "PushReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/transaction/PushReceiver$ReceivePushTask;->doInBackground([Landroid/content/Intent;)Ljava/lang/Void;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/mms/transaction/PushReceiver$ReceivePushTask;

.field final synthetic val$message1:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/mms/transaction/PushReceiver$ReceivePushTask;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/transaction/PushReceiver$ReceivePushTask$1;->this$1:Lcom/android/mms/transaction/PushReceiver$ReceivePushTask;

    iput-object p2, p0, Lcom/android/mms/transaction/PushReceiver$ReceivePushTask$1;->val$message1:Ljava/lang/String;

    .line 208
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 210
    iget-object v0, p0, Lcom/android/mms/transaction/PushReceiver$ReceivePushTask$1;->this$1:Lcom/android/mms/transaction/PushReceiver$ReceivePushTask;

    invoke-static {v0}, Lcom/android/mms/transaction/PushReceiver$ReceivePushTask;->-get0(Lcom/android/mms/transaction/PushReceiver$ReceivePushTask;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/mms/transaction/PushReceiver$ReceivePushTask$1;->val$message1:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 211
    return-void
.end method
