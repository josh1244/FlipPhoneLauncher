.class public Lcom/android/mms/ui/NotificationConversationList;
.super Lcom/android/mms/ui/ConversationList;
.source "NotificationConversationList.java"


# instance fields
.field private mEmptyView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 49
    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;-><init>()V

    return-void
.end method


# virtual methods
.method public createNewMessage()V
    .locals 3

    .prologue
    .line 123
    const-wide/16 v0, 0x0

    .line 124
    const-class v2, Lcom/android/mms/ui/NotificationConversationList;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    .line 123
    invoke-static {p0, v0, v1, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->createIntent(Landroid/content/Context;JLjava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/NotificationConversationList;->startActivity(Landroid/content/Intent;)V

    .line 125
    return-void
.end method

.method protected initCreateNewMessageButton()V
    .locals 0

    .prologue
    .line 118
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 54
    invoke-super {p0, p1}, Lcom/android/mms/ui/ConversationList;->onCreate(Landroid/os/Bundle;)V

    .line 55
    const v0, 0x7f0a023a

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/NotificationConversationList;->setTitle(I)V

    .line 56
    const v0, 0x7f0f0087

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/NotificationConversationList;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/NotificationConversationList;->mEmptyView:Landroid/widget/TextView;

    .line 58
    invoke-virtual {p0}, Lcom/android/mms/ui/NotificationConversationList;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    .line 59
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayShowHomeEnabled(Z)V

    .line 60
    invoke-virtual {v0, v2}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 61
    invoke-virtual {v0, v2}, Landroid/app/ActionBar;->setHomeButtonEnabled(Z)V

    .line 62
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 80
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 88
    invoke-super {p0, p1}, Lcom/android/mms/ui/ConversationList;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    return v0

    .line 82
    :sswitch_0
    invoke-virtual {p0}, Lcom/android/mms/ui/NotificationConversationList;->finish()V

    .line 83
    return v1

    .line 85
    :sswitch_1
    invoke-static {p0}, Lcom/android/mms/ui/MessageUtils;->markAsReadForNotificationMessage(Landroid/content/Context;)V

    .line 86
    return v1

    .line 80
    nop

    :sswitch_data_0
    .sparse-switch
        0x102002c -> :sswitch_0
        0x7f0f017b -> :sswitch_1
    .end sparse-switch
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 94
    invoke-super {p0, p1}, Lcom/android/mms/ui/ConversationList;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    .line 96
    const v0, 0x7f0f017b

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    .line 97
    if-eqz v3, :cond_0

    .line 98
    invoke-static {p0}, Lcom/android/mms/ui/MessageUtils;->getUnreadNotificationThreadIds(Landroid/content/Context;)Ljava/util/HashSet;

    move-result-object v0

    .line 99
    if-nez v0, :cond_3

    move v0, v2

    .line 100
    :goto_0
    if-lez v0, :cond_4

    move v0, v1

    :goto_1
    invoke-interface {v3, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 103
    :cond_0
    const v0, 0x7f0f017d

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 104
    if-eqz v0, :cond_1

    .line 105
    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 108
    :cond_1
    const v0, 0x7f0f017f

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 109
    if-eqz v0, :cond_2

    .line 110
    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 113
    :cond_2
    return v1

    .line 99
    :cond_3
    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v0

    goto :goto_0

    :cond_4
    move v0, v2

    .line 100
    goto :goto_1
.end method

.method public openThread(J)V
    .locals 1

    .prologue
    .line 130
    const-class v0, Lcom/android/mms/ui/NotificationConversationList;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 129
    invoke-static {p0, p1, p2, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->createIntent(Landroid/content/Context;JLjava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/NotificationConversationList;->startActivity(Landroid/content/Intent;)V

    .line 131
    return-void
.end method

.method public startAsyncQuery()V
    .locals 3

    .prologue
    .line 67
    :try_start_0
    iget-object v0, p0, Lcom/android/mms/ui/NotificationConversationList;->mEmptyView:Landroid/widget/TextView;

    const v1, 0x7f0a00e4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 69
    iget-object v0, p0, Lcom/android/mms/ui/NotificationConversationList;->mQueryHandler:Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;

    .line 70
    const-string/jumbo v1, "notification=1 and _id IN (SELECT DISTINCT thread_id FROM sms where thread_id NOT NULL UNION SELECT DISTINCT thread_id FROM pdu where thread_id NOT NULL)"

    .line 69
    const/16 v2, 0x6a5

    invoke-static {v0, v2, v1}, Lcom/android/mms/data/Conversation;->startQuery(Landroid/content/AsyncQueryHandler;ILjava/lang/String;)V

    .line 71
    iget-object v0, p0, Lcom/android/mms/ui/NotificationConversationList;->mQueryHandler:Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;

    .line 72
    const-string/jumbo v1, "read=0 and _id IN (SELECT DISTINCT thread_id FROM sms where thread_id NOT NULL UNION SELECT DISTINCT thread_id FROM pdu where thread_id NOT NULL)"

    .line 71
    const/16 v2, 0x6a6

    invoke-static {v0, v2, v1}, Lcom/android/mms/data/Conversation;->startQuery(Landroid/content/AsyncQueryHandler;ILjava/lang/String;)V
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 76
    :goto_0
    return-void

    .line 73
    :catch_0
    move-exception v0

    .line 74
    invoke-static {p0, v0}, Landroid/database/sqlite/SqliteWrapper;->checkSQLiteException(Landroid/content/Context;Landroid/database/sqlite/SQLiteException;)V

    goto :goto_0
.end method
