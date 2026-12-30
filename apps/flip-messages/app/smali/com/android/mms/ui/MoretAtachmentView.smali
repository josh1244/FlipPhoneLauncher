.class public Lcom/android/mms/ui/MoretAtachmentView;
.super Landroid/widget/LinearLayout;
.source "MoretAtachmentView.java"

# interfaces
.implements Landroid/widget/MenuBar$MenuBarListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/ui/MoretAtachmentView$ViewOnFocusChanageListener;
    }
.end annotation


# instance fields
.field private final AUDIO_TYPE:Ljava/lang/String;

.field private final IMAGE_TYPE:Ljava/lang/String;

.field private final VCARD_TYPE:Ljava/lang/String;

.field private final VIDEO_TYPE:Ljava/lang/String;

.field private final attachMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Landroid/view/View;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final attachUriMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Landroid/view/View;",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private attachment_size:Landroid/widget/TextView;

.field public mAttIsFocus:Z

.field private mAttachCount:I

.field private mAttachId:I

.field private mContext:Landroid/content/Context;

.field private mIsFocused:Z

.field private mMenuBar:Landroid/widget/MenuBar;

.field public mSelectId:I

.field private mType:Ljava/lang/String;

.field private mUri:Landroid/net/Uri;


# direct methods
.method static synthetic -get0(Lcom/android/mms/ui/MoretAtachmentView;)Ljava/util/Map;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->attachMap:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/mms/ui/MoretAtachmentView;)Ljava/util/Map;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->attachUriMap:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic -set0(Lcom/android/mms/ui/MoretAtachmentView;I)I
    .locals 0

    iput p1, p0, Lcom/android/mms/ui/MoretAtachmentView;->mAttachId:I

    return p1
.end method

.method static synthetic -set1(Lcom/android/mms/ui/MoretAtachmentView;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/mms/ui/MoretAtachmentView;->mIsFocused:Z

    return p1
.end method

.method static synthetic -set2(Lcom/android/mms/ui/MoretAtachmentView;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/android/mms/ui/MoretAtachmentView;->mType:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic -set3(Lcom/android/mms/ui/MoretAtachmentView;Landroid/net/Uri;)Landroid/net/Uri;
    .locals 0

    iput-object p1, p0, Lcom/android/mms/ui/MoretAtachmentView;->mUri:Landroid/net/Uri;

    return-object p1
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 83
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 61
    iput-boolean v1, p0, Lcom/android/mms/ui/MoretAtachmentView;->mAttIsFocus:Z

    .line 62
    iput v1, p0, Lcom/android/mms/ui/MoretAtachmentView;->mSelectId:I

    .line 63
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->attachMap:Ljava/util/Map;

    .line 64
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->attachUriMap:Ljava/util/Map;

    .line 66
    const-string/jumbo v0, "video"

    iput-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->VIDEO_TYPE:Ljava/lang/String;

    .line 68
    const-string/jumbo v0, "image"

    iput-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->IMAGE_TYPE:Ljava/lang/String;

    .line 69
    const-string/jumbo v0, "audio"

    iput-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->AUDIO_TYPE:Ljava/lang/String;

    .line 70
    const-string/jumbo v0, "vcard"

    iput-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->VCARD_TYPE:Ljava/lang/String;

    .line 71
    iput v1, p0, Lcom/android/mms/ui/MoretAtachmentView;->mAttachCount:I

    .line 84
    iput-object p1, p0, Lcom/android/mms/ui/MoretAtachmentView;->mContext:Landroid/content/Context;

    .line 85
    return-void
.end method

.method public static createVideoThumbnail(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Bitmap;
    .locals 4

    .prologue
    .line 137
    const/4 v0, 0x0

    .line 138
    new-instance v1, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v1}, Landroid/media/MediaMetadataRetriever;-><init>()V

    .line 140
    :try_start_0
    invoke-virtual {v1, p0, p1}, Landroid/media/MediaMetadataRetriever;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 141
    const-wide/16 v2, -0x1

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaMetadataRetriever;->getFrameAtTime(J)Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    .line 146
    :try_start_1
    invoke-virtual {v1}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 151
    :goto_0
    return-object v0

    .line 147
    :catch_0
    move-exception v1

    goto :goto_0

    .line 142
    :catch_1
    move-exception v2

    .line 146
    :try_start_2
    invoke-virtual {v1}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_0

    .line 147
    :catch_2
    move-exception v1

    goto :goto_0

    .line 144
    :catchall_0
    move-exception v0

    .line 146
    :try_start_3
    invoke-virtual {v1}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_3

    .line 144
    :goto_1
    throw v0

    .line 147
    :catch_3
    move-exception v1

    goto :goto_1
.end method


# virtual methods
.method public addView(Ljava/lang/String;Landroid/net/Uri;I)V
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 89
    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->mMenuBar:Landroid/widget/MenuBar;

    if-nez v0, :cond_0

    .line 90
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    iput-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->mMenuBar:Landroid/widget/MenuBar;

    .line 92
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 93
    const v1, 0x7f040006

    invoke-virtual {v0, v1, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 94
    const v0, 0x7f0f0014

    invoke-virtual {v3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 96
    const v1, 0x7f0f000c

    invoke-virtual {v3, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 97
    const v2, 0x7f0f000e

    invoke-virtual {v3, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/android/mms/ui/MoretAtachmentView;->attachment_size:Landroid/widget/TextView;

    .line 98
    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 99
    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 101
    if-eqz p1, :cond_2

    const-string/jumbo v2, "audio"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 102
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 103
    const v1, 0x7f02001e

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 124
    :cond_1
    :goto_0
    invoke-virtual {v3, v5}, Landroid/view/View;->setFocusable(Z)V

    .line 125
    new-instance v0, Lcom/android/mms/ui/MoretAtachmentView$ViewOnFocusChanageListener;

    invoke-direct {v0, p0, v4}, Lcom/android/mms/ui/MoretAtachmentView$ViewOnFocusChanageListener;-><init>(Lcom/android/mms/ui/MoretAtachmentView;Lcom/android/mms/ui/MoretAtachmentView$ViewOnFocusChanageListener;)V

    invoke-virtual {v3, v0}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 127
    invoke-virtual {v3, p3}, Landroid/view/View;->setId(I)V

    .line 128
    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->attachMap:Ljava/util/Map;

    invoke-interface {v0, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->attachUriMap:Ljava/util/Map;

    invoke-interface {v0, v3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    invoke-virtual {p0, v3}, Lcom/android/mms/ui/MoretAtachmentView;->addView(Landroid/view/View;)V

    .line 132
    invoke-virtual {p0, v5}, Lcom/android/mms/ui/MoretAtachmentView;->updateAttachCount(Z)V

    .line 133
    return-void

    .line 104
    :cond_2
    if-eqz p1, :cond_3

    const-string/jumbo v2, "vcard"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 106
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 108
    const v1, 0x7f020022

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    goto :goto_0

    .line 110
    :cond_3
    if-eqz p2, :cond_5

    .line 111
    const-string/jumbo v2, "video"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 112
    iget-object v2, p0, Lcom/android/mms/ui/MoretAtachmentView;->mContext:Landroid/content/Context;

    invoke-static {v2, p2}, Lcom/android/mms/ui/MoretAtachmentView;->createVideoThumbnail(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 113
    if-eqz v2, :cond_1

    .line 114
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 115
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 118
    :cond_4
    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    goto :goto_0

    .line 122
    :cond_5
    const v1, 0x7f020090

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    goto :goto_0
.end method

.method public getCount()I
    .locals 1

    .prologue
    .line 220
    iget v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->mAttachCount:I

    return v0
.end method

.method public getId()I
    .locals 1

    .prologue
    .line 223
    iget v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->mAttachId:I

    return v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .prologue
    .line 230
    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->mType:Ljava/lang/String;

    return-object v0
.end method

.method public getUri()Landroid/net/Uri;
    .locals 1

    .prologue
    .line 227
    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->mUri:Landroid/net/Uri;

    return-object v0
.end method

.method public isGetFocused()Z
    .locals 1

    .prologue
    .line 234
    iget-boolean v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->mIsFocused:Z

    return v0
.end method

.method public onClickCSK()Z
    .locals 1

    .prologue
    .line 163
    const/4 v0, 0x0

    return v0
.end method

.method public onClickLSK()Z
    .locals 1

    .prologue
    .line 158
    const/4 v0, 0x0

    return v0
.end method

.method public onClickRSK()Z
    .locals 1

    .prologue
    .line 168
    const/4 v0, 0x0

    return v0
.end method

.method public onOptionMenuClick(I)V
    .locals 0

    .prologue
    .line 179
    return-void
.end method

.method public onOptionMenuDismiss()V
    .locals 0

    .prologue
    .line 184
    return-void
.end method

.method public onOptionMenuShow()V
    .locals 0

    .prologue
    .line 174
    return-void
.end method

.method public setCount()V
    .locals 1

    .prologue
    .line 248
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->mAttachCount:I

    .line 249
    return-void
.end method

.method public setMenubar()V
    .locals 9

    .prologue
    const v8, 0x7f0a0261

    const v7, 0x7f0a0054

    const/16 v6, 0x9

    const/4 v4, 0x5

    const/4 v5, 0x0

    .line 252
    sget-boolean v0, Lcom/android/mms/ui/ComposeMessageActivity;->mHaveRecipients:Z

    if-eqz v0, :cond_4

    .line 253
    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->mType:Ljava/lang/String;

    const-string/jumbo v1, "video"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->mType:Ljava/lang/String;

    const-string/jumbo v1, "audio"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 254
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 255
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0xc

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a009c

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 256
    new-instance v1, Landroid/util/Pair;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 257
    new-instance v1, Landroid/util/Pair;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 258
    iget-object v1, p0, Lcom/android/mms/ui/MoretAtachmentView;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/MoretAtachmentView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a026c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/mms/ui/MoretAtachmentView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0a026b

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v5, v2, v3, v0}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 281
    :cond_1
    :goto_0
    return-void

    .line 259
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->mType:Ljava/lang/String;

    const-string/jumbo v1, "image"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->mType:Ljava/lang/String;

    const-string/jumbo v1, "vcard"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 260
    :cond_3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 261
    new-instance v1, Landroid/util/Pair;

    const/4 v2, 0x7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0052

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 262
    new-instance v1, Landroid/util/Pair;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 263
    new-instance v1, Landroid/util/Pair;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 264
    iget-object v1, p0, Lcom/android/mms/ui/MoretAtachmentView;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/MoretAtachmentView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a026c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/mms/ui/MoretAtachmentView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0a026b

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v5, v2, v3, v0}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto :goto_0

    .line 267
    :cond_4
    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->mType:Ljava/lang/String;

    const-string/jumbo v1, "video"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->mType:Ljava/lang/String;

    const-string/jumbo v1, "audio"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 268
    :cond_5
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 269
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0xc

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a009c

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 270
    new-instance v1, Landroid/util/Pair;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 271
    new-instance v1, Landroid/util/Pair;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 272
    iget-object v1, p0, Lcom/android/mms/ui/MoretAtachmentView;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/MoretAtachmentView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a026b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v5, v5, v2, v0}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_0

    .line 273
    :cond_6
    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->mType:Ljava/lang/String;

    const-string/jumbo v1, "image"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->mType:Ljava/lang/String;

    const-string/jumbo v1, "vcard"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 274
    :cond_7
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 275
    new-instance v1, Landroid/util/Pair;

    const/4 v2, 0x7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0052

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 276
    new-instance v1, Landroid/util/Pair;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 277
    new-instance v1, Landroid/util/Pair;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 278
    iget-object v1, p0, Lcom/android/mms/ui/MoretAtachmentView;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/MoretAtachmentView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a026b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v5, v5, v2, v0}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_0
.end method

.method public setSize(Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 242
    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->attachment_size:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 243
    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->attachment_size:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 245
    :cond_0
    return-void
.end method

.method public updateAttachCount(Z)V
    .locals 1

    .prologue
    .line 213
    if-nez p1, :cond_0

    .line 214
    iget v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->mAttachCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->mAttachCount:I

    .line 218
    :goto_0
    return-void

    .line 216
    :cond_0
    iget v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->mAttachCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/mms/ui/MoretAtachmentView;->mAttachCount:I

    goto :goto_0
.end method
