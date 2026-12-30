.class public Lcom/android/mms/ui/MessageReportActivity;
.super Landroid/app/ListActivity;
.source "MessageReportActivity.java"

# interfaces
.implements Landroid/widget/MenuBar$MenuBarListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;,
        Lcom/android/mms/ui/MessageReportActivity$MmsReportRequest;,
        Lcom/android/mms/ui/MessageReportActivity$MmsReportStatus;
    }
.end annotation


# static fields
.field static final MMS_REPORT_REQUEST_PROJECTION:[Ljava/lang/String;

.field static final MMS_REPORT_STATUS_PROJECTION:[Ljava/lang/String;


# instance fields
.field private fromLabel:Ljava/lang/String;

.field private mCursor:Landroid/database/Cursor;

.field private mIsSending:Z

.field private mLabelView:Landroid/widget/TextView;

.field private mMenuBar:Landroid/widget/MenuBar;

.field private mMessageId:J

.field private mMessageSize:I

.field private mMessageSizeView:Landroid/widget/TextView;

.field private mMessageType:Ljava/lang/String;

.field private mReceviedView:Landroid/widget/TextView;

.field private mSentView:Landroid/widget/TextView;

.field private mSpannableString:Landroid/text/SpannableString;

.field private mTitleText:Landroid/widget/TextView;

.field private mTypeView:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 66
    new-array v0, v5, [Ljava/lang/String;

    .line 67
    const-string/jumbo v1, "address"

    aput-object v1, v0, v2

    .line 68
    const-string/jumbo v1, "d_rpt"

    aput-object v1, v0, v3

    .line 69
    const-string/jumbo v1, "rr"

    aput-object v1, v0, v4

    .line 66
    sput-object v0, Lcom/android/mms/ui/MessageReportActivity;->MMS_REPORT_REQUEST_PROJECTION:[Ljava/lang/String;

    .line 72
    new-array v0, v5, [Ljava/lang/String;

    .line 73
    const-string/jumbo v1, "address"

    aput-object v1, v0, v2

    .line 74
    const-string/jumbo v1, "delivery_status"

    aput-object v1, v0, v3

    .line 75
    const-string/jumbo v1, "read_status"

    aput-object v1, v0, v4

    .line 72
    sput-object v0, Lcom/android/mms/ui/MessageReportActivity;->MMS_REPORT_STATUS_PROJECTION:[Ljava/lang/String;

    .line 63
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 63
    invoke-direct {p0}, Landroid/app/ListActivity;-><init>()V

    return-void
.end method

.method private changeStringColor(Ljava/lang/String;Ljava/lang/String;)Landroid/text/SpannableString;
    .locals 5

    .prologue
    .line 165
    new-instance v0, Landroid/text/SpannableString;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 166
    new-instance v1, Landroid/text/style/ForegroundColorSpan;

    const-string/jumbo v2, "#008CAA"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v1, v2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 167
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0}, Landroid/text/SpannableString;->length()I

    move-result v3

    const/16 v4, 0x11

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 168
    return-object v0
.end method

.method private static extractEncStr(Lcom/google/android/mms/pdu/EncodedStringValue;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 320
    if-eqz p0, :cond_0

    .line 321
    invoke-virtual {p0}, Lcom/google/android/mms/pdu/EncodedStringValue;->getString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 323
    :cond_0
    const-string/jumbo v0, ""

    return-object v0
.end method

.method private getMmsReportItems()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;",
            ">;"
        }
    .end annotation

    .prologue
    const/16 v4, 0x8

    const/4 v3, 0x1

    const/4 v5, 0x0

    const/4 v7, 0x0

    .line 472
    invoke-direct {p0}, Lcom/android/mms/ui/MessageReportActivity;->getMmsReportRequests()Ljava/util/List;

    move-result-object v2

    .line 473
    if-nez v2, :cond_0

    .line 474
    return-object v5

    .line 477
    :cond_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1

    .line 478
    return-object v5

    .line 482
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    const/16 v1, 0x13

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 483
    if-ne v0, v3, :cond_4

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v3, :cond_4

    .line 484
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageReportActivity;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/widget/ListView;->setVisibility(I)V

    .line 485
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mLabelView:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 486
    const v0, 0x7f0f00ea

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MessageReportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 487
    const v1, 0x7f0f00eb

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/MessageReportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 489
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "From: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/android/mms/ui/MessageReportActivity;->fromLabel:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 490
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 492
    const-string/jumbo v0, ""

    .line 493
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move-object v2, v0

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/MessageReportActivity$MmsReportRequest;

    .line 494
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Lcom/android/mms/ui/MessageReportActivity$MmsReportRequest;->-get0(Lcom/android/mms/ui/MessageReportActivity$MmsReportRequest;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    goto :goto_0

    .line 496
    :cond_2
    const-string/jumbo v0, ""

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 497
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v2, v7, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 498
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "To: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 499
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 501
    :cond_3
    const v0, 0x7f0f00e9

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MessageReportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    .line 502
    invoke-virtual {v0, v7}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 503
    invoke-virtual {v0}, Landroid/widget/ScrollView;->requestFocus()Z

    .line 504
    return-object v5

    .line 508
    :cond_4
    invoke-direct {p0}, Lcom/android/mms/ui/MessageReportActivity;->getMmsReportStatus()Ljava/util/Map;

    move-result-object v3

    .line 509
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 510
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/MessageReportActivity$MmsReportRequest;

    .line 511
    const-string/jumbo v1, ""

    .line 512
    invoke-virtual {v0}, Lcom/android/mms/ui/MessageReportActivity$MmsReportRequest;->isDeliveryReportRequested()Z

    move-result v5

    if-nez v5, :cond_5

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageReportActivity$MmsReportRequest;->isReadReportRequested()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 513
    :cond_5
    invoke-direct {p0, v0, v3}, Lcom/android/mms/ui/MessageReportActivity;->getMmsReportStatusText(Lcom/android/mms/ui/MessageReportActivity$MmsReportRequest;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    .line 516
    :cond_6
    iget-object v5, p0, Lcom/android/mms/ui/MessageReportActivity;->fromLabel:Ljava/lang/String;

    if-eqz v5, :cond_7

    iget-object v5, p0, Lcom/android/mms/ui/MessageReportActivity;->fromLabel:Ljava/lang/String;

    const-string/jumbo v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    xor-int/lit8 v5, v5, 0x1

    if-eqz v5, :cond_7

    .line 517
    new-instance v0, Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;

    iget-object v5, p0, Lcom/android/mms/ui/MessageReportActivity;->fromLabel:Ljava/lang/String;

    invoke-direct {v0, p0, v5, v7, v1}, Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;-><init>(Lcom/android/mms/ui/MessageReportActivity;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 519
    :cond_7
    new-instance v5, Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageReportActivity$MmsReportRequest;->getRecipient()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v5, p0, v0, v7, v1}, Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;-><init>(Lcom/android/mms/ui/MessageReportActivity;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 523
    :cond_8
    return-object v4
.end method

.method private getMmsReportRequests()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/android/mms/ui/MessageReportActivity$MmsReportRequest;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v4, 0x0

    .line 557
    sget-object v0, Landroid/provider/Telephony$Mms;->REPORT_REQUEST_URI:Landroid/net/Uri;

    .line 558
    iget-wide v2, p0, Lcom/android/mms/ui/MessageReportActivity;->mMessageId:J

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    .line 557
    invoke-static {v0, v1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 559
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageReportActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 560
    sget-object v3, Lcom/android/mms/ui/MessageReportActivity;->MMS_REPORT_REQUEST_PROJECTION:[Ljava/lang/String;

    move-object v0, p0

    move-object v5, v4

    move-object v6, v4

    .line 559
    invoke-static/range {v0 .. v6}, Landroid/database/sqlite/SqliteWrapper;->query(Landroid/content/Context;Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 562
    if-nez v1, :cond_0

    .line 563
    return-object v4

    .line 567
    :cond_0
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    if-gtz v0, :cond_1

    .line 580
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 568
    return-object v4

    .line 571
    :cond_1
    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 572
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 573
    new-instance v2, Lcom/android/mms/ui/MessageReportActivity$MmsReportRequest;

    .line 574
    const/4 v3, 0x0

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 575
    const/4 v4, 0x1

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 576
    const/4 v5, 0x2

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    .line 573
    invoke-direct {v2, v3, v4, v5}, Lcom/android/mms/ui/MessageReportActivity$MmsReportRequest;-><init>(Ljava/lang/String;II)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 579
    :catchall_0
    move-exception v0

    .line 580
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 579
    throw v0

    .line 580
    :cond_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 578
    return-object v0
.end method

.method private getMmsReportStatus()Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/android/mms/ui/MessageReportActivity$MmsReportStatus;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v4, 0x0

    .line 527
    sget-object v0, Landroid/provider/Telephony$Mms;->REPORT_STATUS_URI:Landroid/net/Uri;

    .line 528
    iget-wide v2, p0, Lcom/android/mms/ui/MessageReportActivity;->mMessageId:J

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    .line 527
    invoke-static {v0, v1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 529
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageReportActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 530
    sget-object v3, Lcom/android/mms/ui/MessageReportActivity;->MMS_REPORT_STATUS_PROJECTION:[Ljava/lang/String;

    move-object v0, p0

    move-object v5, v4

    move-object v6, v4

    .line 529
    invoke-static/range {v0 .. v6}, Landroid/database/sqlite/SqliteWrapper;->query(Landroid/content/Context;Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 532
    if-nez v1, :cond_0

    .line 533
    return-object v4

    .line 538
    :cond_0
    :try_start_0
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 540
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 541
    const/4 v0, 0x0

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 542
    invoke-static {v0}, Landroid/provider/Telephony$Mms;->isEmailAddress(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 543
    invoke-static {v0}, Landroid/provider/Telephony$Mms;->extractAddrSpec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 545
    :goto_1
    new-instance v3, Lcom/android/mms/ui/MessageReportActivity$MmsReportStatus;

    .line 546
    const/4 v4, 0x1

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 547
    const/4 v5, 0x2

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    .line 545
    invoke-direct {v3, v4, v5}, Lcom/android/mms/ui/MessageReportActivity$MmsReportStatus;-><init>(II)V

    .line 548
    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 551
    :catchall_0
    move-exception v0

    .line 552
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 551
    throw v0

    .line 544
    :cond_1
    :try_start_1
    invoke-static {v0}, Landroid/telephony/PhoneNumberUtils;->stripSeparators(Ljava/lang/String;)Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result-object v0

    goto :goto_1

    .line 552
    :cond_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 550
    return-object v2
.end method

.method private getMmsReportStatusText(Lcom/android/mms/ui/MessageReportActivity$MmsReportRequest;Ljava/util/Map;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/mms/ui/MessageReportActivity$MmsReportRequest;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/android/mms/ui/MessageReportActivity$MmsReportStatus;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .prologue
    const v2, 0x7f0a028d

    .line 410
    if-nez p2, :cond_0

    .line 412
    invoke-virtual {p0, v2}, Lcom/android/mms/ui/MessageReportActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 415
    :cond_0
    invoke-virtual {p1}, Lcom/android/mms/ui/MessageReportActivity$MmsReportRequest;->getRecipient()Ljava/lang/String;

    move-result-object v0

    .line 416
    invoke-static {v0}, Landroid/provider/Telephony$Mms;->isEmailAddress(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 417
    invoke-static {v0}, Landroid/provider/Telephony$Mms;->extractAddrSpec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 418
    :goto_0
    invoke-static {p2, v0}, Lcom/android/mms/ui/MessageReportActivity;->queryStatusByRecipient(Ljava/util/Map;Ljava/lang/String;)Lcom/android/mms/ui/MessageReportActivity$MmsReportStatus;

    move-result-object v0

    .line 419
    if-nez v0, :cond_2

    .line 421
    invoke-virtual {p0, v2}, Lcom/android/mms/ui/MessageReportActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 417
    :cond_1
    invoke-static {v0}, Landroid/telephony/PhoneNumberUtils;->stripSeparators(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 424
    :cond_2
    invoke-virtual {p1}, Lcom/android/mms/ui/MessageReportActivity$MmsReportRequest;->isReadReportRequested()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 425
    iget v1, v0, Lcom/android/mms/ui/MessageReportActivity$MmsReportStatus;->readStatus:I

    if-eqz v1, :cond_3

    .line 426
    iget v1, v0, Lcom/android/mms/ui/MessageReportActivity$MmsReportStatus;->readStatus:I

    packed-switch v1, :pswitch_data_0

    .line 435
    :cond_3
    invoke-virtual {p1}, Lcom/android/mms/ui/MessageReportActivity$MmsReportRequest;->isDeliveryReportRequested()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 436
    iget v0, v0, Lcom/android/mms/ui/MessageReportActivity$MmsReportStatus;->deliveryStatus:I

    sparse-switch v0, :sswitch_data_0

    .line 447
    const v0, 0x7f0a0108

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MessageReportActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 428
    :pswitch_0
    const v0, 0x7f0a0106

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MessageReportActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 430
    :pswitch_1
    const v0, 0x7f0a010a

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MessageReportActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 438
    :sswitch_0
    invoke-virtual {p0, v2}, Lcom/android/mms/ui/MessageReportActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 441
    :sswitch_1
    const v0, 0x7f0a0107

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MessageReportActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 443
    :sswitch_2
    const v0, 0x7f0a010b

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MessageReportActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 445
    :sswitch_3
    const v0, 0x7f0a01f5

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MessageReportActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 450
    :cond_4
    const-string/jumbo v0, ""

    return-object v0

    .line 426
    nop

    :pswitch_data_0
    .packed-switch 0x80
        :pswitch_0
        :pswitch_1
    .end packed-switch

    .line 436
    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_0
        0x80 -> :sswitch_3
        0x81 -> :sswitch_1
        0x82 -> :sswitch_2
        0x86 -> :sswitch_1
    .end sparse-switch
.end method

.method private getReportItems()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;",
            ">;"
        }
    .end annotation

    .prologue
    .line 351
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mMessageType:Ljava/lang/String;

    const-string/jumbo v1, "sms"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 352
    invoke-direct {p0}, Lcom/android/mms/ui/MessageReportActivity;->getSmsReportItems()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 354
    :cond_0
    invoke-direct {p0}, Lcom/android/mms/ui/MessageReportActivity;->getMmsReportItems()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private getSmsReportItems()Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;",
            ">;"
        }
    .end annotation

    .prologue
    const v10, 0x7f0a010e

    const/4 v3, 0x3

    const/4 v2, 0x0

    .line 359
    const-string/jumbo v0, ""

    .line 360
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/android/mms/ui/MessageUtils;->WAPPUSH:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 361
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 362
    const-string/jumbo v1, ":"

    .line 361
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 363
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageReportActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f090005

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    aget-object v0, v0, v1

    .line 367
    :goto_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 369
    const-string/jumbo v1, ""

    .line 370
    iget-object v3, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    iget-object v5, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    const-string/jumbo v6, "type"

    invoke-interface {v5, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    .line 371
    const/4 v5, 0x2

    if-ne v3, v5, :cond_6

    .line 372
    iget-object v3, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    iget-object v5, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    const-string/jumbo v6, "status"

    invoke-interface {v5, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    .line 374
    shr-int/lit8 v5, v3, 0x10

    if-lez v5, :cond_0

    .line 375
    shr-int/lit8 v3, v3, 0x10

    .line 377
    :cond_0
    const/4 v5, -0x1

    if-ne v3, v5, :cond_3

    .line 403
    :cond_1
    :goto_1
    new-instance v3, Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;

    invoke-direct {v3, p0, v0, v2, v1}, Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;-><init>(Lcom/android/mms/ui/MessageReportActivity;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 404
    return-object v4

    .line 365
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    const-string/jumbo v3, "address"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 379
    :cond_3
    const/16 v5, 0x40

    if-lt v3, v5, :cond_4

    .line 381
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v10}, Lcom/android/mms/ui/MessageReportActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 382
    const v3, 0x7f0a0108

    invoke-virtual {p0, v3}, Lcom/android/mms/ui/MessageReportActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 381
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 383
    :cond_4
    const/16 v5, 0x20

    if-lt v3, v5, :cond_5

    .line 385
    const v1, 0x7f0a028d

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/MessageReportActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 388
    :cond_5
    iget-object v3, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    iget-object v5, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    .line 389
    const-string/jumbo v6, "date_sent"

    .line 388
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 390
    const-wide/16 v8, 0x0

    cmp-long v3, v6, v8

    if-lez v3, :cond_1

    .line 392
    const v2, 0x7f0200f5

    .line 394
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v10}, Lcom/android/mms/ui/MessageReportActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 395
    const/4 v3, 0x1

    invoke-static {p0, v6, v7, v3}, Lcom/android/mms/ui/MessageUtils;->formatTimeStampString(Landroid/content/Context;JZ)Ljava/lang/String;

    move-result-object v3

    .line 394
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 399
    :cond_6
    const/4 v5, 0x5

    if-ne v3, v5, :cond_1

    .line 400
    const v2, 0x7f020101

    .line 401
    const v1, 0x7f0a028c

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/MessageReportActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_1
.end method

.method private initListAdapter()V
    .locals 2

    .prologue
    .line 329
    invoke-direct {p0}, Lcom/android/mms/ui/MessageReportActivity;->getReportItems()Ljava/util/List;

    move-result-object v0

    .line 331
    if-eqz v0, :cond_0

    .line 332
    new-instance v1, Lcom/android/mms/ui/MessageReportAdapter;

    invoke-direct {v1, p0, v0}, Lcom/android/mms/ui/MessageReportAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/MessageReportActivity;->setListAdapter(Landroid/widget/ListAdapter;)V

    .line 335
    :cond_0
    return-void
.end method

.method private initResourceRefs()V
    .locals 2

    .prologue
    .line 151
    const v0, 0x7f0f00e5

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MessageReportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mTypeView:Landroid/widget/TextView;

    .line 152
    const v0, 0x7f0f00e6

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MessageReportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mSentView:Landroid/widget/TextView;

    .line 153
    const v0, 0x7f0f00e7

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MessageReportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mReceviedView:Landroid/widget/TextView;

    .line 154
    const v0, 0x7f0f00a3

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MessageReportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mLabelView:Landroid/widget/TextView;

    .line 155
    const v0, 0x7f0f00e8

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MessageReportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mMessageSizeView:Landroid/widget/TextView;

    .line 157
    const v0, 0x7f0f00e4

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MessageReportActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mTitleText:Landroid/widget/TextView;

    .line 158
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mTitleText:Landroid/widget/TextView;

    const v1, 0x7f0a028b

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 160
    return-void
.end method

.method private initValues()V
    .locals 7

    .prologue
    const v2, 0x7f0a0169

    const v6, 0x7f0a00ee

    const v3, 0x7f0a00ec

    const/4 v5, 0x1

    const/16 v4, 0x8

    .line 171
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mMessageType:Ljava/lang/String;

    const-string/jumbo v1, "mms"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 172
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mTypeView:Landroid/widget/TextView;

    const v1, 0x7f0a02b2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 173
    iget-boolean v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mIsSending:Z

    if-eqz v0, :cond_0

    .line 174
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mSentView:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(I)V

    .line 175
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mLabelView:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(I)V

    .line 177
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mReceviedView:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 178
    return-void

    .line 180
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    const/16 v1, 0x12

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 181
    packed-switch v0, :pswitch_data_0

    .line 188
    :goto_0
    :pswitch_0
    const-string/jumbo v0, "Mms"

    const-string/jumbo v1, "No details could be retrieved."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    return-void

    .line 183
    :pswitch_1
    invoke-direct {p0}, Lcom/android/mms/ui/MessageReportActivity;->showNotificationIndDetails()V

    .line 186
    :pswitch_2
    invoke-direct {p0}, Lcom/android/mms/ui/MessageReportActivity;->showMultimediaMessageDetails()V

    goto :goto_0

    .line 192
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mMessageSizeView:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 193
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mTypeView:Landroid/widget/TextView;

    const v1, 0x7f0a02b1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 194
    iget-boolean v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mIsSending:Z

    if-eqz v0, :cond_2

    .line 195
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mSentView:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(I)V

    .line 196
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mLabelView:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(I)V

    .line 197
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mReceviedView:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 198
    return-void

    .line 201
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    const-string/jumbo v2, "type"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 202
    invoke-static {v0}, Landroid/provider/Telephony$Sms;->isOutgoingFolder(I)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 203
    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mLabelView:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(I)V

    .line 208
    :goto_1
    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    iget-object v2, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    const-string/jumbo v3, "date"

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    .line 209
    if-ne v0, v5, :cond_5

    .line 211
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageReportActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a00ef

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v2, v3, v5}, Lcom/android/mms/ui/MessageUtils;->formatTimeStampString(Landroid/content/Context;JZ)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/mms/ui/MessageReportActivity;->changeStringColor(Ljava/lang/String;Ljava/lang/String;)Landroid/text/SpannableString;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mSpannableString:Landroid/text/SpannableString;

    .line 212
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mReceviedView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mSpannableString:Landroid/text/SpannableString;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 213
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mSentView:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 214
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    const-string/jumbo v2, "date_sent"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 215
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_3

    .line 217
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageReportActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v1, v5}, Lcom/android/mms/ui/MessageUtils;->formatTimeStampString(Landroid/content/Context;JZ)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v2, v0}, Lcom/android/mms/ui/MessageReportActivity;->changeStringColor(Ljava/lang/String;Ljava/lang/String;)Landroid/text/SpannableString;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mSpannableString:Landroid/text/SpannableString;

    .line 218
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mSentView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mSpannableString:Landroid/text/SpannableString;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 219
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mSentView:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 233
    :cond_3
    :goto_2
    return-void

    .line 205
    :cond_4
    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mLabelView:Landroid/widget/TextView;

    const v2, 0x7f0a00eb

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    goto :goto_1

    .line 222
    :cond_5
    const/4 v1, 0x5

    if-ne v0, v1, :cond_6

    .line 223
    const-string/jumbo v0, ""

    invoke-static {p0, v2, v3, v5}, Lcom/android/mms/ui/MessageUtils;->formatTimeStampString(Landroid/content/Context;JZ)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/mms/ui/MessageReportActivity;->changeStringColor(Ljava/lang/String;Ljava/lang/String;)Landroid/text/SpannableString;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mSpannableString:Landroid/text/SpannableString;

    .line 224
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mSentView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mSpannableString:Landroid/text/SpannableString;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 225
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mReceviedView:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_2

    .line 227
    :cond_6
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageReportActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v2, v3, v5}, Lcom/android/mms/ui/MessageUtils;->formatTimeStampString(Landroid/content/Context;JZ)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/mms/ui/MessageReportActivity;->changeStringColor(Ljava/lang/String;Ljava/lang/String;)Landroid/text/SpannableString;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mSpannableString:Landroid/text/SpannableString;

    .line 228
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mSentView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mSpannableString:Landroid/text/SpannableString;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 230
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mReceviedView:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_2

    .line 181
    :pswitch_data_0
    .packed-switch 0x80
        :pswitch_2
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method private static queryStatusByRecipient(Ljava/util/Map;Ljava/lang/String;)Lcom/android/mms/ui/MessageReportActivity$MmsReportStatus;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/android/mms/ui/MessageReportActivity$MmsReportStatus;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/android/mms/ui/MessageReportActivity$MmsReportStatus;"
        }
    .end annotation

    .prologue
    .line 455
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 456
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 457
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 458
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 459
    invoke-static {p1}, Landroid/provider/Telephony$Mms;->isEmailAddress(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 460
    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 461
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/MessageReportActivity$MmsReportStatus;

    return-object v0

    .line 464
    :cond_1
    invoke-static {v0, p1}, Landroid/telephony/PhoneNumberUtils;->compare(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 465
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/MessageReportActivity$MmsReportStatus;

    return-object v0

    .line 468
    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method private refreshDeliveryReport()V
    .locals 2

    .prologue
    .line 344
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageReportActivity;->getListView()Landroid/widget/ListView;

    move-result-object v0

    .line 345
    invoke-virtual {v0}, Landroid/widget/ListView;->invalidateViews()V

    .line 346
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setFocusable(Z)V

    .line 348
    return-void
.end method

.method private showMultimediaMessageDetails()V
    .locals 10

    .prologue
    const v9, 0x7f0a00ee

    const/16 v8, 0x8

    const/4 v5, 0x0

    const-wide/16 v6, 0x3e8

    const/4 v4, 0x1

    .line 269
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    const/16 v1, 0x12

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 270
    const/16 v1, 0x82

    if-ne v0, v1, :cond_0

    .line 271
    invoke-direct {p0}, Lcom/android/mms/ui/MessageReportActivity;->showNotificationIndDetails()V

    .line 272
    return-void

    .line 275
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 276
    sget-object v2, Landroid/provider/Telephony$Mms;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v2, v0, v1}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v1

    .line 280
    :try_start_0
    invoke-static {p0}, Lcom/google/android/mms/pdu/PduPersister;->getPduPersister(Landroid/content/Context;)Lcom/google/android/mms/pdu/PduPersister;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/google/android/mms/pdu/PduPersister;->load(Landroid/net/Uri;)Lcom/google/android/mms/pdu/GenericPdu;

    move-result-object v0

    check-cast v0, Lcom/google/android/mms/pdu/MultimediaMessagePdu;
    :try_end_0
    .catch Lcom/google/android/mms/MmsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 287
    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    const/16 v2, 0x13

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 288
    if-ne v1, v4, :cond_2

    .line 289
    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mLabelView:Landroid/widget/TextView;

    const v2, 0x7f0a00eb

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 290
    invoke-virtual {v0}, Lcom/google/android/mms/pdu/MultimediaMessagePdu;->getFrom()Lcom/google/android/mms/pdu/EncodedStringValue;

    move-result-object v1

    invoke-static {v1}, Lcom/android/mms/ui/MessageReportActivity;->extractEncStr(Lcom/google/android/mms/pdu/EncodedStringValue;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->fromLabel:Ljava/lang/String;

    .line 292
    const v1, 0x7f0a00ef

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/MessageReportActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/google/android/mms/pdu/MultimediaMessagePdu;->getDate()J

    move-result-wide v2

    mul-long/2addr v2, v6

    invoke-static {p0, v2, v3, v4}, Lcom/android/mms/ui/MessageUtils;->formatTimeStampString(Landroid/content/Context;JZ)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lcom/android/mms/ui/MessageReportActivity;->changeStringColor(Ljava/lang/String;Ljava/lang/String;)Landroid/text/SpannableString;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mSpannableString:Landroid/text/SpannableString;

    .line 293
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mReceviedView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mSpannableString:Landroid/text/SpannableString;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 295
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mSentView:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 296
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    const-string/jumbo v2, "date_sent"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 297
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_1

    .line 298
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageReportActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    mul-long/2addr v0, v6

    invoke-static {p0, v0, v1, v4}, Lcom/android/mms/ui/MessageUtils;->formatTimeStampString(Landroid/content/Context;JZ)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v2, v0}, Lcom/android/mms/ui/MessageReportActivity;->changeStringColor(Ljava/lang/String;Ljava/lang/String;)Landroid/text/SpannableString;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mSpannableString:Landroid/text/SpannableString;

    .line 299
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mSentView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mSpannableString:Landroid/text/SpannableString;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 300
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mSentView:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 310
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mMessageSize:I

    add-int/lit16 v1, v1, 0x400

    add-int/lit8 v1, v1, -0x1

    div-int/lit16 v1, v1, 0x400

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 311
    const v1, 0x7f0a0021

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/MessageReportActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 310
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 312
    const v1, 0x7f0a00f2

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/MessageReportActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Lcom/android/mms/ui/MessageReportActivity;->changeStringColor(Ljava/lang/String;Ljava/lang/String;)Landroid/text/SpannableString;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mSpannableString:Landroid/text/SpannableString;

    .line 313
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mMessageSizeView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mSpannableString:Landroid/text/SpannableString;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 315
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mMessageSizeView:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 316
    return-void

    .line 282
    :catch_0
    move-exception v0

    .line 283
    const-string/jumbo v2, "Mms"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "Failed to load the message: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 284
    return-void

    .line 304
    :cond_2
    invoke-virtual {p0, v9}, Lcom/android/mms/ui/MessageReportActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/google/android/mms/pdu/MultimediaMessagePdu;->getDate()J

    move-result-wide v2

    mul-long/2addr v2, v6

    invoke-static {p0, v2, v3, v4}, Lcom/android/mms/ui/MessageUtils;->formatTimeStampString(Landroid/content/Context;JZ)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lcom/android/mms/ui/MessageReportActivity;->changeStringColor(Ljava/lang/String;Ljava/lang/String;)Landroid/text/SpannableString;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mSpannableString:Landroid/text/SpannableString;

    .line 305
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mLabelView:Landroid/widget/TextView;

    const v1, 0x7f0a00ec

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 306
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mSentView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mSpannableString:Landroid/text/SpannableString;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 307
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mReceviedView:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0
.end method

.method private showNotificationIndDetails()V
    .locals 8

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x1

    .line 236
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 237
    sget-object v2, Landroid/provider/Telephony$Mms;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v2, v0, v1}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v1

    .line 240
    :try_start_0
    invoke-static {p0}, Lcom/google/android/mms/pdu/PduPersister;->getPduPersister(Landroid/content/Context;)Lcom/google/android/mms/pdu/PduPersister;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/google/android/mms/pdu/PduPersister;->load(Landroid/net/Uri;)Lcom/google/android/mms/pdu/GenericPdu;

    move-result-object v0

    check-cast v0, Lcom/google/android/mms/pdu/NotificationInd;
    :try_end_0
    .catch Lcom/google/android/mms/MmsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 247
    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mLabelView:Landroid/widget/TextView;

    const v2, 0x7f0a00eb

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 249
    const v1, 0x7f0a02bb

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/MessageReportActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 250
    invoke-virtual {v0}, Lcom/google/android/mms/pdu/NotificationInd;->getExpiry()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    .line 249
    invoke-static {p0, v2, v3, v6}, Lcom/android/mms/ui/MessageUtils;->formatTimeStampString(Landroid/content/Context;JZ)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/android/mms/ui/MessageReportActivity;->changeStringColor(Ljava/lang/String;Ljava/lang/String;)Landroid/text/SpannableString;

    move-result-object v1

    iput-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mSpannableString:Landroid/text/SpannableString;

    .line 251
    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mReceviedView:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/android/mms/ui/MessageReportActivity;->mSpannableString:Landroid/text/SpannableString;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 252
    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mSentView:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 253
    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    iget-object v2, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    const-string/jumbo v3, "date_sent"

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    .line 254
    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-lez v1, :cond_0

    .line 255
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageReportActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v4, 0x7f0a00ee

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v2, v3, v6}, Lcom/android/mms/ui/MessageUtils;->formatTimeStampString(Landroid/content/Context;JZ)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/android/mms/ui/MessageReportActivity;->changeStringColor(Ljava/lang/String;Ljava/lang/String;)Landroid/text/SpannableString;

    move-result-object v1

    iput-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mSpannableString:Landroid/text/SpannableString;

    .line 256
    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mSentView:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/android/mms/ui/MessageReportActivity;->mSpannableString:Landroid/text/SpannableString;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 257
    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mSentView:Landroid/widget/TextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 260
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/google/android/mms/pdu/NotificationInd;->getMessageSize()J

    move-result-wide v2

    const-wide/16 v4, 0x3ff

    add-long/2addr v2, v4

    const-wide/16 v4, 0x400

    div-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const v1, 0x7f0a0021

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/MessageReportActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 261
    const v1, 0x7f0a00f2

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/MessageReportActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Lcom/android/mms/ui/MessageReportActivity;->changeStringColor(Ljava/lang/String;Ljava/lang/String;)Landroid/text/SpannableString;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mSpannableString:Landroid/text/SpannableString;

    .line 262
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mMessageSizeView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mSpannableString:Landroid/text/SpannableString;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 264
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mMessageSizeView:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 265
    return-void

    .line 242
    :catch_0
    move-exception v0

    .line 243
    const-string/jumbo v2, "Mms"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "Failed to load the message: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 244
    return-void
.end method


# virtual methods
.method public onClickCSK()Z
    .locals 1

    .prologue
    .line 639
    const/4 v0, 0x0

    return v0
.end method

.method public onClickLSK()Z
    .locals 1

    .prologue
    .line 633
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageReportActivity;->finish()V

    .line 634
    const/4 v0, 0x0

    return v0
.end method

.method public onClickRSK()Z
    .locals 1

    .prologue
    .line 644
    const/4 v0, 0x0

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x0

    .line 108
    invoke-super {p0, p1}, Landroid/app/ListActivity;->onCreate(Landroid/os/Bundle;)V

    .line 110
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageReportActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 111
    const/high16 v1, -0x80000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 112
    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 113
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x2000

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 114
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageReportActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070048

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 116
    const v0, 0x7f040033

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MessageReportActivity;->setContentView(I)V

    .line 117
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageReportActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 118
    const-string/jumbo v1, "message_size"

    invoke-virtual {v0, v1, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mMessageSize:I

    .line 119
    const-string/jumbo v1, "message_id"

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/mms/ui/MessageReportActivity;->mMessageId:J

    .line 120
    const-string/jumbo v1, "message_type"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/mms/ui/MessageReportActivity;->mMessageType:Ljava/lang/String;

    .line 121
    const-string/jumbo v1, "is_sending"

    invoke-virtual {v0, v1, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mIsSending:Z

    .line 122
    invoke-static {}, Lcom/android/mms/ui/ComposeMessageActivity;->getSelectedCursor()Landroid/database/Cursor;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mCursor:Landroid/database/Cursor;

    .line 123
    invoke-direct {p0}, Lcom/android/mms/ui/MessageReportActivity;->initResourceRefs()V

    .line 124
    invoke-direct {p0}, Lcom/android/mms/ui/MessageReportActivity;->initValues()V

    .line 125
    invoke-direct {p0}, Lcom/android/mms/ui/MessageReportActivity;->initListAdapter()V

    .line 127
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageReportActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    .line 128
    invoke-virtual {v0}, Landroid/app/ActionBar;->hide()V

    .line 129
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageReportActivity;->getMenuBar()Landroid/widget/MenuBar;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mMenuBar:Landroid/widget/MenuBar;

    .line 130
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0, p0}, Landroid/widget/MenuBar;->setMenuBarListener(Landroid/widget/MenuBar$MenuBarListener;)V

    .line 131
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/MessageReportActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a009a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v4, v4, v4}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 133
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    .prologue
    .line 137
    packed-switch p1, :pswitch_data_0

    .line 147
    :goto_0
    :pswitch_0
    invoke-super {p0, p1, p2}, Landroid/app/ListActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 139
    :pswitch_1
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageReportActivity;->finish()V

    goto :goto_0

    .line 143
    :pswitch_2
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageReportActivity;->finish()V

    goto :goto_0

    .line 137
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 664
    if-ne p1, v1, :cond_0

    .line 665
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageReportActivity;->onClickLSK()Z

    move-result v0

    return v0

    .line 667
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/MessageReportActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0, p1, p2}, Landroid/widget/MenuBar;->onKeyUp(ILandroid/view/KeyEvent;)Z

    .line 668
    return v1
.end method

.method public onOptionMenuClick(I)V
    .locals 0

    .prologue
    .line 655
    return-void
.end method

.method public onOptionMenuDismiss()V
    .locals 0

    .prologue
    .line 660
    return-void
.end method

.method public onOptionMenuShow()V
    .locals 0

    .prologue
    .line 650
    return-void
.end method

.method public onResume()V
    .locals 0

    .prologue
    .line 339
    invoke-super {p0}, Landroid/app/ListActivity;->onResume()V

    .line 340
    invoke-direct {p0}, Lcom/android/mms/ui/MessageReportActivity;->refreshDeliveryReport()V

    .line 341
    return-void
.end method
