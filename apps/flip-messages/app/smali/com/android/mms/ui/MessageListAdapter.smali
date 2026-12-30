.class public Lcom/android/mms/ui/MessageListAdapter;
.super Landroid/widget/CursorAdapter;
.source "MessageListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;,
        Lcom/android/mms/ui/MessageListAdapter$MessageItemCache;,
        Lcom/android/mms/ui/MessageListAdapter$OnDataSetChangedListener;,
        Lcom/android/mms/ui/MessageListAdapter$OnImageLoaded;,
        Lcom/android/mms/ui/MessageListAdapter$OnMessageBodyLoaded;
    }
.end annotation


# static fields
.field public static final MAILBOX_PROJECTION:[Ljava/lang/String;

.field static final PROJECTION:[Ljava/lang/String;


# instance fields
.field private final mColumnsMap:Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

.field private mContext:Landroid/content/Context;

.field private mHighlight:Ljava/util/regex/Pattern;

.field protected mInflater:Landroid/view/LayoutInflater;

.field private mIsGroupConversation:Z

.field private mIsMsimIccCardActived:Z

.field private final mListView:Landroid/widget/ListView;

.field private mMMSAudioPlayer:Lcom/android/mms/ui/ComposeMessageActivity$IMMSAudioPlayer;

.field private final mMessageItemCache:Lcom/android/mms/ui/MessageListAdapter$MessageItemCache;

.field private mMsgListItemHandler:Landroid/os/Handler;

.field private mMultiChoiceMode:Z

.field private mMultiManageMode:I

.field private mOnDataSetChangedListener:Lcom/android/mms/ui/MessageListAdapter$OnDataSetChangedListener;

.field private mTextSize:F

.field onImageLoadedCallback:Lcom/android/mms/ui/MessageListAdapter$OnImageLoaded;

.field onMessageBodyLoadedCallback:Lcom/android/mms/ui/MessageListAdapter$OnMessageBodyLoaded;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 55
    const/16 v0, 0x1c

    new-array v0, v0, [Ljava/lang/String;

    .line 57
    const-string/jumbo v1, "transport_type"

    aput-object v1, v0, v3

    .line 58
    const-string/jumbo v1, "_id"

    aput-object v1, v0, v4

    .line 59
    const-string/jumbo v1, "thread_id"

    aput-object v1, v0, v5

    .line 61
    const-string/jumbo v1, "address"

    aput-object v1, v0, v6

    .line 62
    const-string/jumbo v1, "body"

    aput-object v1, v0, v7

    .line 63
    const-string/jumbo v1, "sub_id"

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 64
    const-string/jumbo v1, "date"

    const/4 v2, 0x6

    aput-object v1, v0, v2

    .line 65
    const-string/jumbo v1, "date_sent"

    const/4 v2, 0x7

    aput-object v1, v0, v2

    .line 66
    const-string/jumbo v1, "read"

    const/16 v2, 0x8

    aput-object v1, v0, v2

    .line 67
    const-string/jumbo v1, "type"

    const/16 v2, 0x9

    aput-object v1, v0, v2

    .line 68
    const-string/jumbo v1, "status"

    const/16 v2, 0xa

    aput-object v1, v0, v2

    .line 69
    const-string/jumbo v1, "locked"

    const/16 v2, 0xb

    aput-object v1, v0, v2

    .line 70
    const-string/jumbo v1, "error_code"

    const/16 v2, 0xc

    aput-object v1, v0, v2

    .line 72
    const-string/jumbo v1, "sub"

    const/16 v2, 0xd

    aput-object v1, v0, v2

    .line 73
    const-string/jumbo v1, "sub_cs"

    const/16 v2, 0xe

    aput-object v1, v0, v2

    .line 74
    const-string/jumbo v1, "date"

    const/16 v2, 0xf

    aput-object v1, v0, v2

    .line 75
    const-string/jumbo v1, "date_sent"

    const/16 v2, 0x10

    aput-object v1, v0, v2

    .line 76
    const-string/jumbo v1, "read"

    const/16 v2, 0x11

    aput-object v1, v0, v2

    .line 77
    const-string/jumbo v1, "m_type"

    const/16 v2, 0x12

    aput-object v1, v0, v2

    .line 78
    const-string/jumbo v1, "msg_box"

    const/16 v2, 0x13

    aput-object v1, v0, v2

    .line 79
    const-string/jumbo v1, "d_rpt"

    const/16 v2, 0x14

    aput-object v1, v0, v2

    .line 80
    const-string/jumbo v1, "rr"

    const/16 v2, 0x15

    aput-object v1, v0, v2

    .line 81
    const-string/jumbo v1, "err_type"

    const/16 v2, 0x16

    aput-object v1, v0, v2

    .line 82
    const-string/jumbo v1, "locked"

    const/16 v2, 0x17

    aput-object v1, v0, v2

    .line 83
    const-string/jumbo v1, "st"

    const/16 v2, 0x18

    aput-object v1, v0, v2

    .line 84
    const-string/jumbo v1, "text_only"

    const/16 v2, 0x19

    aput-object v1, v0, v2

    .line 85
    const-string/jumbo v1, "sub_id"

    const/16 v2, 0x1a

    aput-object v1, v0, v2

    .line 86
    const-string/jumbo v1, "recipient_ids"

    const/16 v2, 0x1b

    aput-object v1, v0, v2

    .line 55
    sput-object v0, Lcom/android/mms/ui/MessageListAdapter;->PROJECTION:[Ljava/lang/String;

    .line 89
    const/16 v0, 0x1c

    new-array v0, v0, [Ljava/lang/String;

    .line 91
    const-string/jumbo v1, "transport_type"

    aput-object v1, v0, v3

    .line 92
    const-string/jumbo v1, "_id"

    aput-object v1, v0, v4

    .line 93
    const-string/jumbo v1, "thread_id"

    aput-object v1, v0, v5

    .line 95
    const-string/jumbo v1, "address"

    aput-object v1, v0, v6

    .line 96
    const-string/jumbo v1, "body"

    aput-object v1, v0, v7

    .line 97
    const-string/jumbo v1, "sub_id"

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 98
    const-string/jumbo v1, "date"

    const/4 v2, 0x6

    aput-object v1, v0, v2

    .line 99
    const-string/jumbo v1, "date_sent"

    const/4 v2, 0x7

    aput-object v1, v0, v2

    .line 100
    const-string/jumbo v1, "read"

    const/16 v2, 0x8

    aput-object v1, v0, v2

    .line 101
    const-string/jumbo v1, "type"

    const/16 v2, 0x9

    aput-object v1, v0, v2

    .line 102
    const-string/jumbo v1, "status"

    const/16 v2, 0xa

    aput-object v1, v0, v2

    .line 103
    const-string/jumbo v1, "locked"

    const/16 v2, 0xb

    aput-object v1, v0, v2

    .line 104
    const-string/jumbo v1, "error_code"

    const/16 v2, 0xc

    aput-object v1, v0, v2

    .line 106
    const-string/jumbo v1, "sub"

    const/16 v2, 0xd

    aput-object v1, v0, v2

    .line 107
    const-string/jumbo v1, "sub_cs"

    const/16 v2, 0xe

    aput-object v1, v0, v2

    .line 108
    const-string/jumbo v1, "date"

    const/16 v2, 0xf

    aput-object v1, v0, v2

    .line 109
    const-string/jumbo v1, "date_sent"

    const/16 v2, 0x10

    aput-object v1, v0, v2

    .line 110
    const-string/jumbo v1, "read"

    const/16 v2, 0x11

    aput-object v1, v0, v2

    .line 111
    const-string/jumbo v1, "m_type"

    const/16 v2, 0x12

    aput-object v1, v0, v2

    .line 112
    const-string/jumbo v1, "msg_box"

    const/16 v2, 0x13

    aput-object v1, v0, v2

    .line 113
    const-string/jumbo v1, "d_rpt"

    const/16 v2, 0x14

    aput-object v1, v0, v2

    .line 114
    const-string/jumbo v1, "rr"

    const/16 v2, 0x15

    aput-object v1, v0, v2

    .line 115
    const-string/jumbo v1, "err_type"

    const/16 v2, 0x16

    aput-object v1, v0, v2

    .line 116
    const-string/jumbo v1, "locked"

    const/16 v2, 0x17

    aput-object v1, v0, v2

    .line 117
    const-string/jumbo v1, "st"

    const/16 v2, 0x18

    aput-object v1, v0, v2

    .line 118
    const-string/jumbo v1, "text_only"

    const/16 v2, 0x19

    aput-object v1, v0, v2

    .line 119
    const-string/jumbo v1, "sub_id"

    const/16 v2, 0x1a

    aput-object v1, v0, v2

    .line 120
    const-string/jumbo v1, "recipient_ids"

    const/16 v2, 0x1b

    aput-object v1, v0, v2

    .line 89
    sput-object v0, Lcom/android/mms/ui/MessageListAdapter;->MAILBOX_PROJECTION:[Ljava/lang/String;

    .line 51
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/database/Cursor;Landroid/widget/ListView;ZLjava/util/regex/Pattern;)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 181
    const/4 v0, 0x2

    invoke-direct {p0, p1, p2, v0}, Landroid/widget/CursorAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;I)V

    .line 171
    iput-boolean v1, p0, Lcom/android/mms/ui/MessageListAdapter;->mMultiChoiceMode:Z

    .line 172
    iput-boolean v1, p0, Lcom/android/mms/ui/MessageListAdapter;->mIsMsimIccCardActived:Z

    .line 174
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/mms/ui/MessageListAdapter;->mMultiManageMode:I

    .line 176
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/mms/ui/MessageListAdapter;->mTextSize:F

    .line 182
    iput-object p1, p0, Lcom/android/mms/ui/MessageListAdapter;->mContext:Landroid/content/Context;

    .line 183
    iput-object p5, p0, Lcom/android/mms/ui/MessageListAdapter;->mHighlight:Ljava/util/regex/Pattern;

    .line 186
    const-string/jumbo v0, "layout_inflater"

    .line 185
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Lcom/android/mms/ui/MessageListAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 187
    new-instance v0, Lcom/android/mms/ui/MessageListAdapter$MessageItemCache;

    const/16 v1, 0x32

    invoke-direct {v0, v1}, Lcom/android/mms/ui/MessageListAdapter$MessageItemCache;-><init>(I)V

    iput-object v0, p0, Lcom/android/mms/ui/MessageListAdapter;->mMessageItemCache:Lcom/android/mms/ui/MessageListAdapter$MessageItemCache;

    .line 188
    iput-object p3, p0, Lcom/android/mms/ui/MessageListAdapter;->mListView:Landroid/widget/ListView;

    .line 190
    if-eqz p4, :cond_0

    .line 191
    new-instance v0, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

    invoke-direct {v0}, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;-><init>()V

    iput-object v0, p0, Lcom/android/mms/ui/MessageListAdapter;->mColumnsMap:Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

    .line 196
    :goto_0
    new-instance v0, Lcom/android/mms/ui/MessageListAdapter$1;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/MessageListAdapter$1;-><init>(Lcom/android/mms/ui/MessageListAdapter;)V

    invoke-virtual {p3, v0}, Landroid/widget/ListView;->setRecyclerListener(Landroid/widget/AbsListView$RecyclerListener;)V

    .line 206
    return-void

    .line 193
    :cond_0
    new-instance v0, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

    invoke-direct {v0, p2}, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;-><init>(Landroid/database/Cursor;)V

    iput-object v0, p0, Lcom/android/mms/ui/MessageListAdapter;->mColumnsMap:Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

    goto :goto_0
.end method

.method private getItemViewType(Landroid/database/Cursor;)I
    .locals 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 412
    iget-object v2, p0, Lcom/android/mms/ui/MessageListAdapter;->mColumnsMap:Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

    iget v2, v2, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMsgType:I

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 414
    const-string/jumbo v3, "sms"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 415
    iget-object v2, p0, Lcom/android/mms/ui/MessageListAdapter;->mColumnsMap:Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

    iget v2, v2, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnSmsType:I

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 417
    if-eq v2, v0, :cond_0

    .line 418
    if-nez v2, :cond_1

    :cond_0
    move v0, v1

    .line 417
    :cond_1
    return v0

    .line 421
    :cond_2
    iget-object v1, p0, Lcom/android/mms/ui/MessageListAdapter;->mColumnsMap:Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

    iget v1, v1, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMmsMessageBox:I

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 423
    if-eq v1, v0, :cond_3

    if-nez v1, :cond_4

    .line 424
    :cond_3
    const/4 v0, 0x2

    .line 423
    :goto_0
    return v0

    .line 424
    :cond_4
    const/4 v0, 0x3

    goto :goto_0
.end method

.method private static getKey(Ljava/lang/String;J)J
    .locals 3

    .prologue
    .line 379
    const-string/jumbo v0, "mms"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 380
    neg-long v0, p1

    return-wide v0

    .line 382
    :cond_0
    return-wide p1
.end method

.method private isCursorValid(Landroid/database/Cursor;)Z
    .locals 1

    .prologue
    .line 372
    if-eqz p1, :cond_0

    invoke-interface {p1}, Landroid/database/Cursor;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p1}, Landroid/database/Cursor;->isBeforeFirst()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p1}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 373
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 375
    :cond_1
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public areAllItemsEnabled()Z
    .locals 1

    .prologue
    .line 388
    const/4 v0, 0x1

    return v0
.end method

.method public bindView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .locals 4

    .prologue
    .line 235
    instance-of v0, p1, Lcom/android/mms/ui/MessageListItem;

    if-eqz v0, :cond_2

    .line 236
    iget-object v0, p0, Lcom/android/mms/ui/MessageListAdapter;->mListView:Landroid/widget/ListView;

    invoke-interface {p3}, Landroid/database/Cursor;->getPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->isItemChecked(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 237
    if-eqz p1, :cond_0

    move-object v0, p1

    .line 238
    check-cast v0, Lcom/android/mms/ui/MessageListItem;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MessageListItem;->markAsSelected(Z)V

    .line 243
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/android/mms/ui/MessageListAdapter;->mColumnsMap:Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

    iget v0, v0, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMsgType:I

    invoke-interface {p3, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 244
    iget-object v1, p0, Lcom/android/mms/ui/MessageListAdapter;->mColumnsMap:Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

    iget v1, v1, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMsgId:I

    invoke-interface {p3, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    .line 246
    invoke-virtual {p0, v0, v2, v3, p3}, Lcom/android/mms/ui/MessageListAdapter;->getCachedMessageItem(Ljava/lang/String;JLandroid/database/Cursor;)Lcom/android/mms/ui/MessageItem;

    move-result-object v0

    .line 247
    if-eqz v0, :cond_2

    .line 248
    check-cast p1, Lcom/android/mms/ui/MessageListItem;

    .line 249
    invoke-interface {p3}, Landroid/database/Cursor;->getPosition()I

    move-result v1

    .line 250
    iget v2, p0, Lcom/android/mms/ui/MessageListAdapter;->mMultiManageMode:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    .line 251
    iget v2, p0, Lcom/android/mms/ui/MessageListAdapter;->mMultiManageMode:I

    invoke-virtual {p1, v2}, Lcom/android/mms/ui/MessageListItem;->setManageSelectMode(I)V

    .line 253
    :cond_1
    iget-boolean v2, p0, Lcom/android/mms/ui/MessageListAdapter;->mIsMsimIccCardActived:Z

    invoke-virtual {p1, v2}, Lcom/android/mms/ui/MessageListItem;->setIsMsimIccCardActived(Z)V

    .line 254
    iget-boolean v2, p0, Lcom/android/mms/ui/MessageListAdapter;->mIsGroupConversation:Z

    invoke-virtual {p1, v0, v2, v1}, Lcom/android/mms/ui/MessageListItem;->bind(Lcom/android/mms/ui/MessageItem;ZI)V

    .line 255
    iget-object v0, p0, Lcom/android/mms/ui/MessageListAdapter;->mMsgListItemHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Lcom/android/mms/ui/MessageListItem;->setMsgListItemHandler(Landroid/os/Handler;)V

    .line 257
    invoke-interface {p3}, Landroid/database/Cursor;->getCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ne v1, v0, :cond_2

    iget-object v0, p0, Lcom/android/mms/ui/MessageListAdapter;->onImageLoadedCallback:Lcom/android/mms/ui/MessageListAdapter$OnImageLoaded;

    if-eqz v0, :cond_2

    .line 258
    iget-object v0, p0, Lcom/android/mms/ui/MessageListAdapter;->onImageLoadedCallback:Lcom/android/mms/ui/MessageListAdapter$OnImageLoaded;

    invoke-virtual {p1, v0}, Lcom/android/mms/ui/MessageListItem;->setImageLoadedCallback(Lcom/android/mms/ui/MessageListAdapter$OnImageLoaded;)V

    .line 259
    iget-object v0, p0, Lcom/android/mms/ui/MessageListAdapter;->onMessageBodyLoadedCallback:Lcom/android/mms/ui/MessageListAdapter$OnMessageBodyLoaded;

    invoke-virtual {p1, v0}, Lcom/android/mms/ui/MessageListItem;->setMessageBodyLoadedCallback(Lcom/android/mms/ui/MessageListAdapter$OnMessageBodyLoaded;)V

    .line 264
    :cond_2
    return-void

    :cond_3
    move-object v0, p1

    .line 241
    check-cast v0, Lcom/android/mms/ui/MessageListItem;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MessageListItem;->markAsSelected(Z)V

    goto :goto_0
.end method

.method public cancelBackgroundLoading()V
    .locals 1

    .prologue
    .line 297
    iget-object v0, p0, Lcom/android/mms/ui/MessageListAdapter;->mMessageItemCache:Lcom/android/mms/ui/MessageListAdapter$MessageItemCache;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListAdapter$MessageItemCache;->evictAll()V

    .line 300
    return-void
.end method

.method public getCachedMessageItem(Ljava/lang/String;JLandroid/database/Cursor;)Lcom/android/mms/ui/MessageItem;
    .locals 8

    .prologue
    .line 358
    iget-object v0, p0, Lcom/android/mms/ui/MessageListAdapter;->mMessageItemCache:Lcom/android/mms/ui/MessageListAdapter$MessageItemCache;

    invoke-static {p1, p2, p3}, Lcom/android/mms/ui/MessageListAdapter;->getKey(Ljava/lang/String;J)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MessageListAdapter$MessageItemCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/android/mms/ui/MessageItem;

    .line 359
    if-nez v6, :cond_0

    if-eqz p4, :cond_0

    invoke-direct {p0, p4}, Lcom/android/mms/ui/MessageListAdapter;->isCursorValid(Landroid/database/Cursor;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 361
    :try_start_0
    new-instance v0, Lcom/android/mms/ui/MessageItem;

    iget-object v1, p0, Lcom/android/mms/ui/MessageListAdapter;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/mms/ui/MessageListAdapter;->mColumnsMap:Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

    iget-object v5, p0, Lcom/android/mms/ui/MessageListAdapter;->mHighlight:Ljava/util/regex/Pattern;

    move-object v2, p1

    move-object v3, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/mms/ui/MessageItem;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/Cursor;Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;Ljava/util/regex/Pattern;)V
    :try_end_0
    .catch Lcom/google/android/mms/MmsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 362
    :try_start_1
    iget-object v1, p0, Lcom/android/mms/ui/MessageListAdapter;->mMessageItemCache:Lcom/android/mms/ui/MessageListAdapter$MessageItemCache;

    iget-object v2, v0, Lcom/android/mms/ui/MessageItem;->mType:Ljava/lang/String;

    iget-wide v4, v0, Lcom/android/mms/ui/MessageItem;->mMsgId:J

    invoke-static {v2, v4, v5}, Lcom/android/mms/ui/MessageListAdapter;->getKey(Ljava/lang/String;J)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/android/mms/ui/MessageListAdapter$MessageItemCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Lcom/google/android/mms/MmsException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v6, v0

    .line 367
    :cond_0
    :goto_0
    return-object v6

    .line 363
    :catch_0
    move-exception v0

    .line 364
    :goto_1
    const-string/jumbo v1, "Mms"

    const-string/jumbo v2, "getCachedMessageItem: "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 363
    :catch_1
    move-exception v1

    move-object v6, v0

    move-object v0, v1

    goto :goto_1
.end method

.method public getCursorForItem(Lcom/android/mms/ui/MessageItem;)Landroid/database/Cursor;
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 447
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageListAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v0

    .line 448
    invoke-direct {p0, v0}, Lcom/android/mms/ui/MessageListAdapter;->isCursorValid(Landroid/database/Cursor;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 449
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 451
    :cond_0
    iget v1, p0, Lcom/android/mms/ui/MessageListAdapter;->mRowIDColumn:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    .line 452
    iget-object v1, p0, Lcom/android/mms/ui/MessageListAdapter;->mColumnsMap:Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

    iget v1, v1, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMsgType:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 453
    iget-wide v4, p1, Lcom/android/mms/ui/MessageItem;->mMsgId:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_1

    if-eqz v1, :cond_1

    iget-object v2, p1, Lcom/android/mms/ui/MessageItem;->mType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 454
    return-object v0

    .line 456
    :cond_1
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 459
    :cond_2
    return-object v6
.end method

.method public getItemId(I)J
    .locals 2

    .prologue
    .line 268
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageListAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 269
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageListAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/database/Cursor;->moveToPosition(I)Z

    .line 270
    int-to-long v0, p1

    return-wide v0

    .line 272
    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getItemViewType(I)I
    .locals 1

    .prologue
    .line 407
    invoke-virtual {p0, p1}, Lcom/android/mms/ui/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/database/Cursor;

    .line 408
    invoke-direct {p0, v0}, Lcom/android/mms/ui/MessageListAdapter;->getItemViewType(Landroid/database/Cursor;)I

    move-result v0

    return v0
.end method

.method public getViewTypeCount()I
    .locals 1

    .prologue
    .line 402
    const/4 v0, 0x4

    return v0
.end method

.method public newView(Landroid/content/Context;Landroid/database/Cursor;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 5

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x0

    .line 335
    invoke-direct {p0, p2}, Lcom/android/mms/ui/MessageListAdapter;->getItemViewType(Landroid/database/Cursor;)I

    move-result v2

    .line 338
    iget-boolean v0, p0, Lcom/android/mms/ui/MessageListAdapter;->mMultiChoiceMode:Z

    if-eqz v0, :cond_4

    .line 339
    iget-object v1, p0, Lcom/android/mms/ui/MessageListAdapter;->mInflater:Landroid/view/LayoutInflater;

    if-eqz v2, :cond_0

    .line 340
    if-ne v2, v4, :cond_3

    .line 341
    :cond_0
    const v0, 0x7f040031

    .line 339
    :goto_0
    invoke-virtual {v1, v0, p3, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 349
    :goto_1
    if-eq v2, v4, :cond_1

    const/4 v0, 0x3

    if-ne v2, v0, :cond_2

    .line 351
    :cond_1
    const v0, 0x7f0f00d2

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    move-object v0, v1

    .line 353
    check-cast v0, Lcom/android/mms/ui/MessageListItem;

    iget-object v2, p0, Lcom/android/mms/ui/MessageListAdapter;->mMMSAudioPlayer:Lcom/android/mms/ui/ComposeMessageActivity$IMMSAudioPlayer;

    invoke-virtual {v0, v2}, Lcom/android/mms/ui/MessageListItem;->setMMSAudioPlayer(Lcom/android/mms/ui/ComposeMessageActivity$IMMSAudioPlayer;)V

    .line 354
    return-object v1

    .line 341
    :cond_3
    const v0, 0x7f040032

    goto :goto_0

    .line 344
    :cond_4
    iget-object v1, p0, Lcom/android/mms/ui/MessageListAdapter;->mInflater:Landroid/view/LayoutInflater;

    if-eqz v2, :cond_5

    .line 345
    if-ne v2, v4, :cond_6

    .line 346
    :cond_5
    const v0, 0x7f04002f

    .line 344
    :goto_2
    invoke-virtual {v1, v0, p3, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    goto :goto_1

    .line 346
    :cond_6
    const v0, 0x7f040030

    goto :goto_2
.end method

.method public notifyDataSetChanged()V
    .locals 1

    .prologue
    .line 312
    invoke-super {p0}, Landroid/widget/CursorAdapter;->notifyDataSetChanged()V

    .line 317
    iget-object v0, p0, Lcom/android/mms/ui/MessageListAdapter;->mMessageItemCache:Lcom/android/mms/ui/MessageListAdapter$MessageItemCache;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListAdapter$MessageItemCache;->evictAll()V

    .line 319
    iget-object v0, p0, Lcom/android/mms/ui/MessageListAdapter;->mOnDataSetChangedListener:Lcom/android/mms/ui/MessageListAdapter$OnDataSetChangedListener;

    if-eqz v0, :cond_0

    .line 320
    iget-object v0, p0, Lcom/android/mms/ui/MessageListAdapter;->mOnDataSetChangedListener:Lcom/android/mms/ui/MessageListAdapter$OnDataSetChangedListener;

    invoke-interface {v0, p0}, Lcom/android/mms/ui/MessageListAdapter$OnDataSetChangedListener;->onDataSetChanged(Lcom/android/mms/ui/MessageListAdapter;)V

    .line 322
    :cond_0
    return-void
.end method

.method protected onContentChanged()V
    .locals 1

    .prologue
    .line 326
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageListAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/mms/ui/MessageListAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v0

    invoke-interface {v0}, Landroid/database/Cursor;->isClosed()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 327
    iget-object v0, p0, Lcom/android/mms/ui/MessageListAdapter;->mOnDataSetChangedListener:Lcom/android/mms/ui/MessageListAdapter$OnDataSetChangedListener;

    if-eqz v0, :cond_0

    .line 328
    iget-object v0, p0, Lcom/android/mms/ui/MessageListAdapter;->mOnDataSetChangedListener:Lcom/android/mms/ui/MessageListAdapter$OnDataSetChangedListener;

    invoke-interface {v0, p0}, Lcom/android/mms/ui/MessageListAdapter$OnDataSetChangedListener;->onContentChanged(Lcom/android/mms/ui/MessageListAdapter;)V

    .line 331
    :cond_0
    return-void
.end method

.method public setIsGroupConversation(Z)V
    .locals 0

    .prologue
    .line 293
    iput-boolean p1, p0, Lcom/android/mms/ui/MessageListAdapter;->mIsGroupConversation:Z

    .line 294
    return-void
.end method

.method public setIsMsimIccCardActived(Z)V
    .locals 0

    .prologue
    .line 230
    iput-boolean p1, p0, Lcom/android/mms/ui/MessageListAdapter;->mIsMsimIccCardActived:Z

    .line 231
    return-void
.end method

.method public setMMSAudioPlayer(Lcom/android/mms/ui/ComposeMessageActivity$IMMSAudioPlayer;)V
    .locals 0

    .prologue
    .line 276
    iput-object p1, p0, Lcom/android/mms/ui/MessageListAdapter;->mMMSAudioPlayer:Lcom/android/mms/ui/ComposeMessageActivity$IMMSAudioPlayer;

    .line 277
    return-void
.end method

.method public setMsgListItemHandler(Landroid/os/Handler;)V
    .locals 0

    .prologue
    .line 289
    iput-object p1, p0, Lcom/android/mms/ui/MessageListAdapter;->mMsgListItemHandler:Landroid/os/Handler;

    .line 290
    return-void
.end method

.method public setOnDataSetChangedListener(Lcom/android/mms/ui/MessageListAdapter$OnDataSetChangedListener;)V
    .locals 0

    .prologue
    .line 285
    iput-object p1, p0, Lcom/android/mms/ui/MessageListAdapter;->mOnDataSetChangedListener:Lcom/android/mms/ui/MessageListAdapter$OnDataSetChangedListener;

    .line 286
    return-void
.end method

.method public setOnImageLoaded(Lcom/android/mms/ui/MessageListAdapter$OnImageLoaded;)V
    .locals 0

    .prologue
    .line 211
    iput-object p1, p0, Lcom/android/mms/ui/MessageListAdapter;->onImageLoadedCallback:Lcom/android/mms/ui/MessageListAdapter$OnImageLoaded;

    .line 212
    return-void
.end method

.method public setOnMessageBodyLoaded(Lcom/android/mms/ui/MessageListAdapter$OnMessageBodyLoaded;)V
    .locals 0

    .prologue
    .line 222
    iput-object p1, p0, Lcom/android/mms/ui/MessageListAdapter;->onMessageBodyLoadedCallback:Lcom/android/mms/ui/MessageListAdapter$OnMessageBodyLoaded;

    .line 223
    return-void
.end method

.method public setTextSize(F)V
    .locals 0

    .prologue
    .line 688
    iput p1, p0, Lcom/android/mms/ui/MessageListAdapter;->mTextSize:F

    .line 689
    return-void
.end method
