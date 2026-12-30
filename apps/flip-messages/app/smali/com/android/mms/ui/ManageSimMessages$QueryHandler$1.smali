.class Lcom/android/mms/ui/ManageSimMessages$QueryHandler$1;
.super Lcom/android/mms/ui/OnItemDoubleClickListener;
.source "ManageSimMessages.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/ManageSimMessages$QueryHandler;->onQueryComplete(ILjava/lang/Object;Landroid/database/Cursor;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/mms/ui/ManageSimMessages$QueryHandler;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/ManageSimMessages$QueryHandler;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/ManageSimMessages$QueryHandler$1;->this$1:Lcom/android/mms/ui/ManageSimMessages$QueryHandler;

    .line 267
    invoke-direct {p0}, Lcom/android/mms/ui/OnItemDoubleClickListener;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onItemDoubleClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    .line 279
    iget-object v0, p0, Lcom/android/mms/ui/ManageSimMessages$QueryHandler$1;->this$1:Lcom/android/mms/ui/ManageSimMessages$QueryHandler;

    iget-object v0, v0, Lcom/android/mms/ui/ManageSimMessages$QueryHandler;->this$0:Lcom/android/mms/ui/ManageSimMessages;

    invoke-static {v0}, Lcom/android/mms/ui/ManageSimMessages;->-get3(Lcom/android/mms/ui/ManageSimMessages;)Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p2, :cond_0

    .line 280
    instance-of v0, p2, Lcom/android/mms/ui/MessageListItem;

    .line 279
    if-eqz v0, :cond_0

    .line 281
    check-cast p2, Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {p2}, Lcom/android/mms/ui/MessageListItem;->startSelectableCopyActivity()V

    .line 283
    :cond_0
    return-void
.end method

.method public onItemSingleClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    .line 271
    if-eqz p2, :cond_0

    instance-of v0, p2, Lcom/android/mms/ui/MessageListItem;

    if-eqz v0, :cond_0

    .line 272
    check-cast p2, Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {p2}, Lcom/android/mms/ui/MessageListItem;->onMessageListItemClick()V

    .line 274
    :cond_0
    return-void
.end method
