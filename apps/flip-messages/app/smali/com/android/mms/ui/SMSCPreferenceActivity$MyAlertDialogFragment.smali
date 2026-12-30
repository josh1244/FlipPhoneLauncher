.class public Lcom/android/mms/ui/SMSCPreferenceActivity$MyAlertDialogFragment;
.super Landroid/app/DialogFragment;
.source "SMSCPreferenceActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/ui/SMSCPreferenceActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MyAlertDialogFragment"
.end annotation


# instance fields
.field private mActivity:Lcom/android/mms/ui/SMSCPreferenceActivity;


# direct methods
.method static synthetic -get0(Lcom/android/mms/ui/SMSCPreferenceActivity$MyAlertDialogFragment;)Lcom/android/mms/ui/SMSCPreferenceActivity;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/SMSCPreferenceActivity$MyAlertDialogFragment;->mActivity:Lcom/android/mms/ui/SMSCPreferenceActivity;

    return-object v0
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 213
    invoke-direct {p0}, Landroid/app/DialogFragment;-><init>()V

    return-void
.end method

.method public static newInstance(Lcom/android/mms/ui/SMSCPreferenceActivity;ILjava/lang/String;)Lcom/android/mms/ui/SMSCPreferenceActivity$MyAlertDialogFragment;
    .locals 3

    .prologue
    .line 218
    new-instance v0, Lcom/android/mms/ui/SMSCPreferenceActivity$MyAlertDialogFragment;

    invoke-direct {v0}, Lcom/android/mms/ui/SMSCPreferenceActivity$MyAlertDialogFragment;-><init>()V

    .line 219
    iput-object p0, v0, Lcom/android/mms/ui/SMSCPreferenceActivity$MyAlertDialogFragment;->mActivity:Lcom/android/mms/ui/SMSCPreferenceActivity;

    .line 221
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 222
    const-string/jumbo v2, "sub"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 223
    const-string/jumbo v2, "smsc"

    invoke-virtual {v1, v2, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    invoke-virtual {v0, v1}, Lcom/android/mms/ui/SMSCPreferenceActivity$MyAlertDialogFragment;->setArguments(Landroid/os/Bundle;)V

    .line 225
    return-object v0
.end method


# virtual methods
.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 230
    invoke-virtual {p0}, Lcom/android/mms/ui/SMSCPreferenceActivity$MyAlertDialogFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const-string/jumbo v1, "sub"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 231
    invoke-virtual {p0}, Lcom/android/mms/ui/SMSCPreferenceActivity$MyAlertDialogFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    .line 232
    const-string/jumbo v2, "smsc"

    .line 231
    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 237
    iget-object v0, p0, Lcom/android/mms/ui/SMSCPreferenceActivity$MyAlertDialogFragment;->mActivity:Lcom/android/mms/ui/SMSCPreferenceActivity;

    if-nez v0, :cond_0

    .line 238
    invoke-virtual {p0}, Lcom/android/mms/ui/SMSCPreferenceActivity$MyAlertDialogFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/SMSCPreferenceActivity;

    iput-object v0, p0, Lcom/android/mms/ui/SMSCPreferenceActivity$MyAlertDialogFragment;->mActivity:Lcom/android/mms/ui/SMSCPreferenceActivity;

    .line 241
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/SMSCPreferenceActivity$MyAlertDialogFragment;->mActivity:Lcom/android/mms/ui/SMSCPreferenceActivity;

    invoke-static {v0, v2}, Lcom/android/mms/ui/SMSCPreferenceActivity;->-wrap0(Lcom/android/mms/ui/SMSCPreferenceActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 243
    new-instance v3, Landroid/app/AlertDialog$Builder;

    iget-object v4, p0, Lcom/android/mms/ui/SMSCPreferenceActivity$MyAlertDialogFragment;->mActivity:Lcom/android/mms/ui/SMSCPreferenceActivity;

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 244
    const v4, 0x1080027

    .line 243
    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 245
    const v4, 0x7f0a0197

    .line 243
    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 247
    new-instance v4, Lcom/android/mms/ui/SMSCPreferenceActivity$MyAlertDialogFragment$1;

    invoke-direct {v4, p0, v1, v2, v0}, Lcom/android/mms/ui/SMSCPreferenceActivity$MyAlertDialogFragment$1;-><init>(Lcom/android/mms/ui/SMSCPreferenceActivity$MyAlertDialogFragment;ILjava/lang/String;Ljava/lang/String;)V

    .line 246
    const v0, 0x104000a

    .line 243
    invoke-virtual {v3, v0, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 273
    const/high16 v1, 0x1040000

    .line 243
    invoke-virtual {v0, v1, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 274
    const/4 v1, 0x1

    .line 243
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    return-object v0
.end method
