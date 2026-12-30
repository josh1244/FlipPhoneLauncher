.class public Lcom/android/mms/ui/VcardAttachmentView;
.super Landroid/widget/LinearLayout;
.source "VcardAttachmentView.java"

# interfaces
.implements Lcom/android/mms/ui/SlideViewInterface;


# instance fields
.field private mNameView:Landroid/widget/TextView;

.field private mViewButton:Landroid/widget/Button;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 52
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 53
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .prologue
    .line 56
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 57
    return-void
.end method


# virtual methods
.method protected onFinishInflate()V
    .locals 1

    .prologue
    .line 61
    const v0, 0x7f0f0152

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/VcardAttachmentView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/VcardAttachmentView;->mNameView:Landroid/widget/TextView;

    .line 62
    const v0, 0x7f0f0153

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/VcardAttachmentView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/android/mms/ui/VcardAttachmentView;->mViewButton:Landroid/widget/Button;

    .line 63
    return-void
.end method

.method public pauseAudio()V
    .locals 0

    .prologue
    .line 138
    return-void
.end method

.method public pauseVideo()V
    .locals 0

    .prologue
    .line 118
    return-void
.end method

.method public reset()V
    .locals 0

    .prologue
    .line 82
    return-void
.end method

.method public seekAudio(I)V
    .locals 0

    .prologue
    .line 142
    return-void
.end method

.method public seekVideo(I)V
    .locals 0

    .prologue
    .line 122
    return-void
.end method

.method public setAudio(Landroid/net/Uri;Ljava/lang/String;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Ljava/lang/String;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "*>;)V"
        }
    .end annotation

    .prologue
    .line 126
    return-void
.end method

.method public setImage(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .prologue
    .line 90
    return-void
.end method

.method public setImageRegionFit(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 94
    return-void
.end method

.method public setImageVisibility(Z)V
    .locals 0

    .prologue
    .line 98
    return-void
.end method

.method public setText(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 146
    return-void
.end method

.method public setTextVisibility(Z)V
    .locals 0

    .prologue
    .line 150
    return-void
.end method

.method public setVcard(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 67
    monitor-enter p0

    .line 68
    if-eqz p1, :cond_0

    :try_start_0
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 69
    iget-object v0, p0, Lcom/android/mms/ui/VcardAttachmentView;->mViewButton:Landroid/widget/Button;

    const v1, 0x7f0a0052

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    .line 75
    iget-object v0, p0, Lcom/android/mms/ui/VcardAttachmentView;->mNameView:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 76
    return-void

    .line 71
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/android/mms/ui/VcardAttachmentView;->mViewButton:Landroid/widget/Button;

    const v1, 0x7f0a01a6

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 67
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public setVideo(Ljava/lang/String;Landroid/net/Uri;)V
    .locals 0

    .prologue
    .line 102
    return-void
.end method

.method public setVideoThumbnail(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .prologue
    .line 154
    return-void
.end method

.method public setVideoVisibility(Z)V
    .locals 0

    .prologue
    .line 106
    return-void
.end method

.method public startAudio()V
    .locals 0

    .prologue
    .line 130
    return-void
.end method

.method public startVideo()V
    .locals 0

    .prologue
    .line 110
    return-void
.end method

.method public stopAudio()V
    .locals 0

    .prologue
    .line 134
    return-void
.end method

.method public stopVideo()V
    .locals 0

    .prologue
    .line 114
    return-void
.end method
