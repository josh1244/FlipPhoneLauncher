.class Lcom/android/mms/ui/ComposeMessageActivity$31;
.super Ljava/lang/Object;
.source "ComposeMessageActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/ComposeMessageActivity;->launchMsimDialog(ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/ComposeMessageActivity;

.field final synthetic val$bCheckEcmMode:Z

.field final synthetic val$isMms:Z

.field final synthetic val$phoneId:I


# direct methods
.method constructor <init>(Lcom/android/mms/ui/ComposeMessageActivity;IZZ)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity$31;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iput p2, p0, Lcom/android/mms/ui/ComposeMessageActivity$31;->val$phoneId:I

    iput-boolean p3, p0, Lcom/android/mms/ui/ComposeMessageActivity$31;->val$isMms:Z

    iput-boolean p4, p0, Lcom/android/mms/ui/ComposeMessageActivity$31;->val$bCheckEcmMode:Z

    .line 1381
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .prologue
    .line 1383
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$31;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap32(Lcom/android/mms/ui/ComposeMessageActivity;)V

    .line 1384
    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$31;->val$phoneId:I

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->getSubId(I)[I

    move-result-object v0

    const/4 v1, 0x0

    aget v0, v0, v1

    .line 1385
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "LaunchMsimDialog: subscription selected "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/mms/LogTag;->debugD(Ljava/lang/String;)V

    .line 1386
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$31;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-virtual {v1}, Lcom/android/mms/ui/ComposeMessageActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/telephony/SubscriptionManager;->isActiveSubId(I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1388
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$31;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    .line 1389
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$31;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    const v2, 0x7f0a025d

    invoke-virtual {v1, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 1390
    const/4 v2, 0x1

    .line 1388
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1396
    :goto_0
    return-void

    .line 1391
    :cond_0
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$31;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iget-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity$31;->val$isMms:Z

    invoke-static {v1, v2, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap6(Lcom/android/mms/ui/ComposeMessageActivity;ZI)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1392
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$31;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v1, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap58(Lcom/android/mms/ui/ComposeMessageActivity;I)V

    goto :goto_0

    .line 1394
    :cond_1
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$31;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iget-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity$31;->val$bCheckEcmMode:Z

    invoke-static {v1, v2, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap51(Lcom/android/mms/ui/ComposeMessageActivity;ZI)V

    goto :goto_0
.end method
