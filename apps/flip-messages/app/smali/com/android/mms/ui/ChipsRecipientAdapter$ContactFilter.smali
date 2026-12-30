.class final Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter;
.super Landroid/widget/Filter;
.source "ChipsRecipientAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/ui/ChipsRecipientAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ContactFilter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter$RecipientEntryComparator;
    }
.end annotation


# instance fields
.field private final mComparator:Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter$RecipientEntryComparator;

.field final synthetic this$0:Lcom/android/mms/ui/ChipsRecipientAdapter;


# direct methods
.method private constructor <init>(Lcom/android/mms/ui/ChipsRecipientAdapter;)V
    .locals 1

    .prologue
    .line 62
    iput-object p1, p0, Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter;->this$0:Lcom/android/mms/ui/ChipsRecipientAdapter;

    invoke-direct {p0}, Landroid/widget/Filter;-><init>()V

    .line 65
    new-instance v0, Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter$RecipientEntryComparator;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter$RecipientEntryComparator;-><init>(Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter;)V

    iput-object v0, p0, Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter;->mComparator:Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter$RecipientEntryComparator;

    .line 62
    return-void
.end method

.method synthetic constructor <init>(Lcom/android/mms/ui/ChipsRecipientAdapter;Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter;-><init>(Lcom/android/mms/ui/ChipsRecipientAdapter;)V

    return-void
.end method

.method private getFilteredResultsCursor(Landroid/content/Context;Ljava/lang/String;)Landroid/support/v4/util/Pair;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Landroid/support/v4/util/Pair",
            "<",
            "Landroid/database/Cursor;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .prologue
    .line 70
    iget-object v0, p0, Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter;->this$0:Lcom/android/mms/ui/ChipsRecipientAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/ChipsRecipientAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 69
    invoke-static {v0, p2}, Lcom/android/mms/util/ContactRecipientEntryUtils;->filterDestination(Landroid/content/Context;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 71
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/support/v4/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/support/v4/util/Pair;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public convertResultToString(Ljava/lang/Object;)Ljava/lang/CharSequence;
    .locals 4

    .prologue
    .line 188
    check-cast p1, Lcom/android/ex/chips/RecipientEntry;

    .line 189
    invoke-virtual {p1}, Lcom/android/ex/chips/RecipientEntry;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    .line 190
    invoke-virtual {p1}, Lcom/android/ex/chips/RecipientEntry;->getDestination()Ljava/lang/String;

    move-result-object v1

    .line 191
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 192
    :cond_0
    return-object v1

    .line 194
    :cond_1
    new-instance v2, Landroid/text/util/Rfc822Token;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Landroid/text/util/Rfc822Token;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/text/util/Rfc822Token;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected performFiltering(Ljava/lang/CharSequence;)Landroid/widget/Filter$FilterResults;
    .locals 12

    .prologue
    const/4 v2, 0x1

    const/4 v4, 0x0

    const/4 v3, 0x0

    .line 85
    new-instance v5, Landroid/widget/Filter$FilterResults;

    invoke-direct {v5}, Landroid/widget/Filter$FilterResults;-><init>()V

    .line 88
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 89
    iget-object v0, p0, Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter;->this$0:Lcom/android/mms/ui/ChipsRecipientAdapter;

    invoke-static {v0}, Lcom/android/mms/ui/ChipsRecipientAdapter;->-wrap0(Lcom/android/mms/ui/ChipsRecipientAdapter;)V

    .line 90
    return-object v5

    .line 93
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    .line 96
    iget-object v0, p0, Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter;->this$0:Lcom/android/mms/ui/ChipsRecipientAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/ChipsRecipientAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0, v6}, Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter;->getFilteredResultsCursor(Landroid/content/Context;Ljava/lang/String;)Landroid/support/v4/util/Pair;

    move-result-object v1

    .line 98
    iget-object v0, v1, Landroid/support/v4/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Landroid/database/Cursor;

    .line 99
    iget-object v1, v1, Landroid/support/v4/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    .line 101
    if-eqz v0, :cond_7

    .line 102
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 108
    invoke-static {v6}, Lcom/android/mms/util/ContactRecipientEntryUtils;->isValidSmsMmsDestination(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 109
    invoke-static {v6}, Lcom/android/mms/util/ContactRecipientEntryUtils;->constructSendToDestinationEntry(Ljava/lang/String;)Lcom/android/ex/chips/RecipientEntry;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v1, v2

    .line 120
    :goto_0
    :try_start_0
    iget-object v9, p0, Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter;->this$0:Lcom/android/mms/ui/ChipsRecipientAdapter;

    invoke-virtual {v9}, Lcom/android/mms/ui/ChipsRecipientAdapter;->getContext()Landroid/content/Context;

    move-result-object v9

    .line 119
    invoke-static {v9, v6}, Lcom/android/mms/util/ContactRecipientEntryUtils;->filterGroupDestination(Landroid/content/Context;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-result-object v4

    .line 121
    if-eqz v4, :cond_2

    .line 122
    :goto_1
    :try_start_1
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v9

    if-eqz v9, :cond_2

    .line 125
    iget-object v9, p0, Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter;->this$0:Lcom/android/mms/ui/ChipsRecipientAdapter;

    invoke-virtual {v9}, Lcom/android/mms/ui/ChipsRecipientAdapter;->getContext()Landroid/content/Context;

    move-result-object v9

    const/4 v10, 0x1

    .line 123
    invoke-static {v9, v4, v10}, Lcom/android/mms/util/ContactRecipientEntryUtils;->createRecipientEntryForGroupQuery(Landroid/content/Context;Landroid/database/Cursor;Z)Lcom/android/ex/chips/RecipientEntry;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 128
    :catchall_0
    move-exception v0

    move-object v1, v4

    .line 129
    :goto_2
    if-eqz v1, :cond_1

    .line 130
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 128
    :cond_1
    throw v0

    .line 129
    :cond_2
    if-eqz v4, :cond_3

    .line 130
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    .line 134
    :cond_3
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 135
    :goto_3
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v9

    if-eqz v9, :cond_5

    .line 138
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    .line 140
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v9

    xor-int/lit8 v9, v9, 0x1

    .line 141
    if-eqz v9, :cond_4

    .line 142
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-virtual {v4, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 144
    :cond_4
    invoke-static {v0, v9}, Lcom/android/mms/util/ContactRecipientEntryUtils;->createRecipientEntryForPhoneQuery(Landroid/database/Cursor;Z)Lcom/android/ex/chips/RecipientEntry;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 150
    :cond_5
    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v4

    if-nez v4, :cond_8

    xor-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_8

    .line 151
    sput-boolean v3, Lcom/android/mms/ui/ChipsRecipientAdapter;->IS_VALID:Z

    .line 152
    invoke-static {v6, v3}, Lcom/android/mms/util/ContactRecipientEntryUtils;->createInvalideRecipientEntryForPhoneQuery(Ljava/lang/String;Z)Lcom/android/ex/chips/RecipientEntry;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 158
    :goto_4
    if-nez v7, :cond_6

    .line 159
    iget-object v1, p0, Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter;->mComparator:Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter$RecipientEntryComparator;

    invoke-static {v8, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 161
    :cond_6
    iput-object v8, v5, Landroid/widget/Filter$FilterResults;->values:Ljava/lang/Object;

    .line 162
    iput v2, v5, Landroid/widget/Filter$FilterResults;->count:I

    .line 163
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 165
    :cond_7
    return-object v5

    .line 155
    :cond_8
    sput-boolean v2, Lcom/android/mms/ui/ChipsRecipientAdapter;->IS_VALID:Z

    goto :goto_4

    .line 128
    :catchall_1
    move-exception v0

    move-object v1, v4

    goto :goto_2

    :cond_9
    move v1, v3

    goto/16 :goto_0
.end method

.method protected publishResults(Ljava/lang/CharSequence;Landroid/widget/Filter$FilterResults;)V
    .locals 4

    .prologue
    .line 170
    iget-object v0, p0, Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter;->this$0:Lcom/android/mms/ui/ChipsRecipientAdapter;

    invoke-static {v0, p1}, Lcom/android/mms/ui/ChipsRecipientAdapter;->-set0(Lcom/android/mms/ui/ChipsRecipientAdapter;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 171
    iget-object v0, p0, Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter;->this$0:Lcom/android/mms/ui/ChipsRecipientAdapter;

    invoke-static {v0}, Lcom/android/mms/ui/ChipsRecipientAdapter;->-wrap0(Lcom/android/mms/ui/ChipsRecipientAdapter;)V

    .line 173
    :try_start_0
    iget-object v0, p2, Landroid/widget/Filter$FilterResults;->values:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 175
    iget-object v0, p2, Landroid/widget/Filter$FilterResults;->values:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    .line 176
    iget-object v1, p0, Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter;->this$0:Lcom/android/mms/ui/ChipsRecipientAdapter;

    invoke-static {v1, v0}, Lcom/android/mms/ui/ChipsRecipientAdapter;->-wrap1(Lcom/android/mms/ui/ChipsRecipientAdapter;Ljava/util/List;)V

    .line 183
    :goto_0
    return-void

    .line 178
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ChipsRecipientAdapter$ContactFilter;->this$0:Lcom/android/mms/ui/ChipsRecipientAdapter;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/mms/ui/ChipsRecipientAdapter;->-wrap1(Lcom/android/mms/ui/ChipsRecipientAdapter;Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 180
    :catch_0
    move-exception v0

    .line 181
    const-string/jumbo v1, "Mms"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "ChipsRecipientAdapter publishResults exception:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method
