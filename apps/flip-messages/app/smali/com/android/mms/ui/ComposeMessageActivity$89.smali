.class Lcom/android/mms/ui/ComposeMessageActivity$89;
.super Lcom/android/mms/ui/OnItemDoubleClickListener;
.source "ComposeMessageActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/ComposeMessageActivity;->initMessageList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/ComposeMessageActivity;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity$89;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    .line 7098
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
    .line 7108
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$89;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get25(Lcom/android/mms/ui/ComposeMessageActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p2, :cond_0

    instance-of v0, p2, Lcom/android/mms/ui/MessageListItem;

    .line 7111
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
    .line 7101
    if-eqz p2, :cond_0

    instance-of v0, p2, Lcom/android/mms/ui/MessageListItem;

    if-eqz v0, :cond_0

    .line 7102
    check-cast p2, Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {p2}, Lcom/android/mms/ui/MessageListItem;->onMessageListItemClick()V

    .line 7104
    :cond_0
    return-void
.end method
