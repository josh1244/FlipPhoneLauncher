.class public Lcom/android/mms/ui/MessageItem;
.super Ljava/lang/Object;
.source "MessageItem.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/ui/MessageItem$DeliveryStatus;,
        Lcom/android/mms/ui/MessageItem$PduLoadedCallback;,
        Lcom/android/mms/ui/MessageItem$PduLoadedMessageItemCallback;
    }
.end annotation


# static fields
.field private static DEFAULT_SUB_ID:I

.field private static TAG:Ljava/lang/String;


# instance fields
.field mAddress:Ljava/lang/String;

.field mAttachmentType:I

.field mBody:Ljava/lang/String;

.field final mBoxId:I

.field mCachedFormattedMessage:Ljava/lang/CharSequence;

.field private mCanClusterWithNextMessage:Z

.field private mCanClusterWithPreviousMessage:Z

.field mColumnsMap:Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

.field mContact:Ljava/lang/String;

.field final mContext:Landroid/content/Context;

.field mDate:J

.field mDeliveryStatus:Lcom/android/mms/ui/MessageItem$DeliveryStatus;

.field mErrorCode:I

.field mErrorType:I

.field mHasAttachmentToSave:Z

.field mHighlight:Ljava/util/regex/Pattern;

.field mIsDrmRingtoneWithRights:Z

.field mIsForwardable:Z

.field private mItemLoadedFuture:Lcom/android/mms/util/ItemLoadedFuture;

.field mLastSendingState:Z

.field mLayoutType:I

.field mLocked:Z

.field mMessageSize:I

.field mMessageType:I

.field mMessageUri:Landroid/net/Uri;

.field mMmsStatus:I

.field final mMsgId:J

.field private mPduLoadedCallback:Lcom/android/mms/ui/MessageItem$PduLoadedCallback;

.field mReadReport:Z

.field mSlideshow:Lcom/android/mms/model/SlideshowModel;

.field mSubId:I

.field mSubject:Ljava/lang/String;

.field mTextContentType:Ljava/lang/String;

.field mTimestamp:Ljava/lang/String;

.field final mType:Ljava/lang/String;


# direct methods
.method static synthetic -get0()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/android/mms/ui/MessageItem;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/mms/ui/MessageItem;)Lcom/android/mms/util/ItemLoadedFuture;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mItemLoadedFuture:Lcom/android/mms/util/ItemLoadedFuture;

    return-object v0
.end method

.method static synthetic -get2(Lcom/android/mms/ui/MessageItem;)Lcom/android/mms/ui/MessageItem$PduLoadedCallback;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mPduLoadedCallback:Lcom/android/mms/ui/MessageItem$PduLoadedCallback;

    return-object v0
.end method

.method static synthetic -wrap0(Lcom/android/mms/ui/MessageItem;Landroid/content/Context;ZJ)Ljava/lang/String;
    .locals 1

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/mms/ui/MessageItem;->formatTimeStamp(Landroid/content/Context;ZJ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic -wrap1(Lcom/android/mms/ui/MessageItem;Lcom/google/android/mms/pdu/EncodedStringValue;Landroid/net/Uri;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/mms/ui/MessageItem;->interpretFrom(Lcom/google/android/mms/pdu/EncodedStringValue;Landroid/net/Uri;)V

    return-void
.end method

.method static synthetic -wrap2(Lcom/android/mms/ui/MessageItem;Lcom/google/android/mms/pdu/PduBody;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/MessageItem;->isAttachmentSaveable(Lcom/google/android/mms/pdu/PduBody;)V

    return-void
.end method

.method static synthetic -wrap3(Lcom/android/mms/ui/MessageItem;Lcom/google/android/mms/pdu/PduBody;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/MessageItem;->isDrmRingtoneWithRights(Lcom/google/android/mms/pdu/PduBody;)V

    return-void
.end method

.method static synthetic -wrap4(Lcom/android/mms/ui/MessageItem;Lcom/google/android/mms/pdu/PduBody;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/MessageItem;->isForwardable(Lcom/google/android/mms/pdu/PduBody;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 74
    const-string/jumbo v0, "Mms"

    sput-object v0, Lcom/android/mms/ui/MessageItem;->TAG:Ljava/lang/String;

    .line 84
    const/4 v0, -0x1

    sput v0, Lcom/android/mms/ui/MessageItem;->DEFAULT_SUB_ID:I

    .line 73
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/Cursor;Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;Ljava/util/regex/Pattern;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/mms/MmsException;
        }
    .end annotation

    .prologue
    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/mms/ui/MessageItem;->mLayoutType:I

    .line 137
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/mms/ui/MessageItem;->mIsForwardable:Z

    .line 138
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/mms/ui/MessageItem;->mHasAttachmentToSave:Z

    .line 139
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/mms/ui/MessageItem;->mIsDrmRingtoneWithRights:Z

    .line 145
    iput-object p1, p0, Lcom/android/mms/ui/MessageItem;->mContext:Landroid/content/Context;

    .line 146
    iget v0, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMsgId:I

    invoke-interface {p3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/mms/ui/MessageItem;->mMsgId:J

    .line 147
    iput-object p5, p0, Lcom/android/mms/ui/MessageItem;->mHighlight:Ljava/util/regex/Pattern;

    .line 148
    iput-object p2, p0, Lcom/android/mms/ui/MessageItem;->mType:Ljava/lang/String;

    .line 149
    iput-object p4, p0, Lcom/android/mms/ui/MessageItem;->mColumnsMap:Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

    .line 151
    const-string/jumbo v0, "sms"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 152
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/mms/ui/MessageItem;->mReadReport:Z

    .line 154
    iget v0, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnSmsStatus:I

    invoke-interface {p3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 156
    const/16 v2, 0x10

    shr-long v2, v0, v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    .line 157
    const/16 v2, 0x10

    shr-long/2addr v0, v2

    .line 159
    :cond_0
    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-nez v2, :cond_3

    .line 161
    sget-object v0, Lcom/android/mms/ui/MessageItem$DeliveryStatus;->NONE:Lcom/android/mms/ui/MessageItem$DeliveryStatus;

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mDeliveryStatus:Lcom/android/mms/ui/MessageItem$DeliveryStatus;

    .line 173
    :goto_0
    sget-object v0, Landroid/provider/Telephony$Sms;->CONTENT_URI:Landroid/net/Uri;

    iget-wide v2, p0, Lcom/android/mms/ui/MessageItem;->mMsgId:J

    invoke-static {v0, v2, v3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mMessageUri:Landroid/net/Uri;

    .line 175
    iget v0, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnSmsType:I

    invoke-interface {p3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/MessageItem;->mBoxId:I

    .line 176
    iget v0, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnSmsAddress:I

    invoke-interface {p3, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mAddress:Ljava/lang/String;

    .line 177
    iget v0, p0, Lcom/android/mms/ui/MessageItem;->mBoxId:I

    invoke-static {v0}, Lcom/android/mmswrapper/TelephonyWrapper$Sms;->isOutgoingFolder(I)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 179
    const v0, 0x7f0a001a

    .line 178
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 181
    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mContact:Ljava/lang/String;

    .line 186
    :goto_1
    iget v0, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnSmsBody:I

    invoke-interface {p3, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mBody:Ljava/lang/String;

    .line 188
    iget v0, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnSubId:I

    invoke-interface {p3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/MessageItem;->mSubId:I

    .line 190
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageItem;->isOutgoingMessage()Z

    move-result v0

    if-nez v0, :cond_a

    .line 191
    iget v0, p0, Lcom/android/mms/ui/MessageItem;->mBoxId:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_7

    .line 193
    iget v0, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnSmsDate:I

    invoke-interface {p3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/mms/ui/MessageItem;->mDate:J

    .line 195
    iget-wide v0, p0, Lcom/android/mms/ui/MessageItem;->mDate:J

    const-wide/16 v2, 0x0

    cmp-long v0, v2, v0

    if-nez v0, :cond_1

    .line 196
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/mms/ui/MessageItem;->mDate:J

    .line 198
    :cond_1
    iget-wide v0, p0, Lcom/android/mms/ui/MessageItem;->mDate:J

    const/4 v2, 0x1

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/android/mms/ui/MessageItem;->formatTimeStamp(Landroid/content/Context;ZJ)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mTimestamp:Ljava/lang/String;

    .line 220
    :cond_2
    :goto_2
    iget v0, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnSmsLocked:I

    invoke-interface {p3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    :goto_3
    iput-boolean v0, p0, Lcom/android/mms/ui/MessageItem;->mLocked:Z

    .line 221
    iget v0, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnSmsErrorCode:I

    invoke-interface {p3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/MessageItem;->mErrorCode:I

    .line 300
    :goto_4
    invoke-interface {p3}, Landroid/database/Cursor;->isFirst()Z

    move-result v0

    if-nez v0, :cond_19

    invoke-interface {p3}, Landroid/database/Cursor;->moveToPrevious()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 301
    invoke-direct {p0, p3}, Lcom/android/mms/ui/MessageItem;->canClusterWithMessage(Landroid/database/Cursor;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/mms/ui/MessageItem;->mCanClusterWithPreviousMessage:Z

    .line 302
    invoke-interface {p3}, Landroid/database/Cursor;->moveToNext()Z

    .line 306
    :goto_5
    invoke-interface {p3}, Landroid/database/Cursor;->isLast()Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-interface {p3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 307
    invoke-direct {p0, p3}, Lcom/android/mms/ui/MessageItem;->canClusterWithMessage(Landroid/database/Cursor;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/mms/ui/MessageItem;->mCanClusterWithNextMessage:Z

    .line 308
    invoke-interface {p3}, Landroid/database/Cursor;->moveToPrevious()Z

    .line 312
    :goto_6
    return-void

    .line 162
    :cond_3
    const-wide/16 v2, 0x40

    cmp-long v2, v0, v2

    if-ltz v2, :cond_4

    .line 164
    sget-object v0, Lcom/android/mms/ui/MessageItem$DeliveryStatus;->FAILED:Lcom/android/mms/ui/MessageItem$DeliveryStatus;

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mDeliveryStatus:Lcom/android/mms/ui/MessageItem$DeliveryStatus;

    goto/16 :goto_0

    .line 165
    :cond_4
    const-wide/16 v2, 0x20

    cmp-long v0, v0, v2

    if-ltz v0, :cond_5

    .line 167
    sget-object v0, Lcom/android/mms/ui/MessageItem$DeliveryStatus;->PENDING:Lcom/android/mms/ui/MessageItem$DeliveryStatus;

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mDeliveryStatus:Lcom/android/mms/ui/MessageItem$DeliveryStatus;

    goto/16 :goto_0

    .line 170
    :cond_5
    sget-object v0, Lcom/android/mms/ui/MessageItem$DeliveryStatus;->RECEIVED:Lcom/android/mms/ui/MessageItem$DeliveryStatus;

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mDeliveryStatus:Lcom/android/mms/ui/MessageItem$DeliveryStatus;

    goto/16 :goto_0

    .line 184
    :cond_6
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mAddress:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/mms/data/Contact;->get(Ljava/lang/String;Z)Lcom/android/mms/data/Contact;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/data/Contact;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mContact:Ljava/lang/String;

    goto/16 :goto_1

    .line 201
    :cond_7
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 202
    const v1, 0x7f080018

    .line 201
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 202
    iget v0, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnSmsDateSent:I

    .line 201
    :goto_7
    invoke-interface {p3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/mms/ui/MessageItem;->mDate:J

    .line 205
    iget-wide v0, p0, Lcom/android/mms/ui/MessageItem;->mDate:J

    const-wide/16 v2, 0x0

    cmp-long v0, v2, v0

    if-nez v0, :cond_8

    .line 206
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/mms/ui/MessageItem;->mDate:J

    .line 208
    :cond_8
    iget-wide v0, p0, Lcom/android/mms/ui/MessageItem;->mDate:J

    const/4 v2, 0x0

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/android/mms/ui/MessageItem;->formatTimeStamp(Landroid/content/Context;ZJ)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mTimestamp:Ljava/lang/String;

    goto/16 :goto_2

    .line 203
    :cond_9
    iget v0, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnSmsDate:I

    goto :goto_7

    .line 210
    :cond_a
    iget v0, p0, Lcom/android/mms/ui/MessageItem;->mBoxId:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_2

    .line 212
    iget v0, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnSmsDate:I

    invoke-interface {p3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/mms/ui/MessageItem;->mDate:J

    .line 214
    iget-wide v0, p0, Lcom/android/mms/ui/MessageItem;->mDate:J

    const-wide/16 v2, 0x0

    cmp-long v0, v2, v0

    if-nez v0, :cond_b

    .line 215
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/mms/ui/MessageItem;->mDate:J

    .line 217
    :cond_b
    iget-wide v0, p0, Lcom/android/mms/ui/MessageItem;->mDate:J

    const/4 v2, 0x1

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/android/mms/ui/MessageItem;->formatTimeStamp(Landroid/content/Context;ZJ)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mTimestamp:Ljava/lang/String;

    goto/16 :goto_2

    .line 220
    :cond_c
    const/4 v0, 0x0

    goto/16 :goto_3

    .line 222
    :cond_d
    const-string/jumbo v0, "mms"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 223
    sget-object v0, Landroid/provider/Telephony$Mms;->CONTENT_URI:Landroid/net/Uri;

    iget-wide v2, p0, Lcom/android/mms/ui/MessageItem;->mMsgId:J

    invoke-static {v0, v2, v3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mMessageUri:Landroid/net/Uri;

    .line 224
    iget v0, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMmsMessageBox:I

    invoke-interface {p3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/MessageItem;->mBoxId:I

    .line 225
    iget v0, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMmsMessageType:I

    invoke-interface {p3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/MessageItem;->mMessageType:I

    .line 226
    iget v0, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMmsErrorType:I

    invoke-interface {p3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/MessageItem;->mErrorType:I

    .line 227
    iget v0, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMmsSubject:I

    invoke-interface {p3, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 228
    iget v1, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnSubId:I

    invoke-interface {p3, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    iput v1, p0, Lcom/android/mms/ui/MessageItem;->mSubId:I

    .line 230
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_e

    .line 231
    new-instance v1, Lcom/google/android/mms/pdu/EncodedStringValue;

    .line 232
    iget v2, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMmsSubjectCharset:I

    invoke-interface {p3, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 233
    invoke-static {v0}, Lcom/google/android/mms/pdu/PduPersister;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 231
    invoke-direct {v1, v2, v0}, Lcom/google/android/mms/pdu/EncodedStringValue;-><init>(I[B)V

    .line 234
    invoke-virtual {v1}, Lcom/google/android/mms/pdu/EncodedStringValue;->getString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/android/mms/ui/MessageUtils;->cleanseMmsSubject(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mSubject:Ljava/lang/String;

    .line 236
    :cond_e
    iget v0, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMmsLocked:I

    invoke-interface {p3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x1

    :goto_8
    iput-boolean v0, p0, Lcom/android/mms/ui/MessageItem;->mLocked:Z

    .line 237
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    .line 238
    sget-object v0, Lcom/android/mms/ui/MessageItem$DeliveryStatus;->NONE:Lcom/android/mms/ui/MessageItem$DeliveryStatus;

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mDeliveryStatus:Lcom/android/mms/ui/MessageItem$DeliveryStatus;

    .line 239
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/mms/ui/MessageItem;->mReadReport:Z

    .line 240
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mBody:Ljava/lang/String;

    .line 241
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/mms/ui/MessageItem;->mMessageSize:I

    .line 242
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mTextContentType:Ljava/lang/String;

    .line 244
    const-string/jumbo v0, ""

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mTimestamp:Ljava/lang/String;

    .line 245
    iget v0, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMmsStatus:I

    invoke-interface {p3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/MessageItem;->mMmsStatus:I

    .line 246
    iget v0, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMmsTextOnly:I

    invoke-interface {p3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-eqz v0, :cond_10

    .line 247
    const/4 v0, 0x0

    .line 246
    :goto_9
    iput v0, p0, Lcom/android/mms/ui/MessageItem;->mAttachmentType:I

    .line 251
    iget v0, p0, Lcom/android/mms/ui/MessageItem;->mMessageType:I

    const/16 v1, 0x82

    if-eq v0, v1, :cond_11

    const/4 v0, 0x1

    .line 253
    :goto_a
    invoke-static {}, Lcom/android/mms/MmsApp;->getApplication()Lcom/android/mms/MmsApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/mms/MmsApp;->getPduLoaderManager()Lcom/android/mms/util/PduLoaderManager;

    move-result-object v1

    .line 254
    iget-object v2, p0, Lcom/android/mms/ui/MessageItem;->mMessageUri:Landroid/net/Uri;

    .line 255
    new-instance v3, Lcom/android/mms/ui/MessageItem$PduLoadedMessageItemCallback;

    invoke-direct {v3, p0}, Lcom/android/mms/ui/MessageItem$PduLoadedMessageItemCallback;-><init>(Lcom/android/mms/ui/MessageItem;)V

    .line 253
    invoke-virtual {v1, v2, v0, v3}, Lcom/android/mms/util/PduLoaderManager;->getPdu(Landroid/net/Uri;ZLcom/android/mms/util/ItemLoadedCallback;)Lcom/android/mms/util/ItemLoadedFuture;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mItemLoadedFuture:Lcom/android/mms/util/ItemLoadedFuture;

    .line 256
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mColumnsMap:Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

    iget v0, v0, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMmsDeliveryReport:I

    invoke-interface {p3, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 257
    if-nez v0, :cond_12

    .line 258
    sget-object v0, Lcom/android/mms/ui/MessageItem$DeliveryStatus;->NONE:Lcom/android/mms/ui/MessageItem$DeliveryStatus;

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mDeliveryStatus:Lcom/android/mms/ui/MessageItem$DeliveryStatus;

    .line 273
    :goto_b
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mColumnsMap:Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

    iget v0, v0, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMmsReadReport:I

    invoke-interface {p3, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 274
    if-nez v0, :cond_14

    .line 275
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/mms/ui/MessageItem;->mReadReport:Z

    .line 287
    :goto_c
    iget v0, p0, Lcom/android/mms/ui/MessageItem;->mBoxId:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_16

    .line 289
    iget v0, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMmsDate:I

    invoke-interface {p3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/mms/ui/MessageItem;->mDate:J

    goto/16 :goto_4

    .line 236
    :cond_f
    const/4 v0, 0x0

    goto :goto_8

    .line 247
    :cond_10
    const/4 v0, -0x1

    goto :goto_9

    .line 251
    :cond_11
    const/4 v0, 0x0

    goto :goto_a

    .line 262
    :cond_12
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 263
    const/16 v1, 0x80

    if-ne v0, v1, :cond_13

    .line 264
    invoke-direct {p0}, Lcom/android/mms/ui/MessageItem;->checkDeliveryStatus()Lcom/android/mms/ui/MessageItem$DeliveryStatus;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mDeliveryStatus:Lcom/android/mms/ui/MessageItem$DeliveryStatus;
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_b

    .line 268
    :catch_0
    move-exception v0

    .line 269
    sget-object v0, Lcom/android/mms/ui/MessageItem;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "Value for delivery report was invalid."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 270
    sget-object v0, Lcom/android/mms/ui/MessageItem$DeliveryStatus;->NONE:Lcom/android/mms/ui/MessageItem$DeliveryStatus;

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mDeliveryStatus:Lcom/android/mms/ui/MessageItem$DeliveryStatus;

    goto :goto_b

    .line 266
    :cond_13
    :try_start_1
    sget-object v0, Lcom/android/mms/ui/MessageItem$DeliveryStatus;->NONE:Lcom/android/mms/ui/MessageItem$DeliveryStatus;

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mDeliveryStatus:Lcom/android/mms/ui/MessageItem$DeliveryStatus;
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_b

    .line 279
    :cond_14
    :try_start_2
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 280
    const/16 v1, 0x80

    if-ne v0, v1, :cond_15

    const/4 v0, 0x1

    :goto_d
    iput-boolean v0, p0, Lcom/android/mms/ui/MessageItem;->mReadReport:Z
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_c

    .line 281
    :catch_1
    move-exception v0

    .line 282
    sget-object v0, Lcom/android/mms/ui/MessageItem;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "Value for read report was invalid."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/mms/ui/MessageItem;->mReadReport:Z

    goto :goto_c

    .line 280
    :cond_15
    const/4 v0, 0x0

    goto :goto_d

    .line 292
    :cond_16
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 293
    const v1, 0x7f080018

    .line 292
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 293
    iget v0, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMmsDateSent:I

    .line 292
    :goto_e
    invoke-interface {p3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 294
    const-wide/16 v2, 0x3e8

    .line 292
    mul-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/mms/ui/MessageItem;->mDate:J

    goto/16 :goto_4

    .line 294
    :cond_17
    iget v0, p4, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMmsDate:I

    goto :goto_e

    .line 297
    :cond_18
    new-instance v0, Lcom/google/android/mms/MmsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Unknown type of the message: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/google/android/mms/MmsException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 304
    :cond_19
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/mms/ui/MessageItem;->mCanClusterWithPreviousMessage:Z

    goto/16 :goto_5

    .line 310
    :cond_1a
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/mms/ui/MessageItem;->mCanClusterWithNextMessage:Z

    goto/16 :goto_6
.end method

.method private canClusterWithMessage(Landroid/database/Cursor;)Z
    .locals 8

    .prologue
    const/4 v3, 0x0

    .line 315
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mColumnsMap:Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

    iget v0, v0, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMsgType:I

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 316
    iget-object v1, p0, Lcom/android/mms/ui/MessageItem;->mType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 317
    return v3

    .line 321
    :cond_0
    const-wide/16 v0, 0x0

    .line 322
    const-string/jumbo v2, "sms"

    iget-object v4, p0, Lcom/android/mms/ui/MessageItem;->mType:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 323
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mColumnsMap:Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

    iget v0, v0, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnSubId:I

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 324
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mColumnsMap:Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

    iget v0, v0, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnSmsType:I

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 325
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mColumnsMap:Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

    iget v0, v0, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnSmsDate:I

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 332
    :goto_0
    invoke-direct {p0, v4}, Lcom/android/mms/ui/MessageItem;->isSameSub(I)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-direct {p0, v2}, Lcom/android/mms/ui/MessageItem;->isSameBox(I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 333
    invoke-direct {p0, v0, v1}, Lcom/android/mms/ui/MessageItem;->isInDateDelta(J)Z

    move-result v0

    .line 332
    if-eqz v0, :cond_2

    .line 334
    const/4 v0, 0x1

    return v0

    .line 326
    :cond_1
    const-string/jumbo v2, "mms"

    iget-object v4, p0, Lcom/android/mms/ui/MessageItem;->mType:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 327
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mColumnsMap:Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

    iget v0, v0, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMmsSubId:I

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 328
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mColumnsMap:Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

    iget v0, v0, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMmsMessageBox:I

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 329
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mColumnsMap:Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;

    iget v0, v0, Lcom/android/mms/ui/MessageListAdapter$ColumnsMap;->mColumnMmsDate:I

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    const-wide/16 v6, 0x3e8

    mul-long/2addr v0, v6

    goto :goto_0

    .line 336
    :cond_2
    return v3

    :cond_3
    move v2, v3

    move v4, v3

    goto :goto_0
.end method

.method private checkDeliveryStatus()Lcom/android/mms/ui/MessageItem$DeliveryStatus;
    .locals 7

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v3, 0x0

    .line 633
    new-array v2, v0, [Ljava/lang/String;

    const-string/jumbo v0, "m_id"

    aput-object v0, v2, v1

    .line 634
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/android/mms/ui/MessageItem;->mMessageUri:Landroid/net/Uri;

    move-object v4, v3

    move-object v5, v3

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 636
    if-eqz v6, :cond_7

    :try_start_0
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 637
    const/4 v0, 0x0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 638
    if-eqz v0, :cond_7

    .line 639
    const-string/jumbo v3, "m_id=? and m_type=?"

    .line 640
    const/4 v1, 0x2

    new-array v4, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object v0, v4, v1

    .line 641
    const/16 v0, 0x86

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, v4, v1

    .line 642
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 643
    sget-object v1, Landroid/provider/Telephony$Mms;->CONTENT_URI:Landroid/net/Uri;

    const/4 v5, 0x0

    .line 642
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-result-object v1

    .line 645
    if-eqz v1, :cond_2

    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-lez v0, :cond_2

    .line 646
    sget-object v0, Lcom/android/mms/ui/MessageItem$DeliveryStatus;->RECEIVED:Lcom/android/mms/ui/MessageItem$DeliveryStatus;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 651
    if-eqz v1, :cond_0

    .line 652
    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 658
    :cond_0
    if-eqz v6, :cond_1

    .line 659
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 646
    :cond_1
    return-object v0

    .line 648
    :cond_2
    :try_start_3
    sget-object v0, Lcom/android/mms/ui/MessageItem$DeliveryStatus;->PENDING:Lcom/android/mms/ui/MessageItem$DeliveryStatus;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 651
    if-eqz v1, :cond_3

    .line 652
    :try_start_4
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 658
    :cond_3
    if-eqz v6, :cond_4

    .line 659
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 648
    :cond_4
    return-object v0

    .line 650
    :catchall_0
    move-exception v0

    .line 651
    if-eqz v1, :cond_5

    .line 652
    :try_start_5
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 650
    :cond_5
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 657
    :catchall_1
    move-exception v0

    .line 658
    if-eqz v6, :cond_6

    .line 659
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 657
    :cond_6
    throw v0

    .line 658
    :cond_7
    if-eqz v6, :cond_8

    .line 659
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 662
    :cond_8
    sget-object v0, Lcom/android/mms/ui/MessageItem$DeliveryStatus;->PENDING:Lcom/android/mms/ui/MessageItem$DeliveryStatus;

    return-object v0
.end method

.method private formatTimeStamp(Landroid/content/Context;ZJ)Ljava/lang/String;
    .locals 1

    .prologue
    .line 360
    invoke-static {p1, p3, p4}, Lcom/android/mms/ui/MessageUtils;->formatTimeStampString(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private interpretFrom(Lcom/google/android/mms/pdu/EncodedStringValue;Landroid/net/Uri;)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 379
    if-eqz p1, :cond_1

    .line 380
    invoke-virtual {p1}, Lcom/google/android/mms/pdu/EncodedStringValue;->getString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mAddress:Ljava/lang/String;

    .line 388
    :goto_0
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mAddress:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string/jumbo v0, ""

    :goto_1
    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mContact:Ljava/lang/String;

    .line 389
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mAddress:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/mms/ui/MessageItem;->mContext:Landroid/content/Context;

    const v2, 0x7f0a001a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 390
    sget-object v0, Lcom/android/mms/ui/MessageItem$DeliveryStatus;->NONE:Lcom/android/mms/ui/MessageItem$DeliveryStatus;

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mDeliveryStatus:Lcom/android/mms/ui/MessageItem$DeliveryStatus;

    .line 391
    iput-boolean v3, p0, Lcom/android/mms/ui/MessageItem;->mReadReport:Z

    .line 393
    :cond_0
    return-void

    .line 386
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mContext:Landroid/content/Context;

    invoke-static {v0, p2}, Lcom/android/mms/util/AddressUtils;->getFrom(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mAddress:Ljava/lang/String;

    goto :goto_0

    .line 388
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mAddress:Ljava/lang/String;

    invoke-static {v0, v3}, Lcom/android/mms/data/Contact;->get(Ljava/lang/String;Z)Lcom/android/mms/data/Contact;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/data/Contact;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_1
.end method

.method private isAttachmentSaveable(Lcom/google/android/mms/pdu/PduBody;)V
    .locals 3

    .prologue
    .line 507
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Lcom/google/android/mms/pdu/PduBody;->getPartsNum()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 508
    invoke-virtual {p1, v0}, Lcom/google/android/mms/pdu/PduBody;->getPart(I)Lcom/google/android/mms/pdu/PduPart;

    move-result-object v1

    .line 509
    new-instance v2, Ljava/lang/String;

    invoke-virtual {v1}, Lcom/google/android/mms/pdu/PduPart;->getContentType()[B

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 510
    invoke-direct {p0, v1}, Lcom/android/mms/ui/MessageItem;->isContentTypeWorthToSave(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 511
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/mms/ui/MessageItem;->mHasAttachmentToSave:Z

    .line 507
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 514
    :cond_1
    return-void
.end method

.method private isContentTypeWorthToSave(Ljava/lang/String;)Z
    .locals 1

    .prologue
    .line 500
    invoke-static {p1}, Lcom/google/android/mms/ContentType;->isImageType(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p1}, Lcom/google/android/mms/ContentType;->isVideoType(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 501
    invoke-static {p1}, Lcom/google/android/mms/ContentType;->isAudioType(Ljava/lang/String;)Z

    move-result v0

    .line 500
    if-nez v0, :cond_0

    .line 501
    invoke-static {p1}, Lcom/android/mms/drm/DrmUtils;->isDrmType(Ljava/lang/String;)Z

    move-result v0

    .line 500
    if-nez v0, :cond_0

    .line 502
    const-string/jumbo v0, "application/ogg"

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 500
    if-nez v0, :cond_0

    .line 503
    const-string/jumbo v0, "text/x-vCard"

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 500
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private isDrmRingtoneWithRights(Lcom/google/android/mms/pdu/PduBody;)V
    .locals 4

    .prologue
    .line 517
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Lcom/google/android/mms/pdu/PduBody;->getPartsNum()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 518
    invoke-virtual {p1, v0}, Lcom/google/android/mms/pdu/PduBody;->getPart(I)Lcom/google/android/mms/pdu/PduPart;

    move-result-object v1

    .line 519
    new-instance v2, Ljava/lang/String;

    invoke-virtual {v1}, Lcom/google/android/mms/pdu/PduPart;->getContentType()[B

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    .line 520
    invoke-static {v2}, Lcom/android/mms/drm/DrmUtils;->isDrmType(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 521
    invoke-static {}, Lcom/android/mms/MmsApp;->getApplication()Lcom/android/mms/MmsApp;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/mms/MmsApp;->getDrmManagerClient()Landroid/drm/DrmManagerClient;

    move-result-object v2

    .line 522
    invoke-virtual {v1}, Lcom/google/android/mms/pdu/PduPart;->getDataUri()Landroid/net/Uri;

    move-result-object v3

    .line 521
    invoke-virtual {v2, v3}, Landroid/drm/DrmManagerClient;->getOriginalMimeType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v2

    .line 523
    invoke-static {v2}, Lcom/google/android/mms/ContentType;->isAudioType(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 524
    invoke-virtual {v1}, Lcom/google/android/mms/pdu/PduPart;->getDataUri()Landroid/net/Uri;

    move-result-object v1

    .line 525
    const/4 v2, 0x2

    .line 524
    invoke-static {v1, v2}, Lcom/android/mms/drm/DrmUtils;->haveRightsForAction(Landroid/net/Uri;I)Z

    move-result v1

    .line 523
    if-eqz v1, :cond_0

    .line 526
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/mms/ui/MessageItem;->mIsDrmRingtoneWithRights:Z

    .line 517
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 530
    :cond_1
    return-void
.end method

.method private isForwardable(Lcom/google/android/mms/pdu/PduBody;)V
    .locals 5

    .prologue
    const/4 v1, 0x0

    move v0, v1

    .line 533
    :goto_0
    invoke-virtual {p1}, Lcom/google/android/mms/pdu/PduBody;->getPartsNum()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 534
    invoke-virtual {p1, v0}, Lcom/google/android/mms/pdu/PduBody;->getPart(I)Lcom/google/android/mms/pdu/PduPart;

    move-result-object v2

    .line 535
    new-instance v3, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/google/android/mms/pdu/PduPart;->getContentType()[B

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 536
    invoke-static {v3}, Lcom/android/mms/drm/DrmUtils;->isDrmType(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 537
    invoke-virtual {v2}, Lcom/google/android/mms/pdu/PduPart;->getDataUri()Landroid/net/Uri;

    move-result-object v2

    .line 538
    const/4 v3, 0x3

    .line 537
    invoke-static {v2, v3}, Lcom/android/mms/drm/DrmUtils;->haveRightsForAction(Landroid/net/Uri;I)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    .line 536
    if-eqz v2, :cond_0

    .line 539
    iput-boolean v1, p0, Lcom/android/mms/ui/MessageItem;->mIsForwardable:Z

    .line 533
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 542
    :cond_1
    return-void
.end method

.method private isInDateDelta(J)Z
    .locals 5

    .prologue
    const-wide/16 v2, 0x0

    .line 351
    iget-wide v0, p0, Lcom/android/mms/ui/MessageItem;->mDate:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 352
    :goto_0
    sub-long/2addr v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    .line 353
    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    .line 354
    const/4 v0, 0x0

    return v0

    .line 351
    :cond_0
    iget-wide v0, p0, Lcom/android/mms/ui/MessageItem;->mDate:J

    goto :goto_0

    .line 356
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method private isMe(I)Z
    .locals 4

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 417
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageItem;->isMms()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 418
    if-eq p1, v1, :cond_2

    .line 419
    if-nez p1, :cond_3

    move v0, v1

    .line 420
    :goto_0
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageItem;->isSms()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 421
    if-eq p1, v1, :cond_5

    .line 422
    if-nez p1, :cond_0

    move v2, v1

    .line 423
    :cond_0
    :goto_1
    if-nez v0, :cond_1

    move v1, v2

    :cond_1
    xor-int/lit8 v0, v1, 0x1

    return v0

    :cond_2
    move v0, v1

    .line 418
    goto :goto_0

    :cond_3
    move v0, v2

    .line 419
    goto :goto_0

    :cond_4
    move v0, v2

    .line 417
    goto :goto_0

    :cond_5
    move v2, v1

    .line 421
    goto :goto_1
.end method

.method private isSameBox(I)Z
    .locals 2

    .prologue
    .line 346
    invoke-direct {p0, p1}, Lcom/android/mms/ui/MessageItem;->isMe(I)Z

    move-result v0

    .line 347
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageItem;->isMe()Z

    move-result v1

    .line 348
    if-ne v1, v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isSameSub(I)Z
    .locals 2

    .prologue
    .line 340
    iget v0, p0, Lcom/android/mms/ui/MessageItem;->mSubId:I

    sget v1, Lcom/android/mms/ui/MessageItem;->DEFAULT_SUB_ID:I

    if-ne v0, v1, :cond_0

    .line 341
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultSubscriptionId()I

    move-result v0

    .line 342
    :goto_0
    if-ne p1, v0, :cond_1

    const/4 v0, 0x1

    :goto_1
    return v0

    .line 341
    :cond_0
    iget v0, p0, Lcom/android/mms/ui/MessageItem;->mSubId:I

    goto :goto_0

    .line 342
    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method


# virtual methods
.method public cancelPduLoading()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 671
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mItemLoadedFuture:Lcom/android/mms/util/ItemLoadedFuture;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mItemLoadedFuture:Lcom/android/mms/util/ItemLoadedFuture;

    invoke-interface {v0}, Lcom/android/mms/util/ItemLoadedFuture;->isDone()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    .line 672
    const-string/jumbo v0, "Mms"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 673
    sget-object v0, Lcom/android/mms/ui/MessageItem;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "cancelPduLoading for: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 675
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mItemLoadedFuture:Lcom/android/mms/util/ItemLoadedFuture;

    iget-object v1, p0, Lcom/android/mms/ui/MessageItem;->mMessageUri:Landroid/net/Uri;

    invoke-interface {v0, v1}, Lcom/android/mms/util/ItemLoadedFuture;->cancel(Landroid/net/Uri;)V

    .line 677
    :cond_1
    iput-object v3, p0, Lcom/android/mms/ui/MessageItem;->mItemLoadedFuture:Lcom/android/mms/util/ItemLoadedFuture;

    .line 678
    return-void
.end method

.method public getCachedFormattedMessage()Ljava/lang/CharSequence;
    .locals 2

    .prologue
    .line 463
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageItem;->isSending()Z

    move-result v0

    .line 464
    iget-boolean v1, p0, Lcom/android/mms/ui/MessageItem;->mLastSendingState:Z

    if-eq v0, v1, :cond_0

    .line 465
    iput-boolean v0, p0, Lcom/android/mms/ui/MessageItem;->mLastSendingState:Z

    .line 466
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/mms/ui/MessageItem;->mCachedFormattedMessage:Ljava/lang/CharSequence;

    .line 469
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mCachedFormattedMessage:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getCanClusterWithNextMessage()Z
    .locals 1

    .prologue
    .line 698
    iget-boolean v0, p0, Lcom/android/mms/ui/MessageItem;->mCanClusterWithNextMessage:Z

    return v0
.end method

.method public getMessageId()J
    .locals 2

    .prologue
    .line 477
    iget-wide v0, p0, Lcom/android/mms/ui/MessageItem;->mMsgId:J

    return-wide v0
.end method

.method public getMmsDownloadStatus()I
    .locals 1

    .prologue
    .line 485
    iget v0, p0, Lcom/android/mms/ui/MessageItem;->mMmsStatus:I

    invoke-static {v0}, Lcom/android/mms/ui/MessageUtils;->getMmsDownloadStatus(I)I

    move-result v0

    return v0
.end method

.method public getSlideshow()Lcom/android/mms/model/SlideshowModel;
    .locals 1

    .prologue
    .line 690
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    return-object v0
.end method

.method public isCdmaInboxMessage()Z
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 365
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mContext:Landroid/content/Context;

    .line 366
    const-string/jumbo v3, "phone"

    .line 365
    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 367
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMultiSimEnabledMms()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 368
    iget v3, p0, Lcom/android/mms/ui/MessageItem;->mSubId:I

    invoke-static {v0, v3}, Lcom/android/mmswrapper/TelephonyManagerWrapper;->getCurrentPhoneType(Landroid/telephony/TelephonyManager;I)I

    move-result v0

    .line 373
    :goto_0
    iget v3, p0, Lcom/android/mms/ui/MessageItem;->mBoxId:I

    if-eq v3, v1, :cond_0

    .line 374
    iget v3, p0, Lcom/android/mms/ui/MessageItem;->mBoxId:I

    if-nez v3, :cond_1

    .line 375
    :cond_0
    const/4 v3, 0x2

    if-ne v3, v0, :cond_3

    move v0, v1

    :goto_1
    move v2, v0

    .line 373
    :cond_1
    return v2

    .line 370
    :cond_2
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getPhoneType()I

    move-result v0

    goto :goto_0

    :cond_3
    move v0, v2

    .line 375
    goto :goto_1
.end method

.method public isFailedMessage()Z
    .locals 5

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 444
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageItem;->isMms()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 445
    iget v0, p0, Lcom/android/mms/ui/MessageItem;->mErrorType:I

    const/16 v3, 0xa

    if-ge v0, v3, :cond_2

    .line 446
    iget v0, p0, Lcom/android/mms/ui/MessageItem;->mErrorType:I

    const/4 v3, 0x3

    if-ne v0, v3, :cond_3

    .line 447
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f08000f

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    .line 448
    :goto_0
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageItem;->isSms()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 449
    iget v3, p0, Lcom/android/mms/ui/MessageItem;->mBoxId:I

    const/4 v4, 0x5

    if-ne v3, v4, :cond_0

    move v2, v1

    .line 450
    :cond_0
    if-nez v0, :cond_1

    move v1, v2

    :cond_1
    return v1

    :cond_2
    move v0, v1

    .line 445
    goto :goto_0

    :cond_3
    move v0, v2

    .line 446
    goto :goto_0

    :cond_4
    move v0, v2

    .line 444
    goto :goto_0
.end method

.method public isMe()Z
    .locals 1

    .prologue
    .line 409
    iget v0, p0, Lcom/android/mms/ui/MessageItem;->mBoxId:I

    invoke-direct {p0, v0}, Lcom/android/mms/ui/MessageItem;->isMe(I)Z

    move-result v0

    return v0
.end method

.method public isMms()Z
    .locals 2

    .prologue
    .line 396
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mType:Ljava/lang/String;

    const-string/jumbo v1, "mms"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isOutgoingMessage()Z
    .locals 6

    .prologue
    const/4 v5, 0x4

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 427
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageItem;->isMms()Z

    move-result v0

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/android/mms/ui/MessageItem;->mBoxId:I

    if-ne v0, v5, :cond_3

    move v0, v1

    .line 428
    :goto_0
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageItem;->isSms()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 429
    iget v3, p0, Lcom/android/mms/ui/MessageItem;->mBoxId:I

    const/4 v4, 0x5

    if-eq v3, v4, :cond_0

    .line 430
    iget v3, p0, Lcom/android/mms/ui/MessageItem;->mBoxId:I

    if-ne v3, v5, :cond_4

    :cond_0
    move v2, v1

    .line 432
    :cond_1
    :goto_1
    if-nez v0, :cond_2

    move v1, v2

    :cond_2
    return v1

    :cond_3
    move v0, v2

    .line 427
    goto :goto_0

    .line 431
    :cond_4
    iget v3, p0, Lcom/android/mms/ui/MessageItem;->mBoxId:I

    const/4 v4, 0x6

    if-ne v3, v4, :cond_1

    move v2, v1

    goto :goto_1
.end method

.method public isSending()Z
    .locals 1

    .prologue
    .line 436
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageItem;->isFailedMessage()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/android/mms/ui/MessageItem;->isOutgoingMessage()Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isSentMms()Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 440
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageItem;->isMms()Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/android/mms/ui/MessageItem;->mBoxId:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public isSms()Z
    .locals 2

    .prologue
    .line 400
    iget-object v0, p0, Lcom/android/mms/ui/MessageItem;->mType:Ljava/lang/String;

    const-string/jumbo v1, "sms"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public setCachedFormattedMessage(Ljava/lang/CharSequence;)V
    .locals 0

    .prologue
    .line 459
    iput-object p1, p0, Lcom/android/mms/ui/MessageItem;->mCachedFormattedMessage:Ljava/lang/CharSequence;

    .line 460
    return-void
.end method

.method public setOnPduLoaded(Lcom/android/mms/ui/MessageItem$PduLoadedCallback;)V
    .locals 0

    .prologue
    .line 667
    iput-object p1, p0, Lcom/android/mms/ui/MessageItem;->mPduLoadedCallback:Lcom/android/mms/ui/MessageItem$PduLoadedCallback;

    .line 668
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 490
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/mms/ui/MessageItem;->mType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 491
    const-string/jumbo v1, " box: "

    .line 490
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 491
    iget v1, p0, Lcom/android/mms/ui/MessageItem;->mBoxId:I

    .line 490
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 492
    const-string/jumbo v1, " uri: "

    .line 490
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 492
    iget-object v1, p0, Lcom/android/mms/ui/MessageItem;->mMessageUri:Landroid/net/Uri;

    .line 490
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 493
    const-string/jumbo v1, " address: "

    .line 490
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 493
    iget-object v1, p0, Lcom/android/mms/ui/MessageItem;->mAddress:Ljava/lang/String;

    .line 490
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 494
    const-string/jumbo v1, " contact: "

    .line 490
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 494
    iget-object v1, p0, Lcom/android/mms/ui/MessageItem;->mContact:Ljava/lang/String;

    .line 490
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 495
    const-string/jumbo v1, " read: "

    .line 490
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 495
    iget-boolean v1, p0, Lcom/android/mms/ui/MessageItem;->mReadReport:Z

    .line 490
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 496
    const-string/jumbo v1, " delivery status: "

    .line 490
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 496
    iget-object v1, p0, Lcom/android/mms/ui/MessageItem;->mDeliveryStatus:Lcom/android/mms/ui/MessageItem$DeliveryStatus;

    .line 490
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
