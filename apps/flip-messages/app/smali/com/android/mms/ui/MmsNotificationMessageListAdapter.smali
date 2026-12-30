.class public Lcom/android/mms/ui/MmsNotificationMessageListAdapter;
.super Landroid/widget/CursorAdapter;
.source "MmsNotificationMessageListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/ui/MmsNotificationMessageListAdapter$OnContentChangedListener;
    }
.end annotation


# static fields
.field private static mShowDateViewCount:I


# instance fields
.field private mContext:Landroid/content/Context;

.field private mInflater:Landroid/view/LayoutInflater;

.field private mOnContentChangedListener:Lcom/android/mms/ui/MmsNotificationMessageListAdapter$OnContentChangedListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 25
    const/4 v0, 0x0

    sput v0, Lcom/android/mms/ui/MmsNotificationMessageListAdapter;->mShowDateViewCount:I

    .line 20
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/database/Cursor;)V
    .locals 1

    .prologue
    .line 30
    invoke-direct {p0, p1, p2}, Landroid/widget/CursorAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;)V

    .line 32
    iput-object p1, p0, Lcom/android/mms/ui/MmsNotificationMessageListAdapter;->mContext:Landroid/content/Context;

    .line 33
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageListAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 34
    return-void
.end method

.method private getPreviousDate(Landroid/content/Context;Landroid/database/Cursor;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 70
    invoke-interface {p2}, Landroid/database/Cursor;->moveToPrevious()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 71
    new-instance v0, Lcom/android/mms/ui/MmsNotificationMessage;

    invoke-direct {v0, p1, p2}, Lcom/android/mms/ui/MmsNotificationMessage;-><init>(Landroid/content/Context;Landroid/database/Cursor;)V

    .line 72
    invoke-virtual {v0}, Lcom/android/mms/ui/MmsNotificationMessage;->getDate()J

    move-result-wide v0

    const/16 v2, 0x10

    invoke-static {p1, v0, v1, v2}, Landroid/text/format/DateUtils;->formatDateTime(Landroid/content/Context;JI)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 74
    :cond_0
    const-string/jumbo v0, ""

    return-object v0
.end method


# virtual methods
.method public bindView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 45
    instance-of v0, p1, Lcom/android/mms/ui/MmsNotificationListItem;

    if-eqz v0, :cond_0

    if-nez p3, :cond_1

    .line 47
    :cond_0
    return-void

    .line 46
    :cond_1
    invoke-interface {p3}, Landroid/database/Cursor;->getPosition()I

    move-result v0

    if-ltz v0, :cond_0

    .line 49
    invoke-interface {p3}, Landroid/database/Cursor;->getPosition()I

    move-result v0

    if-nez v0, :cond_2

    .line 50
    sput v4, Lcom/android/mms/ui/MmsNotificationMessageListAdapter;->mShowDateViewCount:I

    .line 52
    :cond_2
    check-cast p1, Lcom/android/mms/ui/MmsNotificationListItem;

    .line 53
    new-instance v0, Lcom/android/mms/ui/MmsNotificationMessage;

    iget-object v1, p0, Lcom/android/mms/ui/MmsNotificationMessageListAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p3}, Lcom/android/mms/ui/MmsNotificationMessage;-><init>(Landroid/content/Context;Landroid/database/Cursor;)V

    .line 54
    const-string/jumbo v1, "Mms"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "bind notification message View "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/android/mms/ui/MmsNotificationMessage;->getMsgId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    invoke-virtual {v0}, Lcom/android/mms/ui/MmsNotificationMessage;->getDate()J

    move-result-wide v2

    const/16 v1, 0x10

    invoke-static {p2, v2, v3, v1}, Landroid/text/format/DateUtils;->formatDateTime(Landroid/content/Context;JI)Ljava/lang/String;

    move-result-object v1

    .line 56
    invoke-direct {p0, p2, p3}, Lcom/android/mms/ui/MmsNotificationMessageListAdapter;->getPreviousDate(Landroid/content/Context;Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v2

    .line 57
    invoke-static {v2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 58
    invoke-virtual {p1, p2, v0, v4, v4}, Lcom/android/mms/ui/MmsNotificationListItem;->bind(Landroid/content/Context;Lcom/android/mms/ui/MmsNotificationMessage;ZZ)V

    .line 67
    :goto_0
    return-void

    .line 60
    :cond_3
    sget v1, Lcom/android/mms/ui/MmsNotificationMessageListAdapter;->mShowDateViewCount:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/android/mms/ui/MmsNotificationMessageListAdapter;->mShowDateViewCount:I

    .line 61
    sget v1, Lcom/android/mms/ui/MmsNotificationMessageListAdapter;->mShowDateViewCount:I

    const/4 v2, 0x4

    if-gt v1, v2, :cond_4

    .line 62
    invoke-virtual {p1, p2, v0, v5, v5}, Lcom/android/mms/ui/MmsNotificationListItem;->bind(Landroid/content/Context;Lcom/android/mms/ui/MmsNotificationMessage;ZZ)V

    goto :goto_0

    .line 64
    :cond_4
    invoke-virtual {p1, p2, v0, v5, v4}, Lcom/android/mms/ui/MmsNotificationListItem;->bind(Landroid/content/Context;Lcom/android/mms/ui/MmsNotificationMessage;ZZ)V

    goto :goto_0
.end method

.method public newView(Landroid/content/Context;Landroid/database/Cursor;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    .prologue
    .line 39
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageListAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f04003b

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method protected onContentChanged()V
    .locals 1

    .prologue
    .line 88
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageListAdapter;->mCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageListAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->isClosed()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 89
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageListAdapter;->mOnContentChangedListener:Lcom/android/mms/ui/MmsNotificationMessageListAdapter$OnContentChangedListener;

    if-eqz v0, :cond_0

    .line 90
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageListAdapter;->mOnContentChangedListener:Lcom/android/mms/ui/MmsNotificationMessageListAdapter$OnContentChangedListener;

    invoke-interface {v0, p0}, Lcom/android/mms/ui/MmsNotificationMessageListAdapter$OnContentChangedListener;->onContentChanged(Lcom/android/mms/ui/MmsNotificationMessageListAdapter;)V

    .line 93
    :cond_0
    return-void
.end method

.method public setOnContentChangedListener(Lcom/android/mms/ui/MmsNotificationMessageListAdapter$OnContentChangedListener;)V
    .locals 0

    .prologue
    .line 83
    iput-object p1, p0, Lcom/android/mms/ui/MmsNotificationMessageListAdapter;->mOnContentChangedListener:Lcom/android/mms/ui/MmsNotificationMessageListAdapter$OnContentChangedListener;

    .line 84
    return-void
.end method
