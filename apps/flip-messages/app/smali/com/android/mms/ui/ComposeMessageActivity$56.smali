.class Lcom/android/mms/ui/ComposeMessageActivity$56;
.super Ljava/lang/Object;
.source "ComposeMessageActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/ComposeMessageActivity;->showAttachmentSelector(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/ComposeMessageActivity;

.field final synthetic val$replace:Z


# direct methods
.method constructor <init>(Lcom/android/mms/ui/ComposeMessageActivity;Z)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity$56;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iput-boolean p2, p0, Lcom/android/mms/ui/ComposeMessageActivity$56;->val$replace:Z

    .line 4693
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 3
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
    .line 4696
    if-eqz p2, :cond_1

    .line 4697
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$56;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$56;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get15(Lcom/android/mms/ui/ComposeMessageActivity;)I

    move-result v0

    if-lez v0, :cond_2

    add-int/lit8 v0, p3, 0x6

    .line 4698
    :goto_0
    iget-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity$56;->val$replace:Z

    .line 4697
    invoke-static {v1, v0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap22(Lcom/android/mms/ui/ComposeMessageActivity;IZ)V

    .line 4699
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$56;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get29(Lcom/android/mms/ui/ComposeMessageActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4700
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$56;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$56;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-get15(Lcom/android/mms/ui/ComposeMessageActivity;)I

    move-result v1

    if-lez v1, :cond_3

    .line 4701
    :goto_1
    iget-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity$56;->val$replace:Z

    .line 4700
    invoke-static {v0, p3, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap22(Lcom/android/mms/ui/ComposeMessageActivity;IZ)V

    .line 4703
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$56;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-get4(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 4705
    :cond_1
    return-void

    :cond_2
    move v0, p3

    .line 4698
    goto :goto_0

    .line 4701
    :cond_3
    add-int/lit8 p3, p3, 0x6

    goto :goto_1
.end method
