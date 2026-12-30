.class Lcom/android/mms/ui/ComposeMessageActivity$79;
.super Ljava/lang/Object;
.source "ComposeMessageActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/ComposeMessageActivity;->createListDialogOptions()V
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
    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    .line 6174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 6178
    const/16 v0, 0x8

    if-ne p2, v0, :cond_0

    .line 6179
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v3, :cond_5

    .line 6180
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0, v2, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap20(Lcom/android/mms/ui/ComposeMessageActivity;IZ)V

    .line 6181
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get6(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/media/AudioManager;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->playSoundEffect(I)V

    .line 6182
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 6183
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->-set12(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z

    .line 6184
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-virtual {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateMenuBar()V

    .line 6185
    return v3

    .line 6187
    :cond_0
    const/16 v0, 0x9

    if-ne p2, v0, :cond_1

    .line 6188
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v3, :cond_5

    .line 6189
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0, v3, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap20(Lcom/android/mms/ui/ComposeMessageActivity;IZ)V

    .line 6190
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get6(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/media/AudioManager;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->playSoundEffect(I)V

    .line 6191
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 6192
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->-set12(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z

    .line 6193
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-virtual {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateMenuBar()V

    .line 6194
    return v3

    .line 6196
    :cond_1
    const/16 v0, 0xa

    if-ne p2, v0, :cond_2

    .line 6197
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    const/4 v1, 0x2

    invoke-static {v0, v1, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap20(Lcom/android/mms/ui/ComposeMessageActivity;IZ)V

    .line 6199
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get6(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/media/AudioManager;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->playSoundEffect(I)V

    .line 6200
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 6201
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->-set12(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z

    .line 6202
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-virtual {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateMenuBar()V

    .line 6203
    return v3

    .line 6204
    :cond_2
    const/16 v0, 0xb

    if-ne p2, v0, :cond_3

    .line 6205
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    const/4 v1, 0x3

    invoke-static {v0, v1, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap20(Lcom/android/mms/ui/ComposeMessageActivity;IZ)V

    .line 6206
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get6(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/media/AudioManager;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->playSoundEffect(I)V

    .line 6208
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 6209
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->-set12(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z

    .line 6210
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-virtual {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateMenuBar()V

    .line 6211
    return v3

    .line 6212
    :cond_3
    const/16 v0, 0x14

    if-ne p2, v0, :cond_4

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get19(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 6213
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get40(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->requestFocus()Z

    .line 6215
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get6(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/media/AudioManager;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->playSoundEffect(I)V

    .line 6216
    return v3

    .line 6217
    :cond_4
    const/16 v0, 0x13

    if-ne p2, v0, :cond_5

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get40(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 6218
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get19(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->requestFocus()Z

    .line 6219
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$79;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get6(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/media/AudioManager;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->playSoundEffect(I)V

    .line 6221
    return v3

    .line 6224
    :cond_5
    return v2
.end method
