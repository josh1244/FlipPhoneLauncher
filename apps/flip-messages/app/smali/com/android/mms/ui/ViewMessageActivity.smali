.class public Lcom/android/mms/ui/ViewMessageActivity;
.super Landroid/app/Activity;
.source "ViewMessageActivity.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;
.implements Landroid/widget/MenuBar$MenuBarListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/ui/ViewMessageActivity$LinkOptionsMovementMethod;
    }
.end annotation


# instance fields
.field private hasFocusFlag:Z

.field private isEndFlag:Z

.field private mAttachmentView:Landroid/widget/LinearLayout;

.field private mBodyView:Landroid/widget/TextView;

.field private mInflater:Landroid/view/LayoutInflater;

.field private mLastEnd:I

.field private mMenuBar:Landroid/widget/MenuBar;

.field private mMsgItem:Lcom/android/mms/ui/MessageItem;

.field private mSelectedText:Ljava/lang/String;

.field private mSelectedType:I

.field private mSlideShow:Lcom/android/mms/model/SlideshowModel;

.field private mTitle:Landroid/widget/TextView;

.field private previousEnd:I

.field private previousStart:I


# direct methods
.method static synthetic -get0(Lcom/android/mms/ui/ViewMessageActivity;)I
    .locals 1

    iget v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mLastEnd:I

    return v0
.end method

.method static synthetic -get1(Lcom/android/mms/ui/ViewMessageActivity;)I
    .locals 1

    iget v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mSelectedType:I

    return v0
.end method

.method static synthetic -get2(Lcom/android/mms/ui/ViewMessageActivity;)I
    .locals 1

    iget v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->previousEnd:I

    return v0
.end method

.method static synthetic -set0(Lcom/android/mms/ui/ViewMessageActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/android/mms/ui/ViewMessageActivity;->mSelectedText:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic -set1(Lcom/android/mms/ui/ViewMessageActivity;I)I
    .locals 0

    iput p1, p0, Lcom/android/mms/ui/ViewMessageActivity;->mSelectedType:I

    return p1
.end method

.method static synthetic -wrap0(Lcom/android/mms/ui/ViewMessageActivity;[Landroid/text/style/URLSpan;)I
    .locals 1

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ViewMessageActivity;->getType([Landroid/text/style/URLSpan;)I

    move-result v0

    return v0
.end method

.method static synthetic -wrap1(Lcom/android/mms/ui/ViewMessageActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ViewMessageActivity;->updateMenuBar(I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 51
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 61
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mLastEnd:I

    .line 438
    iput-boolean v1, p0, Lcom/android/mms/ui/ViewMessageActivity;->hasFocusFlag:Z

    .line 453
    iput-boolean v1, p0, Lcom/android/mms/ui/ViewMessageActivity;->isEndFlag:Z

    .line 51
    return-void
.end method

.method private doAction(Lcom/android/mms/ui/AttachmentItemView;)V
    .locals 2

    .prologue
    .line 319
    if-nez p1, :cond_1

    .line 320
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mAttachmentView:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getFocusedChild()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/AttachmentItemView;

    .line 321
    if-eqz v0, :cond_0

    .line 327
    :goto_0
    invoke-virtual {v0}, Lcom/android/mms/ui/AttachmentItemView;->getType()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 342
    :goto_1
    :pswitch_0
    return-void

    .line 324
    :cond_0
    return-void

    .line 329
    :pswitch_1
    invoke-direct {p0, v0}, Lcom/android/mms/ui/ViewMessageActivity;->previewImage(Lcom/android/mms/ui/AttachmentItemView;)V

    goto :goto_1

    .line 332
    :pswitch_2
    invoke-direct {p0, v0}, Lcom/android/mms/ui/ViewMessageActivity;->previewVcard(Lcom/android/mms/ui/AttachmentItemView;)V

    goto :goto_1

    .line 335
    :pswitch_3
    invoke-direct {p0, v0}, Lcom/android/mms/ui/ViewMessageActivity;->previewAudio(Lcom/android/mms/ui/AttachmentItemView;)V

    goto :goto_1

    .line 338
    :pswitch_4
    invoke-direct {p0, v0}, Lcom/android/mms/ui/ViewMessageActivity;->previewVideo(Lcom/android/mms/ui/AttachmentItemView;)V

    goto :goto_1

    :cond_1
    move-object v0, p1

    goto :goto_0

    .line 327
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method private getContent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 681
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 682
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 684
    if-eqz p2, :cond_1

    const-string/jumbo v1, "text/html"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 685
    const-string/jumbo v1, "\n"

    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 686
    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 691
    :cond_0
    :goto_0
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 688
    :cond_1
    invoke-virtual {v0, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    goto :goto_0
.end method

.method private getType([Landroid/text/style/URLSpan;)I
    .locals 3

    .prologue
    .line 523
    const/4 v0, 0x0

    aget-object v0, p1, v0

    invoke-virtual {v0}, Landroid/text/style/URLSpan;->getURL()Ljava/lang/String;

    move-result-object v0

    .line 524
    invoke-static {v0}, Lcom/android/mms/ui/MessageUtils;->isWebUrl(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 525
    const/16 v0, 0xc

    return v0

    .line 527
    :cond_0
    const-string/jumbo v1, "tel:"

    .line 528
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 529
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/telephony/PhoneNumberUtils;->isWellFormedSmsAddress(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 530
    const/16 v0, 0xb

    return v0

    .line 532
    :cond_1
    const-string/jumbo v1, "mailto:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 533
    const/16 v0, 0xa

    return v0

    .line 536
    :cond_2
    const/16 v0, 0xd

    return v0
.end method

.method private initCommon()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    const/4 v1, 0x0

    .line 124
    invoke-virtual {p0}, Lcom/android/mms/ui/ViewMessageActivity;->getMenuBar()Landroid/widget/MenuBar;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    .line 125
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0, p0}, Landroid/widget/MenuBar;->setMenuBarListener(Landroid/widget/MenuBar$MenuBarListener;)V

    .line 127
    const v0, 0x7f0f015f

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ViewMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mBodyView:Landroid/widget/TextView;

    .line 128
    iget-object v2, p0, Lcom/android/mms/ui/ViewMessageActivity;->mBodyView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mMsgItem:Lcom/android/mms/ui/MessageItem;

    iget-object v0, v0, Lcom/android/mms/ui/MessageItem;->mBody:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string/jumbo v0, ""

    iget-object v3, p0, Lcom/android/mms/ui/ViewMessageActivity;->mMsgItem:Lcom/android/mms/ui/MessageItem;

    iget-object v3, v3, Lcom/android/mms/ui/MessageItem;->mBody:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 129
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mBodyView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/mms/ui/ViewMessageActivity;->mMsgItem:Lcom/android/mms/ui/MessageItem;

    iget-object v1, v1, Lcom/android/mms/ui/MessageItem;->mBody:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/mms/ui/ViewMessageActivity;->mMsgItem:Lcom/android/mms/ui/MessageItem;

    iget-object v2, v2, Lcom/android/mms/ui/MessageItem;->mTextContentType:Ljava/lang/String;

    invoke-direct {p0, v1, v2}, Lcom/android/mms/ui/ViewMessageActivity;->getContent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 131
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mBodyView:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 132
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mBodyView:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 134
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mBodyView:Landroid/widget/TextView;

    new-instance v1, Lcom/android/mms/ui/ViewMessageActivity$LinkOptionsMovementMethod;

    invoke-direct {v1, p0, v4}, Lcom/android/mms/ui/ViewMessageActivity$LinkOptionsMovementMethod;-><init>(Lcom/android/mms/ui/ViewMessageActivity;Lcom/android/mms/ui/ViewMessageActivity$LinkOptionsMovementMethod;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 135
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mBodyView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getUrls()[Landroid/text/style/URLSpan;

    move-result-object v1

    .line 136
    array-length v0, v1

    if-lez v0, :cond_1

    .line 137
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mBodyView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/Spannable;

    array-length v2, v1

    add-int/lit8 v2, v2, -0x1

    aget-object v1, v1, v2

    invoke-interface {v0, v1}, Landroid/text/Spannable;->getSpanEnd(Ljava/lang/Object;)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mLastEnd:I

    .line 139
    :cond_1
    return-void

    :cond_2
    move v0, v1

    .line 128
    goto :goto_0
.end method

.method private initMms()V
    .locals 10

    .prologue
    const v9, 0x7f040003

    const/4 v8, 0x0

    const/4 v7, 0x1

    const/4 v1, 0x0

    .line 142
    const v0, 0x7f0f005c

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ViewMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mAttachmentView:Landroid/widget/LinearLayout;

    .line 143
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mMsgItem:Lcom/android/mms/ui/MessageItem;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageItem;->isSms()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 144
    return-void

    .line 146
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mMsgItem:Lcom/android/mms/ui/MessageItem;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageItem;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mSlideShow:Lcom/android/mms/model/SlideshowModel;

    .line 148
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mSlideShow:Lcom/android/mms/model/SlideshowModel;

    if-eqz v0, :cond_d

    .line 149
    :goto_0
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mSlideShow:Lcom/android/mms/model/SlideshowModel;

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v0

    if-ge v1, v0, :cond_d

    .line 150
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mSlideShow:Lcom/android/mms/model/SlideshowModel;

    invoke-virtual {v0, v1}, Lcom/android/mms/model/SlideshowModel;->get(I)Lcom/android/mms/model/SlideModel;

    move-result-object v4

    .line 153
    const-string/jumbo v2, "0"

    .line 155
    invoke-virtual {v4}, Lcom/android/mms/model/SlideModel;->hasAudio()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 157
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mInflater:Landroid/view/LayoutInflater;

    invoke-virtual {v0, v9, v8}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/AttachmentItemView;

    .line 158
    invoke-virtual {v4}, Lcom/android/mms/model/SlideModel;->getAudio()Lcom/android/mms/model/AudioModel;

    move-result-object v5

    .line 159
    invoke-virtual {v5}, Lcom/android/mms/model/AudioModel;->getSrc()Ljava/lang/String;

    move-result-object v3

    .line 160
    invoke-virtual {v5}, Lcom/android/mms/model/AudioModel;->getMediaSize()I

    move-result v6

    .line 161
    if-lez v6, :cond_1

    .line 162
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit16 v6, v6, 0x400

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v6, "KB"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 164
    :cond_1
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 165
    invoke-virtual {p0}, Lcom/android/mms/ui/ViewMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v6, 0x7f0a0116

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 167
    :cond_2
    invoke-virtual {v0, v5}, Lcom/android/mms/ui/AttachmentItemView;->setModel(Lcom/android/mms/model/MediaModel;)V

    .line 168
    invoke-virtual {v0, v5, v3, v2}, Lcom/android/mms/ui/AttachmentItemView;->setAudio(Lcom/android/mms/model/AudioModel;Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    const/4 v3, 0x3

    invoke-virtual {v0, v3}, Lcom/android/mms/ui/AttachmentItemView;->setType(I)V

    .line 171
    iget-object v3, p0, Lcom/android/mms/ui/ViewMessageActivity;->mAttachmentView:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 172
    invoke-virtual {v0, v7}, Lcom/android/mms/ui/AttachmentItemView;->setFocusable(Z)V

    .line 173
    invoke-virtual {v0, p0}, Lcom/android/mms/ui/AttachmentItemView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 176
    :cond_3
    invoke-virtual {v4}, Lcom/android/mms/model/SlideModel;->hasImage()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 177
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mInflater:Landroid/view/LayoutInflater;

    invoke-virtual {v0, v9, v8}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/AttachmentItemView;

    .line 178
    invoke-virtual {v4}, Lcom/android/mms/model/SlideModel;->getImage()Lcom/android/mms/model/ImageModel;

    move-result-object v5

    .line 180
    invoke-virtual {v5}, Lcom/android/mms/model/ImageModel;->getSrc()Ljava/lang/String;

    move-result-object v3

    .line 181
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 182
    invoke-virtual {p0}, Lcom/android/mms/ui/ViewMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v6, 0x7f0a0112

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 184
    :cond_4
    invoke-virtual {v5}, Lcom/android/mms/model/ImageModel;->getMediaSize()I

    move-result v6

    .line 185
    if-lez v6, :cond_5

    .line 186
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit16 v6, v6, 0x400

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v6, "KB"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 188
    :cond_5
    invoke-virtual {v0, v5}, Lcom/android/mms/ui/AttachmentItemView;->setModel(Lcom/android/mms/model/MediaModel;)V

    .line 189
    invoke-virtual {v0, v5, v3, v2}, Lcom/android/mms/ui/AttachmentItemView;->setImage(Lcom/android/mms/model/ImageModel;Ljava/lang/String;Ljava/lang/String;)V

    .line 191
    invoke-virtual {v0, v7}, Lcom/android/mms/ui/AttachmentItemView;->setType(I)V

    .line 192
    iget-object v3, p0, Lcom/android/mms/ui/ViewMessageActivity;->mAttachmentView:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 193
    invoke-virtual {v0, v7}, Lcom/android/mms/ui/AttachmentItemView;->setFocusable(Z)V

    .line 194
    invoke-virtual {v0, p0}, Lcom/android/mms/ui/AttachmentItemView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 196
    :cond_6
    invoke-virtual {v4}, Lcom/android/mms/model/SlideModel;->hasVideo()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 198
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mInflater:Landroid/view/LayoutInflater;

    invoke-virtual {v0, v9, v8}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/AttachmentItemView;

    .line 199
    invoke-virtual {v4}, Lcom/android/mms/model/SlideModel;->getVideo()Lcom/android/mms/model/VideoModel;

    move-result-object v5

    .line 201
    invoke-virtual {v5}, Lcom/android/mms/model/VideoModel;->getSrc()Ljava/lang/String;

    move-result-object v3

    .line 202
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 203
    invoke-virtual {p0}, Lcom/android/mms/ui/ViewMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v6, 0x7f0a0114

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 205
    :cond_7
    invoke-virtual {v5}, Lcom/android/mms/model/VideoModel;->getMediaSize()I

    move-result v6

    .line 206
    if-lez v6, :cond_8

    .line 207
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit16 v6, v6, 0x400

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v6, "KB"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 209
    :cond_8
    invoke-virtual {v0, v5}, Lcom/android/mms/ui/AttachmentItemView;->setModel(Lcom/android/mms/model/MediaModel;)V

    .line 210
    const/4 v6, 0x2

    invoke-virtual {v0, v6}, Lcom/android/mms/ui/AttachmentItemView;->setType(I)V

    .line 211
    invoke-virtual {v0}, Lcom/android/mms/ui/AttachmentItemView;->getModel()Lcom/android/mms/model/MediaModel;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/mms/model/MediaModel;->getUri()Landroid/net/Uri;

    move-result-object v6

    invoke-virtual {v0, v5, v6, v3, v2}, Lcom/android/mms/ui/AttachmentItemView;->setVideo(Lcom/android/mms/model/VideoModel;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    iget-object v3, p0, Lcom/android/mms/ui/ViewMessageActivity;->mAttachmentView:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 214
    invoke-virtual {v0, v7}, Lcom/android/mms/ui/AttachmentItemView;->setFocusable(Z)V

    .line 215
    invoke-virtual {v0, p0}, Lcom/android/mms/ui/AttachmentItemView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 218
    :cond_9
    invoke-virtual {v4}, Lcom/android/mms/model/SlideModel;->hasVcard()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 219
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mInflater:Landroid/view/LayoutInflater;

    invoke-virtual {v0, v9, v8}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/AttachmentItemView;

    .line 220
    invoke-virtual {v4}, Lcom/android/mms/model/SlideModel;->getVcard()Lcom/android/mms/model/VcardModel;

    move-result-object v4

    .line 222
    invoke-virtual {v4}, Lcom/android/mms/model/VcardModel;->getSrc()Ljava/lang/String;

    move-result-object v3

    .line 223
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 224
    invoke-virtual {p0}, Lcom/android/mms/ui/ViewMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f0a01a5

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 226
    :cond_a
    invoke-virtual {v4}, Lcom/android/mms/model/VcardModel;->getMediaSize()I

    move-result v5

    .line 227
    if-lez v5, :cond_b

    .line 228
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit16 v5, v5, 0x400

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v5, "KB"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 230
    :cond_b
    const/4 v5, 0x5

    invoke-virtual {v0, v5}, Lcom/android/mms/ui/AttachmentItemView;->setType(I)V

    .line 231
    invoke-virtual {v0, v4, v3, v2}, Lcom/android/mms/ui/AttachmentItemView;->setVcard(Lcom/android/mms/model/VcardModel;Ljava/lang/String;Ljava/lang/String;)V

    .line 233
    invoke-virtual {v0, v4}, Lcom/android/mms/ui/AttachmentItemView;->setModel(Lcom/android/mms/model/MediaModel;)V

    .line 234
    iget-object v2, p0, Lcom/android/mms/ui/ViewMessageActivity;->mAttachmentView:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 235
    invoke-virtual {v0, v7}, Lcom/android/mms/ui/AttachmentItemView;->setFocusable(Z)V

    .line 236
    invoke-virtual {v0, p0}, Lcom/android/mms/ui/AttachmentItemView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 149
    :cond_c
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto/16 :goto_0

    .line 241
    :cond_d
    return-void
.end method

.method private previewAudio(Lcom/android/mms/ui/AttachmentItemView;)V
    .locals 4

    .prologue
    .line 388
    new-instance v0, Landroid/content/Intent;

    const-string/jumbo v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 389
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 390
    invoke-virtual {p1}, Lcom/android/mms/ui/AttachmentItemView;->getModel()Lcom/android/mms/model/MediaModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/mms/model/MediaModel;->getUri()Landroid/net/Uri;

    move-result-object v1

    const-string/jumbo v2, "audio/*"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 392
    new-instance v1, Landroid/content/ComponentName;

    const-string/jumbo v2, "com.android.music"

    const-string/jumbo v3, "com.android.music.AudioPreview"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 393
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 395
    const/16 v1, 0x65

    invoke-virtual {p0, v0, v1}, Lcom/android/mms/ui/ViewMessageActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 396
    return-void
.end method

.method private previewImage(Lcom/android/mms/ui/AttachmentItemView;)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 363
    new-instance v0, Landroid/content/Intent;

    const-string/jumbo v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 364
    invoke-virtual {v0, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 365
    invoke-virtual {p1}, Lcom/android/mms/ui/AttachmentItemView;->getModel()Lcom/android/mms/model/MediaModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/mms/model/MediaModel;->getUri()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/mms/ui/AttachmentItemView;->getModel()Lcom/android/mms/model/MediaModel;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/mms/model/MediaModel;->getContentType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 367
    new-instance v1, Landroid/content/ComponentName;

    const-string/jumbo v2, "com.android.gallery3d"

    const-string/jumbo v3, "com.android.gallery3d.app.GalleryActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 368
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 370
    const-string/jumbo v1, "SingleItemOnly"

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 371
    const-string/jumbo v1, "need-show-save"

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 372
    const/16 v1, 0x65

    invoke-virtual {p0, v0, v1}, Lcom/android/mms/ui/ViewMessageActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 373
    return-void
.end method

.method private previewVcard(Lcom/android/mms/ui/AttachmentItemView;)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 345
    invoke-virtual {p1}, Lcom/android/mms/ui/AttachmentItemView;->getModel()Lcom/android/mms/model/MediaModel;

    move-result-object v0

    check-cast v0, Lcom/android/mms/model/VcardModel;

    .line 346
    invoke-virtual {v0}, Lcom/android/mms/model/VcardModel;->getLookupUri()Ljava/lang/String;

    move-result-object v1

    .line 348
    new-instance v2, Landroid/content/Intent;

    const-string/jumbo v3, "android.intent.action.VIEW"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 349
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string/jumbo v3, "contacts"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 351
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 358
    :goto_0
    const-string/jumbo v0, "VIEW_VCARD_FROM_MMS"

    invoke-virtual {v2, v0, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 359
    invoke-virtual {p0, v2}, Lcom/android/mms/ui/ViewMessageActivity;->startActivity(Landroid/content/Intent;)V

    .line 360
    return-void

    .line 354
    :cond_0
    invoke-virtual {v0}, Lcom/android/mms/model/VcardModel;->getUri()Landroid/net/Uri;

    move-result-object v0

    const-string/jumbo v1, "text/x-vCard"

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 355
    invoke-virtual {v2, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    goto :goto_0
.end method

.method private previewVideo(Lcom/android/mms/ui/AttachmentItemView;)V
    .locals 4

    .prologue
    .line 377
    new-instance v0, Landroid/content/Intent;

    const-string/jumbo v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 378
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 379
    invoke-virtual {p1}, Lcom/android/mms/ui/AttachmentItemView;->getModel()Lcom/android/mms/model/MediaModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/mms/model/MediaModel;->getUri()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/mms/ui/AttachmentItemView;->getModel()Lcom/android/mms/model/MediaModel;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/mms/model/MediaModel;->getContentType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 381
    new-instance v1, Landroid/content/ComponentName;

    const-string/jumbo v2, "com.android.gallery3d"

    const-string/jumbo v3, "com.android.gallery3d.app.MovieActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 382
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 384
    const/16 v1, 0x65

    invoke-virtual {p0, v0, v1}, Lcom/android/mms/ui/ViewMessageActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 385
    return-void
.end method

.method private updateMenuBar(I)V
    .locals 8

    .prologue
    const v7, 0x7f0a000d

    const/16 v6, 0x3eb

    const/16 v4, 0x3ea

    const/4 v1, 0x0

    const/4 v5, 0x0

    .line 624
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 625
    packed-switch p1, :pswitch_data_0

    .line 657
    :pswitch_0
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0, v1, v1, v1, v5}, Landroid/widget/MenuBar;->updateMenuBar(IIILjava/util/List;)V

    .line 661
    :goto_0
    return-void

    .line 627
    :pswitch_1
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0x3ec

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0207

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 628
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0x3ed

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0059

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 629
    new-instance v1, Landroid/util/Pair;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0289

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 630
    new-instance v1, Landroid/util/Pair;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a028a

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 632
    iget-object v1, p0, Lcom/android/mms/ui/ViewMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ViewMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a02af

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/mms/ui/ViewMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0a026b

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v5, v2, v3, v0}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto :goto_0

    .line 635
    :pswitch_2
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0x3e8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 636
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0x3e9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0093

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 637
    new-instance v1, Landroid/util/Pair;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0289

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 638
    new-instance v1, Landroid/util/Pair;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a028a

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 639
    iget-object v1, p0, Lcom/android/mms/ui/ViewMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ViewMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/mms/ui/ViewMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0a026b

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v5, v2, v3, v0}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_0

    .line 642
    :pswitch_3
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ViewMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a028f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v5, v1, v5, v5}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_0

    .line 645
    :pswitch_4
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ViewMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a0052

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v5, v1, v5, v5}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_0

    .line 648
    :pswitch_5
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ViewMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a0052

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v5, v1, v5, v5}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_0

    .line 651
    :pswitch_6
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ViewMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a009c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v5, v1, v5, v5}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_0

    .line 654
    :pswitch_7
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ViewMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a009c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v5, v1, v5, v5}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_0

    .line 625
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_7
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .prologue
    .line 506
    iget-boolean v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->hasFocusFlag:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x14

    if-ne v0, v1, :cond_0

    .line 507
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mBodyView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getSelectionStart()I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->previousStart:I

    .line 508
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mBodyView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getSelectionEnd()I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->previousEnd:I

    .line 509
    iget v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->previousStart:I

    iget v1, p0, Lcom/android/mms/ui/ViewMessageActivity;->previousEnd:I

    if-le v0, v1, :cond_0

    .line 510
    iget v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->previousStart:I

    .line 511
    iget v1, p0, Lcom/android/mms/ui/ViewMessageActivity;->previousEnd:I

    iput v1, p0, Lcom/android/mms/ui/ViewMessageActivity;->previousStart:I

    .line 512
    iput v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->previousEnd:I

    .line 515
    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    return v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .prologue
    .line 401
    const-string/jumbo v0, "Mms"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onActivityResult: requestCode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 402
    const-string/jumbo v2, ", resultCode="

    .line 401
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 402
    const-string/jumbo v2, ", data="

    .line 401
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    .line 404
    return-void

    .line 406
    :cond_0
    const/16 v0, 0x65

    .line 410
    return-void
.end method

.method public onClickCSK()Z
    .locals 2

    .prologue
    .line 552
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mAttachmentView:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getFocusedChild()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/AttachmentItemView;

    .line 553
    if-eqz v0, :cond_0

    .line 554
    invoke-virtual {v0}, Lcom/android/mms/ui/AttachmentItemView;->getType()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 570
    :cond_0
    :goto_0
    :pswitch_0
    const/4 v0, 0x0

    return v0

    .line 556
    :pswitch_1
    invoke-direct {p0, v0}, Lcom/android/mms/ui/ViewMessageActivity;->doAction(Lcom/android/mms/ui/AttachmentItemView;)V

    goto :goto_0

    .line 559
    :pswitch_2
    invoke-direct {p0, v0}, Lcom/android/mms/ui/ViewMessageActivity;->doAction(Lcom/android/mms/ui/AttachmentItemView;)V

    goto :goto_0

    .line 562
    :pswitch_3
    invoke-direct {p0, v0}, Lcom/android/mms/ui/ViewMessageActivity;->doAction(Lcom/android/mms/ui/AttachmentItemView;)V

    goto :goto_0

    .line 565
    :pswitch_4
    invoke-direct {p0, v0}, Lcom/android/mms/ui/ViewMessageActivity;->doAction(Lcom/android/mms/ui/AttachmentItemView;)V

    goto :goto_0

    .line 554
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public onClickLSK()Z
    .locals 1

    .prologue
    .line 542
    const/4 v0, 0x0

    return v0
.end method

.method public onClickRSK()Z
    .locals 1

    .prologue
    .line 575
    const/4 v0, 0x0

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 81
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 82
    const v0, 0x7f04005f

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ViewMessageActivity;->setContentView(I)V

    .line 84
    invoke-virtual {p0}, Lcom/android/mms/ui/ViewMessageActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 85
    const/high16 v1, -0x80000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 87
    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 88
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x2000

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 89
    invoke-virtual {p0}, Lcom/android/mms/ui/ViewMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070048

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 91
    invoke-virtual {p0}, Lcom/android/mms/ui/ViewMessageActivity;->getIntent()Landroid/content/Intent;

    .line 92
    invoke-static {}, Lcom/android/mms/ui/ComposeMessageActivity;->getSelectedItem()Lcom/android/mms/ui/MessageItem;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mMsgItem:Lcom/android/mms/ui/MessageItem;

    .line 94
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mMsgItem:Lcom/android/mms/ui/MessageItem;

    if-nez v0, :cond_0

    .line 95
    return-void

    .line 98
    :cond_0
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mInflater:Landroid/view/LayoutInflater;

    .line 100
    const v0, 0x7f0f002a

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ViewMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mTitle:Landroid/widget/TextView;

    .line 101
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mTitle:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/android/mms/ui/ViewMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a02b9

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 102
    iput-object v3, p0, Lcom/android/mms/ui/ViewMessageActivity;->mSelectedText:Ljava/lang/String;

    .line 103
    const/16 v0, 0xd

    iput v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mSelectedType:I

    .line 104
    invoke-virtual {p0}, Lcom/android/mms/ui/ViewMessageActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    .line 105
    invoke-virtual {v0}, Landroid/app/ActionBar;->hide()V

    .line 107
    invoke-direct {p0}, Lcom/android/mms/ui/ViewMessageActivity;->initCommon()V

    .line 108
    invoke-direct {p0}, Lcom/android/mms/ui/ViewMessageActivity;->initMms()V

    .line 109
    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .prologue
    .line 119
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 120
    return-void
.end method

.method public onFocusChange(Landroid/view/View;Z)V
    .locals 2

    .prologue
    .line 441
    if-eqz p2, :cond_0

    instance-of v0, p1, Lcom/android/mms/ui/AttachmentItemView;

    if-eqz v0, :cond_0

    move-object v0, p1

    .line 442
    check-cast v0, Lcom/android/mms/ui/AttachmentItemView;

    invoke-virtual {v0}, Lcom/android/mms/ui/AttachmentItemView;->getType()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ViewMessageActivity;->updateMenuBar(I)V

    .line 443
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->hasFocusFlag:Z

    .line 446
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0f015f

    if-ne v0, v1, :cond_1

    if-eqz p2, :cond_1

    .line 447
    iget v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mSelectedType:I

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ViewMessageActivity;->updateMenuBar(I)V

    .line 448
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->hasFocusFlag:Z

    .line 451
    :cond_1
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    .prologue
    .line 294
    packed-switch p1, :pswitch_data_0

    .line 315
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 296
    :pswitch_0
    invoke-virtual {p0}, Lcom/android/mms/ui/ViewMessageActivity;->finish()V

    .line 297
    const/4 v0, 0x1

    return v0

    .line 294
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    .prologue
    .line 665
    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 666
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 668
    :cond_0
    const/16 v0, 0x17

    if-ne p1, v0, :cond_1

    .line 669
    invoke-virtual {p0}, Lcom/android/mms/ui/ViewMessageActivity;->onClickCSK()Z

    move-result v0

    return v0

    .line 673
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0, p1, p2}, Landroid/widget/MenuBar;->onKeyUp(ILandroid/view/KeyEvent;)Z

    .line 674
    const/4 v0, 0x1

    return v0
.end method

.method public onOptionMenuClick(I)V
    .locals 2

    .prologue
    .line 585
    packed-switch p1, :pswitch_data_0

    .line 616
    :goto_0
    return-void

    .line 587
    :pswitch_0
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mSelectedText:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/android/mms/ui/MessageUtils;->sendEmail(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 590
    :pswitch_1
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mSelectedText:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->sendMms(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 593
    :pswitch_2
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mSelectedText:Ljava/lang/String;

    iget v1, p0, Lcom/android/mms/ui/ViewMessageActivity;->mSelectedType:I

    invoke-static {p0, v0, v1}, Lcom/android/mms/ui/MessageUtils;->createNewContact(Landroid/content/Context;Ljava/lang/String;I)V

    goto :goto_0

    .line 596
    :pswitch_3
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mSelectedText:Ljava/lang/String;

    invoke-static {v0}, Lcom/android/mms/ui/ConversationList;->createAddContactIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ViewMessageActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 599
    :pswitch_4
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mSelectedText:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/android/mms/ui/MessageUtils;->callContact(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 602
    :pswitch_5
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mSelectedText:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->sendSms(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 605
    :pswitch_6
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mSelectedText:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/android/mms/ui/MessageUtils;->loadUrl(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 585
    :pswitch_data_0
    .packed-switch 0x3e8
        :pswitch_4
        :pswitch_5
        :pswitch_2
        :pswitch_3
        :pswitch_0
        :pswitch_1
        :pswitch_6
    .end packed-switch
.end method

.method public onOptionMenuDismiss()V
    .locals 0

    .prologue
    .line 621
    return-void
.end method

.method public onOptionMenuShow()V
    .locals 0

    .prologue
    .line 581
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 1

    .prologue
    .line 267
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 289
    :goto_0
    :pswitch_0
    const/4 v0, 0x1

    return v0

    .line 278
    :pswitch_1
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mSelectedText:Ljava/lang/String;

    invoke-static {v0}, Lcom/android/mms/ui/ConversationList;->createAddContactIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ViewMessageActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 267
    nop

    :pswitch_data_0
    .packed-switch 0x3e8
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 7

    .prologue
    const v6, 0x7f0a0289

    const/16 v5, 0x3eb

    const/16 v4, 0x3ea

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 245
    invoke-super {p0, p1}, Landroid/app/Activity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    .line 247
    invoke-interface {p1}, Landroid/view/Menu;->clear()V

    .line 248
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mAttachmentView:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getFocusedChild()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 249
    return v3

    .line 251
    :cond_0
    iget v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mSelectedType:I

    const/16 v1, 0xa

    if-ne v0, v1, :cond_2

    .line 252
    const/16 v0, 0x3ec

    const v1, 0x7f0a0207

    invoke-interface {p1, v2, v0, v2, v1}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    .line 253
    const/16 v0, 0x3ed

    const v1, 0x7f0a0059

    invoke-interface {p1, v2, v0, v2, v1}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    .line 254
    invoke-interface {p1, v2, v4, v2, v6}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    .line 255
    const v0, 0x7f0a028a

    invoke-interface {p1, v2, v5, v2, v0}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    .line 262
    :cond_1
    :goto_0
    return v3

    .line 256
    :cond_2
    iget v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mSelectedType:I

    const/16 v1, 0xb

    if-ne v0, v1, :cond_1

    .line 257
    const/16 v0, 0x3e8

    const v1, 0x7f0a000d

    invoke-interface {p1, v2, v0, v2, v1}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    .line 258
    const/16 v0, 0x3e9

    const v1, 0x7f0a0093

    invoke-interface {p1, v2, v0, v2, v1}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    .line 259
    invoke-interface {p1, v2, v4, v2, v6}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    .line 260
    const v0, 0x7f0a028a

    invoke-interface {p1, v2, v5, v2, v0}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    goto :goto_0
.end method

.method protected onResume()V
    .locals 1

    .prologue
    .line 113
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 114
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0}, Landroid/widget/MenuBar;->refreshMenuBar()V

    .line 115
    return-void
.end method
