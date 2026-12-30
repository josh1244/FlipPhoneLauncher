.class public Lcom/android/mms/ui/MmsNotificationMessage;
.super Ljava/lang/Object;
.source "MmsNotificationMessage.java"


# instance fields
.field private final TAG:Ljava/lang/String;

.field private mDate:J

.field private mDateSent:J

.field private mExpiry:J

.field private mId:I

.field public mMessageUri:Landroid/net/Uri;

.field private mMsgId:Ljava/lang/String;

.field private mSize:I

.field private mStatus:I

.field private mType:I


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/database/Cursor;)V
    .locals 4

    .prologue
    const-wide/16 v2, 0x3e8

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    const-string/jumbo v0, "Mms"

    iput-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessage;->TAG:Ljava/lang/String;

    .line 33
    :try_start_0
    const-string/jumbo v0, "_id"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/MmsNotificationMessage;->mId:I

    .line 34
    const-string/jumbo v0, "m_id"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessage;->mMsgId:Ljava/lang/String;

    .line 35
    const-string/jumbo v0, "date"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    mul-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/mms/ui/MmsNotificationMessage;->mDate:J

    .line 36
    const-string/jumbo v0, "date_sent"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/mms/ui/MmsNotificationMessage;->mDateSent:J

    .line 37
    const-string/jumbo v0, "m_type"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/MmsNotificationMessage;->mType:I

    .line 38
    const-string/jumbo v0, "st"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/MmsNotificationMessage;->mStatus:I

    .line 39
    const-string/jumbo v0, "m_size"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/MmsNotificationMessage;->mSize:I

    .line 40
    const-string/jumbo v0, "exp"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    mul-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/mms/ui/MmsNotificationMessage;->mExpiry:J

    .line 41
    sget-object v0, Landroid/provider/Telephony$Mms;->CONTENT_URI:Landroid/net/Uri;

    iget v1, p0, Lcom/android/mms/ui/MmsNotificationMessage;->mId:I

    int-to-long v2, v1

    invoke-static {v0, v2, v3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessage;->mMessageUri:Landroid/net/Uri;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 45
    :goto_0
    return-void

    .line 42
    :catch_0
    move-exception v0

    .line 43
    const-string/jumbo v1, "Mms"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "Create mms notification message exception:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method


# virtual methods
.method public getDate()J
    .locals 2

    .prologue
    .line 56
    iget-wide v0, p0, Lcom/android/mms/ui/MmsNotificationMessage;->mDate:J

    return-wide v0
.end method

.method public getExpiry()J
    .locals 2

    .prologue
    .line 60
    iget-wide v0, p0, Lcom/android/mms/ui/MmsNotificationMessage;->mExpiry:J

    return-wide v0
.end method

.method public getMessageUri()Landroid/net/Uri;
    .locals 1

    .prologue
    .line 76
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessage;->mMessageUri:Landroid/net/Uri;

    return-object v0
.end method

.method public getMsgId()Ljava/lang/String;
    .locals 1

    .prologue
    .line 72
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessage;->mMsgId:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()I
    .locals 1

    .prologue
    .line 64
    iget v0, p0, Lcom/android/mms/ui/MmsNotificationMessage;->mStatus:I

    invoke-static {v0}, Lcom/android/mms/ui/MessageUtils;->getMmsDownloadStatus(I)I

    move-result v0

    return v0
.end method
