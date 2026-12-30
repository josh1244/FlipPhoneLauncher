.class Lcom/android/mms/ui/ComposeMessageActivity$96;
.super Ljava/lang/Object;
.source "ComposeMessageActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/ComposeMessageActivity;->removeAttachment()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/ComposeMessageActivity;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity$96;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    .line 9703
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 9706
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$96;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get37(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/ui/MoretAtachmentView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/ui/MoretAtachmentView;->getId()I

    move-result v0

    .line 9707
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$96;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-get37(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/ui/MoretAtachmentView;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/mms/ui/MoretAtachmentView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 9709
    if-eqz v1, :cond_1

    .line 9710
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$96;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-get37(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/ui/MoretAtachmentView;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/mms/ui/MoretAtachmentView;->removeViewAt(I)V

    .line 9711
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$96;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-get37(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/ui/MoretAtachmentView;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/android/mms/ui/MoretAtachmentView;->updateAttachCount(Z)V

    .line 9712
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$96;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-get66(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/data/WorkingMessage;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/mms/data/WorkingMessage;->removeSlide(I)V

    .line 9714
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$96;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-get66(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/data/WorkingMessage;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v1

    .line 9715
    if-nez v1, :cond_0

    .line 9716
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$96;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-get66(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/data/WorkingMessage;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/android/mms/data/WorkingMessage;->removeAttachment(Z)V

    .line 9718
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$96;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-get37(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/ui/MoretAtachmentView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/mms/ui/MoretAtachmentView;->removeAllViews()V

    .line 9719
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$96;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-get37(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/ui/MoretAtachmentView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/mms/ui/MoretAtachmentView;->setCount()V

    .line 9722
    :cond_0
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$96;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-get59(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 9723
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$96;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v1, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap66(Lcom/android/mms/ui/ComposeMessageActivity;I)V

    .line 9726
    :cond_1
    return-void
.end method
