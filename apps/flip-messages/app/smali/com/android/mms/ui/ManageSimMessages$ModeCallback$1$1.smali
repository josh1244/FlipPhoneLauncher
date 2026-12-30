.class Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1$1;
.super Ljava/lang/Object;
.source "ManageSimMessages.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1$1;->this$2:Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1;

    .line 699
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 702
    iget-object v0, p0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1$1;->this$2:Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1;

    iget-object v0, v0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1;->this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;

    iget-object v0, v0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback;->this$0:Lcom/android/mms/ui/ManageSimMessages;

    invoke-static {v0}, Lcom/android/mms/ui/ManageSimMessages;->-get6(Lcom/android/mms/ui/ManageSimMessages;)Landroid/app/ProgressDialog;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1$1;->this$2:Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1;

    iget-object v0, v0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1;->this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;

    iget-object v0, v0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback;->this$0:Lcom/android/mms/ui/ManageSimMessages;

    invoke-static {v0}, Lcom/android/mms/ui/ManageSimMessages;->-get6(Lcom/android/mms/ui/ManageSimMessages;)Landroid/app/ProgressDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 703
    iget-object v0, p0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1$1;->this$2:Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1;

    iget-object v0, v0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1;->this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;

    iget-object v0, v0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback;->this$0:Lcom/android/mms/ui/ManageSimMessages;

    invoke-static {v0}, Lcom/android/mms/ui/ManageSimMessages;->-get6(Lcom/android/mms/ui/ManageSimMessages;)Landroid/app/ProgressDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 705
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1$1;->this$2:Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1;

    iget-object v0, v0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$1;->this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;

    iget-object v0, v0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback;->this$0:Lcom/android/mms/ui/ManageSimMessages;

    invoke-static {v0}, Lcom/android/mms/ui/ManageSimMessages;->-wrap2(Lcom/android/mms/ui/ManageSimMessages;)V

    .line 706
    return-void
.end method
