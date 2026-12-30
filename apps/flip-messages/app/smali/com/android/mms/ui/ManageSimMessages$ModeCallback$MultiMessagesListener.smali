.class Lcom/android/mms/ui/ManageSimMessages$ModeCallback$MultiMessagesListener;
.super Ljava/lang/Object;
.source "ManageSimMessages.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/ui/ManageSimMessages$ModeCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MultiMessagesListener"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;


# direct methods
.method private constructor <init>(Lcom/android/mms/ui/ManageSimMessages$ModeCallback;)V
    .locals 0

    .prologue
    .line 676
    iput-object p1, p0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$MultiMessagesListener;->this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/mms/ui/ManageSimMessages$ModeCallback;Lcom/android/mms/ui/ManageSimMessages$ModeCallback$MultiMessagesListener;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$MultiMessagesListener;-><init>(Lcom/android/mms/ui/ManageSimMessages$ModeCallback;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .prologue
    .line 678
    iget-object v0, p0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$MultiMessagesListener;->this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;

    iget-object v0, v0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback;->this$0:Lcom/android/mms/ui/ManageSimMessages;

    invoke-static {v0}, Lcom/android/mms/ui/ManageSimMessages;->-get6(Lcom/android/mms/ui/ManageSimMessages;)Landroid/app/ProgressDialog;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$MultiMessagesListener;->this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;

    iget-object v0, v0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback;->this$0:Lcom/android/mms/ui/ManageSimMessages;

    invoke-static {v0}, Lcom/android/mms/ui/ManageSimMessages;->-get6(Lcom/android/mms/ui/ManageSimMessages;)Landroid/app/ProgressDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 679
    iget-object v0, p0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$MultiMessagesListener;->this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;

    iget-object v0, v0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback;->this$0:Lcom/android/mms/ui/ManageSimMessages;

    invoke-static {v0}, Lcom/android/mms/ui/ManageSimMessages;->-get6(Lcom/android/mms/ui/ManageSimMessages;)Landroid/app/ProgressDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 681
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$MultiMessagesListener;->this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;

    invoke-static {v0}, Lcom/android/mms/ui/ManageSimMessages$ModeCallback;->-wrap0(Lcom/android/mms/ui/ManageSimMessages$ModeCallback;)V

    .line 682
    return-void
.end method
