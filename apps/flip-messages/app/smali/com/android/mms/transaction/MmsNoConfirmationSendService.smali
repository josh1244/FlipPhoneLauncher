.class public Lcom/android/mms/transaction/MmsNoConfirmationSendService;
.super Lcom/android/mms/ui/NoConfirmationSendService;
.source "MmsNoConfirmationSendService.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 64
    const-class v0, Lcom/android/mms/transaction/MmsNoConfirmationSendService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 63
    sput-object v0, Lcom/android/mms/transaction/MmsNoConfirmationSendService;->TAG:Ljava/lang/String;

    .line 62
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 62
    invoke-direct {p0}, Lcom/android/mms/ui/NoConfirmationSendService;-><init>()V

    return-void
.end method


# virtual methods
.method public createSendReq(Landroid/net/Uri;Landroid/content/Context;)Lcom/google/android/mms/pdu/SendReq;
    .locals 11

    .prologue
    const v8, 0x7f0a0219

    const v7, 0x7f0a0060

    const/4 v6, 0x1

    const/4 v10, 0x0

    const/4 v9, 0x0

    .line 81
    sget-object v0, Lcom/android/mms/transaction/MmsNoConfirmationSendService;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "createSendReq"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    if-nez p1, :cond_0

    .line 83
    return-object v9

    .line 86
    :cond_0
    new-instance v1, Lcom/google/android/mms/pdu/SendReq;

    invoke-direct {v1}, Lcom/google/android/mms/pdu/SendReq;-><init>()V

    .line 87
    new-instance v0, Lcom/google/android/mms/pdu/EncodedStringValue;

    invoke-static {}, Lcom/android/mms/MmsConfig;->getMmsDestination()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/google/android/mms/pdu/EncodedStringValue;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lcom/google/android/mms/pdu/SendReq;->addTo(Lcom/google/android/mms/pdu/EncodedStringValue;)V

    .line 88
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Lcom/google/android/mms/pdu/SendReq;->setDate(J)V

    .line 90
    const/16 v0, 0x81

    :try_start_0
    invoke-virtual {v1, v0}, Lcom/google/android/mms/pdu/SendReq;->setPriority(I)V
    :try_end_0
    .catch Lcom/google/android/mms/InvalidHeaderValueException; {:try_start_0 .. :try_end_0} :catch_0

    .line 95
    :goto_0
    new-instance v2, Lcom/google/android/mms/pdu/PduBody;

    invoke-direct {v2}, Lcom/google/android/mms/pdu/PduBody;-><init>()V

    .line 97
    if-eqz p1, :cond_4

    .line 98
    invoke-static {p2, p1}, Lcom/android/mms/ui/MessageUtils;->getFilePath(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 99
    if-nez v0, :cond_1

    .line 100
    const v0, 0x7f0a0218

    invoke-static {p2, v0, v10}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    .line 102
    return-object v9

    .line 91
    :catch_0
    move-exception v0

    .line 93
    invoke-virtual {v0}, Lcom/google/android/mms/InvalidHeaderValueException;->printStackTrace()V

    goto :goto_0

    .line 104
    :cond_1
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 105
    invoke-virtual {v3}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v4

    invoke-virtual {v4}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/webkit/MimeTypeMap;->getFileExtensionFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 107
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 109
    if-nez v4, :cond_2

    .line 112
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    new-array v1, v6, [Ljava/lang/Object;

    .line 114
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v10

    .line 112
    invoke-virtual {v0, v7, v1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 110
    invoke-static {p2, v0, v10}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    .line 115
    return-object v9

    .line 118
    :cond_2
    invoke-static {v4}, Lcom/android/mmswrapper/MediaFileWrapper;->getFileTypeForMimeType(Ljava/lang/String;)I

    move-result v5

    .line 120
    new-instance v6, Lcom/google/android/mms/pdu/PduPart;

    invoke-direct {v6}, Lcom/google/android/mms/pdu/PduPart;-><init>()V

    .line 122
    :try_start_1
    invoke-static {v5}, Lcom/android/mmswrapper/MediaFileWrapper;->isVideoFileType(I)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 123
    invoke-static {p0, p1}, Lcom/android/mms/ui/MessageUtils;->isTooLargeFile(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 124
    sget-object v0, Lcom/android/mms/transaction/MmsNoConfirmationSendService;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "Too Large File cannot Send"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    const v0, 0x7f0a0063

    .line 127
    const/4 v1, 0x0

    .line 125
    invoke-static {p2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 128
    return-object v9

    .line 130
    :cond_3
    const/16 v5, 0x2e

    invoke-virtual {v0, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v5

    .line 131
    invoke-virtual {v3}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v7, " "

    const-string/jumbo v8, "_"

    invoke-virtual {v0, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 132
    const/4 v7, -0x1

    if-ne v5, v7, :cond_5

    .line 134
    :goto_1
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v6, v0}, Lcom/google/android/mms/pdu/PduPart;->setContentId([B)V

    .line 135
    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v6, v0}, Lcom/google/android/mms/pdu/PduPart;->setContentType([B)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 138
    :try_start_2
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/String;-><init>([B)V

    .line 140
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v6, v0}, Lcom/google/android/mms/pdu/PduPart;->setContentLocation([B)V

    .line 141
    invoke-virtual {v6, p1}, Lcom/google/android/mms/pdu/PduPart;->setDataUri(Landroid/net/Uri;)V

    .line 142
    invoke-virtual {v2, v6}, Lcom/google/android/mms/pdu/PduBody;->addPart(Lcom/google/android/mms/pdu/PduPart;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 196
    :cond_4
    :goto_2
    invoke-virtual {v1, v2}, Lcom/google/android/mms/pdu/SendReq;->setBody(Lcom/google/android/mms/pdu/PduBody;)V

    .line 197
    return-object v1

    .line 132
    :cond_5
    const/4 v7, 0x0

    :try_start_3
    invoke-virtual {v0, v7, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 143
    :catch_1
    move-exception v0

    .line 144
    sget-object v0, Lcom/android/mms/transaction/MmsNoConfirmationSendService;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "createPduPartForAttachment: exception while creating content-location"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    const v0, 0x7f0a0077

    .line 147
    const/4 v1, 0x0

    .line 146
    invoke-static {p2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 148
    return-object v9

    .line 150
    :cond_6
    invoke-static {v5}, Lcom/android/mmswrapper/MediaFileWrapper;->isImageFileType(I)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 151
    invoke-static {p0, p1}, Lcom/android/mms/ui/MessageUtils;->isTooLargeFile(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 152
    sget-object v0, Lcom/android/mms/transaction/MmsNoConfirmationSendService;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "Too Large File cannot Send"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    const v0, 0x7f0a0069

    .line 155
    const/4 v1, 0x0

    .line 153
    invoke-static {p2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 156
    return-object v9

    .line 159
    :cond_7
    new-instance v0, Lcom/android/mms/ui/UriImage;

    invoke-direct {v0, p2, p1}, Lcom/android/mms/ui/UriImage;-><init>(Landroid/content/Context;Landroid/net/Uri;)V

    .line 161
    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxImageWidth()I

    move-result v4

    .line 162
    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxImageHeight()I

    move-result v5

    .line 163
    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxMessageSize()I

    move-result v6

    .line 160
    invoke-virtual {v0, v4, v5, v6}, Lcom/android/mms/ui/UriImage;->getResizedImageAsPart(III)Lcom/google/android/mms/pdu/PduPart;

    move-result-object v4

    .line 164
    if-nez v4, :cond_8

    .line 166
    const v0, 0x7f0a0067

    .line 167
    const/4 v1, 0x0

    .line 165
    invoke-static {p2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 168
    return-object v9

    .line 170
    :cond_8
    new-instance v5, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-direct {v5, v3}, Ljava/lang/String;-><init>([B)V

    .line 172
    invoke-virtual {v5}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-virtual {v4, v3}, Lcom/google/android/mms/pdu/PduPart;->setContentLocation([B)V

    .line 173
    invoke-virtual {v0}, Lcom/android/mms/ui/UriImage;->getContentType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v4, v0}, Lcom/google/android/mms/pdu/PduPart;->setContentType([B)V

    .line 174
    invoke-virtual {v2, v4}, Lcom/google/android/mms/pdu/PduBody;->addPart(Lcom/google/android/mms/pdu/PduPart;)Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto/16 :goto_2

    .line 185
    :catch_2
    move-exception v0

    .line 187
    const v1, 0x7f0a021c

    .line 186
    invoke-static {p2, v1, v10}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    .line 189
    sget-object v1, Lcom/android/mms/transaction/MmsNoConfirmationSendService;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "Cannot Send Invalid Message"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 191
    return-object v9

    .line 176
    :cond_9
    :try_start_4
    sget-object v0, Lcom/android/mms/transaction/MmsNoConfirmationSendService;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "Invalid Attachment Type"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    .line 181
    const v2, 0x7f0a0219

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 180
    const v2, 0x7f0a0060

    .line 179
    invoke-virtual {v0, v2, v1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 182
    const/4 v1, 0x0

    .line 177
    invoke-static {p2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 183
    return-object v9
.end method

.method public isAirplaneMode()Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 252
    invoke-virtual {p0}, Lcom/android/mms/transaction/MmsNoConfirmationSendService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 253
    const-string/jumbo v2, "airplane_mode_on"

    .line 252
    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public onDestroy()V
    .locals 0

    .prologue
    .line 76
    invoke-virtual {p0}, Lcom/android/mms/transaction/MmsNoConfirmationSendService;->stopSelf()V

    .line 77
    invoke-super {p0}, Lcom/android/mms/ui/NoConfirmationSendService;->onDestroy()V

    .line 78
    return-void
.end method

.method protected onHandleIntent(Landroid/content/Intent;)V
    .locals 2

    .prologue
    .line 68
    if-eqz p1, :cond_0

    .line 69
    const-string/jumbo v0, "uri"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 70
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/mms/transaction/MmsNoConfirmationSendService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/android/mms/transaction/MmsNoConfirmationSendService;->sendMms(Landroid/net/Uri;Landroid/content/Context;)V

    .line 72
    :cond_0
    return-void
.end method

.method public sendMms(Landroid/net/Uri;Landroid/content/Context;)V
    .locals 8

    .prologue
    const/4 v7, 0x0

    .line 201
    invoke-virtual {p0, p1, p2}, Lcom/android/mms/transaction/MmsNoConfirmationSendService;->createSendReq(Landroid/net/Uri;Landroid/content/Context;)Lcom/google/android/mms/pdu/SendReq;

    move-result-object v1

    .line 202
    if-nez v1, :cond_0

    .line 203
    sget-object v0, Lcom/android/mms/transaction/MmsNoConfirmationSendService;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "Unable to Create MMS "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    return-void

    .line 208
    :cond_0
    const/4 v6, 0x0

    .line 209
    :try_start_0
    invoke-static {p2}, Lcom/google/android/mms/pdu/PduPersister;->getPduPersister(Landroid/content/Context;)Lcom/google/android/mms/pdu/PduPersister;

    move-result-object v0

    .line 210
    sget-object v2, Landroid/provider/Telephony$Mms$Draft;->CONTENT_URI:Landroid/net/Uri;

    .line 211
    invoke-static {p2}, Lcom/android/mms/ui/MessagingPreferenceActivity;->getIsGroupMmsEnabled(Landroid/content/Context;)Z

    move-result v4

    .line 210
    const/4 v3, 0x1

    .line 212
    const/4 v5, 0x0

    .line 210
    invoke-virtual/range {v0 .. v5}, Lcom/google/android/mms/pdu/PduPersister;->persist(Lcom/google/android/mms/pdu/GenericPdu;Landroid/net/Uri;ZZLjava/util/HashMap;)Landroid/net/Uri;

    move-result-object v2

    .line 213
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 214
    const-string/jumbo v0, "sub_id"

    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 215
    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 216
    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p2

    .line 215
    invoke-static/range {v0 .. v5}, Landroid/database/sqlite/SqliteWrapper;->update(Landroid/content/Context;Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 217
    new-instance v0, Lcom/android/mms/transaction/MmsMessageSender;

    .line 218
    const-wide/16 v3, 0x81

    move-object v1, p2

    move v5, v6

    .line 217
    invoke-direct/range {v0 .. v5}, Lcom/android/mms/transaction/MmsMessageSender;-><init>(Landroid/content/Context;Landroid/net/Uri;JI)V

    .line 219
    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 220
    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 219
    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_0
    .catch Lcom/google/android/mms/MmsException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 221
    const-wide/16 v2, 0x0

    .line 223
    if-eqz v1, :cond_1

    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 224
    const-string/jumbo v2, "thread_id"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result-wide v2

    .line 227
    :cond_1
    if-eqz v1, :cond_2

    .line 228
    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 231
    :cond_2
    invoke-virtual {p0}, Lcom/android/mms/transaction/MmsNoConfirmationSendService;->isAirplaneMode()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 232
    sget-object v1, Lcom/android/mms/transaction/MmsNoConfirmationSendService;->TAG:Ljava/lang/String;

    const-string/jumbo v4, "cannot send Message"

    invoke-static {v1, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    const v1, 0x7f0a0135

    .line 234
    const/4 v4, 0x0

    .line 233
    invoke-static {p2, v1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    :try_end_2
    .catch Lcom/google/android/mms/MmsException; {:try_start_2 .. :try_end_2} :catch_0

    .line 237
    :cond_3
    const v1, 0x7f0a009e

    .line 238
    const/4 v4, 0x0

    .line 237
    :try_start_3
    invoke-static {p2, v1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 239
    invoke-interface {v0, v2, v3}, Lcom/android/mms/transaction/MessageSender;->sendMessage(J)Z
    :try_end_3
    .catch Lcom/google/android/mms/MmsException; {:try_start_3 .. :try_end_3} :catch_1

    .line 249
    :goto_0
    return-void

    .line 226
    :catchall_0
    move-exception v0

    .line 227
    if-eqz v1, :cond_4

    .line 228
    :try_start_4
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 226
    :cond_4
    throw v0
    :try_end_4
    .catch Lcom/google/android/mms/MmsException; {:try_start_4 .. :try_end_4} :catch_0

    .line 243
    :catch_0
    move-exception v0

    .line 244
    sget-object v0, Lcom/android/mms/transaction/MmsNoConfirmationSendService;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "sendMessage: Exception while sending MMS"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 245
    const v0, 0x7f0a021c

    invoke-static {p2, v0, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 247
    return-void

    .line 240
    :catch_1
    move-exception v0

    .line 241
    :try_start_5
    invoke-virtual {v0}, Lcom/google/android/mms/MmsException;->printStackTrace()V
    :try_end_5
    .catch Lcom/google/android/mms/MmsException; {:try_start_5 .. :try_end_5} :catch_0

    goto :goto_0
.end method
