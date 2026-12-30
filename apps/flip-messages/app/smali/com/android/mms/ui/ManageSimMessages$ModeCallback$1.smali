.class Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1;
.super Ljava/lang/Object;
.source "ManageSimMessages.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/ManageSimMessages$ModeCallback;->deleteMessages()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/ManageSimMessages$ModeCallback;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1;->this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;

    .line 686
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 689
    iget-object v0, p0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1;->this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;

    iget-object v0, v0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback;->this$0:Lcom/android/mms/ui/ManageSimMessages;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/mms/ui/ManageSimMessages;->-set2(Lcom/android/mms/ui/ManageSimMessages;Z)Z

    .line 690
    iget-object v0, p0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1;->this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;

    iget-object v0, v0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback;->mSelectedMsg:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 691
    iget-object v2, p0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1;->this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;

    iget-object v2, v2, Lcom/android/mms/ui/ManageSimMessages$ModeCallback;->this$0:Lcom/android/mms/ui/ManageSimMessages;

    invoke-static {v2}, Lcom/android/mms/ui/ManageSimMessages;->-get2(Lcom/android/mms/ui/ManageSimMessages;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 692
    const-string/jumbo v0, "Mms"

    const-string/jumbo v1, "Deleting SIM SMS interrupted"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 698
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1;->this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;

    iget-object v0, v0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback;->this$0:Lcom/android/mms/ui/ManageSimMessages;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/mms/ui/ManageSimMessages;->-set2(Lcom/android/mms/ui/ManageSimMessages;Z)Z

    .line 699
    iget-object v0, p0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1;->this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;

    iget-object v0, v0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback;->this$0:Lcom/android/mms/ui/ManageSimMessages;

    new-instance v1, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1$1;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1$1;-><init>(Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1;)V

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/ManageSimMessages;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 708
    return-void

    .line 695
    :cond_1
    const-string/jumbo v2, "Mms"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "uri:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 696
    iget-object v2, p0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1;->this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;

    iget-object v2, v2, Lcom/android/mms/ui/ManageSimMessages$ModeCallback;->this$0:Lcom/android/mms/ui/ManageSimMessages;

    invoke-virtual {v2}, Lcom/android/mms/ui/ManageSimMessages;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1;->this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;

    iget-object v3, v3, Lcom/android/mms/ui/ManageSimMessages$ModeCallback;->this$0:Lcom/android/mms/ui/ManageSimMessages;

    invoke-static {v3}, Lcom/android/mms/ui/ManageSimMessages;->-get0(Lcom/android/mms/ui/ManageSimMessages;)Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {v2, v3, v0, v5, v5}, Landroid/database/sqlite/SqliteWrapper;->delete(Landroid/content/Context;Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0
.end method
