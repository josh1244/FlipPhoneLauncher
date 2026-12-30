.class Lcom/android/mms/ui/ManageSimMessages$ModeCallback$2;
.super Ljava/lang/Object;
.source "ManageSimMessages.java"

# interfaces
.implements Lcom/android/mms/ui/PopupList$OnPopupItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/ManageSimMessages$ModeCallback;->onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/ManageSimMessages$ModeCallback;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$2;->this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;

    .line 775
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onPopupItemClick(I)Z
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 778
    if-ne p1, v2, :cond_0

    .line 779
    iget-object v0, p0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$2;->this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;

    iget-object v1, p0, Lcom/android/mms/ui/ManageSimMessages$ModeCallback$2;->this$1:Lcom/android/mms/ui/ManageSimMessages$ModeCallback;

    invoke-static {v1}, Lcom/android/mms/ui/ManageSimMessages$ModeCallback;->-get0(Lcom/android/mms/ui/ManageSimMessages$ModeCallback;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/ManageSimMessages$ModeCallback;->checkAll(Z)V

    .line 781
    :cond_0
    return v2
.end method
