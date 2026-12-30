.class Lcom/android/mms/ui/SearchConversationActivity$4;
.super Ljava/lang/Object;
.source "SearchConversationActivity.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/SearchConversationActivity;->initViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/SearchConversationActivity;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/SearchConversationActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/SearchConversationActivity$4;->this$0:Lcom/android/mms/ui/SearchConversationActivity;

    .line 229
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 233
    if-eqz p2, :cond_0

    .line 235
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity$4;->this$0:Lcom/android/mms/ui/SearchConversationActivity;

    invoke-static {v0}, Lcom/android/mms/ui/SearchConversationActivity;->-get3(Lcom/android/mms/ui/SearchConversationActivity;)Landroid/widget/MenuBar;

    move-result-object v0

    invoke-virtual {v0, v3, v3, v3, v3}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 236
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity$4;->this$0:Lcom/android/mms/ui/SearchConversationActivity;

    invoke-static {v0}, Lcom/android/mms/ui/SearchConversationActivity;->-get6(Lcom/android/mms/ui/SearchConversationActivity;)Landroid/widget/RelativeLayout;

    move-result-object v0

    const v1, 0x7f070045

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V

    .line 242
    :goto_0
    return-void

    .line 238
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity$4;->this$0:Lcom/android/mms/ui/SearchConversationActivity;

    invoke-static {v0}, Lcom/android/mms/ui/SearchConversationActivity;->-get3(Lcom/android/mms/ui/SearchConversationActivity;)Landroid/widget/MenuBar;

    move-result-object v0

    iget-object v1, p0, Lcom/android/mms/ui/SearchConversationActivity$4;->this$0:Lcom/android/mms/ui/SearchConversationActivity;

    invoke-virtual {v1}, Lcom/android/mms/ui/SearchConversationActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a0269

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v1, v3, v3}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 240
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity$4;->this$0:Lcom/android/mms/ui/SearchConversationActivity;

    invoke-static {v0}, Lcom/android/mms/ui/SearchConversationActivity;->-get6(Lcom/android/mms/ui/SearchConversationActivity;)Landroid/widget/RelativeLayout;

    move-result-object v0

    const v1, 0x7f070046

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V

    goto :goto_0
.end method
