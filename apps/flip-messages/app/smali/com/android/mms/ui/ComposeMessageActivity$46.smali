.class Lcom/android/mms/ui/ComposeMessageActivity$46;
.super Ljava/lang/Object;
.source "ComposeMessageActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/ComposeMessageActivity;->createImageDialogOptions(Z)V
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
    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity$46;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    .line 3683
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 3

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 3687
    const/16 v0, 0x8

    if-ne p2, v0, :cond_0

    .line 3688
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$46;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0, v1, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap17(Lcom/android/mms/ui/ComposeMessageActivity;IZ)V

    .line 3690
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$46;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get6(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/media/AudioManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->playSoundEffect(I)V

    .line 3691
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 3692
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$46;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-set12(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z

    .line 3693
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$46;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-virtual {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateMenuBar()V

    .line 3694
    return v2

    .line 3695
    :cond_0
    const/16 v0, 0x9

    if-ne p2, v0, :cond_1

    .line 3696
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$46;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0, v2, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap17(Lcom/android/mms/ui/ComposeMessageActivity;IZ)V

    .line 3697
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$46;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get6(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/media/AudioManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->playSoundEffect(I)V

    .line 3699
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 3700
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$46;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-set12(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z

    .line 3701
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$46;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-virtual {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateMenuBar()V

    .line 3702
    return v2

    .line 3703
    :cond_1
    const/16 v0, 0x14

    if-ne p2, v0, :cond_2

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$46;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get62(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 3704
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$46;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get40(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->requestFocus()Z

    .line 3706
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$46;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get6(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/media/AudioManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->playSoundEffect(I)V

    .line 3707
    return v2

    .line 3708
    :cond_2
    const/16 v0, 0x13

    if-ne p2, v0, :cond_3

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$46;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get40(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 3709
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$46;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get62(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->requestFocus()Z

    .line 3710
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$46;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get6(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/media/AudioManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->playSoundEffect(I)V

    .line 3712
    return v2

    .line 3715
    :cond_3
    return v1
.end method
