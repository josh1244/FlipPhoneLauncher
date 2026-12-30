.class public Lcom/android/mms/ui/ConversationListRecylerAdapter$ConversationListViewHolder;
.super Landroid/support/v7/widget/RecyclerView$ViewHolder;
.source "ConversationListRecylerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/ui/ConversationListRecylerAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ConversationListViewHolder"
.end annotation


# instance fields
.field final mView:Lcom/android/mms/ui/ConversationListItem;


# direct methods
.method public constructor <init>(Lcom/android/mms/ui/ConversationListItem;Landroid/content/Context;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V
    .locals 2

    .prologue
    .line 92
    invoke-direct {p0, p1}, Landroid/support/v7/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 93
    iput-object p1, p0, Lcom/android/mms/ui/ConversationListRecylerAdapter$ConversationListViewHolder;->mView:Lcom/android/mms/ui/ConversationListItem;

    .line 94
    iget-object v0, p0, Lcom/android/mms/ui/ConversationListRecylerAdapter$ConversationListViewHolder;->mView:Lcom/android/mms/ui/ConversationListItem;

    invoke-virtual {v0, p3}, Lcom/android/mms/ui/ConversationListItem;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 95
    iget-object v0, p0, Lcom/android/mms/ui/ConversationListRecylerAdapter$ConversationListViewHolder;->mView:Lcom/android/mms/ui/ConversationListItem;

    invoke-virtual {v0, p4}, Lcom/android/mms/ui/ConversationListItem;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 96
    iget-object v0, p0, Lcom/android/mms/ui/ConversationListRecylerAdapter$ConversationListViewHolder;->mView:Lcom/android/mms/ui/ConversationListItem;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/ConversationListItem;->setFocusable(Z)V

    .line 98
    return-void
.end method
