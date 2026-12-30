.class Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment$1;
.super Ljava/lang/Object;
.source "SmsPreferenceActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;

.field final synthetic val$actualSMSC:Ljava/lang/String;

.field final synthetic val$displayedSMSC:Ljava/lang/String;

.field final synthetic val$sub:I


# direct methods
.method constructor <init>(Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment$1;->this$1:Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;

    iput p2, p0, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment$1;->val$sub:I

    iput-object p3, p0, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment$1;->val$displayedSMSC:Ljava/lang/String;

    iput-object p4, p0, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment$1;->val$actualSMSC:Ljava/lang/String;

    .line 670
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .prologue
    .line 673
    invoke-static {}, Lcom/android/mms/ui/SmsPreferenceActivity;->-get0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "set SMSC from sub= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment$1;->val$sub:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 674
    const-string/jumbo v2, " SMSC= "

    .line 673
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 674
    iget-object v2, p0, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment$1;->val$displayedSMSC:Ljava/lang/String;

    .line 673
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 675
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 676
    const-string/jumbo v1, "slot"

    .line 677
    iget v2, p0, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment$1;->val$sub:I

    .line 676
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 678
    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment$1;->this$1:Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;

    invoke-virtual {v1}, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 679
    const v2, 0x7f08002d

    .line 678
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 680
    invoke-static {}, Lcom/android/mms/ui/SmsPreferenceActivity;->-get1()Lcom/android/mms/ui/SmsPreferenceActivity$SmscHandler;

    move-result-object v1

    .line 681
    const/4 v2, 0x2

    .line 680
    invoke-virtual {v1, v2}, Lcom/android/mms/ui/SmsPreferenceActivity$SmscHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 682
    iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 683
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment$1;->this$1:Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;

    invoke-static {v0}, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;->-get0(Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;)Lcom/android/mms/ui/SmsPreferenceActivity;

    move-result-object v0

    iget v2, p0, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment$1;->val$sub:I

    .line 684
    iget-object v3, p0, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment$1;->val$displayedSMSC:Ljava/lang/String;

    .line 683
    invoke-static {v0, v2, v3, v1}, Lcom/android/mms/ui/SmsPreferenceActivity;->-wrap1(Landroid/content/Context;ILjava/lang/String;Landroid/os/Message;)V

    .line 695
    :goto_0
    return-void

    .line 686
    :cond_0
    invoke-static {}, Lcom/android/mms/ui/SmsPreferenceActivity;->-get1()Lcom/android/mms/ui/SmsPreferenceActivity$SmscHandler;

    move-result-object v1

    .line 687
    const/4 v2, 0x0

    .line 686
    invoke-virtual {v1, v2}, Lcom/android/mms/ui/SmsPreferenceActivity$SmscHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 689
    const-string/jumbo v2, "smsc"

    .line 690
    iget-object v3, p0, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment$1;->val$actualSMSC:Ljava/lang/String;

    .line 688
    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 691
    iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 692
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment$1;->this$1:Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;

    invoke-static {v0}, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;->-get0(Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;)Lcom/android/mms/ui/SmsPreferenceActivity;

    move-result-object v0

    .line 693
    iget v2, p0, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment$1;->val$sub:I

    iget-object v3, p0, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment$1;->val$actualSMSC:Ljava/lang/String;

    .line 692
    invoke-static {v0, v2, v3, v1}, Lcom/android/mms/ui/MessageUtils;->setSmscForSub(Landroid/content/Context;ILjava/lang/String;Landroid/os/Message;)V

    goto :goto_0
.end method
