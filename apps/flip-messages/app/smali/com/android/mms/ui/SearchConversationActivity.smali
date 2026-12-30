.class public Lcom/android/mms/ui/SearchConversationActivity;
.super Landroid/app/Activity;
.source "SearchConversationActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/MenuBar$MenuBarListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/ui/SearchConversationActivity$MyHandler;,
        Lcom/android/mms/ui/SearchConversationActivity$QueryAddressTask;,
        Lcom/android/mms/ui/SearchConversationActivity$ThreadListQueryHandler;
    }
.end annotation


# static fields
.field private static final SEARCH_URI:Landroid/net/Uri;


# instance fields
.field private mAdapter:Lcom/android/mms/ui/ConversationListRecylerAdapter;

.field private mHandler:Lcom/android/mms/ui/SearchConversationActivity$MyHandler;

.field private mLayoutManager:Landroid/support/v7/widget/RecyclerView$LayoutManager;

.field private mMenuBar:Landroid/widget/MenuBar;

.field public mQueryHandler:Lcom/android/mms/ui/SearchConversationActivity$ThreadListQueryHandler;

.field private mQueryString:Ljava/lang/String;

.field private mQueryTask:Lcom/android/mms/ui/SearchConversationActivity$QueryAddressTask;

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;

.field private mSearchLayout:Landroid/widget/RelativeLayout;

.field private mSearchView:Landroid/widget/AutoCompleteTextView;

.field private mTitleText:Landroid/widget/TextView;


# direct methods
.method static synthetic -get0()Landroid/net/Uri;
    .locals 1

    sget-object v0, Lcom/android/mms/ui/SearchConversationActivity;->SEARCH_URI:Landroid/net/Uri;

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/mms/ui/SearchConversationActivity;)Lcom/android/mms/ui/ConversationListRecylerAdapter;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mAdapter:Lcom/android/mms/ui/ConversationListRecylerAdapter;

    return-object v0
.end method

.method static synthetic -get2(Lcom/android/mms/ui/SearchConversationActivity;)Lcom/android/mms/ui/SearchConversationActivity$MyHandler;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mHandler:Lcom/android/mms/ui/SearchConversationActivity$MyHandler;

    return-object v0
.end method

.method static synthetic -get3(Lcom/android/mms/ui/SearchConversationActivity;)Landroid/widget/MenuBar;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mMenuBar:Landroid/widget/MenuBar;

    return-object v0
.end method

.method static synthetic -get4(Lcom/android/mms/ui/SearchConversationActivity;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mQueryString:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic -get5(Lcom/android/mms/ui/SearchConversationActivity;)Lcom/android/mms/ui/SearchConversationActivity$QueryAddressTask;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mQueryTask:Lcom/android/mms/ui/SearchConversationActivity$QueryAddressTask;

    return-object v0
.end method

.method static synthetic -get6(Lcom/android/mms/ui/SearchConversationActivity;)Landroid/widget/RelativeLayout;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mSearchLayout:Landroid/widget/RelativeLayout;

    return-object v0
.end method

.method static synthetic -set0(Lcom/android/mms/ui/SearchConversationActivity;Lcom/android/mms/ui/SearchConversationActivity$QueryAddressTask;)Lcom/android/mms/ui/SearchConversationActivity$QueryAddressTask;
    .locals 0

    iput-object p1, p0, Lcom/android/mms/ui/SearchConversationActivity;->mQueryTask:Lcom/android/mms/ui/SearchConversationActivity$QueryAddressTask;

    return-object p1
.end method

.method static synthetic -wrap0(Lcom/android/mms/ui/SearchConversationActivity;Lcom/android/mms/ui/ConversationListItem;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/SearchConversationActivity;->handleMessageClick(Lcom/android/mms/ui/ConversationListItem;)V

    return-void
.end method

.method static synthetic -wrap1(Lcom/android/mms/ui/SearchConversationActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/mms/ui/SearchConversationActivity;->logD(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic -wrap2(Lcom/android/mms/ui/SearchConversationActivity;Ljava/lang/CharSequence;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/mms/ui/SearchConversationActivity;->updateViews(Ljava/lang/CharSequence;Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 76
    const-string/jumbo v0, "content://mms-sms/search-message"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/android/mms/ui/SearchConversationActivity;->SEARCH_URI:Landroid/net/Uri;

    .line 71
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 71
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 94
    new-instance v0, Lcom/android/mms/ui/SearchConversationActivity$MyHandler;

    invoke-direct {v0, p0, v1}, Lcom/android/mms/ui/SearchConversationActivity$MyHandler;-><init>(Lcom/android/mms/ui/SearchConversationActivity;Lcom/android/mms/ui/SearchConversationActivity$MyHandler;)V

    iput-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mHandler:Lcom/android/mms/ui/SearchConversationActivity$MyHandler;

    .line 95
    iput-object v1, p0, Lcom/android/mms/ui/SearchConversationActivity;->mQueryTask:Lcom/android/mms/ui/SearchConversationActivity$QueryAddressTask;

    .line 71
    return-void
.end method

.method private handleMessageClick(Lcom/android/mms/ui/ConversationListItem;)V
    .locals 5

    .prologue
    .line 252
    invoke-virtual {p1}, Lcom/android/mms/ui/ConversationListItem;->getConversation()Lcom/android/mms/data/Conversation;

    move-result-object v0

    .line 253
    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v0

    .line 254
    const-string/jumbo v2, "SearchConvActivity"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "handleMessageClick:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Lcom/android/mms/ui/SearchConversationActivity;->logD(Ljava/lang/String;Ljava/lang/String;)V

    .line 256
    const-class v2, Lcom/android/mms/ui/SearchConversationActivity;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    .line 255
    invoke-static {p0, v0, v1, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->createIntent(Landroid/content/Context;JLjava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 257
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SearchConversationActivity;->startActivity(Landroid/content/Intent;)V

    .line 258
    return-void
.end method

.method private initViews()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 170
    const v0, 0x7f0f00e4

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SearchConversationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mTitleText:Landroid/widget/TextView;

    .line 171
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mTitleText:Landroid/widget/TextView;

    const v1, 0x7f0a000e

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 173
    new-instance v0, Lcom/android/mms/ui/ConversationListRecylerAdapter;

    .line 175
    new-instance v1, Lcom/android/mms/ui/SearchConversationActivity$1;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/SearchConversationActivity$1;-><init>(Lcom/android/mms/ui/SearchConversationActivity;)V

    .line 182
    new-instance v2, Lcom/android/mms/ui/SearchConversationActivity$2;

    invoke-direct {v2, p0}, Lcom/android/mms/ui/SearchConversationActivity$2;-><init>(Lcom/android/mms/ui/SearchConversationActivity;)V

    .line 173
    invoke-direct {v0, p0, v3, v1, v2}, Lcom/android/mms/ui/ConversationListRecylerAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V

    iput-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mAdapter:Lcom/android/mms/ui/ConversationListRecylerAdapter;

    .line 190
    const v0, 0x7f0f013f

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SearchConversationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 191
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 192
    new-instance v0, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-direct {v0, p0}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mLayoutManager:Landroid/support/v7/widget/RecyclerView$LayoutManager;

    .line 193
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/android/mms/ui/SearchConversationActivity;->mLayoutManager:Landroid/support/v7/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 194
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/android/mms/ui/SearchConversationActivity;->mAdapter:Lcom/android/mms/ui/ConversationListRecylerAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 195
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setFocusable(Z)V

    .line 205
    new-instance v0, Lcom/android/mms/ui/SearchConversationActivity$QueryAddressTask;

    invoke-direct {v0, p0, v3}, Lcom/android/mms/ui/SearchConversationActivity$QueryAddressTask;-><init>(Lcom/android/mms/ui/SearchConversationActivity;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mQueryTask:Lcom/android/mms/ui/SearchConversationActivity$QueryAddressTask;

    .line 206
    const v0, 0x7f0f013c

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SearchConversationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mSearchLayout:Landroid/widget/RelativeLayout;

    .line 207
    const v0, 0x7f0f013d

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SearchConversationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/AutoCompleteTextView;

    iput-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mSearchView:Landroid/widget/AutoCompleteTextView;

    .line 209
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mSearchView:Landroid/widget/AutoCompleteTextView;

    const v1, 0x7f0a015a

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/SearchConversationActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/AutoCompleteTextView;->setHint(Ljava/lang/CharSequence;)V

    .line 210
    new-instance v0, Lcom/android/mms/ui/SearchConversationActivity$ThreadListQueryHandler;

    invoke-virtual {p0}, Lcom/android/mms/ui/SearchConversationActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/mms/ui/SearchConversationActivity$ThreadListQueryHandler;-><init>(Lcom/android/mms/ui/SearchConversationActivity;Landroid/content/ContentResolver;)V

    iput-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mQueryHandler:Lcom/android/mms/ui/SearchConversationActivity$ThreadListQueryHandler;

    .line 211
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mSearchView:Landroid/widget/AutoCompleteTextView;

    new-instance v1, Lcom/android/mms/ui/SearchConversationActivity$3;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/SearchConversationActivity$3;-><init>(Lcom/android/mms/ui/SearchConversationActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/AutoCompleteTextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 229
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mSearchView:Landroid/widget/AutoCompleteTextView;

    new-instance v1, Lcom/android/mms/ui/SearchConversationActivity$4;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/SearchConversationActivity$4;-><init>(Lcom/android/mms/ui/SearchConversationActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/AutoCompleteTextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 249
    return-void
.end method

.method private logD(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 526
    return-void
.end method

.method private updateViews(Ljava/lang/CharSequence;Z)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 261
    const-string/jumbo v0, "SearchConvActivity"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateViews:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "| isRestart="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/mms/ui/SearchConversationActivity;->logD(Ljava/lang/String;Ljava/lang/String;)V

    .line 262
    if-eqz p1, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 267
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mAdapter:Lcom/android/mms/ui/ConversationListRecylerAdapter;

    if-eqz v0, :cond_1

    .line 268
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mAdapter:Lcom/android/mms/ui/ConversationListRecylerAdapter;

    invoke-virtual {v0, v3}, Lcom/android/mms/ui/ConversationListRecylerAdapter;->changeCursor(Landroid/database/Cursor;)V

    .line 288
    :cond_1
    :goto_0
    return-void

    .line 275
    :cond_2
    if-nez p2, :cond_4

    .line 276
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mQueryString:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 277
    return-void

    .line 279
    :cond_3
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mQueryString:Ljava/lang/String;

    .line 281
    :cond_4
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 282
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mQueryTask:Lcom/android/mms/ui/SearchConversationActivity$QueryAddressTask;

    if-nez v0, :cond_5

    .line 283
    new-instance v0, Lcom/android/mms/ui/SearchConversationActivity$QueryAddressTask;

    iget-object v1, p0, Lcom/android/mms/ui/SearchConversationActivity;->mQueryString:Ljava/lang/String;

    invoke-direct {v0, p0, v1}, Lcom/android/mms/ui/SearchConversationActivity$QueryAddressTask;-><init>(Lcom/android/mms/ui/SearchConversationActivity;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mQueryTask:Lcom/android/mms/ui/SearchConversationActivity$QueryAddressTask;

    .line 285
    :cond_5
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mQueryTask:Lcom/android/mms/ui/SearchConversationActivity$QueryAddressTask;

    iget-object v1, p0, Lcom/android/mms/ui/SearchConversationActivity;->mQueryString:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/SearchConversationActivity$QueryAddressTask;->requestQuery(Ljava/lang/String;)V

    goto :goto_0
.end method


# virtual methods
.method public onBackPressed()V
    .locals 3

    .prologue
    .line 133
    const-string/jumbo v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SearchConversationActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 134
    invoke-virtual {p0}, Lcom/android/mms/ui/SearchConversationActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    .line 135
    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    .line 136
    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 138
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 139
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0

    .prologue
    .line 143
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    .line 156
    return-void
.end method

.method public onClickCSK()Z
    .locals 1

    .prologue
    .line 307
    const/4 v0, 0x0

    return v0
.end method

.method public onClickLSK()Z
    .locals 1

    .prologue
    .line 302
    const/4 v0, 0x0

    return v0
.end method

.method public onClickRSK()Z
    .locals 1

    .prologue
    .line 312
    const/4 v0, 0x0

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .prologue
    .line 101
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 103
    invoke-virtual {p0}, Lcom/android/mms/ui/SearchConversationActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    .line 104
    invoke-virtual {v0}, Landroid/app/ActionBar;->hide()V

    .line 105
    const v0, 0x7f040052

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SearchConversationActivity;->setContentView(I)V

    .line 106
    invoke-virtual {p0}, Lcom/android/mms/ui/SearchConversationActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 108
    const/high16 v1, -0x80000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 109
    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 110
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x2000

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 111
    invoke-virtual {p0}, Lcom/android/mms/ui/SearchConversationActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070048

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 112
    invoke-direct {p0}, Lcom/android/mms/ui/SearchConversationActivity;->initViews()V

    .line 114
    invoke-virtual {p0}, Lcom/android/mms/ui/SearchConversationActivity;->getMenuBar()Landroid/widget/MenuBar;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mMenuBar:Landroid/widget/MenuBar;

    .line 115
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0, p0}, Landroid/widget/MenuBar;->setMenuBarListener(Landroid/widget/MenuBar$MenuBarListener;)V

    .line 117
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 121
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 122
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mAdapter:Lcom/android/mms/ui/ConversationListRecylerAdapter;

    if-eqz v0, :cond_0

    .line 123
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mAdapter:Lcom/android/mms/ui/ConversationListRecylerAdapter;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/ConversationListRecylerAdapter;->changeCursor(Landroid/database/Cursor;)V

    .line 125
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mQueryTask:Lcom/android/mms/ui/SearchConversationActivity$QueryAddressTask;

    if-eqz v0, :cond_1

    .line 126
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mQueryTask:Lcom/android/mms/ui/SearchConversationActivity$QueryAddressTask;

    invoke-virtual {v0}, Lcom/android/mms/ui/SearchConversationActivity$QueryAddressTask;->cancelQuery()V

    .line 127
    iput-object v1, p0, Lcom/android/mms/ui/SearchConversationActivity;->mQueryTask:Lcom/android/mms/ui/SearchConversationActivity$QueryAddressTask;

    .line 129
    :cond_1
    return-void
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    .prologue
    .line 333
    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 334
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 336
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0, p1, p2}, Landroid/widget/MenuBar;->onKeyUp(ILandroid/view/KeyEvent;)Z

    .line 337
    const/4 v0, 0x1

    return v0
.end method

.method public onOptionMenuClick(I)V
    .locals 0

    .prologue
    .line 323
    return-void
.end method

.method public onOptionMenuDismiss()V
    .locals 0

    .prologue
    .line 328
    return-void
.end method

.method public onOptionMenuShow()V
    .locals 0

    .prologue
    .line 318
    return-void
.end method

.method protected onRestart()V
    .locals 2

    .prologue
    .line 160
    invoke-super {p0}, Landroid/app/Activity;->onRestart()V

    .line 161
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity;->mQueryString:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/android/mms/ui/SearchConversationActivity;->updateViews(Ljava/lang/CharSequence;Z)V

    .line 162
    return-void
.end method
