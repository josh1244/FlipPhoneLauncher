.class public Lcom/android/mms/util/Recycler$SmsRecycler;
.super Lcom/android/mms/util/Recycler;
.source "Recycler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/util/Recycler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SmsRecycler"
.end annotation


# static fields
.field private static final ALL_SMS_THREADS_PROJECTION:[Ljava/lang/String;

.field private static final SMS_MESSAGE_PROJECTION:[Ljava/lang/String;


# instance fields
.field private final MAX_SMS_MESSAGES_PER_THREAD:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 140
    new-array v0, v4, [Ljava/lang/String;

    .line 141
    const-string/jumbo v1, "thread_id"

    aput-object v1, v0, v2

    .line 142
    const-string/jumbo v1, "msg_count"

    aput-object v1, v0, v3

    .line 140
    sput-object v0, Lcom/android/mms/util/Recycler$SmsRecycler;->ALL_SMS_THREADS_PROJECTION:[Ljava/lang/String;

    .line 148
    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/String;

    .line 149
    const-string/jumbo v1, "_id"

    aput-object v1, v0, v2

    .line 150
    const-string/jumbo v1, "thread_id"

    aput-object v1, v0, v3

    .line 151
    const-string/jumbo v1, "address"

    aput-object v1, v0, v4

    .line 152
    const-string/jumbo v1, "body"

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 153
    const-string/jumbo v1, "date"

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 154
    const-string/jumbo v1, "read"

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 155
    const-string/jumbo v1, "type"

    const/4 v2, 0x6

    aput-object v1, v0, v2

    .line 156
    const-string/jumbo v1, "status"

    const/4 v2, 0x7

    aput-object v1, v0, v2

    .line 148
    sput-object v0, Lcom/android/mms/util/Recycler$SmsRecycler;->SMS_MESSAGE_PROJECTION:[Ljava/lang/String;

    .line 139
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 139
    invoke-direct {p0}, Lcom/android/mms/util/Recycler;-><init>()V

    .line 170
    const-string/jumbo v0, "MaxSmsMessagesPerThread"

    iput-object v0, p0, Lcom/android/mms/util/Recycler$SmsRecycler;->MAX_SMS_MESSAGES_PER_THREAD:Ljava/lang/String;

    .line 139
    return-void
.end method


# virtual methods
.method protected anyThreadOverLimit(Landroid/content/Context;)Z
    .locals 10

    .prologue
    const/4 v9, 0x0

    .line 258
    invoke-virtual {p0, p1}, Lcom/android/mms/util/Recycler$SmsRecycler;->getMessageLimit(Landroid/content/Context;)I

    move-result v7

    .line 259
    invoke-virtual {p0, p1, v7}, Lcom/android/mms/util/Recycler$SmsRecycler;->getAllThreads(Landroid/content/Context;I)Landroid/database/Cursor;

    move-result-object v8

    .line 260
    if-nez v8, :cond_1

    .line 261
    return v9

    .line 280
    :cond_0
    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 264
    :cond_1
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 265
    invoke-virtual {p0, v8}, Lcom/android/mms/util/Recycler$SmsRecycler;->getThreadId(Landroid/database/Cursor;)J

    move-result-wide v2

    .line 266
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 268
    sget-object v0, Landroid/provider/Telephony$Sms$Conversations;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v0, v2, v3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v2

    .line 269
    sget-object v3, Lcom/android/mms/util/Recycler$SmsRecycler;->SMS_MESSAGE_PROJECTION:[Ljava/lang/String;

    .line 270
    const-string/jumbo v4, "locked=0"

    .line 271
    const-string/jumbo v6, "date DESC"

    const/4 v5, 0x0

    move-object v0, p1

    .line 267
    invoke-static/range {v0 .. v6}, Landroid/database/sqlite/SqliteWrapper;->query(Landroid/content/Context;Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-result-object v0

    .line 272
    if-nez v0, :cond_2

    .line 284
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 273
    return v9

    .line 276
    :cond_2
    :try_start_1
    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result v1

    if-lt v1, v7, :cond_0

    .line 280
    :try_start_2
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 277
    const/4 v0, 0x1

    .line 284
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 277
    return v0

    .line 279
    :catchall_0
    move-exception v1

    .line 280
    :try_start_3
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 279
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 283
    :catchall_1
    move-exception v0

    .line 284
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 283
    throw v0

    .line 284
    :cond_3
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 286
    return v9
.end method

.method protected deleteMessagesForThread(Landroid/content/Context;JI)V
    .locals 8

    .prologue
    const/4 v7, 0x0

    .line 204
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 208
    :try_start_0
    sget-object v0, Landroid/provider/Telephony$Sms$Conversations;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v0, p2, p3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v2

    .line 209
    sget-object v3, Lcom/android/mms/util/Recycler$SmsRecycler;->SMS_MESSAGE_PROJECTION:[Ljava/lang/String;

    .line 210
    const-string/jumbo v4, "locked=0"

    .line 211
    const-string/jumbo v6, "date DESC"

    const/4 v5, 0x0

    move-object v0, p1

    .line 207
    invoke-static/range {v0 .. v6}, Landroid/database/sqlite/SqliteWrapper;->query(Landroid/content/Context;Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v2

    .line 212
    if-nez v2, :cond_1

    .line 213
    :try_start_1
    const-string/jumbo v0, "Mms"

    const-string/jumbo v1, "SMS: deleteMessagesForThread got back null cursor"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 237
    if-eqz v2, :cond_0

    .line 238
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 214
    :cond_0
    return-void

    .line 216
    :cond_1
    :try_start_2
    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-result v0

    .line 217
    sub-int/2addr v0, p4

    .line 223
    if-gtz v0, :cond_3

    .line 237
    if-eqz v2, :cond_2

    .line 238
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 224
    :cond_2
    return-void

    .line 227
    :cond_3
    :try_start_3
    invoke-interface {v2, p4}, Landroid/database/Cursor;->move(I)Z

    .line 228
    const/4 v0, 0x4

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    .line 230
    sget-object v0, Landroid/provider/Telephony$Sms$Conversations;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v0, p2, p3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    .line 231
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "locked=0 AND date<"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 232
    const/4 v4, 0x0

    .line 229
    invoke-static {p1, v1, v0, v3, v4}, Landroid/database/sqlite/SqliteWrapper;->delete(Landroid/content/Context;Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 237
    if-eqz v2, :cond_4

    .line 238
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 241
    :cond_4
    return-void

    .line 236
    :catchall_0
    move-exception v0

    move-object v1, v7

    .line 237
    :goto_0
    if-eqz v1, :cond_5

    .line 238
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 236
    :cond_5
    throw v0

    :catchall_1
    move-exception v0

    move-object v1, v2

    goto :goto_0
.end method

.method protected getAllThreads(Landroid/content/Context;I)Landroid/database/Cursor;
    .locals 7

    .prologue
    .line 190
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 192
    sget-object v2, Landroid/provider/Telephony$Sms$Conversations;->CONTENT_URI:Landroid/net/Uri;

    .line 193
    sget-object v3, Lcom/android/mms/util/Recycler$SmsRecycler;->ALL_SMS_THREADS_PROJECTION:[Ljava/lang/String;

    .line 194
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "msg_count >= "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 195
    const-string/jumbo v6, "date DESC"

    const/4 v5, 0x0

    move-object v0, p1

    .line 191
    invoke-static/range {v0 .. v6}, Landroid/database/sqlite/SqliteWrapper;->query(Landroid/content/Context;Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 197
    return-object v0
.end method

.method public getMessageLimit(Landroid/content/Context;)I
    .locals 3

    .prologue
    .line 173
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 174
    const-string/jumbo v1, "MaxSmsMessagesPerThread"

    .line 175
    invoke-static {}, Lcom/android/mms/MmsConfig;->getDefaultSMSMessagesPerThread()I

    move-result v2

    .line 174
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method protected getThreadId(Landroid/database/Cursor;)J
    .locals 2

    .prologue
    .line 186
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public setMessageLimit(Landroid/content/Context;I)V
    .locals 2

    .prologue
    .line 180
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 181
    const-string/jumbo v1, "MaxSmsMessagesPerThread"

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 182
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 183
    return-void
.end method
