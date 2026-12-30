.class public Lcom/android/mms/ui/ConversationListRecylerAdapter;
.super Lcom/android/mms/ui/CursorRecyclerAdapter;
.source "ConversationListRecylerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/ui/ConversationListRecylerAdapter$ConversationListViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/mms/ui/CursorRecyclerAdapter",
        "<",
        "Lcom/android/mms/ui/ConversationListRecylerAdapter$ConversationListViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private final mViewClickListener:Landroid/view/View$OnClickListener;

.field private final mViewLongClickListener:Landroid/view/View$OnLongClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/database/Cursor;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V
    .locals 1

    .prologue
    .line 53
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/mms/ui/CursorRecyclerAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;I)V

    .line 54
    iput-object p3, p0, Lcom/android/mms/ui/ConversationListRecylerAdapter;->mViewClickListener:Landroid/view/View$OnClickListener;

    .line 55
    iput-object p4, p0, Lcom/android/mms/ui/ConversationListRecylerAdapter;->mViewLongClickListener:Landroid/view/View$OnLongClickListener;

    .line 56
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ConversationListRecylerAdapter;->setHasStableIds(Z)V

    .line 57
    return-void
.end method


# virtual methods
.method public bridge synthetic bindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;Landroid/content/Context;Landroid/database/Cursor;)V
    .locals 0

    .prologue
    .line 59
    check-cast p1, Lcom/android/mms/ui/ConversationListRecylerAdapter$ConversationListViewHolder;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/mms/ui/ConversationListRecylerAdapter;->bindViewHolder(Lcom/android/mms/ui/ConversationListRecylerAdapter$ConversationListViewHolder;Landroid/content/Context;Landroid/database/Cursor;)V

    return-void
.end method

.method public bindViewHolder(Lcom/android/mms/ui/ConversationListRecylerAdapter$ConversationListViewHolder;Landroid/content/Context;Landroid/database/Cursor;)V
    .locals 6

    .prologue
    const/4 v3, 0x0

    .line 61
    iget-object v0, p1, Lcom/android/mms/ui/ConversationListRecylerAdapter$ConversationListViewHolder;->mView:Lcom/android/mms/ui/ConversationListItem;

    instance-of v0, v0, Lcom/android/mms/ui/ConversationListItem;

    if-eqz v0, :cond_0

    .line 62
    if-nez p3, :cond_1

    .line 63
    :cond_0
    const-string/jumbo v0, "CovRecylerAdapter"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Unexpected bindViewHolder: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/android/mms/ui/ConversationListRecylerAdapter$ConversationListViewHolder;->mView:Lcom/android/mms/ui/ConversationListItem;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    return-void

    .line 62
    :cond_1
    invoke-interface {p3}, Landroid/database/Cursor;->getPosition()I

    move-result v0

    if-ltz v0, :cond_0

    .line 66
    iget-object v0, p1, Lcom/android/mms/ui/ConversationListRecylerAdapter$ConversationListViewHolder;->mView:Lcom/android/mms/ui/ConversationListItem;

    .line 67
    invoke-static {p2, p3}, Lcom/android/mms/data/Conversation;->from(Landroid/content/Context;Landroid/database/Cursor;)Lcom/android/mms/data/Conversation;

    move-result-object v2

    move-object v1, p2

    move v4, v3

    move v5, v3

    .line 68
    invoke-virtual/range {v0 .. v5}, Lcom/android/mms/ui/ConversationListItem;->bind(Landroid/content/Context;Lcom/android/mms/data/Conversation;ZZZ)V

    .line 69
    return-void
.end method

.method public bridge synthetic createViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .locals 1

    .prologue
    .line 71
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/mms/ui/ConversationListRecylerAdapter;->createViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/android/mms/ui/ConversationListRecylerAdapter$ConversationListViewHolder;

    move-result-object v0

    return-object v0
.end method

.method public createViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/android/mms/ui/ConversationListRecylerAdapter$ConversationListViewHolder;
    .locals 4

    .prologue
    .line 74
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 77
    const v1, 0x7f040011

    const/4 v2, 0x0

    .line 76
    invoke-virtual {v0, v1, p2, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/ConversationListItem;

    .line 78
    new-instance v1, Lcom/android/mms/ui/ConversationListRecylerAdapter$ConversationListViewHolder;

    .line 79
    iget-object v2, p0, Lcom/android/mms/ui/ConversationListRecylerAdapter;->mViewClickListener:Landroid/view/View$OnClickListener;

    iget-object v3, p0, Lcom/android/mms/ui/ConversationListRecylerAdapter;->mViewLongClickListener:Landroid/view/View$OnLongClickListener;

    .line 78
    invoke-direct {v1, v0, p1, v2, v3}, Lcom/android/mms/ui/ConversationListRecylerAdapter$ConversationListViewHolder;-><init>(Lcom/android/mms/ui/ConversationListItem;Landroid/content/Context;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V

    return-object v1
.end method
