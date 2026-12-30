.class Lcom/android/mms/ui/ComposeMessageActivity$78;
.super Ljava/lang/Object;
.source "ComposeMessageActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/ComposeMessageActivity;->handleSendIntent()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/ComposeMessageActivity;

.field final synthetic val$mimeType:Ljava/lang/String;

.field final synthetic val$numberToImport:I

.field final synthetic val$uris:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/String;ILjava/util/ArrayList;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity$78;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iput-object p2, p0, Lcom/android/mms/ui/ComposeMessageActivity$78;->val$mimeType:Ljava/lang/String;

    iput p3, p0, Lcom/android/mms/ui/ComposeMessageActivity$78;->val$numberToImport:I

    iput-object p4, p0, Lcom/android/mms/ui/ComposeMessageActivity$78;->val$uris:Ljava/util/ArrayList;

    .line 5777
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 5780
    iget-object v3, p0, Lcom/android/mms/ui/ComposeMessageActivity$78;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$78;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get26(Lcom/android/mms/ui/ComposeMessageActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {v3, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->setRequestedOrientation(I)V

    .line 5783
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$78;->val$mimeType:Ljava/lang/String;

    move v3, v1

    move-object v1, v0

    .line 5784
    :goto_1
    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$78;->val$numberToImport:I

    if-ge v3, v0, :cond_2

    .line 5785
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$78;->val$uris:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Parcelable;

    .line 5786
    if-eqz v0, :cond_1

    const-string/jumbo v4, "*/*"

    iget-object v5, p0, Lcom/android/mms/ui/ComposeMessageActivity$78;->val$mimeType:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 5787
    iget-object v4, p0, Lcom/android/mms/ui/ComposeMessageActivity$78;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    move-object v1, v0

    check-cast v1, Landroid/net/Uri;

    invoke-static {v4, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap15(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    move-object v4, v1

    .line 5789
    :goto_2
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$78;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    check-cast v0, Landroid/net/Uri;

    invoke-static {v1, v4, v0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap23(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/String;Landroid/net/Uri;Z)V

    .line 5784
    add-int/lit8 v1, v3, 0x1

    move v3, v1

    move-object v1, v4

    goto :goto_1

    :cond_0
    move v0, v2

    .line 5782
    goto :goto_0

    :cond_1
    move-object v4, v1

    .line 5786
    goto :goto_2

    .line 5792
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$78;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get39(Lcom/android/mms/ui/ComposeMessageActivity;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 5793
    :try_start_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$78;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get45(Lcom/android/mms/ui/ComposeMessageActivity;)I

    move-result v0

    if-eqz v0, :cond_3

    .line 5794
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$78;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap77(Lcom/android/mms/ui/ComposeMessageActivity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    monitor-exit v1

    .line 5797
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$78;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->setRequestedOrientation(I)V

    .line 5798
    return-void

    .line 5792
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0

    :cond_4
    move-object v4, v1

    goto :goto_2
.end method
