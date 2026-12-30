.class public Lcom/android/mms/ui/MmsNotificationListItem;
.super Landroid/widget/LinearLayout;
.source "MmsNotificationListItem.java"


# instance fields
.field public mContentView:Landroid/widget/TextView;

.field public mDownloadText:Landroid/widget/TextView;

.field public mProgressBar:Lcom/android/mms/util/MaterialProgressBar;

.field public mTimeView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .prologue
    .line 35
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 37
    return-void
.end method

.method private updateBackground()V
    .locals 2

    .prologue
    .line 88
    const v0, 0x7f020008

    .line 89
    iget-object v1, p0, Lcom/android/mms/ui/MmsNotificationListItem;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 90
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsNotificationListItem;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 92
    return-void
.end method


# virtual methods
.method public bind(Landroid/content/Context;Lcom/android/mms/ui/MmsNotificationMessage;ZZ)V
    .locals 9

    .prologue
    const/16 v8, 0x8

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 53
    const-string/jumbo v0, "Mms"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "bind: notiMsg = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationListItem;->mContentView:Landroid/widget/TextView;

    const v1, 0x7f0a0283

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-array v2, v7, [Ljava/lang/Object;

    .line 64
    invoke-virtual {p2}, Lcom/android/mms/ui/MmsNotificationMessage;->getExpiry()J

    move-result-wide v4

    invoke-static {p1, v4, v5}, Lcom/android/mms/ui/MessageUtils;->formatTimeStampString(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v6

    .line 63
    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    const-string/jumbo v0, "Mms"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "bind: notiMsg status = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Lcom/android/mms/ui/MmsNotificationMessage;->getStatus()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    invoke-virtual {p2}, Lcom/android/mms/ui/MmsNotificationMessage;->getStatus()I

    move-result v0

    const/16 v1, 0x81

    if-eq v0, v1, :cond_0

    .line 67
    invoke-virtual {p2}, Lcom/android/mms/ui/MmsNotificationMessage;->getStatus()I

    move-result v0

    const/16 v1, 0x83

    if-ne v0, v1, :cond_1

    .line 69
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationListItem;->mDownloadText:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 70
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationListItem;->mDownloadText:Landroid/widget/TextView;

    const v1, 0x7f0a0282

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationListItem;->mProgressBar:Lcom/android/mms/util/MaterialProgressBar;

    invoke-virtual {v0, v6}, Lcom/android/mms/util/MaterialProgressBar;->setVisibility(I)V

    .line 72
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationListItem;->mProgressBar:Lcom/android/mms/util/MaterialProgressBar;

    invoke-virtual {v0, v7}, Lcom/android/mms/util/MaterialProgressBar;->setFitsSystemWindows(Z)V

    .line 73
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationListItem;->mProgressBar:Lcom/android/mms/util/MaterialProgressBar;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Lcom/android/mms/util/MaterialProgressBar;->setScrollIndicators(I)V

    .line 79
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/android/mms/ui/MmsNotificationMessage;->getDate()J

    move-result-wide v2

    invoke-static {p1, v2, v3}, Lcom/android/mms/ui/MessageUtils;->getGranularDate(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 80
    iget-object v1, p0, Lcom/android/mms/ui/MmsNotificationListItem;->mTimeView:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Lcom/android/mms/ui/MmsNotificationMessage;->getDate()J

    move-result-wide v2

    invoke-static {p1, v2, v3, v7}, Landroid/text/format/DateUtils;->formatDateTime(Landroid/content/Context;JI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 84
    invoke-direct {p0}, Lcom/android/mms/ui/MmsNotificationListItem;->updateBackground()V

    .line 85
    return-void

    .line 76
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationListItem;->mProgressBar:Lcom/android/mms/util/MaterialProgressBar;

    invoke-virtual {v0, v8}, Lcom/android/mms/util/MaterialProgressBar;->setVisibility(I)V

    .line 77
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationListItem;->mDownloadText:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0
.end method

.method protected onFinishInflate()V
    .locals 1

    .prologue
    .line 42
    invoke-super {p0}, Landroid/widget/LinearLayout;->onFinishInflate()V

    .line 44
    const v0, 0x7f0f0100

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsNotificationListItem;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/MmsNotificationListItem;->mContentView:Landroid/widget/TextView;

    .line 45
    const v0, 0x7f0f006d

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsNotificationListItem;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/MmsNotificationListItem;->mTimeView:Landroid/widget/TextView;

    .line 47
    const v0, 0x7f0f0101

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsNotificationListItem;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/mms/util/MaterialProgressBar;

    iput-object v0, p0, Lcom/android/mms/ui/MmsNotificationListItem;->mProgressBar:Lcom/android/mms/util/MaterialProgressBar;

    .line 48
    const v0, 0x7f0f0102

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsNotificationListItem;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/MmsNotificationListItem;->mDownloadText:Landroid/widget/TextView;

    .line 50
    return-void
.end method
