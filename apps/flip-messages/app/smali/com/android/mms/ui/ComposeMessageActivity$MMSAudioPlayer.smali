.class Lcom/android/mms/ui/ComposeMessageActivity$MMSAudioPlayer;
.super Ljava/lang/Object;
.source "ComposeMessageActivity.java"

# interfaces
.implements Lcom/android/mms/ui/ComposeMessageActivity$IMMSAudioPlayer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/ui/ComposeMessageActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MMSAudioPlayer"
.end annotation


# instance fields
.field private mColor:I

.field private mPlayPause:Landroid/widget/ImageView;

.field private mPlayPauseDrawable:Landroid/graphics/drawable/Drawable;

.field final synthetic this$0:Lcom/android/mms/ui/ComposeMessageActivity;


# direct methods
.method private constructor <init>(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    .prologue
    .line 9314
    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity$MMSAudioPlayer;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/mms/ui/ComposeMessageActivity;Lcom/android/mms/ui/ComposeMessageActivity$MMSAudioPlayer;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity$MMSAudioPlayer;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    return-void
.end method


# virtual methods
.method public pause()V
    .locals 2

    .prologue
    .line 9364
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$MMSAudioPlayer;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get33(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    .line 9365
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$MMSAudioPlayer;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-virtual {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f02000a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$MMSAudioPlayer;->mPlayPauseDrawable:Landroid/graphics/drawable/Drawable;

    .line 9366
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$MMSAudioPlayer;->mPlayPauseDrawable:Landroid/graphics/drawable/Drawable;

    iget v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$MMSAudioPlayer;->mColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 9367
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$MMSAudioPlayer;->mPlayPause:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$MMSAudioPlayer;->mPlayPauseDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 9368
    return-void
.end method

.method public releaseMediaPlayer()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 9405
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$MMSAudioPlayer;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get33(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/media/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 9406
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$MMSAudioPlayer;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get33(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    .line 9407
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$MMSAudioPlayer;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-set19(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/media/MediaPlayer;)Landroid/media/MediaPlayer;

    .line 9408
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$MMSAudioPlayer;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-set20(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z

    .line 9410
    :cond_0
    return-void
.end method
