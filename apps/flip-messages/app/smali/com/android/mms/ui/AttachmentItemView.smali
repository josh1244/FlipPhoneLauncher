.class public Lcom/android/mms/ui/AttachmentItemView;
.super Landroid/widget/FrameLayout;
.source "AttachmentItemView.java"


# instance fields
.field private mAttachmentName:Landroid/widget/TextView;

.field private mAttachmentSize:Landroid/widget/TextView;

.field private mContext:Landroid/content/Context;

.field private mImageView:Landroid/widget/ImageView;

.field private mModel:Lcom/android/mms/model/MediaModel;

.field private mType:I

.field private mVideoView:Landroid/widget/ImageView;


# direct methods
.method static synthetic -get0(Lcom/android/mms/ui/AttachmentItemView;)Landroid/widget/ImageView;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mImageView:Landroid/widget/ImageView;

    return-object v0
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .prologue
    .line 44
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 45
    iput-object p1, p0, Lcom/android/mms/ui/AttachmentItemView;->mContext:Landroid/content/Context;

    .line 46
    return-void
.end method

.method public static createVideoThumbnail(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Bitmap;
    .locals 4

    .prologue
    .line 145
    const/4 v0, 0x0

    .line 146
    new-instance v1, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v1}, Landroid/media/MediaMetadataRetriever;-><init>()V

    .line 148
    :try_start_0
    invoke-virtual {v1, p0, p1}, Landroid/media/MediaMetadataRetriever;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 149
    const-wide/16 v2, -0x1

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaMetadataRetriever;->getFrameAtTime(J)Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    .line 154
    :try_start_1
    invoke-virtual {v1}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 159
    :goto_0
    return-object v0

    .line 155
    :catch_0
    move-exception v1

    goto :goto_0

    .line 150
    :catch_1
    move-exception v2

    .line 154
    :try_start_2
    invoke-virtual {v1}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_0

    .line 155
    :catch_2
    move-exception v1

    goto :goto_0

    .line 152
    :catchall_0
    move-exception v0

    .line 154
    :try_start_3
    invoke-virtual {v1}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_3

    .line 152
    :goto_1
    throw v0

    .line 155
    :catch_3
    move-exception v1

    goto :goto_1
.end method


# virtual methods
.method public getModel()Lcom/android/mms/model/MediaModel;
    .locals 1

    .prologue
    .line 136
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mModel:Lcom/android/mms/model/MediaModel;

    return-object v0
.end method

.method public getType()I
    .locals 1

    .prologue
    .line 140
    iget v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mType:I

    return v0
.end method

.method protected onFinishInflate()V
    .locals 1

    .prologue
    .line 50
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 51
    const v0, 0x7f0f000b

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/AttachmentItemView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mImageView:Landroid/widget/ImageView;

    .line 52
    const v0, 0x7f0f000c

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/AttachmentItemView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mVideoView:Landroid/widget/ImageView;

    .line 53
    const v0, 0x7f0f000d

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/AttachmentItemView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mAttachmentName:Landroid/widget/TextView;

    .line 54
    const v0, 0x7f0f000e

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/AttachmentItemView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mAttachmentSize:Landroid/widget/TextView;

    .line 55
    return-void
.end method

.method public setAudio(Lcom/android/mms/model/AudioModel;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 68
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 69
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mImageView:Landroid/widget/ImageView;

    const v1, 0x7f02004a

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 70
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mAttachmentName:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 71
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mAttachmentName:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mAttachmentSize:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 73
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mAttachmentSize:Landroid/widget/TextView;

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 74
    return-void
.end method

.method public setImage(Lcom/android/mms/model/ImageModel;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 94
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mAttachmentName:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 95
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mAttachmentName:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 96
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mAttachmentSize:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 97
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mAttachmentSize:Landroid/widget/TextView;

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 98
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 99
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mImageView:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 102
    :try_start_0
    invoke-virtual {p0}, Lcom/android/mms/ui/AttachmentItemView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 103
    const v1, 0x7f020099

    .line 102
    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 104
    iget-object v1, p0, Lcom/android/mms/ui/AttachmentItemView;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 109
    :goto_0
    new-instance v0, Lcom/android/mms/ui/AttachmentItemView$1;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/AttachmentItemView$1;-><init>(Lcom/android/mms/ui/AttachmentItemView;)V

    .line 115
    new-instance v1, Lcom/android/mms/ui/AttachmentItemView$2;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/mms/ui/AttachmentItemView$2;-><init>(Lcom/android/mms/ui/AttachmentItemView;Lcom/android/mms/model/ImageModel;Landroid/os/Handler;)V

    .line 124
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 125
    return-void

    .line 105
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public setModel(Lcom/android/mms/model/MediaModel;)V
    .locals 0

    .prologue
    .line 132
    iput-object p1, p0, Lcom/android/mms/ui/AttachmentItemView;->mModel:Lcom/android/mms/model/MediaModel;

    .line 133
    return-void
.end method

.method public setType(I)V
    .locals 0

    .prologue
    .line 128
    iput p1, p0, Lcom/android/mms/ui/AttachmentItemView;->mType:I

    .line 129
    return-void
.end method

.method public setVcard(Lcom/android/mms/model/VcardModel;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 58
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 59
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mImageView:Landroid/widget/ImageView;

    const v1, 0x7f02004d

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 60
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mAttachmentName:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 61
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mAttachmentName:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 62
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mAttachmentSize:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 63
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mAttachmentSize:Landroid/widget/TextView;

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 64
    return-void
.end method

.method public setVideo(Lcom/android/mms/model/VideoModel;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 77
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 78
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mContext:Landroid/content/Context;

    invoke-static {v0, p2}, Lcom/android/mms/ui/AttachmentItemView;->createVideoThumbnail(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 79
    iget-object v1, p0, Lcom/android/mms/ui/AttachmentItemView;->mImageView:Landroid/widget/ImageView;

    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 80
    if-eqz v0, :cond_0

    .line 81
    iget-object v1, p0, Lcom/android/mms/ui/AttachmentItemView;->mVideoView:Landroid/widget/ImageView;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 82
    iget-object v1, p0, Lcom/android/mms/ui/AttachmentItemView;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 86
    :goto_0
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mAttachmentName:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 87
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mAttachmentName:Landroid/widget/TextView;

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 88
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mAttachmentSize:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 89
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mAttachmentSize:Landroid/widget/TextView;

    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 90
    return-void

    .line 84
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView;->mImageView:Landroid/widget/ImageView;

    const v1, 0x7f02007b

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0
.end method
