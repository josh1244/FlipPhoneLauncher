.class public Lcom/android/mms/ui/ConversationList;
.super Landroid/app/ListActivity;
.source "ConversationList.java"

# interfaces
.implements Lcom/android/mms/util/DraftCache$OnDraftChangedListener;
.implements Landroid/widget/MenuBar$MenuBarListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/ui/ConversationList$1;,
        Lcom/android/mms/ui/ConversationList$2;,
        Lcom/android/mms/ui/ConversationList$3;,
        Lcom/android/mms/ui/ConversationList$4;,
        Lcom/android/mms/ui/ConversationList$5;,
        Lcom/android/mms/ui/ConversationList$DeleteThreadListener;,
        Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;
    }
.end annotation


# static fields
.field private static mLastDeletedThread:J

.field private static mMarkReadMode:Z

.field private static mMarkUnreadMode:Z

.field private static mSelectMode:Z

.field private static mSelectedThreadIds:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private headerView:Lcom/android/mms/ui/ConversationListItem;

.field private mComposeDisabledToast:Landroid/widget/Toast;

.field private final mContentChangedListener:Lcom/android/mms/ui/ConversationListAdapter$OnContentChangedListener;

.field mConversation:Lcom/android/mms/data/Conversation;

.field private mCurrentMode:I

.field private mDeleteCount:I

.field private final mDeleteObsoleteThreadsRunnable:Ljava/lang/Runnable;

.field private mDeletingRunnable:Ljava/lang/Runnable;

.field private mDoOnceAfterFirstQuery:Z

.field private mEmptyTextview:Landroid/widget/TextView;

.field private mEmptyView:Landroid/widget/LinearLayout;

.field private mHandler:Landroid/os/Handler;

.field private mHasNormalThreads:Z

.field private mHasNotificationThreads:Z

.field private mHasSelectAll:Z

.field private mHeadLayout:Landroid/widget/LinearLayout;

.field private mInboxLable:Landroid/widget/TextView;

.field private mIsNotiShows:Z

.field private mIsRemoveDialogShow:Z

.field private mIsSmsEnabled:Z

.field private mListAdapter:Lcom/android/mms/ui/ConversationListAdapter;

.field private mListViewHeader:Landroid/view/ViewGroup;

.field private mMenuBar:Landroid/widget/MenuBar;

.field private mMultiChoiceMode:Z

.field private mNotificationContent:Landroid/view/ViewGroup;

.field private mNotificationDate:Landroid/widget/TextView;

.field private mNotificationFrom:Landroid/widget/TextView;

.field private mNotificationIcon:Landroid/widget/ImageView;

.field private mNotificationLabel:Landroid/widget/TextView;

.field private mNotificationSubject:Landroid/widget/TextView;

.field private mNotificationTime:Landroid/widget/TextView;

.field private mNotificationView:Landroid/view/ViewGroup;

.field private mPrefs:Landroid/content/SharedPreferences;

.field private mProgressDialog:Landroid/app/ProgressDialog;

.field public mQueryHandler:Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;

.field private mRemoveDialog:Landroid/app/AlertDialog;

.field private mRemoveDialogMenuBar:Landroid/widget/MenuBar;

.field private mSavedFirstItemOffset:I

.field private mSavedFirstVisiblePosition:I

.field private mSelectAllView:Landroid/widget/TextView;

.field private mSelectNum:Landroid/widget/TextView;

.field private mShowProgressDialogRunnable:Ljava/lang/Runnable;

.field private mSmsPromoBannerView:Landroid/view/View;

.field private final mThreadListKeyListener:Landroid/view/View$OnKeyListener;

.field private mTid:J


# direct methods
.method static synthetic -get0(Lcom/android/mms/ui/ConversationList;)Landroid/widget/Toast;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mComposeDisabledToast:Landroid/widget/Toast;

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/mms/ui/ConversationList;)I
    .locals 1

    iget v0, p0, Lcom/android/mms/ui/ConversationList;->mDeleteCount:I

    return v0
.end method

.method static synthetic -get10(Lcom/android/mms/ui/ConversationList;)Landroid/widget/MenuBar;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mMenuBar:Landroid/widget/MenuBar;

    return-object v0
.end method

.method static synthetic -get11(Lcom/android/mms/ui/ConversationList;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationDate:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic -get12(Lcom/android/mms/ui/ConversationList;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationFrom:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic -get13(Lcom/android/mms/ui/ConversationList;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationLabel:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic -get14(Lcom/android/mms/ui/ConversationList;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationSubject:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic -get15(Lcom/android/mms/ui/ConversationList;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationTime:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic -get16(Lcom/android/mms/ui/ConversationList;)Landroid/view/ViewGroup;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationView:Landroid/view/ViewGroup;

    return-object v0
.end method

.method static synthetic -get17(Lcom/android/mms/ui/ConversationList;)Landroid/content/SharedPreferences;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mPrefs:Landroid/content/SharedPreferences;

    return-object v0
.end method

.method static synthetic -get18(Lcom/android/mms/ui/ConversationList;)Landroid/app/ProgressDialog;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mProgressDialog:Landroid/app/ProgressDialog;

    return-object v0
.end method

.method static synthetic -get19(Lcom/android/mms/ui/ConversationList;)I
    .locals 1

    iget v0, p0, Lcom/android/mms/ui/ConversationList;->mSavedFirstVisiblePosition:I

    return v0
.end method

.method static synthetic -get2(Lcom/android/mms/ui/ConversationList;)Ljava/lang/Runnable;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mDeleteObsoleteThreadsRunnable:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic -get20(Lcom/android/mms/ui/ConversationList;)Ljava/lang/Runnable;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mShowProgressDialogRunnable:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic -get3(Lcom/android/mms/ui/ConversationList;)Ljava/lang/Runnable;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mDeletingRunnable:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic -get4(Lcom/android/mms/ui/ConversationList;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mDoOnceAfterFirstQuery:Z

    return v0
.end method

.method static synthetic -get5(Lcom/android/mms/ui/ConversationList;)Landroid/os/Handler;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic -get6(Lcom/android/mms/ui/ConversationList;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mHasSelectAll:Z

    return v0
.end method

.method static synthetic -get7(Lcom/android/mms/ui/ConversationList;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mIsNotiShows:Z

    return v0
.end method

.method static synthetic -get8()J
    .locals 2

    sget-wide v0, Lcom/android/mms/ui/ConversationList;->mLastDeletedThread:J

    return-wide v0
.end method

.method static synthetic -get9(Lcom/android/mms/ui/ConversationList;)Lcom/android/mms/ui/ConversationListAdapter;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mListAdapter:Lcom/android/mms/ui/ConversationListAdapter;

    return-object v0
.end method

.method static synthetic -set0(Lcom/android/mms/ui/ConversationList;Landroid/widget/Toast;)Landroid/widget/Toast;
    .locals 0

    iput-object p1, p0, Lcom/android/mms/ui/ConversationList;->mComposeDisabledToast:Landroid/widget/Toast;

    return-object p1
.end method

.method static synthetic -set1(Lcom/android/mms/ui/ConversationList;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/mms/ui/ConversationList;->mDoOnceAfterFirstQuery:Z

    return p1
.end method

.method static synthetic -set2(Lcom/android/mms/ui/ConversationList;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/mms/ui/ConversationList;->mHasNormalThreads:Z

    return p1
.end method

.method static synthetic -set3(Lcom/android/mms/ui/ConversationList;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/mms/ui/ConversationList;->mHasNotificationThreads:Z

    return p1
.end method

.method static synthetic -set4(Lcom/android/mms/ui/ConversationList;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/mms/ui/ConversationList;->mIsNotiShows:Z

    return p1
.end method

.method static synthetic -set5(Lcom/android/mms/ui/ConversationList;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/mms/ui/ConversationList;->mIsRemoveDialogShow:Z

    return p1
.end method

.method static synthetic -set6(J)J
    .locals 0

    sput-wide p0, Lcom/android/mms/ui/ConversationList;->mLastDeletedThread:J

    return-wide p0
.end method

.method static synthetic -set7(Lcom/android/mms/ui/ConversationList;I)I
    .locals 0

    iput p1, p0, Lcom/android/mms/ui/ConversationList;->mSavedFirstVisiblePosition:I

    return p1
.end method

.method static synthetic -set8(Lcom/android/mms/ui/ConversationList;J)J
    .locals 1

    iput-wide p1, p0, Lcom/android/mms/ui/ConversationList;->mTid:J

    return-wide p1
.end method

.method static synthetic -wrap0(Lcom/android/mms/ui/ConversationList;Ljava/lang/String;)Ljava/lang/CharSequence;
    .locals 1

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ConversationList;->formatTextToBold(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method static synthetic -wrap1(Lcom/android/mms/ui/ConversationList;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->exitSelectMode()V

    return-void
.end method

.method static synthetic -wrap10(Lcom/android/mms/ui/ConversationList;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->updateEmptyView()V

    return-void
.end method

.method static synthetic -wrap11(Lcom/android/mms/ui/ConversationList;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->updateMenuBar()V

    return-void
.end method

.method static synthetic -wrap12(Lcom/android/mms/ui/ConversationList;Landroid/database/Cursor;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ConversationList;->updateNotificationView(Landroid/database/Cursor;)V

    return-void
.end method

.method static synthetic -wrap2(Lcom/android/mms/ui/ConversationList;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->hideMmsNotification()V

    return-void
.end method

.method static synthetic -wrap3(Lcom/android/mms/ui/ConversationList;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/mms/ui/ConversationList;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic -wrap4(Lcom/android/mms/ui/ConversationList;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->markCheckedMessageLimit()V

    return-void
.end method

.method static synthetic -wrap5(Lcom/android/mms/ui/ConversationList;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->openMmsNotificationList()V

    return-void
.end method

.method static synthetic -wrap6(Lcom/android/mms/ui/ConversationList;Lcom/android/mms/ui/ConversationList$DeleteThreadListener;Ljava/util/Collection;Ljava/lang/Runnable;ZLcom/android/mms/data/Conversation$ConversationQueryHandler;Landroid/content/Context;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/android/mms/ui/ConversationList;->remove(Lcom/android/mms/ui/ConversationList$DeleteThreadListener;Ljava/util/Collection;Ljava/lang/Runnable;ZLcom/android/mms/data/Conversation$ConversationQueryHandler;Landroid/content/Context;)V

    return-void
.end method

.method static synthetic -wrap7(Lcom/android/mms/ui/ConversationList;Landroid/database/Cursor;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/mms/ui/ConversationList;->showMmsNotification(Landroid/database/Cursor;Z)V

    return-void
.end method

.method static synthetic -wrap8(Lcom/android/mms/ui/ConversationList;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ConversationList;->toggleNotificationGroup(Z)V

    return-void
.end method

.method static synthetic -wrap9(Lcom/android/mms/ui/ConversationList;Ljava/util/Collection;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ConversationList;->unbindListeners(Ljava/util/Collection;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 169
    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/android/mms/ui/ConversationList;->mLastDeletedThread:J

    .line 212
    sput-boolean v2, Lcom/android/mms/ui/ConversationList;->mSelectMode:Z

    .line 214
    sput-boolean v2, Lcom/android/mms/ui/ConversationList;->mMarkUnreadMode:Z

    .line 215
    sput-boolean v2, Lcom/android/mms/ui/ConversationList;->mMarkReadMode:Z

    .line 118
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 118
    invoke-direct {p0}, Landroid/app/ListActivity;-><init>()V

    .line 151
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/mms/ui/ConversationList;->mSavedFirstVisiblePosition:I

    .line 170
    iput-boolean v1, p0, Lcom/android/mms/ui/ConversationList;->mMultiChoiceMode:Z

    .line 171
    iput-boolean v1, p0, Lcom/android/mms/ui/ConversationList;->mHasNormalThreads:Z

    .line 172
    iput-boolean v1, p0, Lcom/android/mms/ui/ConversationList;->mHasNotificationThreads:Z

    .line 211
    iput-boolean v1, p0, Lcom/android/mms/ui/ConversationList;->mHasSelectAll:Z

    .line 217
    iput-boolean v1, p0, Lcom/android/mms/ui/ConversationList;->mIsNotiShows:Z

    .line 545
    new-instance v0, Lcom/android/mms/ui/ConversationList$1;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ConversationList$1;-><init>(Lcom/android/mms/ui/ConversationList;)V

    .line 544
    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mContentChangedListener:Lcom/android/mms/ui/ConversationListAdapter$OnContentChangedListener;

    .line 1308
    new-instance v0, Lcom/android/mms/ui/ConversationList$2;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ConversationList$2;-><init>(Lcom/android/mms/ui/ConversationList;)V

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mThreadListKeyListener:Landroid/view/View$OnKeyListener;

    .line 1379
    new-instance v0, Lcom/android/mms/ui/ConversationList$3;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ConversationList$3;-><init>(Lcom/android/mms/ui/ConversationList;)V

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mDeleteObsoleteThreadsRunnable:Ljava/lang/Runnable;

    .line 1791
    new-instance v0, Lcom/android/mms/ui/ConversationList$4;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ConversationList$4;-><init>(Lcom/android/mms/ui/ConversationList;)V

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mDeletingRunnable:Ljava/lang/Runnable;

    .line 1798
    new-instance v0, Lcom/android/mms/ui/ConversationList$5;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ConversationList$5;-><init>(Lcom/android/mms/ui/ConversationList;)V

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mShowProgressDialogRunnable:Ljava/lang/Runnable;

    .line 118
    return-void
.end method

.method public static confirmDeleteThread(JLandroid/content/AsyncQueryHandler;)V
    .locals 4

    .prologue
    .line 1143
    const/4 v0, 0x0

    .line 1144
    const-wide/16 v2, -0x1

    cmp-long v1, p0, v2

    if-eqz v1, :cond_0

    .line 1145
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1146
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1148
    :cond_0
    invoke-static {v0, p2}, Lcom/android/mms/ui/ConversationList;->confirmDeleteThreads(Ljava/util/Collection;Landroid/content/AsyncQueryHandler;)V

    .line 1149
    return-void
.end method

.method public static confirmDeleteThreadDialog(Lcom/android/mms/ui/ConversationList$DeleteThreadListener;Ljava/util/Collection;ZLandroid/content/Context;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/mms/ui/ConversationList$DeleteThreadListener;",
            "Ljava/util/Collection",
            "<",
            "Ljava/lang/Long;",
            ">;Z",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .prologue
    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 1176
    const v0, 0x7f040018

    invoke-static {p3, v0, v7}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 1177
    const v0, 0x7f0f008a

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 1179
    if-nez p1, :cond_0

    .line 1180
    const v2, 0x7f0a00db

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(I)V

    .line 1188
    :goto_0
    const v0, 0x7f0f008b

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 1189
    if-nez p2, :cond_1

    .line 1190
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 1201
    :goto_1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1202
    const v2, 0x7f0a00d8

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1203
    const v2, 0x1010355

    .line 1202
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setIconAttribute(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v8}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1205
    const v2, 0x7f0a00e1

    .line 1202
    invoke-virtual {v0, v2, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1206
    const v2, 0x7f0a009a

    .line 1202
    invoke-virtual {v0, v2, v7}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1209
    return-void

    .line 1183
    :cond_0
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v2

    .line 1184
    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    new-array v4, v8, [Ljava/lang/Object;

    .line 1185
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const/high16 v5, 0x7f0c0000

    .line 1184
    invoke-virtual {v3, v5, v2, v4}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 1192
    :cond_1
    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v2

    invoke-virtual {p0, v2}, Lcom/android/mms/ui/ConversationList$DeleteThreadListener;->setDeleteLockedMessage(Z)V

    .line 1193
    new-instance v2, Lcom/android/mms/ui/ConversationList$14;

    invoke-direct {v2, p0, v0}, Lcom/android/mms/ui/ConversationList$14;-><init>(Lcom/android/mms/ui/ConversationList$DeleteThreadListener;Landroid/widget/CheckBox;)V

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1
.end method

.method public static confirmDeleteThreads(Ljava/util/Collection;Landroid/content/AsyncQueryHandler;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection",
            "<",
            "Ljava/lang/Long;",
            ">;",
            "Landroid/content/AsyncQueryHandler;",
            ")V"
        }
    .end annotation

    .prologue
    .line 1160
    const/16 v0, 0x70a

    .line 1159
    invoke-static {p1, p0, v0}, Lcom/android/mms/data/Conversation;->startQueryHaveLockedMessages(Landroid/content/AsyncQueryHandler;Ljava/util/Collection;I)V

    .line 1161
    return-void
.end method

.method public static createAddContactIntent(Ljava/lang/String;)Landroid/content/Intent;
    .locals 3

    .prologue
    .line 1026
    new-instance v0, Landroid/content/Intent;

    const-string/jumbo v1, "android.intent.action.INSERT_OR_EDIT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1027
    const-string/jumbo v1, "vnd.android.cursor.item/contact"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1028
    invoke-static {p0}, Lcom/android/mms/util/ContactRecipientEntryUtils;->isEmailAddress(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1029
    const-string/jumbo v1, "email"

    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1035
    :goto_0
    const/high16 v1, 0x80000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 1037
    return-object v0

    .line 1031
    :cond_0
    const-string/jumbo v1, "phone"

    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1032
    const-string/jumbo v1, "phone_type"

    .line 1033
    const/4 v2, 0x2

    .line 1032
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    goto :goto_0
.end method

.method private createProgressDialog()Landroid/app/ProgressDialog;
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 1782
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-direct {v0, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    .line 1783
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 1784
    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    .line 1785
    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 1786
    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 1787
    const v1, 0x7f0a0015

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/ConversationList;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 1788
    return-object v0
.end method

.method private exitEditMode()V
    .locals 3

    .prologue
    const/16 v2, 0x8

    .line 2223
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mHasSelectAll:Z

    .line 2224
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mInboxLable:Landroid/widget/TextView;

    # Flip Messages: header reads Flip Messages, not Inbox
    const v1, 0x7f0a02cf

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 2225
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mSelectAllView:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2226
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mSelectNum:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2227
    const/4 v0, 0x0

    sput-object v0, Lcom/android/mms/ui/ConversationList;->mSelectedThreadIds:Ljava/util/HashSet;

    .line 2228
    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->updateMenuBar()V

    .line 2229
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mListAdapter:Lcom/android/mms/ui/ConversationListAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/ConversationListAdapter;->exitEditMode()V

    .line 2230
    return-void
.end method

.method private exitSelectMode()V
    .locals 1

    .prologue
    .line 2239
    const/4 v0, 0x0

    sput-boolean v0, Lcom/android/mms/ui/ConversationList;->mSelectMode:Z

    .line 2241
    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->exitEditMode()V

    .line 2242
    return-void
.end method

.method private formatTextToBold(Ljava/lang/String;)Ljava/lang/CharSequence;
    .locals 5

    .prologue
    const/4 v0, 0x0

    .line 1744
    if-eqz p1, :cond_0

    .line 1745
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0, p1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 1746
    sget-object v1, Lcom/android/mms/ui/ConversationListItem;->STYLE_BOLD:Landroid/text/style/StyleSpan;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    const/4 v3, 0x0

    .line 1747
    const/16 v4, 0x11

    .line 1746
    invoke-virtual {v0, v1, v3, v2, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1749
    :cond_0
    return-object v0
.end method

.method private hideMmsNotification()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 2286
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->headerView:Lcom/android/mms/ui/ConversationListItem;

    if-eqz v0, :cond_0

    .line 2287
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getListView()Landroid/widget/ListView;

    move-result-object v0

    iget-object v1, p0, Lcom/android/mms/ui/ConversationList;->headerView:Lcom/android/mms/ui/ConversationListItem;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->removeHeaderView(Landroid/view/View;)Z

    .line 2288
    iput-object v2, p0, Lcom/android/mms/ui/ConversationList;->headerView:Lcom/android/mms/ui/ConversationListItem;

    .line 2290
    :cond_0
    return-void
.end method

.method private inEditMode()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 2212
    iput-boolean v2, p0, Lcom/android/mms/ui/ConversationList;->mHasSelectAll:Z

    .line 2213
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mInboxLable:Landroid/widget/TextView;

    const v1, 0x7f0a02b3

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 2214
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mSelectAllView:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2215
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mSelectAllView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->requestFocus()Z

    .line 2216
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mSelectNum:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2217
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/android/mms/ui/ConversationList;->mSelectedThreadIds:Ljava/util/HashSet;

    .line 2218
    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->updateMenuBar()V

    .line 2219
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mListAdapter:Lcom/android/mms/ui/ConversationListAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/ConversationListAdapter;->inEditMode()V

    .line 2220
    return-void
.end method

.method private inSelectMode()V
    .locals 1

    .prologue
    .line 2234
    const/4 v0, 0x1

    sput-boolean v0, Lcom/android/mms/ui/ConversationList;->mSelectMode:Z

    .line 2235
    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->inEditMode()V

    .line 2236
    return-void
.end method

.method private initListAdapter()V
    .locals 2

    .prologue
    .line 553
    new-instance v0, Lcom/android/mms/ui/ConversationListAdapter;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/mms/ui/ConversationListAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;)V

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mListAdapter:Lcom/android/mms/ui/ConversationListAdapter;

    .line 554
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mListAdapter:Lcom/android/mms/ui/ConversationListAdapter;

    iget-object v1, p0, Lcom/android/mms/ui/ConversationList;->mContentChangedListener:Lcom/android/mms/ui/ConversationListAdapter$OnContentChangedListener;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/ConversationListAdapter;->setOnContentChangedListener(Lcom/android/mms/ui/ConversationListAdapter$OnContentChangedListener;)V

    .line 555
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mListAdapter:Lcom/android/mms/ui/ConversationListAdapter;

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ConversationList;->setListAdapter(Landroid/widget/ListAdapter;)V

    .line 556
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getListView()Landroid/widget/ListView;

    move-result-object v0

    iget-object v1, p0, Lcom/android/mms/ui/ConversationList;->mListAdapter:Lcom/android/mms/ui/ConversationListAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setRecyclerListener(Landroid/widget/AbsListView$RecyclerListener;)V

    .line 557
    return-void
.end method

.method private initSmsPromoBanner()V
    .locals 7

    .prologue
    const/4 v6, 0x0

    const/4 v1, 0x0

    .line 560
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 561
    invoke-static {p0}, Landroid/provider/Telephony$Sms;->getDefaultSmsPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 570
    :try_start_0
    invoke-virtual {v3, v4}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 571
    const/4 v2, 0x0

    :try_start_1
    invoke-virtual {v3, v4, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v1

    move-object v2, v0

    .line 574
    :goto_0
    invoke-virtual {v3, v4}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    .line 577
    if-eqz v2, :cond_0

    if-eqz v1, :cond_0

    if-eqz v4, :cond_0

    .line 579
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mSmsPromoBannerView:Landroid/view/View;

    const v5, 0x7f0f0021

    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 580
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 582
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mSmsPromoBannerView:Landroid/view/View;

    const v2, 0x7f0f0022

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 583
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    .line 584
    invoke-virtual {v1, v3}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v1

    aput-object v1, v5, v6

    .line 583
    const v1, 0x7f0a01b2

    invoke-virtual {v2, v1, v5}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 585
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 587
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mSmsPromoBannerView:Landroid/view/View;

    new-instance v1, Lcom/android/mms/ui/ConversationList$10;

    invoke-direct {v1, p0, v4}, Lcom/android/mms/ui/ConversationList$10;-><init>(Lcom/android/mms/ui/ConversationList;Landroid/content/Intent;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 605
    :goto_1
    return-void

    .line 572
    :catch_0
    move-exception v0

    move-object v0, v1

    :goto_2
    move-object v2, v0

    goto :goto_0

    .line 595
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mSmsPromoBannerView:Landroid/view/View;

    new-instance v1, Lcom/android/mms/ui/ConversationList$11;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ConversationList$11;-><init>(Lcom/android/mms/ui/ConversationList;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1

    .line 572
    :catch_1
    move-exception v2

    goto :goto_2
.end method

.method private invisibleNotificationGroup()V
    .locals 2

    .prologue
    const/16 v1, 0x8

    .line 429
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationContent:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 430
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationContent:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 432
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 433
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationIcon:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 435
    :cond_1
    return-void
.end method

.method private isMmsNotification()Z
    .locals 4

    .prologue
    .line 1998
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getSelectedItemPosition()I

    move-result v0

    int-to-long v0, v0

    .line 1999
    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mIsNotiShows:Z

    if-eqz v0, :cond_0

    .line 2000
    const/4 v0, 0x1

    return v0

    .line 2002
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private varargs log(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 6

    .prologue
    .line 1992
    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1993
    const-string/jumbo v1, "Mms"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getId()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v3, "] "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1994
    return-void
.end method

.method private markCheckedMessageLimit()V
    .locals 3

    .prologue
    .line 666
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mPrefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 667
    const-string/jumbo v1, "checked_message_limits"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 668
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 669
    return-void
.end method

.method private openMmsNotificationList()V
    .locals 2

    .prologue
    .line 2293
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 2294
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ConversationList;->startActivity(Landroid/content/Intent;)V

    .line 2295
    return-void
.end method

.method private remove(Lcom/android/mms/ui/ConversationList$DeleteThreadListener;Ljava/util/Collection;Ljava/lang/Runnable;ZLcom/android/mms/data/Conversation$ConversationQueryHandler;Landroid/content/Context;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/mms/ui/ConversationList$DeleteThreadListener;",
            "Ljava/util/Collection",
            "<",
            "Ljava/lang/Long;",
            ">;",
            "Ljava/lang/Runnable;",
            "Z",
            "Lcom/android/mms/data/Conversation$ConversationQueryHandler;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .prologue
    .line 1215
    new-instance v6, Landroid/app/AlertDialog$Builder;

    invoke-direct {v6, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1217
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 1218
    const v1, 0x7f04004f

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v7

    .line 1219
    const v0, 0x7f0f013a

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TctDialogMessage;

    .line 1220
    const v1, 0x7f0a00da

    invoke-virtual {v0, v1}, Landroid/widget/TctDialogMessage;->setText(I)V

    .line 1222
    if-nez p2, :cond_0

    .line 1223
    const v1, 0x7f0a00db

    invoke-virtual {v0, v1}, Landroid/widget/TctDialogMessage;->setText(I)V

    .line 1232
    :goto_0
    new-instance v8, Landroid/view/ViewGroup$LayoutParams;

    .line 1233
    const/4 v0, -0x1

    .line 1234
    const/4 v1, -0x2

    .line 1232
    invoke-direct {v8, v0, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 1235
    new-instance v0, Lcom/android/mms/ui/ConversationList$15;

    move-object v1, p0

    move-object v2, p6

    move-object v3, p2

    move-object v4, p3

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/mms/ui/ConversationList$15;-><init>(Lcom/android/mms/ui/ConversationList;Landroid/content/Context;Ljava/util/Collection;Ljava/lang/Runnable;Lcom/android/mms/data/Conversation$ConversationQueryHandler;)V

    invoke-virtual {v6, v0}, Landroid/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroid/app/AlertDialog$Builder;

    .line 1288
    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mRemoveDialog:Landroid/app/AlertDialog;

    .line 1290
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mRemoveDialog:Landroid/app/AlertDialog;

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->requestWindowFeature(I)Z

    .line 1291
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mRemoveDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 1292
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mRemoveDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0, v7, v8}, Landroid/app/AlertDialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1293
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mRemoveDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/internal/policy/DecorView;

    invoke-virtual {v0}, Lcom/android/internal/policy/DecorView;->getMenuBar()Landroid/widget/MenuBar;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mRemoveDialogMenuBar:Landroid/widget/MenuBar;

    .line 1294
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mRemoveDialogMenuBar:Landroid/widget/MenuBar;

    const v1, 0x7f0a009a

    const/4 v2, 0x0

    const v3, 0x7f0a001e

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/MenuBar;->updateMenuBar(IIILjava/util/List;)V

    .line 1296
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mRemoveDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 1298
    const/4 v1, -0x1

    .line 1299
    const/4 v2, -0x2

    .line 1298
    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    .line 1301
    const/16 v1, 0x50

    invoke-virtual {v0, v1}, Landroid/view/Window;->setGravity(I)V

    .line 1302
    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 1303
    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V

    .line 1304
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mIsRemoveDialogShow:Z

    .line 1305
    return-void

    .line 1226
    :cond_0
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v1

    .line 1227
    iput v1, p0, Lcom/android/mms/ui/ConversationList;->mDeleteCount:I

    .line 1228
    invoke-virtual {p6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    .line 1229
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const v4, 0x7f0c0006

    .line 1228
    invoke-virtual {v2, v4, v1, v3}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TctDialogMessage;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0
.end method

.method private showMmsNotification(Landroid/database/Cursor;Z)V
    .locals 9

    .prologue
    const/16 v2, 0xb4

    const/4 v8, 0x0

    const/4 v4, 0x1

    .line 2246
    if-eqz p2, :cond_2

    .line 2248
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f040011

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 2249
    check-cast v0, Lcom/android/mms/ui/ConversationListItem;

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->headerView:Lcom/android/mms/ui/ConversationListItem;

    .line 2250
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->headerView:Lcom/android/mms/ui/ConversationListItem;

    invoke-virtual {v0, v8}, Lcom/android/mms/ui/ConversationListItem;->setVisibility(I)V

    .line 2251
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->headerView:Lcom/android/mms/ui/ConversationListItem;

    invoke-virtual {v0, v4}, Lcom/android/mms/ui/ConversationListItem;->setFocusable(Z)V

    .line 2252
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->headerView:Lcom/android/mms/ui/ConversationListItem;

    invoke-virtual {v0, v4}, Lcom/android/mms/ui/ConversationListItem;->setEnabled(Z)V

    .line 2253
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->headerView:Lcom/android/mms/ui/ConversationListItem;

    invoke-virtual {v0, v4}, Lcom/android/mms/ui/ConversationListItem;->setClickable(Z)V

    .line 2255
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->headerView:Lcom/android/mms/ui/ConversationListItem;

    const v1, 0x7f0f006c

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/ConversationListItem;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationFrom:Landroid/widget/TextView;

    .line 2256
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->headerView:Lcom/android/mms/ui/ConversationListItem;

    const v1, 0x7f0f0060

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/ConversationListItem;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 2257
    iget-object v1, p0, Lcom/android/mms/ui/ConversationList;->headerView:Lcom/android/mms/ui/ConversationListItem;

    const v3, 0x7f0f006d

    invoke-virtual {v1, v3}, Lcom/android/mms/ui/ConversationListItem;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/android/mms/ui/ConversationList;->mNotificationTime:Landroid/widget/TextView;

    .line 2258
    iget-object v1, p0, Lcom/android/mms/ui/ConversationList;->mNotificationFrom:Landroid/widget/TextView;

    const v3, 0x7f0a0280

    invoke-virtual {p0, v3}, Lcom/android/mms/ui/ConversationList;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2259
    iget-object v1, p0, Lcom/android/mms/ui/ConversationList;->headerView:Lcom/android/mms/ui/ConversationListItem;

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    .line 2260
    const v4, 0x7f02001a

    .line 2259
    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/mms/ui/ConversationListItem;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2262
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 2263
    const-string/jumbo v1, "date"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    .line 2264
    const/16 v1, 0x10

    invoke-static {p0, v4, v5, v1}, Landroid/text/format/DateUtils;->formatDateTime(Landroid/content/Context;JI)Ljava/lang/String;

    move-result-object v1

    .line 2265
    iget-object v3, p0, Lcom/android/mms/ui/ConversationList;->mNotificationTime:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2266
    const v1, 0x7f0a0283

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/ConversationList;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2267
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 2268
    iget-object v1, p0, Lcom/android/mms/ui/ConversationList;->mNotificationTime:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getTextSize()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 2269
    iget-object v1, p0, Lcom/android/mms/ui/ConversationList;->mNotificationTime:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    .line 2270
    float-to-int v0, v0

    .line 2271
    rsub-int v0, v0, 0xbe

    .line 2272
    if-gt v0, v2, :cond_0

    iget-object v1, p0, Lcom/android/mms/ui/ConversationList;->mNotificationTime:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    const/16 v3, 0x8

    if-ne v1, v3, :cond_1

    :cond_0
    move v0, v2

    .line 2275
    :cond_1
    iget-object v1, p0, Lcom/android/mms/ui/ConversationList;->mNotificationFrom:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 2277
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getListView()Landroid/widget/ListView;

    move-result-object v0

    iget-object v1, p0, Lcom/android/mms/ui/ConversationList;->headerView:Lcom/android/mms/ui/ConversationListItem;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->addHeaderView(Landroid/view/View;)V

    .line 2279
    iput v8, p0, Lcom/android/mms/ui/ConversationList;->mSavedFirstVisiblePosition:I

    .line 2280
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getListView()Landroid/widget/ListView;

    move-result-object v0

    iget v1, p0, Lcom/android/mms/ui/ConversationList;->mSavedFirstVisiblePosition:I

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setSelection(I)V

    .line 2281
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/mms/ui/ConversationList;->mSavedFirstVisiblePosition:I

    .line 2283
    :cond_2
    return-void
.end method

.method private stopAsyncQuery()V
    .locals 2

    .prologue
    .line 808
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mQueryHandler:Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;

    if-eqz v0, :cond_0

    .line 809
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mQueryHandler:Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;

    const/16 v1, 0x6a5

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;->cancelOperation(I)V

    .line 810
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mQueryHandler:Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;

    const/16 v1, 0x6a6

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;->cancelOperation(I)V

    .line 812
    :cond_0
    return-void
.end method

.method private toggleNotificationGroup(Z)V
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 455
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 456
    if-eqz v1, :cond_0

    .line 457
    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    .line 459
    :cond_0
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 460
    if-eqz p1, :cond_3

    const-string/jumbo v2, "pref_key_seperate_notification_msg"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 461
    const-class v1, Lcom/android/mms/ui/ConversationList;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 460
    if-eqz v0, :cond_3

    .line 462
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationView:Landroid/view/ViewGroup;

    if-nez v0, :cond_2

    .line 463
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mListViewHeader:Landroid/view/ViewGroup;

    .line 464
    const v1, 0x7f0f0069

    .line 463
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewStub;

    .line 465
    if-eqz v0, :cond_1

    .line 466
    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    .line 468
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mListViewHeader:Landroid/view/ViewGroup;

    .line 469
    const v1, 0x7f0f007f

    .line 468
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationView:Landroid/view/ViewGroup;

    .line 470
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationView:Landroid/view/ViewGroup;

    new-instance v1, Lcom/android/mms/ui/ConversationList$9;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ConversationList$9;-><init>(Lcom/android/mms/ui/ConversationList;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 478
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationView:Landroid/view/ViewGroup;

    .line 479
    const v1, 0x7f0f0081

    .line 478
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationContent:Landroid/view/ViewGroup;

    .line 480
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationView:Landroid/view/ViewGroup;

    .line 481
    const v1, 0x7f0f0080

    .line 480
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationIcon:Landroid/widget/ImageView;

    .line 482
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationView:Landroid/view/ViewGroup;

    .line 483
    const v1, 0x7f0f0082

    .line 482
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationLabel:Landroid/widget/TextView;

    .line 484
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationView:Landroid/view/ViewGroup;

    .line 485
    const v1, 0x7f0f006a

    .line 484
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationDate:Landroid/widget/TextView;

    .line 486
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationView:Landroid/view/ViewGroup;

    .line 487
    const v1, 0x7f0f0060

    .line 486
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationSubject:Landroid/widget/TextView;

    .line 489
    :cond_2
    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->visibleNotificationGroup()V

    .line 493
    :goto_0
    return-void

    .line 491
    :cond_3
    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->invisibleNotificationGroup()V

    goto :goto_0
.end method

.method private unbindListeners(Ljava/util/Collection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection",
            "<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 741
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_2

    .line 742
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 743
    instance-of v2, v0, Lcom/android/mms/ui/ConversationListItem;

    if-eqz v2, :cond_0

    .line 744
    check-cast v0, Lcom/android/mms/ui/ConversationListItem;

    .line 745
    if-nez p1, :cond_1

    .line 746
    invoke-virtual {v0}, Lcom/android/mms/ui/ConversationListItem;->unbind()V

    .line 741
    :cond_0
    :goto_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 747
    :cond_1
    invoke-virtual {v0}, Lcom/android/mms/ui/ConversationListItem;->getConversation()Lcom/android/mms/data/Conversation;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 748
    invoke-virtual {v0}, Lcom/android/mms/ui/ConversationListItem;->getConversation()Lcom/android/mms/data/Conversation;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v2

    .line 747
    if-eqz v2, :cond_0

    .line 749
    invoke-virtual {v0}, Lcom/android/mms/ui/ConversationListItem;->unbind()V

    goto :goto_1

    .line 753
    :cond_2
    return-void
.end method

.method private updateEmptyView()V
    .locals 5

    .prologue
    const/16 v4, 0x8

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 1754
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1755
    const-string/jumbo v1, "pref_key_seperate_notification_msg"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1756
    iget-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mHasNotificationThreads:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mHasNormalThreads:Z

    if-eqz v0, :cond_1

    .line 1758
    :cond_0
    iput v3, p0, Lcom/android/mms/ui/ConversationList;->mCurrentMode:I

    .line 1759
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mEmptyView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1777
    :goto_0
    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->updateMenuBar()V

    .line 1779
    return-void

    .line 1762
    :cond_1
    iput v2, p0, Lcom/android/mms/ui/ConversationList;->mCurrentMode:I

    .line 1763
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mEmptyView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1764
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mEmptyTextview:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->requestFocus()Z

    goto :goto_0

    .line 1767
    :cond_2
    iget-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mHasNormalThreads:Z

    if-eqz v0, :cond_3

    .line 1768
    iput v3, p0, Lcom/android/mms/ui/ConversationList;->mCurrentMode:I

    .line 1769
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mEmptyView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 1771
    :cond_3
    iput v2, p0, Lcom/android/mms/ui/ConversationList;->mCurrentMode:I

    .line 1772
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mEmptyView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1773
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mEmptyTextview:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->requestFocus()Z

    goto :goto_0
.end method

.method private updateMenuBar()V
    .locals 8

    .prologue
    const/4 v7, 0x2

    const/4 v6, 0x1

    const v4, 0x7f0a0271

    const/4 v2, 0x0

    const/4 v5, 0x0

    .line 2009
    iget-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mIsRemoveDialogShow:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mRemoveDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mRemoveDialogMenuBar:Landroid/widget/MenuBar;

    if-eqz v0, :cond_0

    .line 2010
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mRemoveDialogMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0}, Landroid/widget/MenuBar;->refreshMenuBar()V

    .line 2011
    return-void

    .line 2015
    :cond_0
    iget v0, p0, Lcom/android/mms/ui/ConversationList;->mCurrentMode:I

    if-nez v0, :cond_2

    .line 2017
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a0270

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v5, v2, v5}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 2068
    :cond_1
    :goto_0
    return-void

    .line 2018
    :cond_2
    iget v0, p0, Lcom/android/mms/ui/ConversationList;->mCurrentMode:I

    if-ne v0, v6, :cond_1

    .line 2020
    sget-boolean v0, Lcom/android/mms/ui/ConversationList;->mSelectMode:Z

    if-eqz v0, :cond_6

    .line 2021
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mSelectNum:Landroid/widget/TextView;

    sget-object v1, Lcom/android/mms/ui/ConversationList;->mSelectedThreadIds:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2023
    sget-object v0, Lcom/android/mms/ui/ConversationList;->mSelectedThreadIds:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v0

    if-lez v0, :cond_4

    iget-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mHasSelectAll:Z

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_4

    .line 2025
    sget-object v0, Lcom/android/mms/ui/ConversationList;->mSelectedThreadIds:Ljava/util/HashSet;

    iget-wide v2, p0, Lcom/android/mms/ui/ConversationList;->mTid:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2026
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a01f7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a026a

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0a001e

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3, v5}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto :goto_0

    .line 2028
    :cond_3
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a01f7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a0269

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0a001e

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3, v5}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_0

    .line 2030
    :cond_4
    iget-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mHasSelectAll:Z

    if-eqz v0, :cond_5

    .line 2031
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a01f8

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a026a

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0a001e

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3, v5}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_0

    .line 2034
    :cond_5
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a01f7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a0269

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2, v5, v5}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_0

    .line 2038
    :cond_6
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->requestFocus()Z

    .line 2039
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2042
    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->isMmsNotification()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 2043
    new-instance v0, Landroid/util/Pair;

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a000e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2044
    new-instance v0, Landroid/util/Pair;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2065
    :goto_1
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a0270

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0a0052

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0a026b

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_0

    .line 2045
    :cond_7
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mConversation:Lcom/android/mms/data/Conversation;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/data/ContactList;->size()I

    move-result v0

    if-lez v0, :cond_8

    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/mms/data/ContactList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/data/Contact;

    invoke-virtual {v0}, Lcom/android/mms/data/Contact;->isHasName()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 2047
    new-instance v0, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0275

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2048
    new-instance v0, Landroid/util/Pair;

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0276

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2049
    new-instance v0, Landroid/util/Pair;

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a000e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2050
    new-instance v0, Landroid/util/Pair;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0274

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2052
    new-instance v0, Landroid/util/Pair;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    .line 2054
    :cond_8
    new-instance v0, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0275

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2055
    new-instance v0, Landroid/util/Pair;

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0276

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2056
    new-instance v0, Landroid/util/Pair;

    const/16 v2, 0x3ea

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0289

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2057
    new-instance v0, Landroid/util/Pair;

    const/16 v2, 0x3eb

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a028a

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2058
    new-instance v0, Landroid/util/Pair;

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a000e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2059
    new-instance v0, Landroid/util/Pair;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0274

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2061
    new-instance v0, Landroid/util/Pair;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1
.end method

.method private updateNotificationView(Landroid/database/Cursor;)V
    .locals 3

    .prologue
    .line 1655
    new-instance v0, Lcom/android/mms/ui/ConversationList$16;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ConversationList$16;-><init>(Lcom/android/mms/ui/ConversationList;)V

    const/4 v1, 0x1

    new-array v1, v1, [Landroid/database/Cursor;

    .line 1739
    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 1655
    invoke-virtual {v0, v1}, Lcom/android/mms/ui/ConversationList$16;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 1740
    return-void
.end method

.method private visibleNotificationGroup()V
    .locals 2

    .prologue
    .line 441
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationContent:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 442
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationContent:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 444
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 445
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mNotificationIcon:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 447
    :cond_1
    return-void
.end method


# virtual methods
.method public checkAll()V
    .locals 8

    .prologue
    const/4 v0, 0x0

    .line 1809
    sget-object v1, Lcom/android/mms/ui/ConversationList;->mSelectedThreadIds:Ljava/util/HashSet;

    if-nez v1, :cond_0

    .line 1810
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sput-object v1, Lcom/android/mms/ui/ConversationList;->mSelectedThreadIds:Ljava/util/HashSet;

    .line 1812
    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/mms/ui/ConversationList;->mHasSelectAll:Z

    .line 1813
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getListAdapter()Landroid/widget/ListAdapter;

    move-result-object v1

    invoke-interface {v1}, Landroid/widget/ListAdapter;->getCount()I

    move-result v1

    .line 1815
    iget-object v2, p0, Lcom/android/mms/ui/ConversationList;->mListAdapter:Lcom/android/mms/ui/ConversationListAdapter;

    invoke-virtual {v2}, Lcom/android/mms/ui/ConversationListAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v2

    .line 1816
    if-eqz v2, :cond_1

    invoke-interface {v2}, Landroid/database/Cursor;->getPosition()I

    move-result v3

    if-gez v3, :cond_2

    .line 1817
    :cond_1
    return-void

    .line 1820
    :cond_2
    :goto_0
    if-ge v0, v1, :cond_3

    .line 1821
    invoke-interface {v2, v0}, Landroid/database/Cursor;->moveToPosition(I)Z

    .line 1822
    invoke-static {p0, v2}, Lcom/android/mms/data/Conversation;->from(Landroid/content/Context;Landroid/database/Cursor;)Lcom/android/mms/data/Conversation;

    move-result-object v3

    .line 1823
    sget-object v4, Lcom/android/mms/ui/ConversationList;->mSelectedThreadIds:Ljava/util/HashSet;

    invoke-virtual {v3}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 1820
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1829
    :cond_3
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mListAdapter:Lcom/android/mms/ui/ConversationListAdapter;

    sget-object v1, Lcom/android/mms/ui/ConversationList;->mSelectedThreadIds:Ljava/util/HashSet;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/ConversationListAdapter;->UpdateSelectedThreadIds(Ljava/util/HashSet;)V

    .line 1830
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mListAdapter:Lcom/android/mms/ui/ConversationListAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/ConversationListAdapter;->notifyDataSetChanged()V

    .line 1831
    return-void
.end method

.method public createNewMessage()V
    .locals 2

    .prologue
    .line 1017
    const-wide/16 v0, 0x0

    invoke-static {p0, v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->createIntent(Landroid/content/Context;J)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ConversationList;->startActivity(Landroid/content/Intent;)V

    .line 1018
    return-void
.end method

.method protected initCreateNewMessageButton()V
    .locals 0

    .prologue
    .line 1014
    return-void
.end method

.method public onClickCSK()Z
    .locals 1

    .prologue
    .line 2109
    const/4 v0, 0x0

    return v0
.end method

.method public onClickLSK()Z
    .locals 5

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 2073
    sget-boolean v0, Lcom/android/mms/ui/ConversationList;->mSelectMode:Z

    if-eqz v0, :cond_1

    .line 2076
    iget-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mHasSelectAll:Z

    if-eqz v0, :cond_0

    .line 2077
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->unCheckAll()V

    .line 2079
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a01f7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Landroid/widget/MenuBar;->setSoftKeyName(ILjava/lang/String;)V

    .line 2080
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a026a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Landroid/widget/MenuBar;->setSoftKeyName(ILjava/lang/String;)V

    .line 2087
    :goto_0
    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->updateMenuBar()V

    .line 2104
    :goto_1
    return v3

    .line 2082
    :cond_0
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->checkAll()V

    .line 2083
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a01f8

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Landroid/widget/MenuBar;->setSoftKeyName(ILjava/lang/String;)V

    .line 2084
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a0269

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Landroid/widget/MenuBar;->setSoftKeyName(ILjava/lang/String;)V

    goto :goto_0

    .line 2091
    :cond_1
    iget-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mIsSmsEnabled:Z

    if-eqz v0, :cond_2

    .line 2092
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->createNewMessage()V

    goto :goto_1

    .line 2095
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mComposeDisabledToast:Landroid/widget/Toast;

    if-nez v0, :cond_3

    .line 2097
    const v0, 0x7f0a005e

    .line 2096
    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mComposeDisabledToast:Landroid/widget/Toast;

    .line 2099
    :cond_3
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mComposeDisabledToast:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_1
.end method

.method public onClickRSK()Z
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 2115
    sget-boolean v0, Lcom/android/mms/ui/ConversationList;->mSelectMode:Z

    if-eqz v0, :cond_1

    .line 2117
    sget-object v0, Lcom/android/mms/ui/ConversationList;->mSelectedThreadIds:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 2118
    sget-object v0, Lcom/android/mms/ui/ConversationList;->mSelectedThreadIds:Ljava/util/HashSet;

    iget-object v1, p0, Lcom/android/mms/ui/ConversationList;->mQueryHandler:Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;

    invoke-static {v0, v1}, Lcom/android/mms/ui/ConversationList;->confirmDeleteThreads(Ljava/util/Collection;Landroid/content/AsyncQueryHandler;)V

    .line 2127
    :cond_0
    :goto_0
    return v2

    .line 2122
    :cond_1
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/MessagingPreferenceActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 2123
    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lcom/android/mms/ui/ConversationList;->startActivityIfNeeded(Landroid/content/Intent;I)Z

    goto :goto_0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .prologue
    .line 1118
    invoke-super {p0, p1}, Landroid/app/ListActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 1120
    return-void
.end method

.method public onContextItemSelected(Landroid/view/MenuItem;)Z
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 1076
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mListAdapter:Lcom/android/mms/ui/ConversationListAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/ConversationListAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v0

    .line 1077
    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/database/Cursor;->getPosition()I

    move-result v1

    if-ltz v1, :cond_0

    .line 1078
    invoke-static {p0, v0}, Lcom/android/mms/data/Conversation;->from(Landroid/content/Context;Landroid/database/Cursor;)Lcom/android/mms/data/Conversation;

    move-result-object v0

    .line 1079
    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v2

    .line 1080
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 1105
    :cond_0
    :goto_0
    invoke-super {p0, p1}, Landroid/app/ListActivity;->onContextItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    return v0

    .line 1082
    :pswitch_0
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mQueryHandler:Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;

    invoke-static {v2, v3, v0}, Lcom/android/mms/ui/ConversationList;->confirmDeleteThread(JLandroid/content/AsyncQueryHandler;)V

    goto :goto_0

    .line 1086
    :pswitch_1
    invoke-virtual {p0, v2, v3}, Lcom/android/mms/ui/ConversationList;->openThread(J)V

    goto :goto_0

    .line 1090
    :pswitch_2
    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/android/mms/data/ContactList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/data/Contact;

    .line 1091
    new-instance v1, Landroid/content/Intent;

    const-string/jumbo v2, "android.intent.action.VIEW"

    invoke-virtual {v0}, Lcom/android/mms/data/Contact;->getUri()Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1092
    const/high16 v0, 0x80000

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 1093
    invoke-virtual {p0, v1}, Lcom/android/mms/ui/ConversationList;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 1097
    :pswitch_3
    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/android/mms/data/ContactList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/data/Contact;

    invoke-virtual {v0}, Lcom/android/mms/data/Contact;->getNumber()Ljava/lang/String;

    move-result-object v0

    .line 1098
    invoke-static {v0}, Lcom/android/mms/ui/ConversationList;->createAddContactIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ConversationList;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 1080
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .prologue
    const/4 v5, 0x0

    const/4 v4, -0x1

    const/4 v3, 0x0

    .line 233
    invoke-super {p0, p1}, Landroid/app/ListActivity;->onCreate(Landroid/os/Bundle;)V

    .line 234
    invoke-static {p0}, Lcom/android/mms/ui/MessageUtils;->checkPermissionsIfNeeded(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 235
    return-void

    .line 238
    :cond_0
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getApplication()Landroid/app/Application;

    move-result-object v0

    invoke-static {v0}, Lcom/android/mms/data/RecipientIdCache;->init(Landroid/content/Context;)V

    .line 240
    const v0, 0x7f040015

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ConversationList;->setContentView(I)V

    .line 243
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 244
    const/high16 v1, -0x80000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 245
    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 246
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x2000

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 247
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070048

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 249
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMailboxMode()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 250
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/MailBoxMessageList;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 251
    invoke-virtual {p0, v0, v4}, Lcom/android/mms/ui/ConversationList;->startActivityIfNeeded(Landroid/content/Intent;I)Z

    .line 252
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->finish()V

    .line 253
    return-void

    .line 256
    :cond_1
    iput-boolean v3, p0, Lcom/android/mms/ui/ConversationList;->mIsNotiShows:Z

    .line 257
    const v0, 0x7f0f0020

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ConversationList;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mSmsPromoBannerView:Landroid/view/View;

    .line 259
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mSmsPromoBannerView:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 260
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->initCreateNewMessageButton()V

    .line 261
    const v0, 0x7f0f0085

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ConversationList;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mInboxLable:Landroid/widget/TextView;

    .line 263
    const v0, 0x7f0f0083

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ConversationList;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mHeadLayout:Landroid/widget/LinearLayout;

    .line 264
    const v0, 0x7f0f0084

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ConversationList;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mSelectNum:Landroid/widget/TextView;

    .line 266
    new-instance v0, Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;-><init>(Lcom/android/mms/ui/ConversationList;Landroid/content/ContentResolver;)V

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mQueryHandler:Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;

    .line 268
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getListView()Landroid/widget/ListView;

    move-result-object v1

    .line 269
    const v0, 0x7f0f0087

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ConversationList;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mEmptyView:Landroid/widget/LinearLayout;

    .line 271
    const v0, 0x7f0f004f

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ConversationList;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mEmptyTextview:Landroid/widget/TextView;

    .line 272
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mEmptyTextview:Landroid/widget/TextView;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 274
    const v0, 0x7f0f0086

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ConversationList;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mSelectAllView:Landroid/widget/TextView;

    .line 275
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mSelectAllView:Landroid/widget/TextView;

    new-instance v2, Lcom/android/mms/ui/ConversationList$6;

    invoke-direct {v2, p0}, Lcom/android/mms/ui/ConversationList$6;-><init>(Lcom/android/mms/ui/ConversationList;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 286
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mSelectAllView:Landroid/widget/TextView;

    new-instance v2, Lcom/android/mms/ui/ConversationList$7;

    invoke-direct {v2, p0, v1}, Lcom/android/mms/ui/ConversationList$7;-><init>(Lcom/android/mms/ui/ConversationList;Landroid/widget/ListView;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 300
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mThreadListKeyListener:Landroid/view/View$OnKeyListener;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 303
    invoke-virtual {v1, v5}, Landroid/widget/ListView;->setMultiChoiceModeListener(Landroid/widget/AbsListView$MultiChoiceModeListener;)V

    .line 305
    new-instance v0, Lcom/android/mms/ui/ConversationList$8;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ConversationList$8;-><init>(Lcom/android/mms/ui/ConversationList;)V

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 331
    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->initListAdapter()V

    .line 335
    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->createProgressDialog()Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mProgressDialog:Landroid/app/ProgressDialog;

    .line 337
    const v0, 0x7f0a0005

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ConversationList;->setTitle(I)V

    .line 339
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mHandler:Landroid/os/Handler;

    .line 340
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mPrefs:Landroid/content/SharedPreferences;

    .line 341
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mPrefs:Landroid/content/SharedPreferences;

    const-string/jumbo v1, "checked_message_limits"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 343
    if-nez v0, :cond_2

    .line 344
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->runOneTimeStorageLimitCheckForLegacyMessages()V

    .line 347
    :cond_2
    if-eqz p1, :cond_4

    .line 348
    const-string/jumbo v0, "last_list_pos"

    invoke-virtual {p1, v0, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/ConversationList;->mSavedFirstVisiblePosition:I

    .line 350
    const-string/jumbo v0, "last_list_offset"

    invoke-virtual {p1, v0, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/ConversationList;->mSavedFirstItemOffset:I

    .line 356
    :goto_0
    :try_start_0
    invoke-static {p0}, Lcom/android/mms/ui/MessageUtils;->isWfcUnavailable(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 357
    invoke-static {p0}, Lcom/android/mms/ui/MessageUtils;->pupConnectWifiNotification(Landroid/content/Context;)V
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 363
    :cond_3
    :goto_1
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getMenuBar()Landroid/widget/MenuBar;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mMenuBar:Landroid/widget/MenuBar;

    .line 364
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0, p0}, Landroid/widget/MenuBar;->setMenuBarListener(Landroid/widget/MenuBar$MenuBarListener;)V

    .line 366
    return-void

    .line 352
    :cond_4
    iput v4, p0, Lcom/android/mms/ui/ConversationList;->mSavedFirstVisiblePosition:I

    .line 353
    iput v3, p0, Lcom/android/mms/ui/ConversationList;->mSavedFirstItemOffset:I

    goto :goto_0

    .line 359
    :catch_0
    move-exception v0

    .line 360
    const-string/jumbo v0, "Mms"

    const-string/jumbo v1, "SettingNotFoundException wfc"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v1, 0x0

    .line 818
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMailboxMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 819
    return v5

    .line 821
    :cond_0
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v2, 0x7f0e0001

    invoke-virtual {v0, v2, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 823
    const v0, 0x7f0f017e

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 824
    if-eqz v0, :cond_1

    .line 825
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 828
    :cond_1
    const v0, 0x7f0f0181

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v2

    .line 829
    invoke-interface {v2, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 830
    if-eqz v2, :cond_3

    .line 832
    invoke-static {p0}, Lcom/android/mmswrapper/ConstantsWrapper;->getConfigCellBroadcastAppLinks(Landroid/content/Context;)Z

    move-result v0

    .line 834
    if-eqz v0, :cond_2

    .line 835
    :try_start_0
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 836
    const-string/jumbo v4, "com.android.cellbroadcastreceiver"

    invoke-virtual {v3, v4}, Landroid/content/pm/PackageManager;->getApplicationEnabledSetting(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v3

    .line 837
    const/4 v4, 0x2

    .line 836
    if-ne v3, v4, :cond_2

    move v0, v1

    .line 844
    :cond_2
    :goto_0
    if-nez v0, :cond_3

    .line 845
    invoke-interface {v2, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 849
    :cond_3
    return v5

    .line 841
    :catch_0
    move-exception v0

    move v0, v1

    .line 842
    goto :goto_0
.end method

.method protected onDestroy()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 725
    invoke-super {p0}, Landroid/app/ListActivity;->onDestroy()V

    .line 726
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mListAdapter:Lcom/android/mms/ui/ConversationListAdapter;

    if-eqz v0, :cond_0

    .line 727
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mListAdapter:Lcom/android/mms/ui/ConversationListAdapter;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/ConversationListAdapter;->changeCursor(Landroid/database/Cursor;)V

    .line 729
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_1

    .line 730
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/mms/ui/ConversationList;->mShowProgressDialogRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 732
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mProgressDialog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 733
    const-string/jumbo v0, "dismiss progress dialog"

    invoke-static {v0}, Lcom/android/mms/LogTag;->debugD(Ljava/lang/String;)V

    .line 734
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 736
    :cond_2
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->removeDialogs()V

    .line 737
    invoke-static {}, Lcom/android/mms/data/Contact;->clearListener()V

    .line 738
    return-void
.end method

.method public onDraftChanged(JZ)V
    .locals 3

    .prologue
    .line 758
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mQueryHandler:Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;

    new-instance v1, Lcom/android/mms/ui/ConversationList$13;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/android/mms/ui/ConversationList$13;-><init>(Lcom/android/mms/ui/ConversationList;JZ)V

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;->post(Ljava/lang/Runnable;)Z

    .line 767
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    .prologue
    .line 1124
    const/16 v0, 0x54

    if-ne p1, v0, :cond_1

    iget-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mMultiChoiceMode:Z

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    .line 1125
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080011

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1126
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/SearchActivityExtend;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1127
    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lcom/android/mms/ui/ConversationList;->startActivityIfNeeded(Landroid/content/Intent;I)Z

    .line 1129
    :cond_0
    const/4 v0, 0x1

    return v0

    .line 1132
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/app/ListActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 2185
    if-ne p1, v1, :cond_0

    .line 2186
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->onClickLSK()Z

    move-result v0

    return v0

    .line 2189
    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 2190
    sget-object v0, Lcom/android/mms/ui/ConversationList;->mSelectedThreadIds:Ljava/util/HashSet;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/android/mms/ui/ConversationList;->mSelectedThreadIds:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 2191
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->onClickRSK()Z

    move-result v0

    return v0

    .line 2196
    :cond_1
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    .line 2198
    sget-boolean v0, Lcom/android/mms/ui/ConversationList;->mSelectMode:Z

    if-eqz v0, :cond_2

    .line 2199
    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->exitSelectMode()V

    .line 2200
    return v1

    .line 2203
    :cond_2
    invoke-super {p0, p1, p2}, Landroid/app/ListActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 2206
    :cond_3
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0, p1, p2}, Landroid/widget/MenuBar;->onKeyUp(ILandroid/view/KeyEvent;)Z

    .line 2207
    return v1
.end method

.method protected onListItemClick(Landroid/widget/ListView;Landroid/view/View;IJ)V
    .locals 7

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 944
    const-string/jumbo v0, "mmstime"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start conversation onListItemClick time is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 945
    iget-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mIsNotiShows:Z

    if-eqz v0, :cond_0

    if-nez p3, :cond_0

    .line 946
    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->openMmsNotificationList()V

    .line 947
    return-void

    .line 951
    :cond_0
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/widget/ListView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/database/Cursor;

    .line 952
    if-eqz v0, :cond_1

    invoke-interface {v0}, Landroid/database/Cursor;->getPosition()I

    move-result v1

    if-gez v1, :cond_2

    .line 953
    :cond_1
    return-void

    .line 955
    :cond_2
    invoke-static {p0, v0}, Lcom/android/mms/data/Conversation;->from(Landroid/content/Context;Landroid/database/Cursor;)Lcom/android/mms/data/Conversation;

    move-result-object v1

    .line 956
    invoke-virtual {v1}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v2

    .line 961
    sget-boolean v1, Lcom/android/mms/ui/ConversationList;->mSelectMode:Z

    if-nez v1, :cond_3

    sget-boolean v1, Lcom/android/mms/ui/ConversationList;->mMarkReadMode:Z

    if-nez v1, :cond_3

    sget-boolean v1, Lcom/android/mms/ui/ConversationList;->mMarkUnreadMode:Z

    if-eqz v1, :cond_6

    .line 963
    :cond_3
    sget-object v1, Lcom/android/mms/ui/ConversationList;->mSelectedThreadIds:Ljava/util/HashSet;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 964
    sget-object v1, Lcom/android/mms/ui/ConversationList;->mSelectedThreadIds:Ljava/util/HashSet;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 965
    check-cast p2, Lcom/android/mms/ui/ConversationListItem;

    invoke-virtual {p2, v5}, Lcom/android/mms/ui/ConversationListItem;->updateView(Z)V

    .line 972
    :goto_0
    iget-object v1, p0, Lcom/android/mms/ui/ConversationList;->mListAdapter:Lcom/android/mms/ui/ConversationListAdapter;

    sget-object v2, Lcom/android/mms/ui/ConversationList;->mSelectedThreadIds:Ljava/util/HashSet;

    invoke-virtual {v1, v2}, Lcom/android/mms/ui/ConversationListAdapter;->UpdateSelectedThreadIds(Ljava/util/HashSet;)V

    .line 975
    sget-object v1, Lcom/android/mms/ui/ConversationList;->mSelectedThreadIds:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->size()I

    move-result v1

    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-ne v1, v0, :cond_5

    .line 976
    iput-boolean v6, p0, Lcom/android/mms/ui/ConversationList;->mHasSelectAll:Z

    .line 982
    :goto_1
    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->updateMenuBar()V

    .line 983
    return-void

    .line 968
    :cond_4
    sget-object v1, Lcom/android/mms/ui/ConversationList;->mSelectedThreadIds:Ljava/util/HashSet;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 969
    check-cast p2, Lcom/android/mms/ui/ConversationListItem;

    invoke-virtual {p2, v6}, Lcom/android/mms/ui/ConversationListItem;->updateView(Z)V

    goto :goto_0

    .line 979
    :cond_5
    iput-boolean v5, p0, Lcom/android/mms/ui/ConversationList;->mHasSelectAll:Z

    goto :goto_1

    .line 990
    :cond_6
    invoke-virtual {p0, v2, v3}, Lcom/android/mms/ui/ConversationList;->openThread(J)V

    .line 991
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    .prologue
    .line 674
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->startAsyncQuery()V

    .line 675
    return-void
.end method

.method public onOptionMenuClick(I)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 2138
    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    .line 2140
    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->inSelectMode()V

    .line 2176
    :cond_0
    :goto_0
    return-void

    .line 2141
    :cond_1
    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    .line 2142
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->checkAll()V

    .line 2143
    invoke-static {p0}, Lcom/android/mms/data/Conversation;->createNew(Landroid/content/Context;)Lcom/android/mms/data/Conversation;

    move-result-object v0

    .line 2144
    sget-object v1, Lcom/android/mms/ui/ConversationList;->mSelectedThreadIds:Ljava/util/HashSet;

    invoke-virtual {v0, v1}, Lcom/android/mms/data/Conversation;->startMarkRead(Ljava/util/Collection;)V

    .line 2145
    sput-object v3, Lcom/android/mms/ui/ConversationList;->mSelectedThreadIds:Ljava/util/HashSet;

    goto :goto_0

    .line 2147
    :cond_2
    const/4 v0, 0x2

    if-ne p1, v0, :cond_3

    .line 2148
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/MessagingPreferenceActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 2149
    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lcom/android/mms/ui/ConversationList;->startActivityIfNeeded(Landroid/content/Intent;I)Z

    goto :goto_0

    .line 2150
    :cond_3
    if-nez p1, :cond_6

    .line 2152
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getListView()Landroid/widget/ListView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/ListView;->getSelectedItemPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/database/Cursor;

    .line 2153
    if-eqz v0, :cond_4

    invoke-interface {v0}, Landroid/database/Cursor;->getPosition()I

    move-result v1

    if-gez v1, :cond_5

    .line 2154
    :cond_4
    return-void

    .line 2156
    :cond_5
    invoke-static {p0, v0}, Lcom/android/mms/data/Conversation;->from(Landroid/content/Context;Landroid/database/Cursor;)Lcom/android/mms/data/Conversation;

    move-result-object v0

    .line 2157
    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v0

    .line 2158
    iget-object v2, p0, Lcom/android/mms/ui/ConversationList;->mQueryHandler:Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;

    invoke-static {v0, v1, v2}, Lcom/android/mms/ui/ConversationList;->confirmDeleteThread(JLandroid/content/AsyncQueryHandler;)V

    goto :goto_0

    .line 2160
    :cond_6
    const/4 v0, 0x3

    if-ne p1, v0, :cond_7

    .line 2161
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/SearchConversationActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 2162
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ConversationList;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 2164
    :cond_7
    const/16 v0, 0x3ea

    if-ne p1, v0, :cond_9

    .line 2165
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/mms/data/ContactList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/data/Contact;

    invoke-virtual {v0}, Lcom/android/mms/data/Contact;->getNumber()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 2166
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/mms/data/ContactList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/data/Contact;

    invoke-virtual {v0}, Lcom/android/mms/data/Contact;->getNumber()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa

    invoke-static {p0, v0, v1}, Lcom/android/mms/ui/MessageUtils;->createNewContact(Landroid/content/Context;Ljava/lang/String;I)V

    goto/16 :goto_0

    .line 2168
    :cond_8
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/mms/data/ContactList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/data/Contact;

    invoke-virtual {v0}, Lcom/android/mms/data/Contact;->getNumber()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xb

    invoke-static {p0, v0, v1}, Lcom/android/mms/ui/MessageUtils;->createNewContact(Landroid/content/Context;Ljava/lang/String;I)V

    goto/16 :goto_0

    .line 2170
    :cond_9
    const/16 v0, 0x3eb

    if-ne p1, v0, :cond_0

    .line 2171
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/mms/data/ContactList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/data/Contact;

    invoke-virtual {v0}, Lcom/android/mms/data/Contact;->getNumber()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/mms/ui/ConversationList;->createAddContactIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ConversationList;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_0
.end method

.method public onOptionMenuDismiss()V
    .locals 0

    .prologue
    .line 2181
    return-void
.end method

.method public onOptionMenuShow()V
    .locals 0

    .prologue
    .line 2133
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 4

    .prologue
    const/4 v3, -0x1

    const/4 v2, 0x1

    .line 896
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 929
    :pswitch_0
    return v2

    .line 898
    :pswitch_1
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/SearchConversationActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 899
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ConversationList;->startActivity(Landroid/content/Intent;)V

    .line 900
    return v2

    .line 903
    :pswitch_2
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mQueryHandler:Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;

    const-wide/16 v2, -0x1

    invoke-static {v2, v3, v0}, Lcom/android/mms/ui/ConversationList;->confirmDeleteThread(JLandroid/content/AsyncQueryHandler;)V

    .line 931
    :goto_0
    const/4 v0, 0x0

    return v0

    .line 906
    :pswitch_3
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/MessagingPreferenceActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 907
    invoke-virtual {p0, v0, v3}, Lcom/android/mms/ui/ConversationList;->startActivityIfNeeded(Landroid/content/Intent;I)Z

    goto :goto_0

    .line 910
    :pswitch_4
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/MailBoxMessageList;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 911
    invoke-virtual {p0, v0, v3}, Lcom/android/mms/ui/ConversationList;->startActivityIfNeeded(Landroid/content/Intent;I)Z

    .line 912
    invoke-static {v2}, Lcom/android/mms/ui/MessageUtils;->setMailboxMode(Z)V

    .line 913
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->finish()V

    goto :goto_0

    .line 916
    :pswitch_5
    invoke-static {p0}, Lcom/android/mms/LogTag;->dumpInternalTables(Landroid/content/Context;)V

    goto :goto_0

    .line 919
    :pswitch_6
    invoke-static {p0}, Lcom/android/mms/ui/MessageUtils;->showMemoryStatusDialog(Landroid/content/Context;)V

    goto :goto_0

    .line 923
    :pswitch_7
    :try_start_0
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->getCellBroadcastIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ConversationList;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 927
    :goto_1
    return v2

    .line 924
    :catch_0
    move-exception v0

    .line 925
    const-string/jumbo v0, "Mms"

    const-string/jumbo v1, "ActivityNotFoundException for CellBroadcastListActivity"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 896
    nop

    :pswitch_data_0
    .packed-switch 0x7f0f017a
        :pswitch_1
        :pswitch_0
        :pswitch_3
        :pswitch_4
        :pswitch_0
        :pswitch_6
        :pswitch_2
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method

.method public onPause()V
    .locals 3

    .prologue
    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 378
    invoke-super {p0}, Landroid/app/ListActivity;->onPause()V

    .line 381
    iget-object v1, p0, Lcom/android/mms/ui/ConversationList;->mListAdapter:Lcom/android/mms/ui/ConversationListAdapter;

    if-eqz v1, :cond_0

    .line 382
    iget-object v1, p0, Lcom/android/mms/ui/ConversationList;->mListAdapter:Lcom/android/mms/ui/ConversationListAdapter;

    invoke-virtual {v1, v2}, Lcom/android/mms/ui/ConversationListAdapter;->setOnContentChangedListener(Lcom/android/mms/ui/ConversationListAdapter$OnContentChangedListener;)V

    .line 388
    :cond_0
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getListView()Landroid/widget/ListView;

    move-result-object v1

    .line 389
    if-eqz v1, :cond_1

    .line 390
    invoke-virtual {v1}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v2

    iput v2, p0, Lcom/android/mms/ui/ConversationList;->mSavedFirstVisiblePosition:I

    .line 391
    invoke-virtual {v1, v0}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 392
    if-nez v1, :cond_3

    :goto_0
    iput v0, p0, Lcom/android/mms/ui/ConversationList;->mSavedFirstItemOffset:I

    .line 395
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mMenuBar:Landroid/widget/MenuBar;

    if-eqz v0, :cond_2

    .line 396
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0}, Landroid/widget/MenuBar;->dismissOptionMenu()V

    .line 399
    :cond_2
    return-void

    .line 392
    :cond_3
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v0

    goto :goto_0
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 856
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMailboxMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 857
    return v3

    .line 859
    :cond_0
    const v0, 0x7f0f0180

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 860
    if-eqz v0, :cond_1

    .line 861
    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 864
    :cond_1
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080009

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_3

    .line 865
    const v0, 0x7f0f017d

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 866
    if-eqz v0, :cond_2

    .line 867
    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 869
    :cond_2
    const v0, 0x7f0f017f

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 870
    if-eqz v0, :cond_3

    .line 871
    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 876
    :cond_3
    const v0, 0x7f0f0182

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 877
    if-eqz v0, :cond_4

    .line 878
    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 882
    :cond_4
    return v3
.end method

.method protected onResume()V
    .locals 2

    .prologue
    .line 497
    invoke-super {p0}, Landroid/app/ListActivity;->onResume()V

    .line 499
    invoke-static {p0}, Lcom/android/mms/MmsConfig;->isSmsEnabled(Landroid/content/Context;)Z

    move-result v0

    .line 500
    iget-boolean v1, p0, Lcom/android/mms/ui/ConversationList;->mIsSmsEnabled:Z

    if-eq v0, v1, :cond_0

    .line 501
    iput-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mIsSmsEnabled:Z

    .line 502
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->invalidateOptionsMenu()V

    .line 504
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mIsSmsEnabled:Z

    .line 506
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getListView()Landroid/widget/ListView;

    .line 507
    iget-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mIsSmsEnabled:Z

    .line 516
    iget-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mIsSmsEnabled:Z

    if-nez v0, :cond_1

    invoke-static {p0}, Lcom/android/mms/MmsConfig;->isSmsPromoDismissed(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 517
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mSmsPromoBannerView:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 522
    :goto_0
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mListAdapter:Lcom/android/mms/ui/ConversationListAdapter;

    iget-object v1, p0, Lcom/android/mms/ui/ConversationList;->mContentChangedListener:Lcom/android/mms/ui/ConversationListAdapter$OnContentChangedListener;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/ConversationListAdapter;->setOnContentChangedListener(Lcom/android/mms/ui/ConversationListAdapter$OnContentChangedListener;)V

    .line 523
    iget-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mDoOnceAfterFirstQuery:Z

    if-nez v0, :cond_2

    .line 524
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->startAsyncQuery()V

    .line 526
    :cond_2
    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->updateMenuBar()V

    .line 527
    return-void

    .line 519
    :cond_3
    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->initSmsPromoBanner()V

    .line 520
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mSmsPromoBannerView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .prologue
    .line 370
    invoke-super {p0, p1}, Landroid/app/ListActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 372
    const-string/jumbo v0, "last_list_pos"

    iget v1, p0, Lcom/android/mms/ui/ConversationList;->mSavedFirstVisiblePosition:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 373
    const-string/jumbo v0, "last_list_offset"

    iget v1, p0, Lcom/android/mms/ui/ConversationList;->mSavedFirstItemOffset:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 374
    return-void
.end method

.method public onSearchRequested()Z
    .locals 2

    .prologue
    .line 887
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080011

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 889
    const/4 v0, 0x0

    return v0

    .line 891
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected onStart()V
    .locals 2

    .prologue
    .line 679
    invoke-super {p0}, Landroid/app/ListActivity;->onStart()V

    .line 681
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 682
    const/16 v1, 0xef

    .line 681
    invoke-static {v0, v1}, Lcom/android/mms/transaction/MessagingNotification;->cancelNotification(Landroid/content/Context;I)V

    .line 684
    invoke-static {}, Lcom/android/mms/util/DraftCache;->getInstance()Lcom/android/mms/util/DraftCache;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/mms/util/DraftCache;->addOnDraftChangedListener(Lcom/android/mms/util/DraftCache$OnDraftChangedListener;)V

    .line 686
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mDoOnceAfterFirstQuery:Z

    .line 688
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->startAsyncQuery()V

    .line 703
    invoke-static {}, Lcom/android/mms/data/Conversation;->loadingThreads()Z

    move-result v0

    if-nez v0, :cond_0

    .line 704
    invoke-static {}, Lcom/android/mms/data/Contact;->invalidateCache()V

    .line 706
    :cond_0
    return-void
.end method

.method protected onStop()V
    .locals 1

    .prologue
    .line 710
    invoke-super {p0}, Landroid/app/ListActivity;->onStop()V

    .line 712
    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->stopAsyncQuery()V

    .line 714
    invoke-static {}, Lcom/android/mms/util/DraftCache;->getInstance()Lcom/android/mms/util/DraftCache;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/mms/util/DraftCache;->removeOnDraftChangedListener(Lcom/android/mms/util/DraftCache$OnDraftChangedListener;)V

    .line 716
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ConversationList;->unbindListeners(Ljava/util/Collection;)V

    .line 721
    return-void
.end method

.method public openThread(J)V
    .locals 1

    .prologue
    .line 1021
    invoke-static {p0, p1, p2}, Lcom/android/mms/ui/ComposeMessageActivity;->createIntent(Landroid/content/Context;J)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ConversationList;->startActivity(Landroid/content/Intent;)V

    .line 1022
    return-void
.end method

.method public declared-synchronized runOneTimeStorageLimitCheckForLegacyMessages()V
    .locals 3

    .prologue
    monitor-enter p0

    .line 614
    :try_start_0
    invoke-static {p0}, Lcom/android/mms/util/Recycler;->isAutoDeleteEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 618
    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->markCheckedMessageLimit()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    .line 619
    return-void

    .line 621
    :cond_0
    :try_start_1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/android/mms/ui/ConversationList$12;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ConversationList$12;-><init>(Lcom/android/mms/ui/ConversationList;)V

    .line 657
    const-string/jumbo v2, "ConversationList.runOneTimeStorageLimitCheckForLegacyMessages"

    .line 621
    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    .line 658
    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public startAsyncQuery()V
    .locals 8

    .prologue
    .line 771
    :try_start_0
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mListAdapter:Lcom/android/mms/ui/ConversationListAdapter;

    if-nez v0, :cond_0

    .line 772
    const-string/jumbo v0, "Mms"

    const-string/jumbo v1, "startAsyncQuery null adapter"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 773
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->finish()V

    .line 774
    return-void

    .line 776
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mEmptyView:Landroid/widget/LinearLayout;

    .line 779
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mQueryHandler:Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;

    if-nez v0, :cond_1

    .line 780
    new-instance v0, Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;

    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;-><init>(Lcom/android/mms/ui/ConversationList;Landroid/content/ContentResolver;)V

    iput-object v0, p0, Lcom/android/mms/ui/ConversationList;->mQueryHandler:Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;

    .line 791
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mQueryHandler:Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;

    const-string/jumbo v1, "_id IN (SELECT DISTINCT thread_id FROM sms where thread_id NOT NULL UNION SELECT DISTINCT thread_id FROM pdu where thread_id NOT NULL)"

    const/16 v2, 0x6a5

    invoke-static {v0, v2, v1}, Lcom/android/mms/data/Conversation;->startQuery(Landroid/content/AsyncQueryHandler;ILjava/lang/String;)V

    .line 792
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ConversationList;->toggleNotificationGroup(Z)V

    .line 794
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mQueryHandler:Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;

    const-string/jumbo v1, "read=0 and _id IN (SELECT DISTINCT thread_id FROM sms where thread_id NOT NULL UNION SELECT DISTINCT thread_id FROM pdu where thread_id NOT NULL)"

    const/16 v2, 0x6a6

    invoke-static {v0, v2, v1}, Lcom/android/mms/data/Conversation;->startQuery(Landroid/content/AsyncQueryHandler;ILjava/lang/String;)V

    .line 797
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mQueryHandler:Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v3, Landroid/provider/Telephony$Mms$Inbox;->CONTENT_URI:Landroid/net/Uri;

    .line 798
    const/4 v1, 0x4

    new-array v4, v1, [Ljava/lang/String;

    const-string/jumbo v1, "_id"

    const/4 v5, 0x0

    aput-object v1, v4, v5

    const-string/jumbo v1, "read"

    const/4 v5, 0x1

    aput-object v1, v4, v5

    const-string/jumbo v1, "date"

    const/4 v5, 0x2

    aput-object v1, v4, v5

    const-string/jumbo v1, "m_type"

    const/4 v5, 0x3

    aput-object v1, v4, v5

    const-string/jumbo v5, "m_type = ?"

    .line 799
    const/4 v1, 0x1

    new-array v6, v1, [Ljava/lang/String;

    const-string/jumbo v1, "130"

    const/4 v7, 0x0

    aput-object v1, v6, v7

    const-string/jumbo v7, "date DESC"

    .line 797
    const/16 v1, 0x6a9

    invoke-virtual/range {v0 .. v7}, Lcom/android/mms/ui/ConversationList$ThreadListQueryHandler;->startQuery(ILjava/lang/Object;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 805
    :goto_0
    return-void

    .line 802
    :catch_0
    move-exception v0

    .line 803
    invoke-static {p0, v0}, Landroid/database/sqlite/SqliteWrapper;->checkSQLiteException(Landroid/content/Context;Landroid/database/sqlite/SQLiteException;)V

    goto :goto_0
.end method

.method public unCheckAll()V
    .locals 2

    .prologue
    .line 1834
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/mms/ui/ConversationList;->mHasSelectAll:Z

    .line 1835
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationList;->getListAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    invoke-interface {v0}, Landroid/widget/ListAdapter;->getCount()I

    .line 1840
    sget-object v0, Lcom/android/mms/ui/ConversationList;->mSelectedThreadIds:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 1841
    invoke-direct {p0}, Lcom/android/mms/ui/ConversationList;->updateMenuBar()V

    .line 1842
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mListAdapter:Lcom/android/mms/ui/ConversationListAdapter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/ConversationListAdapter;->UpdateSelectedThreadIds(Ljava/util/HashSet;)V

    .line 1843
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList;->mListAdapter:Lcom/android/mms/ui/ConversationListAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/ConversationListAdapter;->notifyDataSetChanged()V

    .line 1844
    return-void
.end method
