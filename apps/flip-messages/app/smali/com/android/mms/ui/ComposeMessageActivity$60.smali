.class Lcom/android/mms/ui/ComposeMessageActivity$60;
.super Ljava/lang/Object;
.source "ComposeMessageActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/ComposeMessageActivity;->gfProcessAddRecipients(Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/ComposeMessageActivity;

.field final synthetic val$data:Landroid/content/Intent;

.field final synthetic val$handler:Landroid/os/Handler;

.field final synthetic val$progressDialog:Landroid/app/ProgressDialog;

.field final synthetic val$showProgress:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/os/Handler;Ljava/lang/Runnable;Landroid/content/Intent;Landroid/app/ProgressDialog;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity$60;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iput-object p2, p0, Lcom/android/mms/ui/ComposeMessageActivity$60;->val$handler:Landroid/os/Handler;

    iput-object p3, p0, Lcom/android/mms/ui/ComposeMessageActivity$60;->val$showProgress:Ljava/lang/Runnable;

    iput-object p4, p0, Lcom/android/mms/ui/ComposeMessageActivity$60;->val$data:Landroid/content/Intent;

    iput-object p5, p0, Lcom/android/mms/ui/ComposeMessageActivity$60;->val$progressDialog:Landroid/app/ProgressDialog;

    .line 5092
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .prologue
    const/4 v5, 0x1

    const/4 v1, 0x0

    .line 5098
    :try_start_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$60;->val$data:Landroid/content/Intent;

    const-string/jumbo v2, "IS_GROUP"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    .line 5099
    if-eqz v0, :cond_2

    .line 5100
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$60;->val$data:Landroid/content/Intent;

    const-string/jumbo v2, "PHONE_IDS"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getLongArrayExtra(Ljava/lang/String;)[J

    move-result-object v2

    .line 5101
    array-length v0, v2

    new-array v3, v0, [Landroid/net/Uri;

    move v0, v1

    .line 5102
    :goto_0
    array-length v4, v2

    if-ge v0, v4, :cond_0

    .line 5103
    sget-object v4, Landroid/provider/ContactsContract$Data;->CONTENT_URI:Landroid/net/Uri;

    aget-wide v6, v2, v0

    invoke-static {v4, v6, v7}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v4

    aput-object v4, v3, v0

    .line 5102
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 5105
    :cond_0
    invoke-static {v3}, Lcom/android/mms/data/ContactList;->blockingGetByUris([Landroid/net/Uri;)Lcom/android/mms/data/ContactList;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    .line 5113
    :goto_1
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity$60;->val$handler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/android/mms/ui/ComposeMessageActivity$60;->val$showProgress:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 5115
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity$60;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v2}, Lcom/android/mms/ui/ComposeMessageActivity;->-get41(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/ui/RecipientsEditor;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 5116
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity$60;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v2}, Lcom/android/mms/ui/ComposeMessageActivity;->-get41(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/ui/RecipientsEditor;

    move-result-object v2

    invoke-virtual {v2, v5}, Lcom/android/mms/ui/RecipientsEditor;->constructContactsFromInput(Z)Lcom/android/mms/data/ContactList;

    move-result-object v2

    .line 5118
    invoke-virtual {v2, v0}, Lcom/android/mms/data/ContactList;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 5119
    invoke-virtual {v2}, Lcom/android/mms/data/ContactList;->clear()V

    .line 5120
    invoke-virtual {v0, v1, v2}, Lcom/android/mms/data/ContactList;->addAll(ILjava/util/Collection;)Z

    .line 5129
    :cond_1
    :goto_2
    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$60$1;

    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity$60;->val$progressDialog:Landroid/app/ProgressDialog;

    invoke-direct {v1, p0, v0, v2}, Lcom/android/mms/ui/ComposeMessageActivity$60$1;-><init>(Lcom/android/mms/ui/ComposeMessageActivity$60;Lcom/android/mms/data/ContactList;Landroid/app/ProgressDialog;)V

    .line 5151
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$60;->val$handler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 5152
    return-void

    .line 5107
    :cond_2
    const/4 v0, 0x1

    :try_start_1
    new-array v0, v0, [Landroid/net/Uri;

    .line 5108
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity$60;->val$data:Landroid/content/Intent;

    invoke-virtual {v2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v0, v3

    .line 5109
    invoke-static {v0}, Lcom/android/mms/data/ContactList;->blockingGetByUris([Landroid/net/Uri;)Lcom/android/mms/data/ContactList;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result-object v0

    goto :goto_1

    .line 5112
    :catchall_0
    move-exception v0

    .line 5113
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$60;->val$handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity$60;->val$showProgress:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 5112
    throw v0

    .line 5122
    :cond_3
    invoke-virtual {v0, v2}, Lcom/android/mms/data/ContactList;->removeAll(Ljava/util/Collection;)Z

    .line 5123
    invoke-virtual {v0, v1, v2}, Lcom/android/mms/data/ContactList;->addAll(ILjava/util/Collection;)Z

    goto :goto_2
.end method
