.class Lcom/android/mms/data/Conversation$3;
.super Landroid/os/AsyncTask;
.source "Conversation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/data/Conversation;->markAsRead(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/data/Conversation;

.field final synthetic val$threadUri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/android/mms/data/Conversation;Landroid/net/Uri;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/data/Conversation$3;->this$0:Lcom/android/mms/data/Conversation;

    iput-object p2, p0, Lcom/android/mms/data/Conversation$3;->val$threadUri:Landroid/net/Uri;

    .line 475
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 476
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/mms/data/Conversation$3;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 14

    .prologue
    const/4 v12, 0x1

    const/4 v13, 0x0

    const/4 v4, 0x0

    .line 477
    const-string/jumbo v0, "Mms"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 478
    const-string/jumbo v0, "markAsRead.doInBackground"

    new-array v1, v13, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/android/mms/LogTag;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 482
    :cond_0
    iget-object v0, p0, Lcom/android/mms/data/Conversation$3;->val$threadUri:Landroid/net/Uri;

    if-eqz v0, :cond_2

    .line 483
    iget-object v0, p0, Lcom/android/mms/data/Conversation$3;->this$0:Lcom/android/mms/data/Conversation;

    invoke-static {v0}, Lcom/android/mms/data/Conversation;->-wrap2(Lcom/android/mms/data/Conversation;)V

    .line 490
    iget-object v0, p0, Lcom/android/mms/data/Conversation$3;->this$0:Lcom/android/mms/data/Conversation;

    invoke-static {v0}, Lcom/android/mms/data/Conversation;->-get1(Lcom/android/mms/data/Conversation;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 492
    iget-object v1, p0, Lcom/android/mms/data/Conversation$3;->val$threadUri:Landroid/net/Uri;

    .line 493
    sget-object v2, Lcom/android/mms/data/Conversation;->UNREAD_PROJECTION:[Ljava/lang/String;

    const-string/jumbo v3, "(read=0 OR seen=0)"

    move-object v5, v4

    .line 492
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 494
    if-eqz v2, :cond_a

    .line 496
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v1

    if-lez v1, :cond_3

    move v1, v12

    .line 498
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 502
    :goto_1
    if-eqz v1, :cond_4

    .line 503
    iget-object v1, p0, Lcom/android/mms/data/Conversation$3;->this$0:Lcom/android/mms/data/Conversation;

    iget-object v2, p0, Lcom/android/mms/data/Conversation$3;->this$0:Lcom/android/mms/data/Conversation;

    invoke-static {v2}, Lcom/android/mms/data/Conversation;->-get1(Lcom/android/mms/data/Conversation;)Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/android/mms/data/Conversation$3;->this$0:Lcom/android/mms/data/Conversation;

    invoke-static {v3}, Lcom/android/mms/data/Conversation;->-get2(Lcom/android/mms/data/Conversation;)J

    move-result-wide v6

    const/16 v3, 0x80

    invoke-static {v1, v2, v6, v7, v3}, Lcom/android/mms/data/Conversation;->-wrap5(Lcom/android/mms/data/Conversation;Landroid/content/Context;JI)V

    .line 504
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "markAsRead: update read/seen for thread uri: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 505
    iget-object v2, p0, Lcom/android/mms/data/Conversation$3;->val$threadUri:Landroid/net/Uri;

    .line 504
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v2, v13, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/android/mms/LogTag;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 507
    :try_start_1
    iget-object v1, p0, Lcom/android/mms/data/Conversation$3;->val$threadUri:Landroid/net/Uri;

    .line 508
    invoke-static {}, Lcom/android/mms/data/Conversation;->-get4()Landroid/content/ContentValues;

    move-result-object v2

    const-string/jumbo v3, "(read=0 OR seen=0)"

    const/4 v5, 0x0

    .line 507
    invoke-virtual {v0, v1, v2, v3, v5}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_1
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_1 .. :try_end_1} :catch_0

    .line 515
    iget-object v0, p0, Lcom/android/mms/data/Conversation$3;->this$0:Lcom/android/mms/data/Conversation;

    invoke-static {v0}, Lcom/android/mms/data/Conversation;->-get1(Lcom/android/mms/data/Conversation;)Landroid/content/Context;

    move-result-object v0

    .line 516
    const-wide/16 v2, -0x2

    .line 515
    invoke-static {v0, v2, v3}, Lcom/android/mms/transaction/MessagingNotification;->blockingUpdateAllNotifications(Landroid/content/Context;J)V

    .line 542
    :cond_1
    :goto_2
    iget-object v0, p0, Lcom/android/mms/data/Conversation$3;->this$0:Lcom/android/mms/data/Conversation;

    invoke-static {v0, v13}, Lcom/android/mms/data/Conversation;->-wrap6(Lcom/android/mms/data/Conversation;Z)V

    .line 544
    :cond_2
    return-object v4

    :cond_3
    move v1, v13

    .line 496
    goto :goto_0

    .line 497
    :catchall_0
    move-exception v0

    .line 498
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 497
    throw v0

    .line 509
    :catch_0
    move-exception v0

    .line 510
    const-string/jumbo v1, "Mms"

    const-string/jumbo v2, "Database is full"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 511
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteFullException;->printStackTrace()V

    .line 512
    iget-object v0, p0, Lcom/android/mms/data/Conversation$3;->this$0:Lcom/android/mms/data/Conversation;

    invoke-static {v0}, Lcom/android/mms/data/Conversation;->-get1(Lcom/android/mms/data/Conversation;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/mms/data/Conversation;->-wrap7(Landroid/content/Context;)V

    .line 513
    return-object v4

    .line 519
    :cond_4
    new-array v8, v12, [Ljava/lang/String;

    const-string/jumbo v1, "read"

    aput-object v1, v8, v13

    .line 520
    sget-object v1, Landroid/provider/Telephony$Threads;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v1

    .line 521
    const-string/jumbo v2, "simple"

    const-string/jumbo v3, "true"

    invoke-virtual {v1, v2, v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 524
    :try_start_2
    iget-object v2, p0, Lcom/android/mms/data/Conversation$3;->this$0:Lcom/android/mms/data/Conversation;

    invoke-static {v2}, Lcom/android/mms/data/Conversation;->-get1(Lcom/android/mms/data/Conversation;)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v7

    .line 525
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "_id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/mms/data/Conversation$3;->this$0:Lcom/android/mms/data/Conversation;

    invoke-static {v2}, Lcom/android/mms/data/Conversation;->-get2(Lcom/android/mms/data/Conversation;)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v6, v0

    .line 524
    invoke-static/range {v5 .. v11}, Landroid/database/sqlite/SqliteWrapper;->query(Landroid/content/Context;Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-result-object v1

    .line 526
    if-eqz v1, :cond_6

    :try_start_3
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v2

    if-ne v2, v12, :cond_6

    .line 527
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    .line 526
    if-eqz v2, :cond_9

    .line 528
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-result v2

    if-nez v2, :cond_7

    move v2, v12

    .line 531
    :goto_3
    if-eqz v1, :cond_5

    .line 532
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 535
    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "markAsRead:needCleanReadFlag="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/mms/LogTag;->debugD(Ljava/lang/String;)V

    .line 536
    if-eqz v2, :cond_1

    .line 537
    new-instance v8, Landroid/content/ContentValues;

    invoke-direct {v8}, Landroid/content/ContentValues;-><init>()V

    .line 538
    const-string/jumbo v1, "read"

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v8, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 539
    iget-object v1, p0, Lcom/android/mms/data/Conversation$3;->this$0:Lcom/android/mms/data/Conversation;

    invoke-static {v1}, Lcom/android/mms/data/Conversation;->-get1(Lcom/android/mms/data/Conversation;)Landroid/content/Context;

    move-result-object v5

    iget-object v7, p0, Lcom/android/mms/data/Conversation$3;->val$threadUri:Landroid/net/Uri;

    move-object v6, v0

    move-object v9, v4

    move-object v10, v4

    invoke-static/range {v5 .. v10}, Landroid/database/sqlite/SqliteWrapper;->update(Landroid/content/Context;Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto/16 :goto_2

    :cond_6
    move v2, v13

    .line 527
    goto :goto_3

    :cond_7
    move v2, v13

    .line 528
    goto :goto_3

    .line 530
    :catchall_1
    move-exception v0

    .line 531
    :goto_4
    if-eqz v4, :cond_8

    .line 532
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    .line 530
    :cond_8
    throw v0

    :catchall_2
    move-exception v0

    move-object v4, v1

    goto :goto_4

    :cond_9
    move v2, v13

    goto :goto_3

    :cond_a
    move v1, v12

    goto/16 :goto_1
.end method
