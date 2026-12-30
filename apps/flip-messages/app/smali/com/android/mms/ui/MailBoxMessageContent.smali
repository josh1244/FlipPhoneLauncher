.class public Lcom/android/mms/ui/MailBoxMessageContent;
.super Landroid/app/Activity;
.source "MailBoxMessageContent.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/ui/MailBoxMessageContent$1;,
        Lcom/android/mms/ui/MailBoxMessageContent$BackgroundHandler;,
        Lcom/android/mms/ui/MailBoxMessageContent$DeleteMessageListener;,
        Lcom/android/mms/ui/MailBoxMessageContent$MyScaleListener;
    }
.end annotation


# static fields
.field private static final SMS_DETAIL_PROJECTION:[Ljava/lang/String;

.field private static final SMS_LOCK_PROJECTION:[Ljava/lang/String;


# instance fields
.field private mBackgroundHandler:Lcom/android/mms/ui/MailBoxMessageContent$BackgroundHandler;

.field private mContentPager:Landroid/support/v4/view/ViewPager;

.field private mContentResolver:Landroid/content/ContentResolver;

.field private mCursor:Landroid/database/Cursor;

.field private mFontSizeForSave:F

.field private mIsConvMode:Z

.field private mLock:Z

.field private mMailboxId:I

.field private mMessageUri:Landroid/net/Uri;

.field private mMsgFrom:Ljava/lang/String;

.field private mMsgId:I

.field private mMsgText:Ljava/lang/String;

.field private mMsgThreadId:J

.field private mMsgType:I

.field private mMsgstatus:I

.field private mPagerAdapter:Lcom/android/mms/ui/MessageDetailAdapter;

.field private mRead:I

.field private mScaleDetector:Landroid/view/ScaleGestureDetector;

.field private mScaleFactor:F

.field private mSlidePaperItemTextViews:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private mSubID:I

.field private mUiHandler:Landroid/os/Handler;


# direct methods
.method static synthetic -get0(Lcom/android/mms/ui/MailBoxMessageContent;)Lcom/android/mms/ui/MailBoxMessageContent$BackgroundHandler;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mBackgroundHandler:Lcom/android/mms/ui/MailBoxMessageContent$BackgroundHandler;

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/mms/ui/MailBoxMessageContent;)Landroid/database/Cursor;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mCursor:Landroid/database/Cursor;

    return-object v0
.end method

.method static synthetic -get2(Lcom/android/mms/ui/MailBoxMessageContent;)F
    .locals 1

    iget v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mFontSizeForSave:F

    return v0
.end method

.method static synthetic -get3(Lcom/android/mms/ui/MailBoxMessageContent;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mLock:Z

    return v0
.end method

.method static synthetic -get4(Lcom/android/mms/ui/MailBoxMessageContent;)Landroid/net/Uri;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMessageUri:Landroid/net/Uri;

    return-object v0
.end method

.method static synthetic -get5(Lcom/android/mms/ui/MailBoxMessageContent;)I
    .locals 1

    iget v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMsgId:I

    return v0
.end method

.method static synthetic -get6(Lcom/android/mms/ui/MailBoxMessageContent;)Lcom/android/mms/ui/MessageDetailAdapter;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mPagerAdapter:Lcom/android/mms/ui/MessageDetailAdapter;

    return-object v0
.end method

.method static synthetic -get7(Lcom/android/mms/ui/MailBoxMessageContent;)I
    .locals 1

    iget v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mRead:I

    return v0
.end method

.method static synthetic -get8(Lcom/android/mms/ui/MailBoxMessageContent;)Ljava/util/ArrayList;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mSlidePaperItemTextViews:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic -get9(Lcom/android/mms/ui/MailBoxMessageContent;)Landroid/os/Handler;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mUiHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic -set0(Lcom/android/mms/ui/MailBoxMessageContent;Landroid/database/Cursor;)Landroid/database/Cursor;
    .locals 0

    iput-object p1, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mCursor:Landroid/database/Cursor;

    return-object p1
.end method

.method static synthetic -set1(Lcom/android/mms/ui/MailBoxMessageContent;F)F
    .locals 0

    iput p1, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mFontSizeForSave:F

    return p1
.end method

.method static synthetic -wrap0(Lcom/android/mms/ui/MailBoxMessageContent;Landroid/database/Cursor;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/MailBoxMessageContent;->getCurosrData(Landroid/database/Cursor;)V

    return-void
.end method

.method static synthetic -wrap1(Lcom/android/mms/ui/MailBoxMessageContent;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/MailBoxMessageContent;->initUi()V

    return-void
.end method

.method static synthetic -wrap2(Lcom/android/mms/ui/MailBoxMessageContent;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/MailBoxMessageContent;->updateUi()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 5

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 120
    new-array v0, v4, [Ljava/lang/String;

    .line 121
    const-string/jumbo v1, "_id"

    aput-object v1, v0, v2

    .line 122
    const-string/jumbo v1, "locked"

    aput-object v1, v0, v3

    .line 120
    sput-object v0, Lcom/android/mms/ui/MailBoxMessageContent;->SMS_LOCK_PROJECTION:[Ljava/lang/String;

    .line 124
    const/16 v0, 0xc

    new-array v0, v0, [Ljava/lang/String;

    .line 125
    const-string/jumbo v1, "thread_id"

    aput-object v1, v0, v2

    .line 126
    const-string/jumbo v1, "date"

    aput-object v1, v0, v3

    .line 127
    const-string/jumbo v1, "address"

    aput-object v1, v0, v4

    .line 128
    const-string/jumbo v1, "body"

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 129
    const-string/jumbo v1, "sub_id"

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 130
    const-string/jumbo v1, "locked"

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 131
    const-string/jumbo v1, "date_sent"

    const/4 v2, 0x6

    aput-object v1, v0, v2

    .line 132
    const-string/jumbo v1, "type"

    const/4 v2, 0x7

    aput-object v1, v0, v2

    .line 133
    const-string/jumbo v1, "error_code"

    const/16 v2, 0x8

    aput-object v1, v0, v2

    .line 134
    const-string/jumbo v1, "_id"

    const/16 v2, 0x9

    aput-object v1, v0, v2

    .line 135
    const-string/jumbo v1, "status"

    const/16 v2, 0xa

    aput-object v1, v0, v2

    .line 136
    const-string/jumbo v1, "read"

    const/16 v2, 0xb

    aput-object v1, v0, v2

    .line 124
    sput-object v0, Lcom/android/mms/ui/MailBoxMessageContent;->SMS_DETAIL_PROJECTION:[Ljava/lang/String;

    .line 80
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 80
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 90
    const/4 v0, 0x1

    iput v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMsgType:I

    .line 91
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mLock:Z

    .line 94
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mSubID:I

    .line 95
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mCursor:Landroid/database/Cursor;

    .line 100
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mScaleFactor:F

    .line 156
    const/high16 v0, 0x41f00000    # 30.0f

    iput v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mFontSizeForSave:F

    .line 548
    new-instance v0, Lcom/android/mms/ui/MailBoxMessageContent$1;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/MailBoxMessageContent$1;-><init>(Lcom/android/mms/ui/MailBoxMessageContent;)V

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mUiHandler:Landroid/os/Handler;

    .line 80
    return-void
.end method

.method private confirmDeleteDialog(Landroid/content/DialogInterface$OnClickListener;Z)V
    .locals 3

    .prologue
    .line 307
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 308
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 309
    if-eqz p2, :cond_0

    const v0, 0x7f0a00dd

    :goto_0
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 311
    const v0, 0x7f0a00e1

    invoke-virtual {v1, v0, p1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 312
    const v0, 0x7f0a009a

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 313
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 314
    return-void

    .line 310
    :cond_0
    const v0, 0x7f0a00dc

    goto :goto_0
.end method

.method private getCurosrData(Landroid/database/Cursor;)V
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 409
    if-nez p1, :cond_0

    .line 410
    return-void

    .line 413
    :cond_0
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMsgThreadId:J

    .line 414
    const/4 v1, 0x2

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMsgFrom:Ljava/lang/String;

    .line 415
    const/4 v1, 0x3

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMsgText:Ljava/lang/String;

    .line 416
    const/16 v1, 0xb

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    iput v1, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mRead:I

    .line 417
    const/4 v1, 0x7

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    iput v1, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMsgType:I

    .line 418
    const/4 v1, 0x5

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    :cond_1
    iput-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mLock:Z

    .line 419
    const/16 v0, 0xa

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMsgstatus:I

    .line 420
    const/4 v0, 0x4

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mSubID:I

    .line 421
    const/16 v0, 0x9

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMsgId:I

    .line 422
    return-void
.end method

.method private getSwapSmsSetection()Ljava/lang/String;
    .locals 4

    .prologue
    .line 435
    iget-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mIsConvMode:Z

    if-eqz v0, :cond_0

    .line 436
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "thread_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMsgThreadId:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 440
    :goto_0
    return-object v0

    .line 438
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMailboxId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method private handleIntent()V
    .locals 2

    .prologue
    .line 597
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageContent;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 598
    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    iput-object v1, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMessageUri:Landroid/net/Uri;

    .line 601
    invoke-static {v0, p0}, Lcom/android/mms/ui/MessageUtils;->cancelFailedToDeliverNotification(Landroid/content/Intent;Landroid/content/Context;)Z

    .line 602
    invoke-static {v0, p0}, Lcom/android/mms/ui/MessageUtils;->cancelFailedDownloadNotification(Landroid/content/Intent;Landroid/content/Context;)Z

    .line 604
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMessageUri:Landroid/net/Uri;

    if-eqz v0, :cond_0

    .line 605
    invoke-direct {p0}, Lcom/android/mms/ui/MailBoxMessageContent;->startAsyncQuery()V

    .line 610
    :goto_0
    return-void

    .line 607
    :cond_0
    const-string/jumbo v0, "MessageDetailActivity"

    const-string/jumbo v1, "There\'s no sms uri!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 608
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageContent;->finish()V

    goto :goto_0
.end method

.method private initUi()V
    .locals 4

    .prologue
    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 444
    invoke-virtual {p0, v3}, Lcom/android/mms/ui/MailBoxMessageContent;->setProgressBarIndeterminateVisibility(Z)V

    .line 446
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/android/mms/ui/MailBoxMessageContent$MyScaleListener;

    invoke-direct {v1, p0, v2}, Lcom/android/mms/ui/MailBoxMessageContent$MyScaleListener;-><init>(Lcom/android/mms/ui/MailBoxMessageContent;Lcom/android/mms/ui/MailBoxMessageContent$MyScaleListener;)V

    invoke-direct {v0, p0, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mScaleDetector:Landroid/view/ScaleGestureDetector;

    .line 448
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mCursor:Landroid/database/Cursor;

    iget v1, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMsgId:I

    invoke-direct {p0, v0, v1}, Lcom/android/mms/ui/MailBoxMessageContent;->moveCursorToCurrentMsg(Landroid/database/Cursor;I)Landroid/database/Cursor;

    move-result-object v1

    .line 449
    if-eqz v1, :cond_0

    .line 450
    new-instance v0, Lcom/android/mms/ui/MessageDetailAdapter;

    invoke-direct {v0, p0, v1}, Lcom/android/mms/ui/MessageDetailAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;)V

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mPagerAdapter:Lcom/android/mms/ui/MessageDetailAdapter;

    .line 451
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mPagerAdapter:Lcom/android/mms/ui/MessageDetailAdapter;

    iget-object v2, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mSlidePaperItemTextViews:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Lcom/android/mms/ui/MessageDetailAdapter;->setScaleTextList(Ljava/util/ArrayList;)V

    .line 452
    const v0, 0x7f0f00cb

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MailBoxMessageContent;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/view/ViewPager;

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mContentPager:Landroid/support/v4/view/ViewPager;

    .line 453
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mContentPager:Landroid/support/v4/view/ViewPager;

    iget-object v2, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mPagerAdapter:Lcom/android/mms/ui/MessageDetailAdapter;

    invoke-virtual {v0, v2}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 454
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mContentPager:Landroid/support/v4/view/ViewPager;

    invoke-interface {v1}, Landroid/database/Cursor;->getPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    .line 457
    :cond_0
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageContent;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    .line 458
    invoke-virtual {v0, v3}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 459
    return-void
.end method

.method private isLockMessage()Z
    .locals 9

    .prologue
    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v4, 0x0

    .line 395
    iget-object v1, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mContentResolver:Landroid/content/ContentResolver;

    iget-object v2, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMessageUri:Landroid/net/Uri;

    .line 396
    sget-object v3, Lcom/android/mms/ui/MailBoxMessageContent;->SMS_LOCK_PROJECTION:[Ljava/lang/String;

    move-object v0, p0

    move-object v5, v4

    move-object v6, v4

    .line 395
    invoke-static/range {v0 .. v6}, Landroid/database/sqlite/SqliteWrapper;->query(Landroid/content/Context;Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 399
    if-eqz v1, :cond_1

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 400
    const/4 v0, 0x1

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    if-eqz v0, :cond_2

    move v0, v7

    .line 403
    :goto_0
    if-eqz v1, :cond_0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 405
    :cond_0
    return v0

    :cond_1
    move v0, v8

    .line 399
    goto :goto_0

    :cond_2
    move v0, v8

    .line 400
    goto :goto_0

    .line 402
    :catchall_0
    move-exception v0

    .line 403
    if-eqz v1, :cond_3

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 402
    :cond_3
    throw v0

    :cond_4
    move v0, v8

    goto :goto_0
.end method

.method private lockUnlockMessage()V
    .locals 4

    .prologue
    const/4 v1, 0x1

    .line 372
    invoke-direct {p0}, Lcom/android/mms/ui/MailBoxMessageContent;->isLockMessage()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mLock:Z

    .line 373
    iget-object v2, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMessageUri:Landroid/net/Uri;

    .line 374
    iget-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mLock:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 375
    :goto_0
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3, v1}, Landroid/content/ContentValues;-><init>(I)V

    .line 376
    const-string/jumbo v1, "locked"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 378
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/android/mms/ui/MailBoxMessageContent$2;

    invoke-direct {v1, p0, v2, v3}, Lcom/android/mms/ui/MailBoxMessageContent$2;-><init>(Lcom/android/mms/ui/MailBoxMessageContent;Landroid/net/Uri;Landroid/content/ContentValues;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 390
    return-void

    :cond_0
    move v0, v1

    .line 374
    goto :goto_0
.end method

.method private moveCursorToCurrentMsg(Landroid/database/Cursor;I)Landroid/database/Cursor;
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 467
    if-eqz p1, :cond_2

    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 469
    :cond_0
    const/16 v0, 0x9

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-ne p2, v0, :cond_1

    .line 470
    return-object p1

    .line 472
    :cond_1
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-nez v0, :cond_0

    .line 474
    :cond_2
    return-object v1
.end method

.method private resendShortMessage(JLandroid/net/Uri;)V
    .locals 9

    .prologue
    const/4 v5, 0x2

    const/4 v2, 0x1

    const/4 v8, 0x0

    const/4 v4, 0x0

    .line 340
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageContent;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v0, 0x3

    new-array v3, v0, [Ljava/lang/String;

    .line 341
    const-string/jumbo v0, "address"

    aput-object v0, v3, v8

    const-string/jumbo v0, "body"

    aput-object v0, v3, v2

    const-string/jumbo v0, "sub_id"

    aput-object v0, v3, v5

    move-object v0, p0

    move-object v2, p3

    move-object v5, v4

    move-object v6, v4

    .line 340
    invoke-static/range {v0 .. v6}, Landroid/database/sqlite/SqliteWrapper;->query(Landroid/content/Context;Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7

    .line 344
    if-eqz v7, :cond_1

    .line 346
    :try_start_0
    invoke-interface {v7}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 347
    new-instance v0, Lcom/android/mms/transaction/SmsMessageSender;

    .line 348
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    invoke-interface {v7, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    aput-object v1, v2, v3

    .line 349
    const/4 v1, 0x1

    invoke-interface {v7, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 351
    const/4 v1, 0x2

    invoke-interface {v7, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    move-object v1, p0

    move-wide v4, p1

    .line 347
    invoke-direct/range {v0 .. v6}, Lcom/android/mms/transaction/SmsMessageSender;-><init>(Landroid/content/Context;[Ljava/lang/String;Ljava/lang/String;JI)V

    .line 352
    invoke-interface {v0, p1, p2}, Lcom/android/mms/transaction/MessageSender;->sendMessage(J)Z

    .line 356
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageContent;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v0, p3, v1, v2}, Landroid/database/sqlite/SqliteWrapper;->delete(Landroid/content/Context;Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catch Lcom/google/android/mms/MmsException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 361
    :cond_0
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 367
    :goto_0
    return-void

    .line 358
    :catch_0
    move-exception v0

    .line 359
    :try_start_1
    const-string/jumbo v1, "MessageDetailActivity"

    invoke-virtual {v0}, Lcom/google/android/mms/MmsException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 361
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    goto :goto_0

    .line 360
    :catchall_0
    move-exception v0

    .line 361
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 360
    throw v0

    .line 364
    :cond_1
    const v0, 0x7f0a01d0

    invoke-static {p0, v0, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0
.end method

.method private startAsyncQuery()V
    .locals 8

    .prologue
    .line 580
    :try_start_0
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mBackgroundHandler:Lcom/android/mms/ui/MailBoxMessageContent$BackgroundHandler;

    .line 581
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMessageUri:Landroid/net/Uri;

    sget-object v4, Lcom/android/mms/ui/MailBoxMessageContent;->SMS_DETAIL_PROJECTION:[Ljava/lang/String;

    .line 580
    const/16 v1, 0x1a2e

    .line 582
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 580
    invoke-virtual/range {v0 .. v7}, Lcom/android/mms/ui/MailBoxMessageContent$BackgroundHandler;->startQuery(ILjava/lang/Object;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 586
    :goto_0
    return-void

    .line 583
    :catch_0
    move-exception v0

    .line 584
    const-string/jumbo v1, "MessageDetailActivity"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "Query sms content failed : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method private startQuerySmsContent()V
    .locals 8

    .prologue
    .line 425
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMessageUri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMsgId:I

    .line 426
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mBackgroundHandler:Lcom/android/mms/ui/MailBoxMessageContent$BackgroundHandler;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 427
    sget-object v3, Landroid/provider/Telephony$Sms;->CONTENT_URI:Landroid/net/Uri;

    .line 428
    sget-object v4, Lcom/android/mms/ui/MailBoxMessageContent;->SMS_DETAIL_PROJECTION:[Ljava/lang/String;

    .line 429
    invoke-direct {p0}, Lcom/android/mms/ui/MailBoxMessageContent;->getSwapSmsSetection()Ljava/lang/String;

    move-result-object v5

    .line 430
    const-string/jumbo v7, "_id ASC"

    .line 426
    const/16 v1, 0x1a2e

    .line 430
    const/4 v6, 0x0

    .line 426
    invoke-virtual/range {v0 .. v7}, Lcom/android/mms/ui/MailBoxMessageContent$BackgroundHandler;->startQuery(ILjava/lang/Object;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    .line 431
    return-void
.end method

.method private updateUi()V
    .locals 1

    .prologue
    .line 462
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MailBoxMessageContent;->setProgressBarIndeterminateVisibility(Z)V

    .line 463
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageContent;->invalidateOptionsMenu()V

    .line 464
    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .prologue
    .line 216
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 217
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mScaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 219
    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .prologue
    .line 183
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 184
    invoke-static {p0}, Lcom/android/mms/ui/MessageUtils;->checkPermissionsIfNeeded(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 185
    return-void

    .line 187
    :cond_0
    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MailBoxMessageContent;->requestWindowFeature(I)Z

    .line 188
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MailBoxMessageContent;->setProgressBarIndeterminateVisibility(Z)V

    .line 189
    const v0, 0x7f04002e

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MailBoxMessageContent;->setContentView(I)V

    .line 190
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageContent;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mContentResolver:Landroid/content/ContentResolver;

    .line 191
    new-instance v0, Lcom/android/mms/ui/MailBoxMessageContent$BackgroundHandler;

    iget-object v1, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mContentResolver:Landroid/content/ContentResolver;

    invoke-direct {v0, p0, v1}, Lcom/android/mms/ui/MailBoxMessageContent$BackgroundHandler;-><init>(Lcom/android/mms/ui/MailBoxMessageContent;Landroid/content/ContentResolver;)V

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mBackgroundHandler:Lcom/android/mms/ui/MailBoxMessageContent$BackgroundHandler;

    .line 192
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mSlidePaperItemTextViews:Ljava/util/ArrayList;

    .line 193
    invoke-direct {p0}, Lcom/android/mms/ui/MailBoxMessageContent;->handleIntent()V

    .line 194
    invoke-direct {p0}, Lcom/android/mms/ui/MailBoxMessageContent;->startQuerySmsContent()V

    .line 195
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 205
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 206
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mUiHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 207
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mContentPager:Landroid/support/v4/view/ViewPager;

    if-eqz v0, :cond_0

    .line 208
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mContentPager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 210
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_1

    .line 211
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 213
    :cond_1
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    .prologue
    .line 590
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 591
    invoke-virtual {p0, p1}, Lcom/android/mms/ui/MailBoxMessageContent;->setIntent(Landroid/content/Intent;)V

    .line 593
    invoke-direct {p0}, Lcom/android/mms/ui/MailBoxMessageContent;->handleIntent()V

    .line 594
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 263
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 300
    return v3

    .line 265
    :sswitch_0
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMsgFrom:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/android/mms/ui/MessageUtils;->dialNumber(Landroid/content/Context;Ljava/lang/String;)V

    .line 303
    :goto_0
    return v3

    .line 268
    :sswitch_1
    invoke-direct {p0}, Lcom/android/mms/ui/MailBoxMessageContent;->isLockMessage()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mLock:Z

    .line 269
    new-instance v0, Lcom/android/mms/ui/MailBoxMessageContent$DeleteMessageListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/mms/ui/MailBoxMessageContent$DeleteMessageListener;-><init>(Lcom/android/mms/ui/MailBoxMessageContent;Lcom/android/mms/ui/MailBoxMessageContent$DeleteMessageListener;)V

    .line 270
    iget-boolean v1, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mLock:Z

    invoke-direct {p0, v0, v1}, Lcom/android/mms/ui/MailBoxMessageContent;->confirmDeleteDialog(Landroid/content/DialogInterface$OnClickListener;Z)V

    goto :goto_0

    .line 273
    :sswitch_2
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 274
    const-string/jumbo v1, "sms_body"

    iget-object v2, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMsgText:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 275
    const-string/jumbo v1, "exit_on_sent"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 276
    const-string/jumbo v1, "forwarded_message"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 277
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MailBoxMessageContent;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 280
    :sswitch_3
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 281
    const-string/jumbo v1, "reply_message"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 282
    const-string/jumbo v1, "address"

    iget-object v2, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMsgFrom:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 283
    const-string/jumbo v1, "exit_on_sent"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 284
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MailBoxMessageContent;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 287
    :sswitch_4
    invoke-direct {p0}, Lcom/android/mms/ui/MailBoxMessageContent;->lockUnlockMessage()V

    goto :goto_0

    .line 290
    :sswitch_5
    iget-wide v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMsgThreadId:J

    iget-object v2, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMessageUri:Landroid/net/Uri;

    invoke-direct {p0, v0, v1, v2}, Lcom/android/mms/ui/MailBoxMessageContent;->resendShortMessage(JLandroid/net/Uri;)V

    .line 291
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageContent;->finish()V

    goto :goto_0

    .line 294
    :sswitch_6
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageContent;->saveToContact()V

    goto :goto_0

    .line 297
    :sswitch_7
    invoke-virtual {p0}, Lcom/android/mms/ui/MailBoxMessageContent;->finish()V

    goto :goto_0

    .line 263
    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_0
        0x2 -> :sswitch_1
        0x3 -> :sswitch_2
        0x4 -> :sswitch_3
        0x5 -> :sswitch_5
        0x6 -> :sswitch_6
        0x7 -> :sswitch_4
        0x102002c -> :sswitch_7
    .end sparse-switch
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 7

    .prologue
    const v6, 0x7f0a01cf

    const v5, 0x7f0a0026

    const/4 v4, 0x3

    const/4 v3, 0x2

    const/4 v2, 0x0

    .line 229
    invoke-interface {p1}, Landroid/view/Menu;->clear()V

    .line 231
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->hasIccCard()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 232
    const/4 v0, 0x1

    const v1, 0x7f0a000d

    invoke-interface {p1, v2, v0, v2, v1}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v0

    .line 233
    const v1, 0x7f020087

    .line 232
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 234
    const v1, 0x7f0a000d

    .line 232
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0, v3}, Landroid/view/MenuItem;->setShowAsAction(I)V

    .line 237
    :cond_0
    iget v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMsgType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    .line 238
    const/4 v0, 0x4

    const v1, 0x7f0a01c8

    invoke-interface {p1, v2, v0, v2, v1}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    .line 239
    invoke-interface {p1, v2, v4, v2, v5}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    .line 240
    invoke-interface {p1, v2, v3, v2, v6}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    .line 254
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMsgFrom:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/android/mms/data/Contact;->get(Ljava/lang/String;Z)Lcom/android/mms/data/Contact;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/data/Contact;->existsInDatabase()Z

    move-result v0

    if-nez v0, :cond_2

    .line 255
    const/4 v0, 0x6

    const v1, 0x7f0a0097

    invoke-interface {p1, v2, v0, v2, v1}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    .line 258
    :cond_2
    const/4 v0, 0x1

    return v0

    .line 241
    :cond_3
    iget v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMsgType:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_4

    .line 242
    iget v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMsgType:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_5

    .line 243
    :cond_4
    invoke-interface {p1, v2, v4, v2, v5}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    .line 244
    const/4 v0, 0x5

    const v1, 0x7f0a0028

    invoke-interface {p1, v2, v0, v2, v1}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    .line 245
    invoke-interface {p1, v2, v3, v2, v6}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    goto :goto_0

    .line 246
    :cond_5
    iget v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMsgType:I

    if-ne v0, v3, :cond_6

    .line 247
    invoke-interface {p1, v2, v4, v2, v5}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    .line 248
    invoke-interface {p1, v2, v3, v2, v6}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    goto :goto_0

    .line 249
    :cond_6
    iget v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMsgType:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_1

    .line 250
    invoke-interface {p1, v2, v4, v2, v5}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    .line 251
    invoke-interface {p1, v2, v3, v2, v6}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    goto :goto_0
.end method

.method public onSearchRequested()Z
    .locals 1

    .prologue
    .line 224
    const/4 v0, 0x0

    return v0
.end method

.method protected onStop()V
    .locals 1

    .prologue
    .line 199
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 200
    iget v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mFontSizeForSave:F

    invoke-static {p0, v0}, Lcom/android/mms/ui/MessageUtils;->saveTextFontSize(Landroid/content/Context;F)V

    .line 201
    return-void
.end method

.method public saveToContact()V
    .locals 4

    .prologue
    const/4 v3, 0x2

    .line 317
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent;->mMsgFrom:Ljava/lang/String;

    .line 318
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 319
    const-string/jumbo v0, "Mms"

    invoke-static {v0, v3}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 320
    const-string/jumbo v0, "MessageDetailActivity"

    const-string/jumbo v1, "  saveToContact fail for null address! "

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    :cond_0
    return-void

    .line 326
    :cond_1
    new-instance v1, Landroid/content/Intent;

    const-string/jumbo v2, "android.intent.action.INSERT_OR_EDIT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 327
    const-string/jumbo v2, "vnd.android.cursor.item/contact"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 328
    invoke-static {v0}, Lcom/android/mms/util/ContactRecipientEntryUtils;->isEmailAddress(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 329
    const-string/jumbo v2, "email"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 335
    :goto_0
    const/high16 v0, 0x80000

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 336
    invoke-virtual {p0, v1}, Lcom/android/mms/ui/MailBoxMessageContent;->startActivity(Landroid/content/Intent;)V

    .line 337
    return-void

    .line 331
    :cond_2
    const-string/jumbo v2, "phone"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 332
    const-string/jumbo v0, "phone_type"

    invoke-virtual {v1, v0, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    goto :goto_0
.end method
