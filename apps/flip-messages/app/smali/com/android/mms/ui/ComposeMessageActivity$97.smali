.class Lcom/android/mms/ui/ComposeMessageActivity$97;
.super Ljava/lang/Object;
.source "ComposeMessageActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/ComposeMessageActivity;->addAttachmentView(Ljava/lang/String;Landroid/net/Uri;ZII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/ComposeMessageActivity;

.field final synthetic val$attachSize:I

.field final synthetic val$fileType:Ljava/lang/String;

.field final synthetic val$fromDraft:Z

.field final synthetic val$slideid:I

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/ComposeMessageActivity;ZLjava/lang/String;Landroid/net/Uri;II)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iput-boolean p2, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->val$fromDraft:Z

    iput-object p3, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->val$fileType:Ljava/lang/String;

    iput-object p4, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->val$uri:Landroid/net/Uri;

    iput p5, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->val$slideid:I

    iput p6, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->val$attachSize:I

    .line 9733
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    const/4 v0, 0x0

    .line 9736
    iget-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->val$fromDraft:Z

    if-eqz v1, :cond_1

    .line 9737
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-get5(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/RelativeLayout;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 9738
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-get37(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/ui/MoretAtachmentView;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/mms/ui/MoretAtachmentView;->setVisibility(I)V

    .line 9739
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get37(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/ui/MoretAtachmentView;

    move-result-object v0

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->val$fileType:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->val$uri:Landroid/net/Uri;

    iget v3, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->val$slideid:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/mms/ui/MoretAtachmentView;->addView(Ljava/lang/String;Landroid/net/Uri;I)V

    .line 9740
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iget v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->val$attachSize:I

    invoke-static {v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap65(Lcom/android/mms/ui/ComposeMessageActivity;I)V

    .line 9741
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iget v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->val$slideid:I

    invoke-static {v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap52(Lcom/android/mms/ui/ComposeMessageActivity;I)V

    .line 9770
    :cond_0
    :goto_0
    return-void

    .line 9742
    :cond_1
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-get66(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/data/WorkingMessage;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-get66(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/data/WorkingMessage;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 9743
    iget v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->val$slideid:I

    add-int/lit8 v1, v1, -0x1

    .line 9744
    const-string/jumbo v2, "Mms"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "addAttachmentView slideNum = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 9745
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v2}, Lcom/android/mms/ui/ComposeMessageActivity;->-get5(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/RelativeLayout;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 9746
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v2}, Lcom/android/mms/ui/ComposeMessageActivity;->-get37(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/ui/MoretAtachmentView;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/android/mms/ui/MoretAtachmentView;->setVisibility(I)V

    .line 9747
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v2}, Lcom/android/mms/ui/ComposeMessageActivity;->-get37(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/ui/MoretAtachmentView;

    move-result-object v2

    iget-object v3, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->val$fileType:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->val$uri:Landroid/net/Uri;

    invoke-virtual {v2, v3, v4, v1}, Lcom/android/mms/ui/MoretAtachmentView;->addView(Ljava/lang/String;Landroid/net/Uri;I)V

    .line 9748
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v2}, Lcom/android/mms/ui/ComposeMessageActivity;->-get66(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/data/WorkingMessage;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/mms/model/SlideshowModel;->get(I)Lcom/android/mms/model/SlideModel;

    move-result-object v2

    .line 9750
    invoke-virtual {v2}, Lcom/android/mms/model/SlideModel;->hasAudio()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 9751
    invoke-virtual {v2}, Lcom/android/mms/model/SlideModel;->getAudio()Lcom/android/mms/model/AudioModel;

    move-result-object v0

    .line 9752
    invoke-virtual {v0}, Lcom/android/mms/model/AudioModel;->getMediaSize()I

    move-result v0

    .line 9754
    :cond_2
    invoke-virtual {v2}, Lcom/android/mms/model/SlideModel;->hasImage()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 9755
    invoke-virtual {v2}, Lcom/android/mms/model/SlideModel;->getImage()Lcom/android/mms/model/ImageModel;

    move-result-object v0

    .line 9756
    invoke-virtual {v0}, Lcom/android/mms/model/ImageModel;->getMediaSize()I

    move-result v0

    .line 9758
    :cond_3
    invoke-virtual {v2}, Lcom/android/mms/model/SlideModel;->hasVideo()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 9759
    invoke-virtual {v2}, Lcom/android/mms/model/SlideModel;->getVideo()Lcom/android/mms/model/VideoModel;

    move-result-object v0

    .line 9760
    invoke-virtual {v0}, Lcom/android/mms/model/VideoModel;->getMediaSize()I

    move-result v0

    .line 9762
    :cond_4
    invoke-virtual {v2}, Lcom/android/mms/model/SlideModel;->hasVcard()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 9763
    invoke-virtual {v2}, Lcom/android/mms/model/SlideModel;->getVcard()Lcom/android/mms/model/VcardModel;

    move-result-object v0

    .line 9764
    invoke-virtual {v0}, Lcom/android/mms/model/VcardModel;->getMediaSize()I

    move-result v0

    .line 9766
    :cond_5
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v2, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap65(Lcom/android/mms/ui/ComposeMessageActivity;I)V

    .line 9767
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$97;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap52(Lcom/android/mms/ui/ComposeMessageActivity;I)V

    goto/16 :goto_0
.end method
