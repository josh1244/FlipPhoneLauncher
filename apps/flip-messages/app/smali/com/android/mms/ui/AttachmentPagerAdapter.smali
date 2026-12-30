.class public Lcom/android/mms/ui/AttachmentPagerAdapter;
.super Landroid/support/v4/view/PagerAdapter;
.source "AttachmentPagerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/ui/AttachmentPagerAdapter$AttachmentGridAdapter;,
        Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;
    }
.end annotation


# instance fields
.field private mContext:Landroid/content/Context;

.field private mGridItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

.field private mHasAttachment:Z

.field private mHasSlideshow:Z

.field private mHasVcard:Z

.field private mIsRTL:Z

.field private mIsReplace:Z

.field private mPagerGridViewViews:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Landroid/widget/GridView;",
            ">;"
        }
    .end annotation
.end field

.field private mShowAddSubject:Z


# direct methods
.method static synthetic -get0(Lcom/android/mms/ui/AttachmentPagerAdapter;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mHasAttachment:Z

    return v0
.end method

.method static synthetic -get1(Lcom/android/mms/ui/AttachmentPagerAdapter;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mHasSlideshow:Z

    return v0
.end method

.method static synthetic -get2(Lcom/android/mms/ui/AttachmentPagerAdapter;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mHasVcard:Z

    return v0
.end method

.method static synthetic -get3(Lcom/android/mms/ui/AttachmentPagerAdapter;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mIsReplace:Z

    return v0
.end method

.method static synthetic -get4(Lcom/android/mms/ui/AttachmentPagerAdapter;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mShowAddSubject:Z

    return v0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .prologue
    .line 90
    invoke-direct {p0}, Landroid/support/v4/view/PagerAdapter;-><init>()V

    .line 88
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mIsRTL:Z

    .line 91
    iput-object p1, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mContext:Landroid/content/Context;

    .line 92
    return-void
.end method

.method private bindPagerView(Landroid/view/View;I)V
    .locals 10

    .prologue
    const/4 v9, 0x1

    .line 105
    const v0, 0x7f0f0011

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/widget/GridView;

    .line 106
    new-instance v0, Lcom/android/mms/ui/AttachmentPagerAdapter$AttachmentGridAdapter;

    iget-object v2, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mContext:Landroid/content/Context;

    invoke-direct {p0, p2}, Lcom/android/mms/ui/AttachmentPagerAdapter;->getGridData(I)Ljava/util/ArrayList;

    move-result-object v3

    .line 108
    const/4 v1, 0x2

    new-array v5, v1, [Ljava/lang/String;

    const-string/jumbo v1, "grid_item_image"

    const/4 v4, 0x0

    aput-object v1, v5, v4

    const-string/jumbo v1, "grid_item_text"

    aput-object v1, v5, v9

    .line 109
    const v1, 0x7f0f000f

    const v4, 0x7f0f0010

    filled-new-array {v1, v4}, [I

    move-result-object v6

    .line 107
    const v4, 0x7f040004

    move-object v1, p0

    move v7, p2

    .line 106
    invoke-direct/range {v0 .. v7}, Lcom/android/mms/ui/AttachmentPagerAdapter$AttachmentGridAdapter;-><init>(Lcom/android/mms/ui/AttachmentPagerAdapter;Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[II)V

    invoke-virtual {v8, v0}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 112
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 113
    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    if-ne v0, v9, :cond_0

    .line 114
    const/4 v0, 0x3

    .line 113
    :goto_0
    invoke-virtual {v8, v0}, Landroid/widget/GridView;->setNumColumns(I)V

    .line 115
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mGridItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-virtual {v8, v0}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 116
    invoke-direct {p0, v8}, Lcom/android/mms/ui/AttachmentPagerAdapter;->setPagerGridViews(Landroid/widget/GridView;)V

    .line 117
    return-void

    .line 114
    :cond_0
    const/4 v0, 0x6

    goto :goto_0
.end method

.method private getAttachmentData()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;",
            ">;"
        }
    .end annotation

    .prologue
    .line 164
    new-instance v1, Ljava/util/ArrayList;

    const/16 v0, 0xa

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 165
    new-instance v2, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;

    iget-object v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mContext:Landroid/content/Context;

    const v3, 0x7f0a0111

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 166
    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mIsReplace:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mShowAddSubject:Z

    if-eqz v0, :cond_2

    const v0, 0x7f020068

    .line 165
    :goto_0
    invoke-direct {v2, p0, v3, v0}, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;-><init>(Lcom/android/mms/ui/AttachmentPagerAdapter;Ljava/lang/String;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 168
    new-instance v2, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;

    iget-object v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mContext:Landroid/content/Context;

    const v3, 0x7f0a0112

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 169
    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mIsReplace:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mHasVcard:Z

    if-eqz v0, :cond_3

    const v0, 0x7f020063

    .line 168
    :goto_1
    invoke-direct {v2, p0, v3, v0}, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;-><init>(Lcom/android/mms/ui/AttachmentPagerAdapter;Ljava/lang/String;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 171
    new-instance v2, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;

    iget-object v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mContext:Landroid/content/Context;

    const v3, 0x7f0a0113

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 172
    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mIsReplace:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mHasVcard:Z

    if-eqz v0, :cond_4

    const v0, 0x7f02005d

    .line 171
    :goto_2
    invoke-direct {v2, p0, v3, v0}, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;-><init>(Lcom/android/mms/ui/AttachmentPagerAdapter;Ljava/lang/String;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 174
    new-instance v2, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;

    iget-object v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mContext:Landroid/content/Context;

    const v3, 0x7f0a0114

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 175
    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mIsReplace:Z

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mHasVcard:Z

    if-eqz v0, :cond_5

    const v0, 0x7f02006e

    .line 174
    :goto_3
    invoke-direct {v2, p0, v3, v0}, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;-><init>(Lcom/android/mms/ui/AttachmentPagerAdapter;Ljava/lang/String;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 177
    new-instance v2, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;

    iget-object v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mContext:Landroid/content/Context;

    const v3, 0x7f0a0115

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 178
    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mIsReplace:Z

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mHasVcard:Z

    if-eqz v0, :cond_6

    const v0, 0x7f02005f

    .line 177
    :goto_4
    invoke-direct {v2, p0, v3, v0}, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;-><init>(Lcom/android/mms/ui/AttachmentPagerAdapter;Ljava/lang/String;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 180
    invoke-static {}, Lcom/android/mms/MmsConfig;->getAllowAttachAudio()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 181
    new-instance v2, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;

    iget-object v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mContext:Landroid/content/Context;

    const v3, 0x7f0a0116

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 182
    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mIsReplace:Z

    if-nez v0, :cond_7

    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mHasVcard:Z

    if-eqz v0, :cond_7

    const v0, 0x7f020057

    .line 181
    :goto_5
    invoke-direct {v2, p0, v3, v0}, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;-><init>(Lcom/android/mms/ui/AttachmentPagerAdapter;Ljava/lang/String;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 185
    :cond_0
    new-instance v2, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;

    iget-object v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mContext:Landroid/content/Context;

    const v3, 0x7f0a0117

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 186
    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mIsReplace:Z

    if-nez v0, :cond_8

    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mHasVcard:Z

    if-eqz v0, :cond_8

    const v0, 0x7f020059

    .line 185
    :goto_6
    invoke-direct {v2, p0, v3, v0}, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;-><init>(Lcom/android/mms/ui/AttachmentPagerAdapter;Ljava/lang/String;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 188
    new-instance v2, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;

    iget-object v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mContext:Landroid/content/Context;

    const v3, 0x7f0a0118

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 189
    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mIsReplace:Z

    if-nez v0, :cond_9

    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mHasVcard:Z

    if-eqz v0, :cond_9

    const v0, 0x7f020065

    .line 188
    :goto_7
    invoke-direct {v2, p0, v3, v0}, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;-><init>(Lcom/android/mms/ui/AttachmentPagerAdapter;Ljava/lang/String;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 191
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f080007

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    .line 192
    if-eqz v0, :cond_1

    .line 193
    new-instance v2, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;

    iget-object v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mContext:Landroid/content/Context;

    const v3, 0x7f0a01a7

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 194
    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mIsReplace:Z

    if-nez v0, :cond_a

    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mHasSlideshow:Z

    if-eqz v0, :cond_a

    const v0, 0x7f020061

    .line 193
    :goto_8
    invoke-direct {v2, p0, v3, v0}, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;-><init>(Lcom/android/mms/ui/AttachmentPagerAdapter;Ljava/lang/String;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 196
    new-instance v2, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;

    iget-object v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mContext:Landroid/content/Context;

    const v3, 0x7f0a01a8

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 197
    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mIsReplace:Z

    if-nez v0, :cond_b

    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mHasAttachment:Z

    if-eqz v0, :cond_b

    const v0, 0x7f02006c

    .line 196
    :goto_9
    invoke-direct {v2, p0, v3, v0}, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;-><init>(Lcom/android/mms/ui/AttachmentPagerAdapter;Ljava/lang/String;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 201
    :cond_1
    new-instance v2, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;

    iget-object v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mContext:Landroid/content/Context;

    const v3, 0x7f0a0186

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 202
    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mIsReplace:Z

    if-nez v0, :cond_c

    iget-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mHasSlideshow:Z

    if-eqz v0, :cond_c

    const v0, 0x7f020069

    .line 201
    :goto_a
    invoke-direct {v2, p0, v3, v0}, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;-><init>(Lcom/android/mms/ui/AttachmentPagerAdapter;Ljava/lang/String;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 205
    return-object v1

    .line 167
    :cond_2
    const v0, 0x7f020067

    goto/16 :goto_0

    .line 170
    :cond_3
    const v0, 0x7f020064

    goto/16 :goto_1

    .line 173
    :cond_4
    const v0, 0x7f02005e

    goto/16 :goto_2

    .line 176
    :cond_5
    const v0, 0x7f02006f

    goto/16 :goto_3

    .line 179
    :cond_6
    const v0, 0x7f020060

    goto/16 :goto_4

    .line 183
    :cond_7
    const v0, 0x7f020058

    goto/16 :goto_5

    .line 187
    :cond_8
    const v0, 0x7f02005a

    goto/16 :goto_6

    .line 190
    :cond_9
    const v0, 0x7f020066

    goto/16 :goto_7

    .line 195
    :cond_a
    const v0, 0x7f020062

    goto :goto_8

    .line 198
    :cond_b
    const v0, 0x7f02006d

    goto :goto_9

    .line 203
    :cond_c
    const v0, 0x7f02006a

    goto :goto_a
.end method

.method private getGridData(I)Ljava/util/ArrayList;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .prologue
    const/4 v1, 0x6

    const/4 v0, 0x0

    .line 120
    invoke-direct {p0}, Lcom/android/mms/ui/AttachmentPagerAdapter;->getAttachmentData()Ljava/util/List;

    move-result-object v3

    .line 121
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 122
    iget-boolean v2, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mIsRTL:Z

    if-eqz v2, :cond_2

    .line 123
    if-nez p1, :cond_0

    .line 124
    :goto_0
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    .line 125
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;

    .line 126
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 127
    const-string/jumbo v5, "grid_item_image"

    invoke-virtual {v0}, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;->getResource()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    const-string/jumbo v5, "grid_item_text"

    invoke-virtual {v0}, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v5, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 124
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    move v2, v0

    .line 132
    :goto_1
    if-ge v2, v1, :cond_1

    .line 133
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;

    .line 134
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 135
    const-string/jumbo v6, "grid_item_image"

    invoke-virtual {v0}, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;->getResource()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    const-string/jumbo v6, "grid_item_text"

    invoke-virtual {v0}, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v6, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 132
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_1

    .line 140
    :cond_1
    return-object v4

    .line 143
    :cond_2
    if-nez p1, :cond_3

    move v2, v0

    .line 144
    :goto_2
    if-ge v2, v1, :cond_4

    .line 145
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;

    .line 146
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 147
    const-string/jumbo v6, "grid_item_image"

    invoke-virtual {v0}, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;->getResource()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    const-string/jumbo v6, "grid_item_text"

    invoke-virtual {v0}, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v6, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 144
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_2

    .line 152
    :cond_3
    :goto_3
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_4

    .line 153
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;

    .line 154
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 155
    const-string/jumbo v5, "grid_item_image"

    invoke-virtual {v0}, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;->getResource()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    const-string/jumbo v5, "grid_item_text"

    invoke-virtual {v0}, Lcom/android/mms/ui/AttachmentPagerAdapter$IconListItem;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v5, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 152
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 160
    :cond_4
    return-object v4
.end method

.method private setPagerGridViews(Landroid/widget/GridView;)V
    .locals 1

    .prologue
    .line 222
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mPagerGridViewViews:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 223
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mPagerGridViewViews:Ljava/util/ArrayList;

    .line 225
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mPagerGridViewViews:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 226
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mPagerGridViewViews:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 228
    :cond_1
    return-void
.end method


# virtual methods
.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .prologue
    .line 236
    check-cast p1, Landroid/support/v4/view/ViewPager;

    check-cast p3, Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/support/v4/view/ViewPager;->removeView(Landroid/view/View;)V

    .line 237
    return-void
.end method

.method public getCount()I
    .locals 1

    .prologue
    .line 241
    const/4 v0, 0x2

    return v0
.end method

.method public getItemPosition(Ljava/lang/Object;)I
    .locals 1

    .prologue
    .line 251
    invoke-super {p0, p1}, Landroid/support/v4/view/PagerAdapter;->getItemPosition(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public getPagerGridViews()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList",
            "<",
            "Landroid/widget/GridView;",
            ">;"
        }
    .end annotation

    .prologue
    .line 231
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mPagerGridViewViews:Ljava/util/ArrayList;

    return-object v0
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 96
    iget-object v2, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    .line 97
    const v3, 0x7f040005

    .line 96
    invoke-virtual {v2, v3, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    .line 98
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getLayoutDirection()I

    move-result v3

    if-ne v3, v0, :cond_0

    :goto_0
    iput-boolean v0, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mIsRTL:Z

    .line 99
    invoke-direct {p0, v2, p2}, Lcom/android/mms/ui/AttachmentPagerAdapter;->bindPagerView(Landroid/view/View;I)V

    .line 100
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 101
    return-object v2

    :cond_0
    move v0, v1

    .line 98
    goto :goto_0
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 1

    .prologue
    .line 246
    invoke-virtual {p1, p2}, Landroid/view/View;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public setExistAttachmentType(ZZZZZ)V
    .locals 0

    .prologue
    .line 214
    iput-boolean p1, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mHasAttachment:Z

    .line 215
    iput-boolean p2, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mHasVcard:Z

    .line 216
    iput-boolean p3, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mHasSlideshow:Z

    .line 217
    iput-boolean p4, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mIsReplace:Z

    .line 218
    iput-boolean p5, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mShowAddSubject:Z

    .line 219
    return-void
.end method

.method public setGridItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
    .locals 0

    .prologue
    .line 209
    iput-object p1, p0, Lcom/android/mms/ui/AttachmentPagerAdapter;->mGridItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    .line 210
    return-void
.end method
