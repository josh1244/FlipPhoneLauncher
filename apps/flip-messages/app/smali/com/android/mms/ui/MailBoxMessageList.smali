.class public Lcom/android/mms/ui/MailBoxMessageList;
.super Landroid/app/ListActivity;
.source "MailBoxMessageList.java"

# interfaces
.implements Lcom/android/mms/ui/MailBoxMessageListAdapter$OnListContentChangedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/ui/MailBoxMessageList$1;,
        Lcom/android/mms/ui/MailBoxMessageList$2;,
        Lcom/android/mms/ui/MailBoxMessageList$BoxMsgListQueryHandler;,
        Lcom/android/mms/ui/MailBoxMessageList$DeleteMessagesListener;,
        Lcom/android/mms/ui/MailBoxMessageList$ModeCallback;
    }
.end annotation


# static fields
.field private static final SEARCH_URI:Landroid/net/Uri;


# instance fields
.field private mBoxSpinner:Landroid/widget/Spinner;

.field private mCountTextView:Landroid/widget/TextView;

.field private mCursor:Landroid/database/Cursor;

.field private final mCursorLock:Ljava/lang/Object;

.field private mHandler:Landroid/os/Handler;

.field private mHasLockedMessage:Z

.field private mIsInSearchMode:Z

.field private mIsPause:Z

.field private mListAdapter:Lcom/android/mms/ui/MailBoxMessageListAdapter;

.field private mListView:Landroid/widget/ListView;

.field private mMatchWhole:I

.field private mMessageTitle:Landroid/widget/TextView;

.field private mMmsWhereDelete:Ljava/lang/String;

.field private mModeCallback:Lcom/android/mms/ui/MailBoxMessageList$ModeCallback;

.field private mMultiChoiceMode:Z

.field private mQueryBoxType:I

.field private mQueryDone:Z

.field private mQueryHandler:Lcom/android/mms/ui/MailBoxMessageList$BoxMsgListQueryHandler;

.field private mQuerySlotType:I

.field private mQueryText:Ljava/lang/CharSequence;

.field mQueryTextListener:Landroid/widget/SearchView$OnQueryTextListener;

.field private mSearchDisplayStr:Ljava/lang/String;

.field private mSearchItem:Landroid/view/MenuItem;

.field private mSearchKeyStr:Ljava/lang/String;

.field private mSearchModePosition:I

.field private mSearchTitle:Ljava/lang/CharSequence;

.field private mSearchView:Landroid/widget/SearchView;

.field private mSlotSpinner:Landroid/widget/Spinner;

.field private mSmsWhereDelete:Ljava/lang/String;

.field private mSpinners:Landroid/view/View;

.field private mThreadId:J

.field private mThreadIds:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private resetSearchRunnable:Ljava/lang/Runnable;


# direct methods
.method static synthetic -get0(Lcom/android/mms/ui/MailBoxMessageList;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mCountTextView:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/mms/ui/MailBoxMessageList;)Landroid/database/Cursor;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mCursor:Landroid/database/Cursor;

    return-object v0
.end method

.method static synthetic -get10(Lcom/android/mms/ui/MailBoxMessageList;)Landroid/widget/Spinner;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSlotSpinner:Landroid/widget/Spinner;

    return-object v0
.end method

.method static synthetic -get11(Lcom/android/mms/ui/MailBoxMessageList;)Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSpinners:Landroid/view/View;

    return-object v0
.end method

.method static synthetic -get2(Lcom/android/mms/ui/MailBoxMessageList;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mCursorLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic -get3(Lcom/android/mms/ui/MailBoxMessageList;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mIsInSearchMode:Z

    return v0
.end method

.method static synthetic -get4(Lcom/android/mms/ui/MailBoxMessageList;)Lcom/android/mms/ui/MailBoxMessageListAdapter;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mListAdapter:Lcom/android/mms/ui/MailBoxMessageListAdapter;

    return-object v0
.end method

.method static synthetic -get5(Lcom/android/mms/ui/MailBoxMessageList;)Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mListView:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic -get6(Lcom/android/mms/ui/MailBoxMessageList;)I
    .locals 1

    iget v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQueryBoxType:I

    return v0
.end method

.method static synthetic -get7(Lcom/android/mms/ui/MailBoxMessageList;)I
    .locals 1

    iget v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQuerySlotType:I

    return v0
.end method

.method static synthetic -get8(Lcom/android/mms/ui/MailBoxMessageList;)Landroid/view/MenuItem;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchItem:Landroid/view/MenuItem;

    return-object v0
.end method

.method static synthetic -get9(Lcom/android/mms/ui/MailBoxMessageList;)Landroid/widget/SearchView;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchView:Landroid/widget/SearchView;

    return-object v0
.end method

.method static synthetic -set0(Lcom/android/mms/ui/MailBoxMessageList;Landroid/database/Cursor;)Landroid/database/Cursor;
    .locals 0

    iput-object p1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mCursor:Landroid/database/Cursor;

    return-object p1
.end method

.method static synthetic -set1(Lcom/android/mms/ui/MailBoxMessageList;Lcom/android/mms/ui/MailBoxMessageListAdapter;)Lcom/android/mms/ui/MailBoxMessageListAdapter;
    .locals 0

    iput-object p1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mListAdapter:Lcom/android/mms/ui/MailBoxMessageListAdapter;

    return-object p1
.end method

.method static synthetic -set2(Lcom/android/mms/ui/MailBoxMessageList;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mMultiChoiceMode:Z

    return p1
.end method

.method static synthetic -set3(Lcom/android/mms/ui/MailBoxMessageList;I)I
    .locals 0

    iput p1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQueryBoxType:I

    return p1
.end method

.method static synthetic -set4(Lcom/android/mms/ui/MailBoxMessageList;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQueryDone:Z

    return p1
.end method

.method static synthetic -set5(Lcom/android/mms/ui/MailBoxMessageList;I)I
    .locals 0

    iput p1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQuerySlotType:I

    return p1
.end method

.method static synthetic -wrap0(Lcom/android/mms/ui/MailBoxMessageList;Landroid/database/Cursor;)Z
    .locals 1

    invoke-direct {p0, p1}, Lcom/android/mms/ui/MailBoxMessageList;->needShowCountNum(Landroid/database/Cursor;)Z

    move-result v0

    return v0
.end method

.method static synthetic -wrap1(Lcom/android/mms/ui/MailBoxMessageList;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/MailBoxMessageList;->confirmDeleteMessages()V

    return-void
.end method

.method static synthetic -wrap2(Lcom/android/mms/ui/MailBoxMessageList;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/MailBoxMessageList;->deleteMessages(Z)V

    return-void
.end method

.method static synthetic -wrap3(Lcom/android/mms/ui/MailBoxMessageList;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/MailBoxMessageList;->resetSearchView()V

    return-void
.end method

.method static synthetic -wrap4(Lcom/android/mms/ui/MailBoxMessageList;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/MailBoxMessageList;->setMessageTitle(I)V

    return-void
.end method

.method static synthetic -wrap5(Lcom/android/mms/ui/MailBoxMessageList;Landroid/database/Cursor;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/MailBoxMessageList;->showMessageCount(Landroid/database/Cursor;)V

    return-void
.end method

.method static synthetic -wrap6(Lcom/android/mms/ui/MailBoxMessageList;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/MailBoxMessageList;->startAsyncQuery()V

    return-void
.end method

.method static synthetic -wrap7(Lcom/android/mms/ui/MailBoxMessageList;Landroid/net/Uri;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/mms/ui/MailBoxMessageList;->startDownloadAttachment(Landroid/net/Uri;I)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 124
    const-string/jumbo v0, "content://mms-sms/search-message"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/android/mms/ui/MailBoxMessageList;->SEARCH_URI:Landroid/net/Uri;

    .line 120
    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .prologue
    const/4 v0, 0x1

    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 120
    invoke-direct {p0}, Landroid/app/ListActivity;-><init>()V

    .line 155
    iput-boolean v1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mIsPause:Z

    .line 156
    iput-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQueryDone:Z

    .line 157
    iput v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQueryBoxType:I

    .line 158
    iput v1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQuerySlotType:I

    .line 161
    const-string/jumbo v0, ""

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSmsWhereDelete:Ljava/lang/String;

    .line 162
    const-string/jumbo v0, ""

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mMmsWhereDelete:Ljava/lang/String;

    .line 163
    iput-boolean v1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mHasLockedMessage:Z

    .line 164
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mThreadIds:Ljava/util/ArrayList;

    .line 166
    iput-object v2, p0, Lcom/android/mms/ui/MailBoxMessageList;->mListAdapter:Lcom/android/mms/ui/MailBoxMessageListAdapter;

    .line 168
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mCursorLock:Ljava/lang/Object;

    .line 173
    iput-object v2, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSlotSpinner:Landroid/widget/Spinner;

    .line 175
    iput-object v2, p0, Lcom/android/mms/ui/MailBoxMessageList;->mModeCallback:Lcom/android/mms/ui/MailBoxMessageList$ModeCallback;

    .line 177
    iput-boolean v1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mMultiChoiceMode:Z

    .line 186
    iput v1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchModePosition:I

    .line 187
    const-string/jumbo v0, ""

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchKeyStr:Ljava/lang/String;

    .line 188
    const-string/jumbo v0, ""

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchDisplayStr:Ljava/lang/String;

    .line 189
    iput v1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mMatchWhole:I

    .line 564
    new-instance v0, Lcom/android/mms/ui/MailBoxMessageList$1;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/MailBoxMessageList$1;-><init>(Lcom/android/mms/ui/MailBoxMessageList;)V

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->resetSearchRunnable:Ljava/lang/Runnable;

    .line 667
    new-instance v0, Lcom/android/mms/ui/MailBoxMessageList$2;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/MailBoxMessageList$2;-><init>(Lcom/android/mms/ui/MailBoxMessageList;)V

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQueryTextListener:Landroid/widget/SearchView$OnQueryTextListener;

    .line 120
    return-void
.end method

.method private calcuteSelect()V
    .locals 13

    .prologue
    const/4 v12, 0x2

    const/4 v0, 0x0

    const/4 v2, 0x1

    .line 910
    iget-object v1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mListAdapter:Lcom/android/mms/ui/MailBoxMessageListAdapter;

    invoke-virtual {v1}, Lcom/android/mms/ui/MailBoxMessageListAdapter;->getCount()I

    move-result v1

    .line 911
    iget-object v3, p0, Lcom/android/mms/ui/MailBoxMessageList;->mListView:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getCheckedItemPositions()Landroid/util/SparseBooleanArray;

    move-result-object v6

    .line 912
    invoke-virtual {v6}, Landroid/util/SparseBooleanArray;->size()I

    move-result v7

    .line 914
    if-eqz v1, :cond_0

    if-nez v7, :cond_1

    .line 915
    :cond_0
    return-void

    .line 917
    :cond_1
    const-string/jumbo v4, ""

    .line 918
    const-string/jumbo v3, ""

    .line 919
    iget-object v1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mThreadIds:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    move v5, v0

    move v1, v0

    .line 922
    :goto_0
    if-ge v5, v7, :cond_8

    .line 923
    invoke-virtual {v6, v5}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v0

    .line 925
    iget-object v8, p0, Lcom/android/mms/ui/MailBoxMessageList;->mListView:Landroid/widget/ListView;

    invoke-virtual {v8, v0}, Landroid/widget/ListView;->isItemChecked(I)Z

    move-result v8

    if-nez v8, :cond_2

    .line 922
    :goto_1
    add-int/lit8 v0, v5, 0x1

    move v5, v0

    goto :goto_0

    .line 928
    :cond_2
    iget-object v8, p0, Lcom/android/mms/ui/MailBoxMessageList;->mListAdapter:Lcom/android/mms/ui/MailBoxMessageListAdapter;

    invoke-virtual {v8, v0}, Lcom/android/mms/ui/MailBoxMessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/database/Cursor;

    .line 929
    if-nez v0, :cond_3

    .line 930
    return-void

    .line 933
    :cond_3
    const-string/jumbo v8, "sms"

    .line 935
    const/4 v8, 0x0

    :try_start_0
    invoke-interface {v0, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v8

    .line 939
    const-string/jumbo v9, "sms"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    .line 940
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 941
    const/16 v9, 0xb

    invoke-interface {v0, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    .line 942
    if-ne v9, v2, :cond_4

    move v1, v2

    .line 945
    :cond_4
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string/jumbo v8, ","

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 946
    iget-object v8, p0, Lcom/android/mms/ui/MailBoxMessageList;->mThreadIds:Ljava/util/ArrayList;

    invoke-interface {v0, v12}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 955
    :cond_5
    :goto_2
    invoke-interface {v0, v12}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    iput-wide v8, p0, Lcom/android/mms/ui/MailBoxMessageList;->mThreadId:J

    goto :goto_1

    .line 936
    :catch_0
    move-exception v0

    goto :goto_1

    .line 947
    :cond_6
    const-string/jumbo v9, "mms"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 948
    const/16 v8, 0x17

    invoke-interface {v0, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    .line 949
    if-ne v8, v2, :cond_7

    move v1, v2

    .line 952
    :cond_7
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 953
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string/jumbo v8, ","

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    .line 957
    :cond_8
    iput-object v4, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSmsWhereDelete:Ljava/lang/String;

    .line 958
    iput-object v3, p0, Lcom/android/mms/ui/MailBoxMessageList;->mMmsWhereDelete:Ljava/lang/String;

    .line 959
    iput-boolean v1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mHasLockedMessage:Z

    .line 960
    return-void
.end method

.method private confirmDeleteDialog(Lcom/android/mms/ui/MailBoxMessageList$DeleteMessagesListener;Z)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 826
    const v0, 0x7f040018

    invoke-static {p0, v0, v3}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 827
    const v0, 0x7f0f008a

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 828
    const v2, 0x7f0a01cd

    invoke-virtual {p0, v2}, Lcom/android/mms/ui/MailBoxMessageList;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 829
    const v0, 0x7f0f008b

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 830
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 831
    iget-boolean v2, p0, Lcom/android/mms/ui/MailBoxMessageList;->mHasLockedMessage:Z

    if-nez v2, :cond_0

    .line 832
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 842
    :goto_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 843
    const v2, 0x7f0a00d8

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 844
    const v2, 0x1010355

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setIconAttribute(I)Landroid/app/AlertDialog$Builder;

    .line 845
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 846
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 847
    const v1, 0x7f0a0099

    invoke-virtual {v0, v1, p1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 848
    const v1, 0x7f0a009a

    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 849
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 850
    return-void

    .line 834
    :cond_0
    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v2

    invoke-virtual {p1, v2}, Lcom/android/mms/ui/MailBoxMessageList$DeleteMessagesListener;->setDeleteLockedMessage(Z)V

    .line 835
    new-instance v2, Lcom/android/mms/ui/MailBoxMessageList$7;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/mms/ui/MailBoxMessageList$7;-><init>(Lcom/android/mms/ui/MailBoxMessageList;Lcom/android/mms/ui/MailBoxMessageList$DeleteMessagesListener;Landroid/widget/CheckBox;)V

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0
.end method

.method private confirmDeleteMessages()V
    .locals 2

    .prologue
    .line 807
    invoke-direct {p0}, Lcom/android/mms/ui/MailBoxMessageList;->calcuteSelect()V

    .line 808
    new-instance v0, Lcom/android/mms/ui/MailBoxMessageList$DeleteMessagesListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/mms/ui/MailBoxMessageList$DeleteMessagesListener;-><init>(Lcom/android/mms/ui/MailBoxMessageList;Lcom/android/mms/ui/MailBoxMessageList$DeleteMessagesListener;)V

    .line 809
    iget-boolean v1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mHasLockedMessage:Z

    invoke-direct {p0, v0, v1}, Lcom/android/mms/ui/MailBoxMessageList;->confirmDeleteDialog(Lcom/android/mms/ui/MailBoxMessageList$DeleteMessagesListener;Z)V

    .line 810
    return-void
.end method

.method private deleteMessages(Z)V
    .locals 9

    .prologue
    const v8, 0x7f0a01c6

    const/4 v7, 0x3

    const/4 v6, 0x1

    const/4 v5, 0x0

    const/4 v4, 0x0

    .line 854
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSmsWhereDelete:Ljava/lang/String;

    .line 855
    iget-object v1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mMmsWhereDelete:Ljava/lang/String;

    .line 857
    iget-object v2, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSmsWhereDelete:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 858
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 859
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "_id in ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 860
    if-nez p1, :cond_0

    .line 861
    if-nez v0, :cond_7

    const-string/jumbo v0, " locked=0 "

    .line 867
    :cond_0
    :goto_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 868
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 869
    const-string/jumbo v3, "content://sms"

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 868
    invoke-static {p0, v2, v3, v0, v5}, Landroid/database/sqlite/SqliteWrapper;->delete(Landroid/content/Context;Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    .line 870
    if-lez v0, :cond_2

    .line 871
    iget v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQueryBoxType:I

    if-ne v0, v7, :cond_1

    .line 872
    invoke-direct {p0}, Lcom/android/mms/ui/MailBoxMessageList;->updateDraftCache()V

    .line 874
    :cond_1
    invoke-virtual {p0, v8}, Lcom/android/mms/ui/MailBoxMessageList;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 880
    :cond_2
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 881
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v1, v4, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 882
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "_id in ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 883
    if-nez p1, :cond_3

    .line 884
    if-nez v0, :cond_8

    const-string/jumbo v0, " locked=0 "

    .line 890
    :cond_3
    :goto_1
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 891
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 892
    const-string/jumbo v2, "content://mms"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 891
    invoke-static {p0, v1, v2, v0, v5}, Landroid/database/sqlite/SqliteWrapper;->delete(Landroid/content/Context;Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    .line 893
    if-lez v0, :cond_5

    .line 894
    iget v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQueryBoxType:I

    if-ne v0, v7, :cond_4

    .line 895
    invoke-direct {p0}, Lcom/android/mms/ui/MailBoxMessageList;->updateDraftCache()V

    .line 897
    :cond_4
    invoke-virtual {p0, v8}, Lcom/android/mms/ui/MailBoxMessageList;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 902
    :cond_5
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/mms/widget/MmsWidgetProvider;->notifyDatasetChanged(Landroid/content/Context;)V

    .line 903
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mThreadIds:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_6

    .line 904
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mThreadIds:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/android/mms/data/Conversation;->updateThreads(Ljava/util/ArrayList;)V

    .line 905
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mThreadIds:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 907
    :cond_6
    return-void

    .line 861
    :cond_7
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 862
    const-string/jumbo v2, " AND locked=0 "

    .line 861
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 884
    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 885
    const-string/jumbo v1, " AND locked=0 "

    .line 884
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1
.end method

.method private getSelectBoxIndex(I)I
    .locals 1

    .prologue
    .line 444
    const/4 v0, 0x4

    if-le p1, v0, :cond_0

    .line 445
    const/4 v0, 0x3

    return v0

    .line 447
    :cond_0
    add-int/lit8 v0, p1, -0x1

    return v0
.end method

.method private getUnReadMessageCount(Landroid/database/Cursor;)I
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 643
    :cond_0
    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 644
    const/16 v1, 0x8

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-eqz v1, :cond_1

    .line 645
    const/16 v1, 0x11

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-nez v1, :cond_0

    .line 646
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 649
    :cond_2
    return v0
.end method

.method private handleIntent(Landroid/content/Intent;)V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 388
    const-string/jumbo v0, "is_search"

    invoke-virtual {p1, v0, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mIsInSearchMode:Z

    .line 389
    iget-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mIsInSearchMode:Z

    if-eqz v0, :cond_0

    .line 390
    const-string/jumbo v0, "title"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchTitle:Ljava/lang/CharSequence;

    .line 391
    const-string/jumbo v0, "mode_position"

    invoke-virtual {p1, v0, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchModePosition:I

    .line 393
    const-string/jumbo v0, "key_str"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchKeyStr:Ljava/lang/String;

    .line 394
    const-string/jumbo v0, "display_str"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchDisplayStr:Ljava/lang/String;

    .line 395
    const-string/jumbo v0, "match_whole"

    invoke-virtual {p1, v0, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mMatchWhole:I

    .line 404
    :goto_0
    iget-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mIsInSearchMode:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchTitle:Ljava/lang/CharSequence;

    if-eqz v0, :cond_1

    .line 405
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mMessageTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchTitle:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 406
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSpinners:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 416
    :goto_1
    invoke-static {p1, p0}, Lcom/android/mms/ui/MessageUtils;->cancelFailedToDeliverNotification(Landroid/content/Intent;Landroid/content/Context;)Z

    .line 417
    invoke-static {p1, p0}, Lcom/android/mms/ui/MessageUtils;->cancelFailedDownloadNotification(Landroid/content/Intent;Landroid/content/Context;)Z

    .line 419
    invoke-static {p0}, Lcom/android/mms/data/Conversation;->markAllConversationsAsSeen(Landroid/content/Context;)V

    .line 420
    return-void

    .line 398
    :cond_0
    const-string/jumbo v0, "mailbox_id"

    .line 399
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 400
    const-string/jumbo v2, "box_spinner_type"

    const/4 v3, 0x1

    .line 399
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 398
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQueryBoxType:I

    .line 401
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mBoxSpinner:Landroid/widget/Spinner;

    iget v1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQueryBoxType:I

    invoke-direct {p0, v1}, Lcom/android/mms/ui/MailBoxMessageList;->getSelectBoxIndex(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_0

    .line 408
    :cond_1
    iget v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQueryBoxType:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    .line 409
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSlotSpinner:Landroid/widget/Spinner;

    invoke-virtual {v0, v4}, Landroid/widget/Spinner;->setSelection(I)V

    .line 410
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSlotSpinner:Landroid/widget/Spinner;

    invoke-virtual {v0, v4}, Landroid/widget/Spinner;->setEnabled(Z)V

    .line 412
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mListView:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mModeCallback:Lcom/android/mms/ui/MailBoxMessageList$ModeCallback;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setMultiChoiceModeListener(Landroid/widget/AbsListView$MultiChoiceModeListener;)V

    goto :goto_1
.end method

.method private initSpinner()V
    .locals 4

    .prologue
    .line 451
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 452
    const v0, 0x7f0f00bc

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MailBoxMessageList;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mBoxSpinner:Landroid/widget/Spinner;

    .line 453
    const v0, 0x7f0f00bd

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MailBoxMessageList;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSlotSpinner:Landroid/widget/Spinner;

    .line 454
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mBoxSpinner:Landroid/widget/Spinner;

    new-instance v2, Lcom/android/mms/ui/MailBoxMessageList$5;

    invoke-direct {v2, p0, v1}, Lcom/android/mms/ui/MailBoxMessageList$5;-><init>(Lcom/android/mms/ui/MailBoxMessageList;Landroid/content/SharedPreferences;)V

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 483
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMsimIccCardActive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 484
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSlotSpinner:Landroid/widget/Spinner;

    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a01dc

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    .line 486
    const v0, 0x7f060003

    const v2, 0x1090008

    .line 485
    invoke-static {p0, v0, v2}, Landroid/widget/ArrayAdapter;->createFromResource(Landroid/content/Context;II)Landroid/widget/ArrayAdapter;

    move-result-object v0

    .line 487
    const v2, 0x7f040056

    invoke-virtual {v0, v2}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 488
    iget-object v2, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSlotSpinner:Landroid/widget/Spinner;

    invoke-virtual {v2, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 489
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSlotSpinner:Landroid/widget/Spinner;

    const-string/jumbo v2, "slot_spinner_type"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 490
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSlotSpinner:Landroid/widget/Spinner;

    new-instance v2, Lcom/android/mms/ui/MailBoxMessageList$6;

    invoke-direct {v2, p0, v1}, Lcom/android/mms/ui/MailBoxMessageList$6;-><init>(Lcom/android/mms/ui/MailBoxMessageList;Landroid/content/SharedPreferences;)V

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 516
    :goto_0
    return-void

    .line 513
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSlotSpinner:Landroid/widget/Spinner;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setVisibility(I)V

    goto :goto_0
.end method

.method private markAsRead(Landroid/net/Uri;)V
    .locals 2

    .prologue
    .line 369
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/android/mms/ui/MailBoxMessageList$4;

    invoke-direct {v1, p0, p1}, Lcom/android/mms/ui/MailBoxMessageList$4;-><init>(Lcom/android/mms/ui/MailBoxMessageList;Landroid/net/Uri;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 385
    return-void
.end method

.method private needShowCountNum(Landroid/database/Cursor;)Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 653
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v1

    if-lez v1, :cond_0

    iget-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mIsInSearchMode:Z

    xor-int/lit8 v0, v0, 0x1

    :cond_0
    return v0
.end method

.method private resetSearchView()V
    .locals 4

    .prologue
    .line 560
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/mms/ui/MailBoxMessageList;->resetSearchRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 561
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/mms/ui/MailBoxMessageList;->resetSearchRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 562
    return-void
.end method

.method private setMessageTitle(I)V
    .locals 7

    .prologue
    const v6, 0x7f0c0002

    const/4 v2, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 657
    if-lez p1, :cond_0

    .line 658
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mMessageTitle:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    .line 659
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    .line 660
    iget-object v3, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchDisplayStr:Ljava/lang/String;

    aput-object v3, v2, v5

    .line 658
    invoke-virtual {v1, v6, p1, v2}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 665
    :goto_0
    return-void

    .line 662
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mMessageTitle:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    .line 663
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    iget-object v3, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchDisplayStr:Ljava/lang/String;

    aput-object v3, v2, v5

    .line 662
    invoke-virtual {v1, v6, v4, v2}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method private setupActionBar()V
    .locals 6

    .prologue
    const/16 v5, 0x10

    const/4 v4, -0x2

    .line 993
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    .line 995
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 996
    const v2, 0x7f040028

    const/4 v3, 0x0

    .line 995
    invoke-virtual {v0, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 997
    invoke-virtual {v1, v5, v5}, Landroid/app/ActionBar;->setDisplayOptions(II)V

    .line 998
    new-instance v2, Landroid/app/ActionBar$LayoutParams;

    .line 999
    const/16 v3, 0x15

    .line 998
    invoke-direct {v2, v4, v4, v3}, Landroid/app/ActionBar$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v0, v2}, Landroid/app/ActionBar;->setCustomView(Landroid/view/View;Landroid/app/ActionBar$LayoutParams;)V

    .line 1001
    const v1, 0x7f0f00ba

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mCountTextView:Landroid/widget/TextView;

    .line 1002
    const v1, 0x7f0f00b9

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mMessageTitle:Landroid/widget/TextView;

    .line 1003
    return-void
.end method

.method private showDownloadDialog(Landroid/net/Uri;I)V
    .locals 3

    .prologue
    .line 338
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 339
    const v1, 0x7f0a0029

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 340
    const v1, 0x1010355

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setIconAttribute(I)Landroid/app/AlertDialog$Builder;

    .line 341
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 342
    const v1, 0x7f0a0206

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 343
    new-instance v1, Lcom/android/mms/ui/MailBoxMessageList$3;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/mms/ui/MailBoxMessageList$3;-><init>(Lcom/android/mms/ui/MailBoxMessageList;Landroid/net/Uri;I)V

    const v2, 0x7f0a0099

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 349
    const v1, 0x7f0a009a

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 350
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 351
    return-void
.end method

.method private showMessageCount(Landroid/database/Cursor;)V
    .locals 3

    .prologue
    .line 572
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mCountTextView:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 573
    iget v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQueryBoxType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 574
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mCountTextView:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 575
    invoke-direct {p0, p1}, Lcom/android/mms/ui/MailBoxMessageList;->getUnReadMessageCount(Landroid/database/Cursor;)I

    move-result v2

    .line 574
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 576
    const-string/jumbo v2, "/"

    .line 574
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 576
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v2

    .line 574
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 580
    :goto_0
    return-void

    .line 578
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mCountTextView:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method private startAsyncQuery()V
    .locals 11

    .prologue
    const/4 v10, 0x1

    const/4 v5, 0x0

    const/4 v9, 0x0

    .line 520
    :try_start_0
    iget-object v8, p0, Lcom/android/mms/ui/MailBoxMessageList;->mCursorLock:Ljava/lang/Object;

    monitor-enter v8
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 521
    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MailBoxMessageList;->setProgressBarIndeterminateVisibility(Z)V

    .line 525
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQueryDone:Z

    .line 527
    iget v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQuerySlotType:I

    if-ne v0, v10, :cond_1

    .line 528
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/android/mmswrapper/SubscriptionManagerWrapper;->getSubId(I)[I

    move-result-object v0

    const/4 v1, 0x0

    aget v0, v0, v1

    .line 529
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "sub_id = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 534
    :cond_0
    :goto_0
    iget-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mIsInSearchMode:Z

    if-eqz v0, :cond_2

    .line 535
    sget-object v0, Lcom/android/mms/ui/MailBoxMessageList;->SEARCH_URI:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    .line 536
    const-string/jumbo v1, "search_mode"

    iget v2, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchModePosition:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 535
    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    .line 537
    const-string/jumbo v1, "key_str"

    iget-object v2, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchKeyStr:Ljava/lang/String;

    .line 535
    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    .line 538
    const-string/jumbo v1, "match_whole"

    .line 539
    iget v2, p0, Lcom/android/mms/ui/MailBoxMessageList;->mMatchWhole:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 535
    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v3

    .line 541
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQueryHandler:Lcom/android/mms/ui/MailBoxMessageList$BoxMsgListQueryHandler;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v1, 0x232a

    .line 542
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 541
    invoke-virtual/range {v0 .. v7}, Lcom/android/mms/ui/MailBoxMessageList$BoxMsgListQueryHandler;->startQuery(ILjava/lang/Object;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    :try_start_2
    monitor-exit v8
    :try_end_2
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_2 .. :try_end_2} :catch_0

    .line 557
    :goto_2
    return-void

    .line 530
    :cond_1
    :try_start_3
    iget v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQuerySlotType:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 531
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/android/mmswrapper/SubscriptionManagerWrapper;->getSubId(I)[I

    move-result-object v0

    const/4 v1, 0x0

    aget v0, v0, v1

    .line 532
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "sub_id = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    .line 544
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "content://mms-sms/mailbox/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQueryBoxType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 546
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQueryHandler:Lcom/android/mms/ui/MailBoxMessageList$BoxMsgListQueryHandler;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 547
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 548
    sget-object v4, Lcom/android/mms/ui/MessageListAdapter;->MAILBOX_PROJECTION:[Ljava/lang/String;

    .line 549
    const-string/jumbo v7, "normalized_date DESC"

    .line 546
    const/16 v1, 0x2329

    .line 549
    const/4 v6, 0x0

    .line 546
    invoke-virtual/range {v0 .. v7}, Lcom/android/mms/ui/MailBoxMessageList$BoxMsgListQueryHandler;->startQuery(ILjava/lang/Object;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    .line 520
    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit v8

    throw v0
    :try_end_4
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_4 .. :try_end_4} :catch_0

    .line 552
    :catch_0
    move-exception v0

    .line 553
    iput-boolean v10, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQueryDone:Z

    .line 554
    invoke-static {p0, v0}, Landroid/database/sqlite/SqliteWrapper;->checkSQLiteException(Landroid/content/Context;Landroid/database/sqlite/SQLiteException;)V

    .line 555
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mListView:Landroid/widget/ListView;

    invoke-virtual {v0, v9}, Landroid/widget/ListView;->setVisibility(I)V

    goto :goto_2
.end method

.method private startDownloadAttachment(Landroid/net/Uri;I)V
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 354
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/transaction/TransactionService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 355
    const-string/jumbo v1, "uri"

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 356
    const-string/jumbo v1, "type"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 358
    const-string/jumbo v1, "sub_id"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 359
    const-string/jumbo v1, "origin_sub_id"

    .line 360
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v2

    .line 359
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 361
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MailBoxMessageList;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 363
    invoke-static {}, Lcom/android/mms/util/DownloadManager;->getInstance()Lcom/android/mms/util/DownloadManager;

    move-result-object v0

    const/16 v1, 0x83

    invoke-virtual {v0, p1, v1}, Lcom/android/mms/util/DownloadManager;->markState(Landroid/net/Uri;I)V

    .line 364
    const v0, 0x7f0a002a

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MailBoxMessageList;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 366
    return-void
.end method

.method private updateDraftCache()V
    .locals 4

    .prologue
    .line 963
    iget-wide v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mThreadId:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    .line 964
    return-void

    .line 965
    :cond_0
    invoke-static {}, Lcom/android/mms/util/DraftCache;->getInstance()Lcom/android/mms/util/DraftCache;

    move-result-object v0

    iget-wide v2, p0, Lcom/android/mms/ui/MailBoxMessageList;->mThreadId:J

    const/4 v1, 0x0

    invoke-virtual {v0, v2, v3, v1}, Lcom/android/mms/util/DraftCache;->setDraftState(JZ)V

    .line 966
    return-void
.end method


# virtual methods
.method public checkAll()V
    .locals 4

    .prologue
    .line 975
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getCount()I

    move-result v1

    .line 976
    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_0

    .line 977
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->getListView()Landroid/widget/ListView;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v0, v3}, Landroid/widget/ListView;->setItemChecked(IZ)V

    .line 976
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 979
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mListAdapter:Lcom/android/mms/ui/MailBoxMessageListAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/MailBoxMessageListAdapter;->notifyDataSetChanged()V

    .line 980
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .prologue
    .line 244
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->closeContextMenu()V

    .line 245
    invoke-super {p0, p1}, Landroid/app/ListActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 246
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .prologue
    .line 194
    invoke-super {p0, p1}, Landroid/app/ListActivity;->onCreate(Landroid/os/Bundle;)V

    .line 195
    invoke-static {p0}, Lcom/android/mms/ui/MessageUtils;->checkPermissionsIfNeeded(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 196
    return-void

    .line 198
    :cond_0
    new-instance v0, Lcom/android/mms/ui/MailBoxMessageList$BoxMsgListQueryHandler;

    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/mms/ui/MailBoxMessageList$BoxMsgListQueryHandler;-><init>(Lcom/android/mms/ui/MailBoxMessageList;Landroid/content/ContentResolver;)V

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQueryHandler:Lcom/android/mms/ui/MailBoxMessageList$BoxMsgListQueryHandler;

    .line 199
    const v0, 0x7f040029

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MailBoxMessageList;->setContentView(I)V

    .line 200
    const v0, 0x7f0f00bb

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MailBoxMessageList;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSpinners:Landroid/view/View;

    .line 201
    invoke-direct {p0}, Lcom/android/mms/ui/MailBoxMessageList;->initSpinner()V

    .line 203
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->getListView()Landroid/widget/ListView;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mListView:Landroid/widget/ListView;

    .line 204
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->getListView()Landroid/widget/ListView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setItemsCanFocus(Z)V

    .line 205
    new-instance v0, Lcom/android/mms/ui/MailBoxMessageList$ModeCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/mms/ui/MailBoxMessageList$ModeCallback;-><init>(Lcom/android/mms/ui/MailBoxMessageList;Lcom/android/mms/ui/MailBoxMessageList$ModeCallback;)V

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mModeCallback:Lcom/android/mms/ui/MailBoxMessageList$ModeCallback;

    .line 206
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    .line 207
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 208
    invoke-direct {p0}, Lcom/android/mms/ui/MailBoxMessageList;->setupActionBar()V

    .line 210
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mHandler:Landroid/os/Handler;

    .line 211
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/mms/ui/MailBoxMessageList;->handleIntent(Landroid/content/Intent;)V

    .line 212
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 686
    iget-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mIsInSearchMode:Z

    if-eqz v0, :cond_0

    .line 687
    return v2

    .line 690
    :cond_0
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0e0001

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 691
    const v0, 0x7f0f017a

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchItem:Landroid/view/MenuItem;

    .line 692
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchItem:Landroid/view/MenuItem;

    invoke-interface {v0}, Landroid/view/MenuItem;->getActionView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SearchView;

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchView:Landroid/widget/SearchView;

    .line 693
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchView:Landroid/widget/SearchView;

    if-eqz v0, :cond_1

    .line 694
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchView:Landroid/widget/SearchView;

    iget-object v1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQueryTextListener:Landroid/widget/SearchView$OnQueryTextListener;

    invoke-virtual {v0, v1}, Landroid/widget/SearchView;->setOnQueryTextListener(Landroid/widget/SearchView$OnQueryTextListener;)V

    .line 695
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchView:Landroid/widget/SearchView;

    const v1, 0x7f0a015a

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/MailBoxMessageList;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/SearchView;->setQueryHint(Ljava/lang/CharSequence;)V

    .line 696
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchView:Landroid/widget/SearchView;

    invoke-virtual {v0, v2}, Landroid/widget/SearchView;->setIconifiedByDefault(Z)V

    .line 697
    const-string/jumbo v0, "search"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MailBoxMessageList;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/SearchManager;

    .line 699
    if-eqz v0, :cond_1

    .line 700
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/SearchManager;->getSearchableInfo(Landroid/content/ComponentName;)Landroid/app/SearchableInfo;

    move-result-object v0

    .line 701
    iget-object v1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchView:Landroid/widget/SearchView;

    invoke-virtual {v1, v0}, Landroid/widget/SearchView;->setSearchableInfo(Landroid/app/SearchableInfo;)V

    .line 704
    :cond_1
    const v0, 0x7f0f017d

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 705
    if-eqz v0, :cond_2

    .line 706
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 709
    :cond_2
    return v2
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 777
    invoke-super {p0}, Landroid/app/ListActivity;->onDestroy()V

    .line 779
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mHasLockedMessage:Z

    .line 780
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mIsPause:Z

    .line 781
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_0

    .line 782
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 784
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mListAdapter:Lcom/android/mms/ui/MailBoxMessageListAdapter;

    if-eqz v0, :cond_1

    .line 785
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mListAdapter:Lcom/android/mms/ui/MailBoxMessageListAdapter;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MailBoxMessageListAdapter;->changeCursor(Landroid/database/Cursor;)V

    .line 787
    :cond_1
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->removeDialogs()V

    .line 788
    invoke-static {}, Lcom/android/mms/data/Contact;->clearListener()V

    .line 789
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    .prologue
    .line 793
    const/16 v0, 0x54

    if-ne p1, v0, :cond_2

    iget-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mMultiChoiceMode:Z

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_2

    .line 794
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080011

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 795
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/SearchActivityExtend;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 796
    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lcom/android/mms/ui/MailBoxMessageList;->startActivityIfNeeded(Landroid/content/Intent;I)Z

    .line 800
    :cond_0
    :goto_0
    const/4 v0, 0x1

    return v0

    .line 797
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchView:Landroid/widget/SearchView;

    if-eqz v0, :cond_0

    .line 798
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchView:Landroid/widget/SearchView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/SearchView;->setIconified(Z)V

    goto :goto_0

    .line 803
    :cond_2
    invoke-super {p0, p1, p2}, Landroid/app/ListActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0
.end method

.method public onListContentChanged()V
    .locals 1

    .prologue
    .line 969
    iget-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mIsPause:Z

    if-nez v0, :cond_0

    .line 970
    invoke-direct {p0}, Lcom/android/mms/ui/MailBoxMessageList;->startAsyncQuery()V

    .line 972
    :cond_0
    return-void
.end method

.method public onListItemClick(Landroid/widget/ListView;Landroid/view/View;IJ)V
    .locals 9

    .prologue
    .line 250
    iget-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQueryDone:Z

    if-nez v0, :cond_0

    .line 251
    return-void

    .line 253
    :cond_0
    invoke-virtual {p1}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    invoke-interface {v0, p3}, Landroid/widget/ListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/database/Cursor;

    .line 254
    if-nez v0, :cond_1

    .line 255
    return-void

    .line 259
    :cond_1
    const/4 v1, 0x0

    :try_start_0
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 260
    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    .line 261
    const/4 v1, 0x2

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 262
    const-string/jumbo v1, "sms"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 263
    const/16 v1, 0x9

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_2

    const/4 v1, 0x1

    move v2, v1

    .line 264
    :goto_0
    const-string/jumbo v1, "mms"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 265
    const/16 v1, 0x13

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 266
    const/4 v8, 0x3

    .line 265
    if-ne v1, v8, :cond_4

    const/4 v1, 0x1

    .line 264
    :goto_1
    or-int/2addr v1, v2

    .line 269
    if-eqz v1, :cond_6

    .line 270
    invoke-static {p0, v6, v7}, Lcom/android/mms/ui/ComposeMessageActivity;->createIntent(Landroid/content/Context;J)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MailBoxMessageList;->startActivity(Landroid/content/Intent;)V

    .line 271
    return-void

    .line 263
    :cond_2
    const/4 v1, 0x0

    move v2, v1

    goto :goto_0

    .line 262
    :cond_3
    const/4 v1, 0x0

    move v2, v1

    goto :goto_0

    .line 265
    :cond_4
    const/4 v1, 0x0

    goto :goto_1

    .line 264
    :cond_5
    const/4 v1, 0x0

    goto :goto_1

    .line 272
    :cond_6
    const-string/jumbo v1, "sms"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 275
    const/16 v1, 0x9

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    const/4 v2, 0x5

    if-ne v1, v2, :cond_7

    .line 276
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 277
    const-string/jumbo v2, "thread_id"

    invoke-virtual {v1, v2, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 278
    const-string/jumbo v2, "message_id"

    invoke-virtual {v1, v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 279
    const-string/jumbo v2, "message_type"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 280
    const-string/jumbo v2, "message_body"

    const/4 v3, 0x4

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 281
    const-string/jumbo v0, "needResend"

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 282
    invoke-virtual {p0, v1}, Lcom/android/mms/ui/MailBoxMessageList;->startActivity(Landroid/content/Intent;)V

    .line 283
    return-void

    .line 286
    :cond_7
    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 285
    invoke-static {p0, v0, v1}, Lcom/android/mms/ui/MessageUtils;->showSmsMessageContent(Landroid/content/Context;J)V

    .line 335
    :cond_8
    :goto_2
    return-void

    .line 288
    :cond_9
    const/16 v1, 0x16

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 291
    const/16 v2, 0x13

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    const/4 v8, 0x4

    if-ne v2, v8, :cond_a

    .line 292
    const/16 v2, 0xa

    if-lt v1, v2, :cond_a

    .line 293
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 294
    const-string/jumbo v2, "thread_id"

    invoke-virtual {v1, v2, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 295
    const-string/jumbo v2, "message_id"

    invoke-virtual {v1, v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 296
    const-string/jumbo v2, "message_type"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 297
    const-string/jumbo v2, "message_subject"

    const/16 v3, 0xd

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 298
    const-string/jumbo v2, "message_subject_charset"

    const/16 v3, 0xe

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 299
    const-string/jumbo v0, "needResend"

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 300
    invoke-virtual {p0, v1}, Lcom/android/mms/ui/MailBoxMessageList;->startActivity(Landroid/content/Intent;)V

    .line 301
    return-void

    .line 304
    :cond_a
    sget-object v1, Landroid/provider/Telephony$Mms;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v1, v4, v5}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v1

    .line 305
    const/4 v2, 0x5

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 306
    const/16 v3, 0x18

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    .line 307
    invoke-static {v3}, Lcom/android/mms/ui/MessageUtils;->getMmsDownloadStatus(I)I

    move-result v3

    .line 308
    const/16 v4, 0x12

    invoke-interface {v0, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    const/16 v5, 0x82

    if-ne v5, v4, :cond_b

    .line 309
    packed-switch v3, :pswitch_data_0

    .line 320
    :pswitch_0
    invoke-direct {p0, v1, v2}, Lcom/android/mms/ui/MailBoxMessageList;->showDownloadDialog(Landroid/net/Uri;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 332
    :catch_0
    move-exception v0

    .line 333
    const-string/jumbo v1, "MailBoxMessageList"

    const-string/jumbo v2, "Open message error"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2

    .line 312
    :pswitch_1
    const v0, 0x7f0a002a

    :try_start_1
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MailBoxMessageList;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 313
    const/4 v1, 0x1

    .line 312
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_2

    .line 325
    :cond_b
    new-instance v2, Lcom/android/mms/ui/AsyncDialog;

    invoke-direct {v2, p0}, Lcom/android/mms/ui/AsyncDialog;-><init>(Landroid/app/Activity;)V

    .line 324
    const/4 v3, 0x0

    invoke-static {p0, v1, v3, v2}, Lcom/android/mms/ui/MessageUtils;->viewMmsMessageAttachment(Landroid/app/Activity;Landroid/net/Uri;Lcom/android/mms/model/SlideshowModel;Lcom/android/mms/ui/AsyncDialog;)V

    .line 326
    const/16 v2, 0x11

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 327
    if-nez v0, :cond_8

    .line 328
    invoke-direct {p0, v1}, Lcom/android/mms/ui/MailBoxMessageList;->markAsRead(Landroid/net/Uri;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_2

    .line 309
    :pswitch_data_0
    .packed-switch 0x81
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    .prologue
    .line 216
    invoke-super {p0, p1}, Landroid/app/ListActivity;->onNewIntent(Landroid/content/Intent;)V

    .line 217
    invoke-virtual {p0, p1}, Lcom/android/mms/ui/MailBoxMessageList;->setIntent(Landroid/content/Intent;)V

    .line 218
    invoke-direct {p0, p1}, Lcom/android/mms/ui/MailBoxMessageList;->handleIntent(Landroid/content/Intent;)V

    .line 219
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, -0x1

    .line 738
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 770
    :pswitch_0
    return v3

    .line 740
    :pswitch_1
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080011

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 741
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/SearchActivityExtend;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 742
    invoke-virtual {p0, v0, v2}, Lcom/android/mms/ui/MailBoxMessageList;->startActivityIfNeeded(Landroid/content/Intent;I)Z

    .line 772
    :goto_0
    return v3

    .line 745
    :cond_0
    return v3

    .line 747
    :pswitch_2
    const-wide/16 v0, 0x0

    invoke-static {p0, v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->createIntent(Landroid/content/Context;J)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MailBoxMessageList;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 750
    :pswitch_3
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/MessagingPreferenceActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 751
    invoke-virtual {p0, v0, v2}, Lcom/android/mms/ui/MailBoxMessageList;->startActivityIfNeeded(Landroid/content/Intent;I)Z

    goto :goto_0

    .line 754
    :pswitch_4
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/ConversationList;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 755
    invoke-virtual {p0, v0, v2}, Lcom/android/mms/ui/MailBoxMessageList;->startActivityIfNeeded(Landroid/content/Intent;I)Z

    .line 756
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/android/mms/ui/MessageUtils;->setMailboxMode(Z)V

    .line 757
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->finish()V

    goto :goto_0

    .line 760
    :pswitch_5
    invoke-static {p0}, Lcom/android/mms/ui/MessageUtils;->showMemoryStatusDialog(Landroid/content/Context;)V

    goto :goto_0

    .line 764
    :pswitch_6
    :try_start_0
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->getCellBroadcastIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MailBoxMessageList;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 765
    :catch_0
    move-exception v0

    .line 766
    const-string/jumbo v0, "MailBoxMessageList"

    const-string/jumbo v1, "ActivityNotFoundException for CellBroadcastListActivity"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 738
    nop

    :pswitch_data_0
    .packed-switch 0x7f0f0179
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_3
        :pswitch_0
        :pswitch_4
        :pswitch_5
        :pswitch_0
        :pswitch_6
    .end packed-switch
.end method

.method public onPause()V
    .locals 2

    .prologue
    .line 436
    invoke-super {p0}, Landroid/app/ListActivity;->onPause()V

    .line 437
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mIsPause:Z

    .line 438
    const-wide/16 v0, -0x1

    invoke-static {v0, v1}, Lcom/android/mms/transaction/MessagingNotification;->setCurrentlyDisplayedMsgType(J)V

    .line 439
    return-void
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 714
    const v0, 0x7f0f0180

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 715
    if-eqz v0, :cond_0

    .line 716
    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 718
    :cond_0
    const v0, 0x7f0f0179

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 719
    if-eqz v0, :cond_1

    .line 720
    invoke-interface {v0, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 723
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQueryText:Ljava/lang/CharSequence;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchView:Landroid/widget/SearchView;

    if-eqz v0, :cond_2

    .line 724
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchView:Landroid/widget/SearchView;

    iget-object v1, p0, Lcom/android/mms/ui/MailBoxMessageList;->mQueryText:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1, v2}, Landroid/widget/SearchView;->setQuery(Ljava/lang/CharSequence;Z)V

    .line 728
    :cond_2
    const v0, 0x7f0f0182

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 729
    if-eqz v0, :cond_3

    .line 730
    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 733
    :cond_3
    return v3
.end method

.method public onResume()V
    .locals 2

    .prologue
    .line 424
    invoke-super {p0}, Landroid/app/ListActivity;->onResume()V

    .line 425
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mIsPause:Z

    .line 426
    invoke-direct {p0}, Lcom/android/mms/ui/MailBoxMessageList;->startAsyncQuery()V

    .line 427
    iget-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mIsInSearchMode:Z

    if-nez v0, :cond_0

    .line 428
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mListView:Landroid/widget/ListView;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 431
    :cond_0
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->invalidateViews()V

    .line 432
    return-void
.end method

.method public onSearchRequested()Z
    .locals 2

    .prologue
    .line 223
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080011

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 225
    const/4 v0, 0x0

    return v0

    .line 229
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchItem:Landroid/view/MenuItem;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mMultiChoiceMode:Z

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    .line 230
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mSearchItem:Landroid/view/MenuItem;

    invoke-interface {v0}, Landroid/view/MenuItem;->expandActionView()Z

    .line 232
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method public unCheckAll()V
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 983
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getCount()I

    move-result v2

    move v0, v1

    .line 984
    :goto_0
    if-ge v0, v2, :cond_0

    .line 985
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageList;->getListView()Landroid/widget/ListView;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Landroid/widget/ListView;->setItemChecked(IZ)V

    .line 984
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 987
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mListAdapter:Lcom/android/mms/ui/MailBoxMessageListAdapter;

    if-eqz v0, :cond_1

    .line 988
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageList;->mListAdapter:Lcom/android/mms/ui/MailBoxMessageListAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/MailBoxMessageListAdapter;->notifyDataSetChanged()V

    .line 990
    :cond_1
    return-void
.end method
