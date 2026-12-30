.class Lcom/android/mms/ui/MailBoxMessageContent$1;
.super Landroid/os/Handler;
.source "MailBoxMessageContent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/ui/MailBoxMessageContent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/MailBoxMessageContent;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/MailBoxMessageContent;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/MailBoxMessageContent$1;->this$0:Lcom/android/mms/ui/MailBoxMessageContent;

    .line 548
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 551
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 575
    :goto_0
    return-void

    .line 553
    :pswitch_0
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent$1;->this$0:Lcom/android/mms/ui/MailBoxMessageContent;

    invoke-static {v0}, Lcom/android/mms/ui/MailBoxMessageContent;->-wrap2(Lcom/android/mms/ui/MailBoxMessageContent;)V

    goto :goto_0

    .line 556
    :pswitch_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 557
    iget-object v1, p0, Lcom/android/mms/ui/MailBoxMessageContent$1;->this$0:Lcom/android/mms/ui/MailBoxMessageContent;

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 561
    :pswitch_2
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 562
    if-lez v0, :cond_0

    .line 563
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent$1;->this$0:Lcom/android/mms/ui/MailBoxMessageContent;

    .line 564
    const v1, 0x7f0a01c6

    .line 563
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 571
    :goto_1
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent$1;->this$0:Lcom/android/mms/ui/MailBoxMessageContent;

    invoke-virtual {v0}, Lcom/android/mms/ui/MailBoxMessageContent;->finish()V

    goto :goto_0

    .line 567
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/MailBoxMessageContent$1;->this$0:Lcom/android/mms/ui/MailBoxMessageContent;

    .line 568
    const v1, 0x7f0a01c7

    .line 567
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 551
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
