.class Lcom/android/mms/ui/ComposeMessageActivity$87;
.super Ljava/lang/Object;
.source "ComposeMessageActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/ComposeMessageActivity;->alertDialog(Ljava/lang/String;Lcom/android/mms/ui/MessageItem;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/ComposeMessageActivity;

.field final synthetic val$messageItem:Lcom/android/mms/ui/MessageItem;

.field final synthetic val$runnable:Ljava/lang/Runnable;

.field final synthetic val$type:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/String;Lcom/android/mms/ui/MessageItem;Ljava/lang/Runnable;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity$87;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iput-object p2, p0, Lcom/android/mms/ui/ComposeMessageActivity$87;->val$type:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/mms/ui/ComposeMessageActivity$87;->val$messageItem:Lcom/android/mms/ui/MessageItem;

    iput-object p4, p0, Lcom/android/mms/ui/ComposeMessageActivity$87;->val$runnable:Ljava/lang/Runnable;

    .line 6822
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 5

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 6825
    const/4 v0, 0x4

    if-ne p2, v0, :cond_0

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v4, :cond_0

    .line 6826
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 6828
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0}, Landroid/widget/MenuBar;->refreshMenuBar()V

    .line 6829
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$87;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->-set16(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z

    .line 6830
    return v4

    .line 6833
    :cond_0
    const/16 v0, 0x17

    if-ne p2, v0, :cond_4

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_4

    .line 6834
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$87;->val$type:Ljava/lang/String;

    const-string/jumbo v1, "dialog_invalid"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 6836
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-lez v0, :cond_1

    .line 6837
    return v3

    .line 6839
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$87;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->-set16(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z

    .line 6841
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$87;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap8(Lcom/android/mms/ui/ComposeMessageActivity;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 6842
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$87;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get41(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/ui/RecipientsEditor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/ui/RecipientsEditor;->requestFocus()Z

    .line 6844
    :cond_2
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 6845
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0}, Landroid/widget/MenuBar;->refreshMenuBar()V

    .line 6901
    :cond_3
    return v3

    .line 6850
    :cond_4
    if-ne p2, v4, :cond_8

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v4, :cond_8

    .line 6851
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$87;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->-set16(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z

    .line 6852
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$87;->val$type:Ljava/lang/String;

    const-string/jumbo v1, "invalid_recipient"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 6854
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 6855
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0}, Landroid/widget/MenuBar;->refreshMenuBar()V

    .line 6872
    :goto_0
    return v4

    .line 6852
    :cond_5
    const-string/jumbo v1, "dialog_invalid"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 6858
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$87;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap8(Lcom/android/mms/ui/ComposeMessageActivity;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 6859
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$87;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get41(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/ui/RecipientsEditor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/ui/RecipientsEditor;->requestFocus()Z

    .line 6861
    :cond_6
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 6862
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0}, Landroid/widget/MenuBar;->refreshMenuBar()V

    goto :goto_0

    .line 6865
    :cond_7
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 6866
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$87;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->-set16(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z

    .line 6867
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0}, Landroid/widget/MenuBar;->refreshMenuBar()V

    goto :goto_0

    .line 6873
    :cond_8
    const/4 v0, 0x2

    if-ne p2, v0, :cond_3

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v4, :cond_3

    .line 6875
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$87;->val$type:Ljava/lang/String;

    const-string/jumbo v1, "dialog_remove"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 6877
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$87;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$87;->val$messageItem:Lcom/android/mms/ui/MessageItem;

    invoke-static {v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap45(Lcom/android/mms/ui/ComposeMessageActivity;Lcom/android/mms/ui/MessageItem;)V

    .line 6895
    :cond_9
    :goto_1
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 6896
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0}, Landroid/widget/MenuBar;->refreshMenuBar()V

    .line 6898
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$87;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->-set16(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z

    .line 6899
    return v4

    .line 6875
    :cond_a
    const-string/jumbo v1, "dialog_limit"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 6882
    const/4 v0, 0x3

    .line 6880
    invoke-static {v0}, Lcom/android/mms/model/ContentRestrictionFactory;->initContentRestriction(I)V

    .line 6883
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$87;->val$runnable:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_1

    .line 6875
    :cond_b
    const-string/jumbo v1, "invalid_recipient"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 6887
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$SendIgnoreInvalidRecipientListener;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$87;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-direct {v0, v1, v3}, Lcom/android/mms/ui/ComposeMessageActivity$SendIgnoreInvalidRecipientListener;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;I)V

    .line 6888
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$87;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-get44(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/app/AlertDialog;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lcom/android/mms/ui/ComposeMessageActivity$SendIgnoreInvalidRecipientListener;->onClick(Landroid/content/DialogInterface;I)V

    goto :goto_1
.end method
