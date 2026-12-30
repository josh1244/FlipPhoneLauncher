.class public Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;
.super Landroid/app/ListActivity;
.source "MmsNotificationMessageManagementActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;
.implements Lcom/android/mms/transaction/Observer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$1;,
        Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;
    }
.end annotation


# static fields
.field private static mContext:Landroid/content/Context;


# instance fields
.field private mContentResolver:Landroid/content/ContentResolver;

.field private mListAdapter:Lcom/android/mms/ui/MmsNotificationMessageListAdapter;

.field private mMenuBar:Landroid/widget/MenuBar;

.field private final mOnContentChangeListener:Lcom/android/mms/ui/MmsNotificationMessageListAdapter$OnContentChangedListener;

.field private mQueryHandler:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;

.field private mToast:Landroid/widget/Toast;

.field private receiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static synthetic -get0()Landroid/content/Context;
    .locals 1

    sget-object v0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;)Lcom/android/mms/ui/MmsNotificationMessageListAdapter;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mListAdapter:Lcom/android/mms/ui/MmsNotificationMessageListAdapter;

    return-object v0
.end method

.method static synthetic -get2(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;)Lcom/android/mms/ui/MmsNotificationMessageListAdapter$OnContentChangedListener;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mOnContentChangeListener:Lcom/android/mms/ui/MmsNotificationMessageListAdapter$OnContentChangedListener;

    return-object v0
.end method

.method static synthetic -get3(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;)Landroid/widget/Toast;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mToast:Landroid/widget/Toast;

    return-object v0
.end method

.method static synthetic -set0(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;Lcom/android/mms/ui/MmsNotificationMessageListAdapter;)Lcom/android/mms/ui/MmsNotificationMessageListAdapter;
    .locals 0

    iput-object p1, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mListAdapter:Lcom/android/mms/ui/MmsNotificationMessageListAdapter;

    return-object p1
.end method

.method static synthetic -set1(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;Landroid/widget/Toast;)Landroid/widget/Toast;
    .locals 0

    iput-object p1, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mToast:Landroid/widget/Toast;

    return-object p1
.end method

.method static synthetic -wrap0(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->startQueryAsync()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 42
    invoke-direct {p0}, Landroid/app/ListActivity;-><init>()V

    .line 214
    new-instance v0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$1;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$1;-><init>(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;)V

    .line 213
    iput-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mOnContentChangeListener:Lcom/android/mms/ui/MmsNotificationMessageListAdapter$OnContentChangedListener;

    .line 42
    return-void
.end method

.method private deleteMessage(Lcom/android/mms/ui/MmsNotificationMessage;)V
    .locals 6

    .prologue
    const/4 v4, 0x0

    .line 184
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mQueryHandler:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1}, Lcom/android/mms/ui/MmsNotificationMessage;->getMessageUri()Landroid/net/Uri;

    move-result-object v3

    const/16 v1, 0xb

    move-object v5, v4

    invoke-virtual/range {v0 .. v5}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;->startDelete(ILjava/lang/Object;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)V

    .line 185
    return-void
.end method

.method private getSelectedMsg()Lcom/android/mms/ui/MmsNotificationMessage;
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 206
    invoke-virtual {p0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->getListView()Landroid/widget/ListView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/ListView;->getSelectedItemPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/database/Cursor;

    .line 207
    if-eqz v0, :cond_0

    .line 208
    new-instance v1, Lcom/android/mms/ui/MmsNotificationMessage;

    sget-object v2, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2, v0}, Lcom/android/mms/ui/MmsNotificationMessage;-><init>(Landroid/content/Context;Landroid/database/Cursor;)V

    .line 209
    return-object v1

    .line 211
    :cond_0
    return-object v2
.end method

.method private startQueryAsync()V
    .locals 9

    .prologue
    const/4 v4, 0x0

    const/16 v1, 0xa

    const/4 v8, 0x0

    .line 114
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mQueryHandler:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;

    if-nez v0, :cond_0

    .line 115
    new-instance v0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;

    invoke-virtual {p0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-direct {v0, p0, v2}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;-><init>(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;Landroid/content/ContentResolver;)V

    iput-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mQueryHandler:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;

    .line 117
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mQueryHandler:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;->cancelOperation(I)V

    .line 118
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mQueryHandler:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v3, Landroid/provider/Telephony$Mms;->CONTENT_URI:Landroid/net/Uri;

    .line 119
    const-string/jumbo v5, "m_type = ?"

    .line 120
    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    const-string/jumbo v7, "130"

    aput-object v7, v6, v8

    const-string/jumbo v7, "date DESC"

    .line 118
    invoke-virtual/range {v0 .. v7}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;->startQuery(ILjava/lang/Object;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 59
    invoke-super {p0, p1}, Landroid/app/ListActivity;->onCreate(Landroid/os/Bundle;)V

    .line 61
    invoke-virtual {p0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 62
    const/high16 v1, -0x80000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 63
    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 64
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x2000

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 65
    invoke-virtual {p0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070048

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 67
    const v0, 0x7f04001e

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->setContentView(I)V

    .line 68
    sput-object p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mContext:Landroid/content/Context;

    .line 69
    invoke-virtual {p0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mContentResolver:Landroid/content/ContentResolver;

    .line 70
    new-instance v0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;

    iget-object v1, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mContentResolver:Landroid/content/ContentResolver;

    invoke-direct {v0, p0, v1}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;-><init>(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;Landroid/content/ContentResolver;)V

    iput-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mQueryHandler:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;

    .line 73
    invoke-virtual {p0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->getMenuBar()Landroid/widget/MenuBar;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mMenuBar:Landroid/widget/MenuBar;

    .line 74
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mMenuBar:Landroid/widget/MenuBar;

    const v1, 0x7f0a0029

    const/4 v2, 0x0

    invoke-virtual {v0, v3, v1, v3, v2}, Landroid/widget/MenuBar;->updateMenuBar(IIILjava/util/List;)V

    .line 76
    invoke-virtual {p0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 77
    invoke-virtual {p0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    .line 78
    invoke-virtual {v0}, Landroid/app/ActionBar;->hide()V

    .line 79
    return-void
.end method

.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x0

    .line 263
    invoke-direct {p0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->getSelectedMsg()Lcom/android/mms/ui/MmsNotificationMessage;

    move-result-object v0

    .line 264
    if-eqz v0, :cond_1

    .line 265
    invoke-static {}, Lcom/android/mms/util/DownloadManager;->getInstance()Lcom/android/mms/util/DownloadManager;

    move-result-object v1

    invoke-virtual {v0}, Lcom/android/mms/ui/MmsNotificationMessage;->getMessageUri()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/mms/util/DownloadManager;->getState(Landroid/net/Uri;)I

    move-result v0

    .line 266
    const-string/jumbo v1, "Mms"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "on item selected update softkey "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    const/16 v1, 0x81

    if-eq v0, v1, :cond_0

    .line 268
    const/16 v1, 0x83

    if-ne v0, v1, :cond_2

    .line 270
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0, v4, v4, v4, v5}, Landroid/widget/MenuBar;->updateMenuBar(IIILjava/util/List;)V

    .line 276
    :cond_1
    :goto_0
    return-void

    .line 272
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mMenuBar:Landroid/widget/MenuBar;

    const v1, 0x7f0a0029

    invoke-virtual {v0, v4, v1, v4, v5}, Landroid/widget/MenuBar;->updateMenuBar(IIILjava/util/List;)V

    goto :goto_0
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3

    .prologue
    .line 190
    packed-switch p1, :pswitch_data_0

    .line 202
    :cond_0
    :goto_0
    invoke-super {p0, p1, p2}, Landroid/app/ListActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 192
    :pswitch_0
    invoke-virtual {p0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->finish()V

    goto :goto_0

    .line 195
    :pswitch_1
    invoke-direct {p0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->getSelectedMsg()Lcom/android/mms/ui/MmsNotificationMessage;

    move-result-object v0

    .line 196
    invoke-virtual {v0}, Lcom/android/mms/ui/MmsNotificationMessage;->getStatus()I

    move-result v1

    const/16 v2, 0x81

    if-eq v1, v2, :cond_1

    .line 197
    invoke-virtual {v0}, Lcom/android/mms/ui/MmsNotificationMessage;->getStatus()I

    move-result v0

    const/16 v1, 0x83

    if-ne v0, v1, :cond_0

    .line 198
    :cond_1
    const/4 v0, 0x1

    return v0

    .line 190
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method protected onListItemClick(Landroid/widget/ListView;Landroid/view/View;IJ)V
    .locals 6

    .prologue
    const/16 v5, 0x83

    const/4 v4, 0x0

    .line 126
    invoke-super/range {p0 .. p5}, Landroid/app/ListActivity;->onListItemClick(Landroid/widget/ListView;Landroid/view/View;IJ)V

    .line 127
    instance-of v0, p2, Lcom/android/mms/ui/MmsNotificationListItem;

    if-nez v0, :cond_0

    .line 128
    return-void

    .line 130
    :cond_0
    invoke-virtual {p0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/widget/ListView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/database/Cursor;

    .line 131
    if-eqz v0, :cond_3

    .line 132
    new-instance v1, Lcom/android/mms/ui/MmsNotificationMessage;

    sget-object v2, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2, v0}, Lcom/android/mms/ui/MmsNotificationMessage;-><init>(Landroid/content/Context;Landroid/database/Cursor;)V

    .line 133
    invoke-virtual {v1}, Lcom/android/mms/ui/MmsNotificationMessage;->getStatus()I

    move-result v0

    const/16 v2, 0x81

    if-eq v0, v2, :cond_1

    .line 134
    invoke-virtual {v1}, Lcom/android/mms/ui/MmsNotificationMessage;->getStatus()I

    move-result v0

    if-ne v0, v5, :cond_2

    .line 135
    :cond_1
    return-void

    .line 137
    :cond_2
    const-string/jumbo v0, "Mms"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "on list item click: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Lcom/android/mms/ui/MmsNotificationMessage;->getMessageUri()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    new-instance v0, Landroid/content/Intent;

    sget-object v2, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mContext:Landroid/content/Context;

    const-class v3, Lcom/android/mms/transaction/TransactionService;

    invoke-direct {v0, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 139
    const-string/jumbo v2, "uri"

    invoke-virtual {v1}, Lcom/android/mms/ui/MmsNotificationMessage;->getMessageUri()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 140
    const-string/jumbo v2, "type"

    .line 141
    const/4 v3, 0x1

    .line 140
    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 143
    const-string/jumbo v2, "Mms"

    const-string/jumbo v3, "on list item click: start transaction service"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    sget-object v2, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 145
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0, v4, v4, v4, v4}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 147
    invoke-static {}, Lcom/android/mms/util/DownloadManager;->getInstance()Lcom/android/mms/util/DownloadManager;

    move-result-object v0

    .line 148
    invoke-virtual {v1}, Lcom/android/mms/ui/MmsNotificationMessage;->getMessageUri()Landroid/net/Uri;

    move-result-object v1

    .line 147
    invoke-virtual {v0, v1, v5}, Lcom/android/mms/util/DownloadManager;->markState(Landroid/net/Uri;I)V

    .line 149
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->mListAdapter:Lcom/android/mms/ui/MmsNotificationMessageListAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/MmsNotificationMessageListAdapter;->onContentChanged()V

    .line 151
    :cond_3
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;)V"
        }
    .end annotation

    .prologue
    .line 281
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 1

    .prologue
    .line 170
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 180
    :cond_0
    :goto_0
    invoke-super {p0, p1}, Landroid/app/ListActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    return v0

    .line 172
    :pswitch_0
    invoke-direct {p0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->getSelectedMsg()Lcom/android/mms/ui/MmsNotificationMessage;

    move-result-object v0

    .line 173
    if-eqz v0, :cond_0

    .line 174
    invoke-direct {p0, v0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->deleteMessage(Lcom/android/mms/ui/MmsNotificationMessage;)V

    goto :goto_0

    .line 170
    :pswitch_data_0
    .packed-switch 0x7f0f0171
        :pswitch_0
    .end packed-switch
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 1

    .prologue
    .line 163
    invoke-super {p0, p1}, Landroid/app/ListActivity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    move-result v0

    return v0
.end method

.method protected onStart()V
    .locals 2

    .prologue
    .line 84
    invoke-super {p0}, Landroid/app/ListActivity;->onStart()V

    .line 85
    invoke-direct {p0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->startQueryAsync()V

    .line 86
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 87
    const-string/jumbo v1, "android.intent.action.TRANSACTION_COMPLETED_ACTION"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 88
    new-instance v1, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$2;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$2;-><init>(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;)V

    iput-object v1, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->receiver:Landroid/content/BroadcastReceiver;

    .line 103
    iget-object v1, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 104
    return-void
.end method

.method protected onStop()V
    .locals 1

    .prologue
    .line 109
    invoke-super {p0}, Landroid/app/ListActivity;->onStop()V

    .line 110
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 111
    return-void
.end method

.method public update(Lcom/android/mms/transaction/Observable;)V
    .locals 2

    .prologue
    .line 286
    const-string/jumbo v0, "Mms"

    const-string/jumbo v1, "observer change update view"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    invoke-direct {p0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->startQueryAsync()V

    .line 288
    return-void
.end method
