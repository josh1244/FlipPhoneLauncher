.class public Lcom/android/mms/ui/AttachmentEditor;
.super Landroid/widget/LinearLayout;
.source "AttachmentEditor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/ui/AttachmentEditor$MessageOnClick;
    }
.end annotation


# static fields
.field private static ATTACHMENT_FONT_SIZE:I


# instance fields
.field private mCanSend:Z

.field private final mContext:Landroid/content/Context;

.field private mHandler:Landroid/os/Handler;

.field private mMediaSize:I

.field private mPresenter:Lcom/android/mms/ui/Presenter;

.field private mSendButton:Landroid/widget/Button;

.field private mSizeIndicator:Landroid/widget/TextView;

.field private mSlideshow:Lcom/android/mms/model/SlideshowModel;

.field private mView:Lcom/android/mms/ui/SlideViewInterface;


# direct methods
.method static synthetic -get0(Lcom/android/mms/ui/AttachmentEditor;)Landroid/os/Handler;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/AttachmentEditor;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 60
    const/16 v0, 0xc

    sput v0, Lcom/android/mms/ui/AttachmentEditor;->ATTACHMENT_FONT_SIZE:I

    .line 44
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .prologue
    .line 76
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 73
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/mms/ui/AttachmentEditor;->mMediaSize:I

    .line 77
    iput-object p1, p0, Lcom/android/mms/ui/AttachmentEditor;->mContext:Landroid/content/Context;

    .line 78
    return-void
.end method

.method private createMediaView(IIIIIIII)Lcom/android/mms/ui/SlideViewInterface;
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 204
    invoke-direct {p0, p1, p2}, Lcom/android/mms/ui/AttachmentEditor;->getStubView(II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 205
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 206
    const v1, 0x7f0f001a

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mSizeIndicator:Landroid/widget/TextView;

    .line 207
    iget-object v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mSizeIndicator:Landroid/widget/TextView;

    if-eqz v1, :cond_0

    .line 208
    const/16 v1, 0x9

    if-ne p6, v1, :cond_4

    .line 209
    iget-object v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    invoke-virtual {v1}, Lcom/android/mms/model/SlideshowModel;->getTotalMessageSize()I

    move-result v1

    iput v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mMediaSize:I

    .line 213
    :goto_0
    iget v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mMediaSize:I

    iget-object v2, p0, Lcom/android/mms/ui/AttachmentEditor;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    invoke-virtual {v2}, Lcom/android/mms/model/SlideshowModel;->getSubjectSize()I

    move-result v2

    add-int/2addr v1, v2

    invoke-direct {p0, v1}, Lcom/android/mms/ui/AttachmentEditor;->getSizeWithOverHead(I)I

    move-result v1

    .line 219
    iget-object v2, p0, Lcom/android/mms/ui/AttachmentEditor;->mSizeIndicator:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/android/mms/ui/AttachmentEditor;->mContext:Landroid/content/Context;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    .line 220
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v5

    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxMessageSize()I

    move-result v1

    div-int/lit16 v1, v1, 0x400

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v5, 0x1

    aput-object v1, v4, v5

    .line 219
    const v1, 0x7f0a0210

    invoke-virtual {v3, v1, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 223
    :cond_0
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 224
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 225
    invoke-virtual {v0, p5}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 227
    if-eqz v1, :cond_1

    .line 228
    sget v4, Lcom/android/mms/ui/AttachmentEditor;->ATTACHMENT_FONT_SIZE:I

    int-to-float v4, v4

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setTextSize(F)V

    .line 230
    :cond_1
    if-eqz v2, :cond_2

    .line 231
    sget v4, Lcom/android/mms/ui/AttachmentEditor;->ATTACHMENT_FONT_SIZE:I

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setTextSize(F)V

    .line 233
    :cond_2
    if-eqz v3, :cond_3

    .line 234
    sget v4, Lcom/android/mms/ui/AttachmentEditor;->ATTACHMENT_FONT_SIZE:I

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setTextSize(F)V

    .line 236
    :cond_3
    new-instance v4, Lcom/android/mms/ui/AttachmentEditor$MessageOnClick;

    invoke-direct {v4, p0, p6}, Lcom/android/mms/ui/AttachmentEditor$MessageOnClick;-><init>(Lcom/android/mms/ui/AttachmentEditor;I)V

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 237
    new-instance v1, Lcom/android/mms/ui/AttachmentEditor$MessageOnClick;

    invoke-direct {v1, p0, p7}, Lcom/android/mms/ui/AttachmentEditor$MessageOnClick;-><init>(Lcom/android/mms/ui/AttachmentEditor;I)V

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 238
    new-instance v1, Lcom/android/mms/ui/AttachmentEditor$MessageOnClick;

    invoke-direct {v1, p0, p8}, Lcom/android/mms/ui/AttachmentEditor$MessageOnClick;-><init>(Lcom/android/mms/ui/AttachmentEditor;I)V

    invoke-virtual {v3, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 240
    check-cast v0, Lcom/android/mms/ui/SlideViewInterface;

    return-object v0

    .line 211
    :cond_4
    iget-object v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    invoke-virtual {v1}, Lcom/android/mms/model/SlideshowModel;->getCurrentMessageSize()I

    move-result v1

    iput v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mMediaSize:I

    goto :goto_0
.end method

.method private createSlideshowView(Z)Lcom/android/mms/ui/SlideViewInterface;
    .locals 8

    .prologue
    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 245
    const v0, 0x7f0f0035

    .line 246
    const v1, 0x7f0f0148

    .line 244
    invoke-direct {p0, v0, v1}, Lcom/android/mms/ui/AttachmentEditor;->getStubView(II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 247
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 248
    const v1, 0x7f0f001a

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mSizeIndicator:Landroid/widget/TextView;

    .line 249
    iget-object v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    invoke-virtual {v1}, Lcom/android/mms/model/SlideshowModel;->getTotalMessageSize()I

    move-result v1

    iput v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mMediaSize:I

    .line 250
    iget-object v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mSizeIndicator:Landroid/widget/TextView;

    if-eqz v1, :cond_0

    .line 251
    iget v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mMediaSize:I

    iget-object v2, p0, Lcom/android/mms/ui/AttachmentEditor;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    invoke-virtual {v2}, Lcom/android/mms/model/SlideshowModel;->getSubjectSize()I

    move-result v2

    add-int/2addr v1, v2

    invoke-direct {p0, v1}, Lcom/android/mms/ui/AttachmentEditor;->getSizeWithOverHead(I)I

    move-result v1

    .line 257
    iget-object v2, p0, Lcom/android/mms/ui/AttachmentEditor;->mSizeIndicator:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/android/mms/ui/AttachmentEditor;->mContext:Landroid/content/Context;

    new-array v4, v7, [Ljava/lang/Object;

    .line 258
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v5

    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxMessageSize()I

    move-result v1

    div-int/lit16 v1, v1, 0x400

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v6

    .line 257
    const v1, 0x7f0a0210

    invoke-virtual {v3, v1, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 261
    :cond_0
    const v1, 0x7f0f014b

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 262
    const v2, 0x7f0f014c

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    iput-object v2, p0, Lcom/android/mms/ui/AttachmentEditor;->mSendButton:Landroid/widget/Button;

    .line 263
    invoke-direct {p0}, Lcom/android/mms/ui/AttachmentEditor;->updateSendButton()V

    .line 265
    const v2, 0x7f0f00f9

    .line 264
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageButton;

    .line 267
    new-instance v3, Lcom/android/mms/ui/AttachmentEditor$MessageOnClick;

    invoke-direct {v3, p0, v6}, Lcom/android/mms/ui/AttachmentEditor$MessageOnClick;-><init>(Lcom/android/mms/ui/AttachmentEditor;I)V

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 268
    iget-object v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mSendButton:Landroid/widget/Button;

    new-instance v3, Lcom/android/mms/ui/AttachmentEditor$MessageOnClick;

    invoke-direct {v3, p0, v7}, Lcom/android/mms/ui/AttachmentEditor$MessageOnClick;-><init>(Lcom/android/mms/ui/AttachmentEditor;I)V

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 269
    new-instance v1, Lcom/android/mms/ui/AttachmentEditor$MessageOnClick;

    const/4 v3, 0x3

    invoke-direct {v1, p0, v3}, Lcom/android/mms/ui/AttachmentEditor$MessageOnClick;-><init>(Lcom/android/mms/ui/AttachmentEditor;I)V

    invoke-virtual {v2, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 271
    const v1, 0x7f0f014d

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 272
    new-instance v2, Lcom/android/mms/ui/AttachmentEditor$MessageOnClick;

    const/16 v3, 0xa

    invoke-direct {v2, p0, v3}, Lcom/android/mms/ui/AttachmentEditor$MessageOnClick;-><init>(Lcom/android/mms/ui/AttachmentEditor;I)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 274
    check-cast v0, Lcom/android/mms/ui/SlideViewInterface;

    return-object v0
.end method

.method private createView()Lcom/android/mms/ui/SlideViewInterface;
    .locals 9

    .prologue
    const/16 v8, 0xa

    .line 156
    invoke-direct {p0}, Lcom/android/mms/ui/AttachmentEditor;->inPortraitMode()Z

    move-result v0

    .line 157
    iget-object v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    invoke-virtual {v1}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_0

    .line 158
    invoke-direct {p0, v0}, Lcom/android/mms/ui/AttachmentEditor;->createSlideshowView(Z)Lcom/android/mms/ui/SlideViewInterface;

    move-result-object v0

    return-object v0

    .line 161
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentEditor;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/mms/model/SlideshowModel;->get(I)Lcom/android/mms/model/SlideModel;

    move-result-object v0

    .line 162
    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->hasImage()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 164
    const v1, 0x7f0f0031

    .line 165
    const v2, 0x7f0f00b5

    .line 166
    const v3, 0x7f0f00b7

    const v4, 0x7f0f009f

    const v5, 0x7f0f00b8

    .line 167
    const/16 v6, 0x9

    const/4 v7, 0x4

    move-object v0, p0

    .line 163
    invoke-direct/range {v0 .. v8}, Lcom/android/mms/ui/AttachmentEditor;->createMediaView(IIIIIIII)Lcom/android/mms/ui/SlideViewInterface;

    move-result-object v0

    return-object v0

    .line 168
    :cond_1
    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->hasVideo()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 170
    const v1, 0x7f0f0032

    .line 171
    const v2, 0x7f0f0159

    .line 172
    const v3, 0x7f0f015b

    const v4, 0x7f0f015c

    const v5, 0x7f0f015d

    .line 173
    const/4 v6, 0x7

    const/4 v7, 0x5

    move-object v0, p0

    .line 169
    invoke-direct/range {v0 .. v8}, Lcom/android/mms/ui/AttachmentEditor;->createMediaView(IIIIIIII)Lcom/android/mms/ui/SlideViewInterface;

    move-result-object v0

    return-object v0

    .line 174
    :cond_2
    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->hasAudio()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 176
    const v1, 0x7f0f0033

    .line 177
    const v2, 0x7f0f0015

    .line 178
    const v3, 0x7f0f001b

    const v4, 0x7f0f001c

    const v5, 0x7f0f001d

    .line 179
    const/16 v6, 0x8

    const/4 v7, 0x6

    move-object v0, p0

    .line 175
    invoke-direct/range {v0 .. v8}, Lcom/android/mms/ui/AttachmentEditor;->createMediaView(IIIIIIII)Lcom/android/mms/ui/SlideViewInterface;

    move-result-object v0

    return-object v0

    .line 180
    :cond_3
    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->hasVcard()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 181
    const v1, 0x7f0f0034

    .line 182
    const v2, 0x7f0f0151

    .line 183
    const v3, 0x7f0f0153

    .line 184
    const v4, 0x7f0f0154

    .line 185
    const v5, 0x7f0f0155

    .line 186
    const/16 v6, 0xb

    const/16 v7, 0xc

    move-object v0, p0

    .line 181
    invoke-direct/range {v0 .. v8}, Lcom/android/mms/ui/AttachmentEditor;->createMediaView(IIIIIIII)Lcom/android/mms/ui/SlideViewInterface;

    move-result-object v0

    return-object v0

    .line 188
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method private getSizeWithOverHead(I)I
    .locals 1

    .prologue
    .line 339
    add-int/lit16 v0, p1, 0x400

    add-int/lit8 v0, v0, -0x1

    div-int/lit16 v0, v0, 0x400

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private getStubView(II)Landroid/view/View;
    .locals 1

    .prologue
    .line 133
    invoke-virtual {p0, p2}, Lcom/android/mms/ui/AttachmentEditor;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 134
    if-nez v0, :cond_0

    .line 135
    invoke-virtual {p0, p1}, Lcom/android/mms/ui/AttachmentEditor;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewStub;

    .line 136
    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    move-result-object v0

    .line 139
    :cond_0
    return-object v0
.end method

.method private inPortraitMode()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 196
    iget-object v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    .line 197
    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private updateSendButton()V
    .locals 2

    .prologue
    .line 120
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentEditor;->mSendButton:Landroid/widget/Button;

    if-eqz v0, :cond_0

    .line 121
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentEditor;->mSendButton:Landroid/widget/Button;

    iget-boolean v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mCanSend:Z

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 122
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentEditor;->mSendButton:Landroid/widget/Button;

    iget-boolean v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mCanSend:Z

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setFocusable(Z)V

    .line 124
    :cond_0
    return-void
.end method


# virtual methods
.method public canAddTextForMms(Ljava/lang/CharSequence;)Z
    .locals 7

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 293
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    array-length v4, v0

    .line 294
    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxMessageSize()I

    move-result v0

    .line 295
    iget v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mMediaSize:I

    if-eqz v1, :cond_4

    .line 298
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentEditor;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->getTotalTextMessageSize()I

    move-result v0

    .line 299
    iget-object v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    invoke-virtual {v1}, Lcom/android/mms/model/SlideshowModel;->getRemainMessageSize()I

    move-result v5

    .line 303
    if-eqz v4, :cond_3

    iget-object v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    invoke-virtual {v1}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v1

    if-ne v1, v3, :cond_3

    .line 304
    iget v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mMediaSize:I

    sub-int/2addr v1, v0

    add-int/2addr v1, v4

    .line 305
    add-int/2addr v0, v5

    sub-int/2addr v0, v4

    .line 310
    :goto_0
    iget-object v4, p0, Lcom/android/mms/ui/AttachmentEditor;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    invoke-virtual {v4}, Lcom/android/mms/model/SlideshowModel;->getSubjectSize()I

    move-result v4

    sub-int/2addr v0, v4

    .line 321
    :goto_1
    iget-object v4, p0, Lcom/android/mms/ui/AttachmentEditor;->mSizeIndicator:Landroid/widget/TextView;

    if-eqz v4, :cond_1

    .line 322
    iget-object v4, p0, Lcom/android/mms/ui/AttachmentEditor;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    invoke-virtual {v4}, Lcom/android/mms/model/SlideshowModel;->getSubjectSize()I

    move-result v4

    add-int/2addr v1, v4

    invoke-direct {p0, v1}, Lcom/android/mms/ui/AttachmentEditor;->getSizeWithOverHead(I)I

    move-result v1

    .line 323
    if-gez v0, :cond_0

    .line 324
    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxMessageSize()I

    move-result v1

    div-int/lit16 v1, v1, 0x400

    .line 332
    :cond_0
    iget-object v4, p0, Lcom/android/mms/ui/AttachmentEditor;->mSizeIndicator:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/android/mms/ui/AttachmentEditor;->mContext:Landroid/content/Context;

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    .line 333
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v6, v2

    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxMessageSize()I

    move-result v1

    div-int/lit16 v1, v1, 0x400

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v6, v3

    .line 332
    const v1, 0x7f0a0210

    invoke-virtual {v5, v1, v6}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 335
    :cond_1
    if-ltz v0, :cond_2

    move v2, v3

    :cond_2
    return v2

    .line 307
    :cond_3
    iget v0, p0, Lcom/android/mms/ui/AttachmentEditor;->mMediaSize:I

    add-int v1, v0, v4

    .line 308
    sub-int v0, v5, v4

    goto :goto_0

    :cond_4
    move v1, v2

    goto :goto_1
.end method

.method public hideSlideshowSendButton()V
    .locals 2

    .prologue
    .line 278
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentEditor;->mSendButton:Landroid/widget/Button;

    if-eqz v0, :cond_0

    .line 279
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentEditor;->mSendButton:Landroid/widget/Button;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 281
    :cond_0
    return-void
.end method

.method public hideView()V
    .locals 2

    .prologue
    .line 127
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentEditor;->mView:Lcom/android/mms/ui/SlideViewInterface;

    if-eqz v0, :cond_0

    .line 128
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentEditor;->mView:Lcom/android/mms/ui/SlideViewInterface;

    check-cast v0, Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 130
    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .prologue
    .line 285
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentEditor;->mPresenter:Lcom/android/mms/ui/Presenter;

    if-eqz v0, :cond_0

    .line 286
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentEditor;->mPresenter:Lcom/android/mms/ui/Presenter;

    invoke-virtual {v0}, Lcom/android/mms/ui/Presenter;->cancelBackgroundLoading()V

    .line 288
    :cond_0
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    .line 289
    return-void
.end method

.method public setHandler(Landroid/os/Handler;)V
    .locals 0

    .prologue
    .line 109
    iput-object p1, p0, Lcom/android/mms/ui/AttachmentEditor;->mHandler:Landroid/os/Handler;

    .line 110
    return-void
.end method

.method public update(Lcom/android/mms/data/WorkingMessage;)Z
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 84
    invoke-virtual {p0}, Lcom/android/mms/ui/AttachmentEditor;->hideView()V

    .line 85
    iput-object v4, p0, Lcom/android/mms/ui/AttachmentEditor;->mView:Lcom/android/mms/ui/SlideViewInterface;

    .line 88
    invoke-virtual {p1}, Lcom/android/mms/data/WorkingMessage;->hasAttachment()Z

    move-result v0

    if-nez v0, :cond_0

    .line 89
    const/4 v0, 0x0

    return v0

    .line 93
    :cond_0
    invoke-virtual {p1}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/AttachmentEditor;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    .line 95
    invoke-direct {p0}, Lcom/android/mms/ui/AttachmentEditor;->createView()Lcom/android/mms/ui/SlideViewInterface;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/AttachmentEditor;->mView:Lcom/android/mms/ui/SlideViewInterface;

    .line 97
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentEditor;->mPresenter:Lcom/android/mms/ui/Presenter;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/mms/ui/AttachmentEditor;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    iget-object v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mPresenter:Lcom/android/mms/ui/Presenter;

    invoke-virtual {v1}, Lcom/android/mms/ui/Presenter;->getModel()Lcom/android/mms/model/Model;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/mms/model/SlideshowModel;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_2

    .line 99
    :cond_1
    const-string/jumbo v0, "MmsThumbnailPresenter"

    iget-object v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/mms/ui/AttachmentEditor;->mView:Lcom/android/mms/ui/SlideViewInterface;

    iget-object v3, p0, Lcom/android/mms/ui/AttachmentEditor;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    .line 98
    invoke-static {v0, v1, v2, v3}, Lcom/android/mms/ui/PresenterFactory;->getPresenter(Ljava/lang/String;Landroid/content/Context;Lcom/android/mms/ui/ViewInterface;Lcom/android/mms/model/Model;)Lcom/android/mms/ui/Presenter;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/AttachmentEditor;->mPresenter:Lcom/android/mms/ui/Presenter;

    .line 104
    :goto_0
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentEditor;->mPresenter:Lcom/android/mms/ui/Presenter;

    invoke-virtual {v0, v4}, Lcom/android/mms/ui/Presenter;->present(Lcom/android/mms/util/ItemLoadedCallback;)V

    .line 105
    const/4 v0, 0x1

    return v0

    .line 101
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentEditor;->mPresenter:Lcom/android/mms/ui/Presenter;

    iget-object v1, p0, Lcom/android/mms/ui/AttachmentEditor;->mView:Lcom/android/mms/ui/SlideViewInterface;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/Presenter;->setView(Lcom/android/mms/ui/ViewInterface;)V

    goto :goto_0
.end method
