.class Lcom/android/mms/ui/ComposeMessageActivity$75;
.super Ljava/lang/Object;
.source "ComposeMessageActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/ComposeMessageActivity;->addAudio(Landroid/net/Uri;ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/ComposeMessageActivity;

.field final synthetic val$runnable:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/Runnable;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity$75;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iput-object p2, p0, Lcom/android/mms/ui/ComposeMessageActivity$75;->val$runnable:Ljava/lang/Runnable;

    .line 5547
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 5552
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$75;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    const-string/jumbo v1, "dialog_limit"

    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity$75;->val$runnable:Ljava/lang/Runnable;

    const/4 v3, 0x0

    invoke-static {v0, v1, v3, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap27(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/String;Lcom/android/mms/ui/MessageItem;Ljava/lang/Runnable;)V

    .line 5554
    return-void
.end method
