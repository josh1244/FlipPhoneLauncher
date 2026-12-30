.class Lcom/android/mms/ui/SearchConversationActivity$1;
.super Ljava/lang/Object;
.source "SearchConversationActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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
    iput-object p1, p0, Lcom/android/mms/ui/SearchConversationActivity$1;->this$0:Lcom/android/mms/ui/SearchConversationActivity;

    .line 175
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 178
    check-cast p1, Lcom/android/mms/ui/ConversationListItem;

    .line 179
    iget-object v0, p0, Lcom/android/mms/ui/SearchConversationActivity$1;->this$0:Lcom/android/mms/ui/SearchConversationActivity;

    invoke-static {v0, p1}, Lcom/android/mms/ui/SearchConversationActivity;->-wrap0(Lcom/android/mms/ui/SearchConversationActivity;Lcom/android/mms/ui/ConversationListItem;)V

    .line 180
    return-void
.end method
