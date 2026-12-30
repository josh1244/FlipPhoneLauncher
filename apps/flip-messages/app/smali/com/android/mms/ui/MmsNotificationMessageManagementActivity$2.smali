.class Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$2;
.super Landroid/content/BroadcastReceiver;
.source "MmsNotificationMessageManagementActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->onStart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$2;->this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;

    .line 88
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .prologue
    .line 92
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$2;->this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;

    invoke-virtual {v0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a0281

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 93
    iget-object v1, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$2;->this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;

    invoke-static {v1}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->-get3(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;)Landroid/widget/Toast;

    move-result-object v1

    if-nez v1, :cond_0

    .line 94
    iget-object v1, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$2;->this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;

    const/4 v2, 0x0

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->-set1(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;Landroid/widget/Toast;)Landroid/widget/Toast;

    .line 98
    :goto_0
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$2;->this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->-get3(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 100
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$2;->this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->-wrap0(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;)V

    .line 101
    return-void

    .line 96
    :cond_0
    iget-object v1, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$2;->this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;

    invoke-static {v1}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->-get3(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method
