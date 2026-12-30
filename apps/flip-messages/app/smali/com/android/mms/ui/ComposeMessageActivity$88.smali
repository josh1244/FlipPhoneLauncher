.class Lcom/android/mms/ui/ComposeMessageActivity$88;
.super Landroid/os/AsyncTask;
.source "ComposeMessageActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/ComposeMessageActivity;->removeMessageItem(Lcom/android/mms/ui/MessageItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/ComposeMessageActivity;

.field final synthetic val$messageItem:Lcom/android/mms/ui/MessageItem;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/ComposeMessageActivity;Lcom/android/mms/ui/MessageItem;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity$88;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iput-object p2, p0, Lcom/android/mms/ui/ComposeMessageActivity$88;->val$messageItem:Lcom/android/mms/ui/MessageItem;

    .line 6948
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 6949
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity$88;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 8

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v5, 0x0

    .line 6950
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity$88;->val$messageItem:Lcom/android/mms/ui/MessageItem;

    invoke-virtual {v2}, Lcom/android/mms/ui/MessageItem;->isMms()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 6951
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity$88;->val$messageItem:Lcom/android/mms/ui/MessageItem;

    invoke-virtual {v2}, Lcom/android/mms/ui/MessageItem;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v2

    invoke-static {v2}, Lcom/android/mms/data/WorkingMessage;->removeThumbnailsFromCache(Lcom/android/mms/model/SlideshowModel;)V

    .line 6953
    invoke-static {}, Lcom/android/mms/MmsApp;->getApplication()Lcom/android/mms/MmsApp;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/mms/MmsApp;->getPduLoaderManager()Lcom/android/mms/util/PduLoaderManager;

    move-result-object v2

    .line 6954
    iget-object v3, p0, Lcom/android/mms/ui/ComposeMessageActivity$88;->val$messageItem:Lcom/android/mms/ui/MessageItem;

    iget-object v3, v3, Lcom/android/mms/ui/MessageItem;->mMessageUri:Landroid/net/Uri;

    .line 6953
    invoke-virtual {v2, v3}, Lcom/android/mms/util/PduLoaderManager;->removePdu(Landroid/net/Uri;)V

    .line 6958
    :cond_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 6959
    iget-object v3, p0, Lcom/android/mms/ui/ComposeMessageActivity$88;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iget-object v3, v3, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    if-eqz v3, :cond_4

    iget-object v3, p0, Lcom/android/mms/ui/ComposeMessageActivity$88;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iget-object v3, v3, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v3}, Lcom/android/mms/ui/MessageListAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v3

    .line 6960
    :goto_0
    if-eqz v3, :cond_2

    .line 6961
    invoke-interface {v3}, Landroid/database/Cursor;->moveToLast()Z

    .line 6962
    invoke-interface {v3, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    .line 6963
    iget-object v4, p0, Lcom/android/mms/ui/ComposeMessageActivity$88;->val$messageItem:Lcom/android/mms/ui/MessageItem;

    iget-wide v6, v4, Lcom/android/mms/ui/MessageItem;->mMsgId:J

    cmp-long v2, v2, v6

    if-nez v2, :cond_1

    move v0, v1

    :cond_1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 6966
    :cond_2
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 6967
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$88;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iget-object v3, p0, Lcom/android/mms/ui/ComposeMessageActivity$88;->val$messageItem:Lcom/android/mms/ui/MessageItem;

    iget-wide v6, v3, Lcom/android/mms/ui/MessageItem;->mMsgId:J

    long-to-int v3, v6

    invoke-static {v0, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->-set5(Lcom/android/mms/ui/ComposeMessageActivity;I)I

    .line 6968
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$88;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-set17(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z

    .line 6971
    :cond_3
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$88;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get8(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler;

    move-result-object v0

    .line 6972
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$88;->val$messageItem:Lcom/android/mms/ui/MessageItem;

    iget-object v3, v1, Lcom/android/mms/ui/MessageItem;->mMessageUri:Landroid/net/Uri;

    .line 6973
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$88;->val$messageItem:Lcom/android/mms/ui/MessageItem;

    iget-boolean v1, v1, Lcom/android/mms/ui/MessageItem;->mLocked:Z

    if-eqz v1, :cond_5

    move-object v4, v5

    .line 6971
    :goto_1
    const/16 v1, 0x25e4

    invoke-virtual/range {v0 .. v5}, Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler;->startDelete(ILjava/lang/Object;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)V

    .line 6974
    return-object v5

    :cond_4
    move-object v3, v5

    .line 6959
    goto :goto_0

    .line 6973
    :cond_5
    const-string/jumbo v4, "locked=0"

    goto :goto_1
.end method
