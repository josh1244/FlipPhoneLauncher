.class public Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;
.super Landroid/app/DialogFragment;
.source "SmsPreferenceActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/ui/SmsPreferenceActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MyAlertDialogFragment"
.end annotation


# instance fields
.field private mActivity:Lcom/android/mms/ui/SmsPreferenceActivity;


# direct methods
.method static synthetic -get0(Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;)Lcom/android/mms/ui/SmsPreferenceActivity;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;->mActivity:Lcom/android/mms/ui/SmsPreferenceActivity;

    return-object v0
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 636
    invoke-direct {p0}, Landroid/app/DialogFragment;-><init>()V

    return-void
.end method

.method public static newInstance(Lcom/android/mms/ui/SmsPreferenceActivity;ILjava/lang/String;)Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;
    .locals 3

    .prologue
    .line 641
    new-instance v0, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;

    invoke-direct {v0}, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;-><init>()V

    .line 642
    iput-object p0, v0, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;->mActivity:Lcom/android/mms/ui/SmsPreferenceActivity;

    .line 644
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 645
    const-string/jumbo v2, "sub"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 646
    const-string/jumbo v2, "smsc"

    invoke-virtual {v1, v2, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 647
    invoke-virtual {v0, v1}, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;->setArguments(Landroid/os/Bundle;)V

    .line 648
    return-object v0
.end method


# virtual methods
.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 653
    invoke-virtual {p0}, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const-string/jumbo v1, "sub"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 654
    invoke-virtual {p0}, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    .line 655
    const-string/jumbo v2, "smsc"

    .line 654
    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 660
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;->mActivity:Lcom/android/mms/ui/SmsPreferenceActivity;

    if-nez v0, :cond_0

    .line 661
    invoke-virtual {p0}, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/SmsPreferenceActivity;

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;->mActivity:Lcom/android/mms/ui/SmsPreferenceActivity;

    .line 664
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;->mActivity:Lcom/android/mms/ui/SmsPreferenceActivity;

    invoke-static {v0, v2}, Lcom/android/mms/ui/SmsPreferenceActivity;->-wrap0(Lcom/android/mms/ui/SmsPreferenceActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 666
    new-instance v3, Landroid/app/AlertDialog$Builder;

    iget-object v4, p0, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;->mActivity:Lcom/android/mms/ui/SmsPreferenceActivity;

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 667
    const v4, 0x1080027

    .line 666
    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 668
    const v4, 0x7f0a0197

    .line 666
    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 670
    new-instance v4, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment$1;

    invoke-direct {v4, p0, v1, v2, v0}, Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment$1;-><init>(Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;ILjava/lang/String;Ljava/lang/String;)V

    .line 669
    const v0, 0x104000a

    .line 666
    invoke-virtual {v3, v0, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 696
    const/high16 v1, 0x1040000

    .line 666
    invoke-virtual {v0, v1, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 697
    const/4 v1, 0x1

    .line 666
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    return-object v0
.end method
