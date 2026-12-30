.class Lcom/android/mms/ui/ComposeMessageActivity$34;
.super Ljava/lang/Object;
.source "ComposeMessageActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/ComposeMessageActivity;->showMobileDataDisabledDialog(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/ComposeMessageActivity;

.field final synthetic val$subscription:I


# direct methods
.method constructor <init>(Lcom/android/mms/ui/ComposeMessageActivity;I)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity$34;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iput p2, p0, Lcom/android/mms/ui/ComposeMessageActivity$34;->val$subscription:I

    .line 1675
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 1679
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->getPhoneCount()I

    move-result v0

    if-le v0, v2, :cond_0

    .line 1680
    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$34;->val$subscription:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 1681
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$34;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iget v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$34;->val$subscription:I

    invoke-static {v0, v2, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap51(Lcom/android/mms/ui/ComposeMessageActivity;ZI)V

    .line 1685
    :goto_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1686
    return-void

    .line 1683
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$34;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap50(Lcom/android/mms/ui/ComposeMessageActivity;Z)V

    goto :goto_0
.end method
