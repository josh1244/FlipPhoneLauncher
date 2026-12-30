.class Lcom/android/mms/ui/ComposeMessageActivity$58;
.super Ljava/lang/Object;
.source "ComposeMessageActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/ComposeMessageActivity;->processPickResult(Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/ComposeMessageActivity;

.field final synthetic val$data:Landroid/content/Intent;

.field final synthetic val$recipientLimit:I


# direct methods
.method constructor <init>(Lcom/android/mms/ui/ComposeMessageActivity;ILandroid/content/Intent;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity$58;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iput p2, p0, Lcom/android/mms/ui/ComposeMessageActivity$58;->val$recipientLimit:I

    iput-object p3, p0, Lcom/android/mms/ui/ComposeMessageActivity$58;->val$data:Landroid/content/Intent;

    .line 5040
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .prologue
    .line 5046
    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$58;->val$recipientLimit:I

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$58;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-get18(Lcom/android/mms/ui/ComposeMessageActivity;)I

    move-result v1

    sub-int/2addr v0, v1

    .line 5047
    if-gtz v0, :cond_0

    .line 5048
    return-void

    .line 5050
    :cond_0
    const/4 v1, 0x1

    if-lt v0, v1, :cond_1

    .line 5052
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$58;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$58;->val$data:Landroid/content/Intent;

    invoke-static {v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap38(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/content/Intent;)V

    .line 5060
    :cond_1
    return-void
.end method
