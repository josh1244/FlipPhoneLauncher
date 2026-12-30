.class Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;
.super Ljava/lang/Object;
.source "MultiPickContactsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/ui/MultiPickContactsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MySelected"
.end annotation


# instance fields
.field mSelectedContactLookupKey:Ljava/lang/String;

.field mSelectedMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/android/mms/ui/MultiPickContactsActivity;


# direct methods
.method public constructor <init>(Lcom/android/mms/ui/MultiPickContactsActivity;)V
    .locals 2

    .prologue
    .line 533
    iput-object p1, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 522
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->mSelectedMap:Ljava/util/HashMap;

    .line 534
    invoke-static {p1}, Lcom/android/mms/ui/MultiPickContactsActivity;->-get3(Lcom/android/mms/ui/MultiPickContactsActivity;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 535
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->mSelectedMap:Ljava/util/HashMap;

    .line 537
    :cond_0
    return-void
.end method

.method private getKeyString(JI)Ljava/lang/String;
    .locals 5

    .prologue
    .line 865
    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 866
    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 867
    int-to-long v2, p3

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    .line 866
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 868
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public addSelected(J)V
    .locals 5

    .prologue
    const/4 v3, 0x1

    .line 605
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MultiPickContactsActivity;->-get3(Lcom/android/mms/ui/MultiPickContactsActivity;)I

    move-result v0

    if-ne v0, v3, :cond_0

    .line 606
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->mSelectedMap:Ljava/util/HashMap;

    const/4 v1, -0x1

    invoke-direct {p0, p1, p2, v1}, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->getKeyString(JI)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 607
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->mSelectedMap:Ljava/util/HashMap;

    invoke-direct {p0, p1, p2, v3}, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->getKeyString(JI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 608
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MultiPickContactsActivity;->-get0(Lcom/android/mms/ui/MultiPickContactsActivity;)Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;->notifyDataSetChanged()V

    .line 613
    :cond_0
    return-void
.end method

.method public addSelected(Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;)V
    .locals 8

    .prologue
    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 638
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MultiPickContactsActivity;->-get3(Lcom/android/mms/ui/MultiPickContactsActivity;)I

    move-result v0

    if-ne v0, v1, :cond_2

    .line 639
    iget v0, p1, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mChildPosition:I

    if-gez v0, :cond_0

    .line 640
    const-string/jumbo v0, "MultiPickContacts"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "the selected child position is wrong:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mChildPosition:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 641
    return-void

    .line 644
    :cond_0
    iget-wide v4, p1, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mContactId:J

    invoke-direct {p0, v4, v5, v1}, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->getKeyString(JI)Ljava/lang/String;

    move-result-object v3

    .line 645
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->mSelectedMap:Ljava/util/HashMap;

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 647
    if-nez v0, :cond_5

    .line 648
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move v7, v1

    move-object v1, v0

    move v0, v7

    .line 651
    :goto_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    iget v4, p1, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mCount:I

    if-ne v2, v4, :cond_3

    .line 656
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->mSelectedMap:Ljava/util/HashMap;

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 657
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->mSelectedMap:Ljava/util/HashMap;

    iget-wide v2, p1, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mContactId:J

    const/4 v1, -0x1

    invoke-direct {p0, v2, v3, v1}, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->getKeyString(JI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 674
    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MultiPickContactsActivity;->-get0(Lcom/android/mms/ui/MultiPickContactsActivity;)Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;->notifyDataSetChanged()V

    .line 679
    :cond_2
    return-void

    .line 658
    :cond_3
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    iget v4, p1, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mCount:I

    if-ge v2, v4, :cond_4

    .line 659
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 660
    if-eqz v0, :cond_1

    .line 662
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->mSelectedMap:Ljava/util/HashMap;

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 665
    :cond_4
    const-string/jumbo v0, "MultiPickContacts"

    .line 666
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "addSelected, contactId("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, p1, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mContactId:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v3, "), childPosition("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 667
    iget v3, p1, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mChildPosition:I

    .line 666
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 667
    const-string/jumbo v3, "), count("

    .line 666
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 668
    iget v3, p1, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mCount:I

    .line 666
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 669
    const-string/jumbo v3, "), shouldn\'t be here caused by the selected list size("

    .line 666
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 670
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    .line 666
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 671
    const-string/jumbo v2, ") would be larger than the count."

    .line 666
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 665
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_5
    move-object v1, v0

    move v0, v2

    goto/16 :goto_0
.end method

.method public addSelected(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 621
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MultiPickContactsActivity;->-get3(Lcom/android/mms/ui/MultiPickContactsActivity;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 622
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 623
    iput-object p1, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->mSelectedContactLookupKey:Ljava/lang/String;

    .line 624
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MultiPickContactsActivity;->-get0(Lcom/android/mms/ui/MultiPickContactsActivity;)Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;->notifyDataSetChanged()V

    .line 630
    :cond_0
    return-void
.end method

.method public getSelectedAsText()Ljava/lang/String;
    .locals 13

    .prologue
    const/4 v12, 0x1

    const/4 v11, 0x0

    const/4 v4, 0x0

    .line 757
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 759
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->mSelectedMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    .line 760
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ljava/util/Map$Entry;

    .line 761
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 762
    const-string/jumbo v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 763
    aget-object v9, v0, v11

    .line 764
    aget-object v10, v0, v12

    .line 766
    const-string/jumbo v0, "["

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 768
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    const v1, 0x7f0a01a9

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MultiPickContactsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 769
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    invoke-virtual {v0}, Lcom/android/mms/ui/MultiPickContactsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 770
    sget-object v1, Landroid/provider/ContactsContract$Contacts;->CONTENT_URI:Landroid/net/Uri;

    new-array v2, v12, [Ljava/lang/String;

    .line 771
    const-string/jumbo v3, "display_name"

    aput-object v3, v2, v11

    .line 773
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "_id="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v5, v4

    .line 769
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 775
    if-eqz v1, :cond_0

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 776
    const/4 v0, 0x0

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 779
    :cond_0
    if-eqz v1, :cond_1

    .line 780
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 785
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    invoke-static {v0, v9}, Lcom/android/mms/ui/MultiPickContactsActivity;->-wrap1(Lcom/android/mms/ui/MultiPickContactsActivity;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 787
    :try_start_1
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 788
    if-eqz v1, :cond_d

    .line 790
    const-string/jumbo v2, "mimetype"

    .line 789
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 791
    const-string/jumbo v3, "data1"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    .line 792
    const-string/jumbo v5, "data1"

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    .line 794
    if-nez v0, :cond_6

    const/4 v6, -0x1

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v10, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 796
    :cond_2
    :goto_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 797
    const-string/jumbo v0, ", "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 798
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 799
    const-string/jumbo v6, "vnd.android.cursor.item/phone_v2"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 800
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    const v6, 0x7f0a01aa

    invoke-virtual {v0, v6}, Lcom/android/mms/ui/MultiPickContactsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 801
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 839
    :catchall_0
    move-exception v0

    .line 840
    if-eqz v1, :cond_3

    .line 841
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 839
    :cond_3
    throw v0

    .line 778
    :catchall_1
    move-exception v0

    .line 779
    if-eqz v1, :cond_4

    .line 780
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 778
    :cond_4
    throw v0

    .line 802
    :cond_5
    :try_start_2
    const-string/jumbo v6, "vnd.android.cursor.item/email_v2"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 803
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    const v6, 0x7f0a01ab

    invoke-virtual {v0, v6}, Lcom/android/mms/ui/MultiPickContactsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 804
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 807
    :cond_6
    const/4 v6, 0x1

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v10, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    .line 809
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_7
    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;

    .line 810
    const-string/jumbo v9, ", "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 811
    iget-object v9, v0, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mMimeType:Ljava/lang/String;

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_8

    .line 812
    iget-object v9, v0, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mValue:Ljava/lang/String;

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    .line 811
    if-eqz v9, :cond_a

    .line 814
    :cond_8
    iget v0, v0, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mChildPosition:I

    invoke-interface {v1, v0}, Landroid/database/Cursor;->moveToPosition(I)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 815
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 816
    const-string/jumbo v9, "vnd.android.cursor.item/phone_v2"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9

    .line 817
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    .line 818
    const v9, 0x7f0a01aa

    .line 817
    invoke-virtual {v0, v9}, Lcom/android/mms/ui/MultiPickContactsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 819
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 820
    :cond_9
    const-string/jumbo v9, "vnd.android.cursor.item/email_v2"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 821
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    .line 822
    const v9, 0x7f0a01ab

    .line 821
    invoke-virtual {v0, v9}, Lcom/android/mms/ui/MultiPickContactsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 823
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 827
    :cond_a
    iget-object v9, v0, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mMimeType:Ljava/lang/String;

    const-string/jumbo v10, "vnd.android.cursor.item/phone_v2"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_c

    .line 828
    iget-object v9, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    .line 829
    const v10, 0x7f0a01aa

    .line 828
    invoke-virtual {v9, v10}, Lcom/android/mms/ui/MultiPickContactsActivity;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 834
    :cond_b
    :goto_3
    iget-object v0, v0, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mValue:Ljava/lang/String;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_2

    .line 830
    :cond_c
    iget-object v9, v0, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mMimeType:Ljava/lang/String;

    const-string/jumbo v10, "vnd.android.cursor.item/email_v2"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b

    .line 831
    iget-object v9, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    .line 832
    const v10, 0x7f0a01ab

    .line 831
    invoke-virtual {v9, v10}, Lcom/android/mms/ui/MultiPickContactsActivity;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    .line 840
    :cond_d
    if-eqz v1, :cond_e

    .line 841
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 846
    :cond_e
    const-string/jumbo v0, "]"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 848
    :cond_f
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSelectedAsVcard()Landroid/net/Uri;
    .locals 2

    .prologue
    .line 857
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MultiPickContactsActivity;->-get3(Lcom/android/mms/ui/MultiPickContactsActivity;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->mSelectedContactLookupKey:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 858
    sget-object v0, Landroid/provider/ContactsContract$Contacts;->CONTENT_VCARD_URI:Landroid/net/Uri;

    .line 859
    iget-object v1, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->mSelectedContactLookupKey:Ljava/lang/String;

    .line 858
    invoke-static {v0, v1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0

    .line 861
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public isSelected(J)Z
    .locals 3

    .prologue
    .line 546
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MultiPickContactsActivity;->-get3(Lcom/android/mms/ui/MultiPickContactsActivity;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 547
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->mSelectedMap:Ljava/util/HashMap;

    const/4 v1, -0x1

    invoke-direct {p0, p1, p2, v1}, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->getKeyString(JI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    return v0

    .line 551
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isSelected(Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;)Z
    .locals 6

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 579
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MultiPickContactsActivity;->-get3(Lcom/android/mms/ui/MultiPickContactsActivity;)I

    move-result v0

    if-ne v0, v4, :cond_2

    .line 580
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->mSelectedMap:Ljava/util/HashMap;

    iget-wide v2, p1, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mContactId:J

    const/4 v1, -0x1

    invoke-direct {p0, v2, v3, v1}, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->getKeyString(JI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 581
    return v4

    .line 583
    :cond_0
    iget-wide v0, p1, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mContactId:J

    invoke-direct {p0, v0, v1, v4}, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->getKeyString(JI)Ljava/lang/String;

    move-result-object v0

    .line 584
    iget-object v1, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->mSelectedMap:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 585
    if-eqz v0, :cond_1

    .line 587
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0

    .line 589
    :cond_1
    return v5

    .line 595
    :cond_2
    return v5
.end method

.method public isSelected(Ljava/lang/String;)Z
    .locals 2

    .prologue
    .line 562
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MultiPickContactsActivity;->-get3(Lcom/android/mms/ui/MultiPickContactsActivity;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 563
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->mSelectedContactLookupKey:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 564
    const/4 v0, 0x1

    return v0

    .line 567
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public removeSelected(J)V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 687
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MultiPickContactsActivity;->-get3(Lcom/android/mms/ui/MultiPickContactsActivity;)I

    move-result v0

    if-ne v0, v2, :cond_0

    .line 688
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->mSelectedMap:Ljava/util/HashMap;

    const/4 v1, -0x1

    invoke-direct {p0, p1, p2, v1}, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->getKeyString(JI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 689
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->mSelectedMap:Ljava/util/HashMap;

    invoke-direct {p0, p1, p2, v2}, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->getKeyString(JI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 690
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MultiPickContactsActivity;->-get0(Lcom/android/mms/ui/MultiPickContactsActivity;)Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;->notifyDataSetChanged()V

    .line 695
    :cond_0
    return-void
.end method

.method public removeSelected(Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;)V
    .locals 8

    .prologue
    const/4 v1, 0x0

    const/4 v6, 0x1

    .line 703
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MultiPickContactsActivity;->-get3(Lcom/android/mms/ui/MultiPickContactsActivity;)I

    move-result v0

    if-ne v0, v6, :cond_1

    .line 704
    iget-wide v2, p1, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mContactId:J

    invoke-direct {p0, v2, v3, v6}, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->getKeyString(JI)Ljava/lang/String;

    move-result-object v2

    .line 705
    iget-wide v4, p1, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mContactId:J

    const/4 v0, -0x1

    invoke-direct {p0, v4, v5, v0}, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->getKeyString(JI)Ljava/lang/String;

    move-result-object v3

    .line 706
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->mSelectedMap:Ljava/util/HashMap;

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 707
    if-eqz v0, :cond_3

    .line 710
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-nez v1, :cond_2

    .line 717
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->mSelectedMap:Ljava/util/HashMap;

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 744
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MultiPickContactsActivity;->-get0(Lcom/android/mms/ui/MultiPickContactsActivity;)Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;->notifyDataSetChanged()V

    .line 749
    :cond_1
    return-void

    .line 719
    :cond_2
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 727
    :cond_3
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->mSelectedMap:Ljava/util/HashMap;

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 728
    iget v0, p1, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mCount:I

    if-le v0, v6, :cond_0

    .line 735
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move v0, v1

    .line 736
    :goto_1
    iget v1, p1, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mCount:I

    if-ge v0, v1, :cond_5

    .line 737
    iget v1, p1, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mChildPosition:I

    if-ne v0, v1, :cond_4

    .line 736
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 739
    :cond_4
    new-instance v1, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;

    iget-object v4, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->this$0:Lcom/android/mms/ui/MultiPickContactsActivity;

    iget-wide v6, p1, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;->mContactId:J

    invoke-direct {v1, v4, v6, v7, v0}, Lcom/android/mms/ui/MultiPickContactsActivity$MyChildData;-><init>(Lcom/android/mms/ui/MultiPickContactsActivity;JI)V

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 741
    :cond_5
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$MySelected;->mSelectedMap:Ljava/util/HashMap;

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method
