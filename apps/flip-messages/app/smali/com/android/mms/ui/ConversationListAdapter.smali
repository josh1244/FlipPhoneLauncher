.class public Lcom/android/mms/ui/ConversationListAdapter;
.super Landroid/widget/CursorAdapter;
.source "ConversationListAdapter.java"

# interfaces
.implements Landroid/widget/AbsListView$RecyclerListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/ui/ConversationListAdapter$OnContentChangedListener;
    }
.end annotation


# static fields
.field private static ShowDateViewCount:I


# instance fields
.field private final mFactory:Landroid/view/LayoutInflater;

.field private mOnContentChangedListener:Lcom/android/mms/ui/ConversationListAdapter$OnContentChangedListener;

.field private mSelectMode:Z

.field private mSelectedThreadIds:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 52
    const/4 v0, 0x0

    sput v0, Lcom/android/mms/ui/ConversationListAdapter;->ShowDateViewCount:I

    .line 43
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/database/Cursor;)V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 56
    invoke-direct {p0, p1, p2, v0}, Landroid/widget/CursorAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;Z)V

    .line 50
    iput-boolean v0, p0, Lcom/android/mms/ui/ConversationListAdapter;->mSelectMode:Z

    .line 51
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/mms/ui/ConversationListAdapter;->mSelectedThreadIds:Ljava/util/HashSet;

    .line 57
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ConversationListAdapter;->mFactory:Landroid/view/LayoutInflater;

    .line 58
    return-void
.end method

.method private getPreviousDate(Landroid/content/Context;Landroid/database/Cursor;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 95
    invoke-interface {p2}, Landroid/database/Cursor;->moveToPrevious()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 96
    invoke-static {p1, p2}, Lcom/android/mms/data/Conversation;->from(Landroid/content/Context;Landroid/database/Cursor;)Lcom/android/mms/data/Conversation;

    move-result-object v0

    .line 97
    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getDate()J

    move-result-wide v0

    const/16 v2, 0x10

    invoke-static {p1, v0, v1, v2}, Landroid/text/format/DateUtils;->formatDateTime(Landroid/content/Context;JI)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 99
    :cond_0
    const-string/jumbo v0, ""

    return-object v0
.end method


# virtual methods
.method public UpdateSelectedThreadIds(Ljava/util/HashSet;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 104
    iput-object p1, p0, Lcom/android/mms/ui/ConversationListAdapter;->mSelectedThreadIds:Ljava/util/HashSet;

    .line 105
    return-void
.end method

.method public bindView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .locals 10

    .prologue
    const/4 v7, 0x1

    const/4 v3, 0x0

    .line 62
    instance-of v0, p1, Lcom/android/mms/ui/ConversationListItem;

    if-eqz v0, :cond_0

    .line 63
    if-nez p3, :cond_1

    .line 64
    :cond_0
    const-string/jumbo v0, "Mms"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Unexpected bound view: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    return-void

    .line 63
    :cond_1
    invoke-interface {p3}, Landroid/database/Cursor;->getPosition()I

    move-result v0

    if-ltz v0, :cond_0

    .line 69
    invoke-interface {p3}, Landroid/database/Cursor;->getPosition()I

    move-result v0

    if-nez v0, :cond_2

    .line 70
    sput v3, Lcom/android/mms/ui/ConversationListAdapter;->ShowDateViewCount:I

    :cond_2
    move-object v0, p1

    .line 73
    check-cast v0, Lcom/android/mms/ui/ConversationListItem;

    .line 74
    invoke-static {p2, p3}, Lcom/android/mms/data/Conversation;->from(Landroid/content/Context;Landroid/database/Cursor;)Lcom/android/mms/data/Conversation;

    move-result-object v2

    .line 75
    iget-boolean v1, p0, Lcom/android/mms/ui/ConversationListAdapter;->mSelectMode:Z

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/android/mms/ui/ConversationListAdapter;->mSelectedThreadIds:Ljava/util/HashSet;

    if-eqz v1, :cond_3

    .line 76
    iget-object v1, p0, Lcom/android/mms/ui/ConversationListAdapter;->mSelectedThreadIds:Ljava/util/HashSet;

    invoke-virtual {v2}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v2, v1}, Lcom/android/mms/data/Conversation;->setIsChecked(Z)V

    .line 80
    :goto_0
    invoke-virtual {v2}, Lcom/android/mms/data/Conversation;->getDate()J

    move-result-wide v4

    const/16 v1, 0x10

    invoke-static {p2, v4, v5, v1}, Landroid/text/format/DateUtils;->formatDateTime(Landroid/content/Context;JI)Ljava/lang/String;

    move-result-object v1

    .line 81
    invoke-direct {p0, p2, p3}, Lcom/android/mms/ui/ConversationListAdapter;->getPreviousDate(Landroid/content/Context;Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v4

    .line 82
    invoke-static {v4, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 83
    iget-boolean v5, p0, Lcom/android/mms/ui/ConversationListAdapter;->mSelectMode:Z

    move-object v1, p2

    move v4, v3

    invoke-virtual/range {v0 .. v5}, Lcom/android/mms/ui/ConversationListItem;->bind(Landroid/content/Context;Lcom/android/mms/data/Conversation;ZZZ)V

    .line 92
    :goto_1
    return-void

    .line 78
    :cond_3
    invoke-virtual {v2, v3}, Lcom/android/mms/data/Conversation;->setIsChecked(Z)V

    goto :goto_0

    .line 85
    :cond_4
    sget v1, Lcom/android/mms/ui/ConversationListAdapter;->ShowDateViewCount:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/android/mms/ui/ConversationListAdapter;->ShowDateViewCount:I

    .line 86
    sget v1, Lcom/android/mms/ui/ConversationListAdapter;->ShowDateViewCount:I

    const/4 v4, 0x4

    if-gt v1, v4, :cond_5

    .line 87
    iget-boolean v5, p0, Lcom/android/mms/ui/ConversationListAdapter;->mSelectMode:Z

    move-object v1, p2

    move v3, v7

    move v4, v7

    invoke-virtual/range {v0 .. v5}, Lcom/android/mms/ui/ConversationListItem;->bind(Landroid/content/Context;Lcom/android/mms/data/Conversation;ZZZ)V

    goto :goto_1

    .line 89
    :cond_5
    iget-boolean v9, p0, Lcom/android/mms/ui/ConversationListAdapter;->mSelectMode:Z

    move-object v4, v0

    move-object v5, p2

    move-object v6, v2

    move v8, v3

    invoke-virtual/range {v4 .. v9}, Lcom/android/mms/ui/ConversationListItem;->bind(Landroid/content/Context;Lcom/android/mms/data/Conversation;ZZZ)V

    goto :goto_1
.end method

.method public exitEditMode()V
    .locals 1

    .prologue
    .line 108
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/mms/ui/ConversationListAdapter;->mSelectedThreadIds:Ljava/util/HashSet;

    .line 109
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/mms/ui/ConversationListAdapter;->mSelectMode:Z

    .line 110
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationListAdapter;->notifyDataSetChanged()V

    .line 111
    return-void
.end method

.method public inEditMode()V
    .locals 1

    .prologue
    .line 114
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/mms/ui/ConversationListAdapter;->mSelectedThreadIds:Ljava/util/HashSet;

    .line 115
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/mms/ui/ConversationListAdapter;->mSelectMode:Z

    .line 116
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationListAdapter;->notifyDataSetChanged()V

    .line 118
    return-void
.end method

.method public newView(Landroid/content/Context;Landroid/database/Cursor;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    .prologue
    .line 128
    iget-object v0, p0, Lcom/android/mms/ui/ConversationListAdapter;->mFactory:Landroid/view/LayoutInflater;

    const v1, 0x7f040011

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method protected onContentChanged()V
    .locals 1

    .prologue
    .line 141
    invoke-virtual {p0}, Lcom/android/mms/ui/ConversationListAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v0

    .line 142
    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/database/Cursor;->isClosed()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 143
    iget-object v0, p0, Lcom/android/mms/ui/ConversationListAdapter;->mOnContentChangedListener:Lcom/android/mms/ui/ConversationListAdapter$OnContentChangedListener;

    if-eqz v0, :cond_0

    .line 144
    iget-object v0, p0, Lcom/android/mms/ui/ConversationListAdapter;->mOnContentChangedListener:Lcom/android/mms/ui/ConversationListAdapter$OnContentChangedListener;

    invoke-interface {v0, p0}, Lcom/android/mms/ui/ConversationListAdapter$OnContentChangedListener;->onContentChanged(Lcom/android/mms/ui/ConversationListAdapter;)V

    .line 147
    :cond_0
    return-void
.end method

.method public onMovedToScrapHeap(Landroid/view/View;)V
    .locals 0

    .prologue
    .line 121
    check-cast p1, Lcom/android/mms/ui/ConversationListItem;

    .line 122
    invoke-virtual {p1}, Lcom/android/mms/ui/ConversationListItem;->unbind()V

    .line 123
    return-void
.end method

.method public setOnContentChangedListener(Lcom/android/mms/ui/ConversationListAdapter$OnContentChangedListener;)V
    .locals 0

    .prologue
    .line 136
    iput-object p1, p0, Lcom/android/mms/ui/ConversationListAdapter;->mOnContentChangedListener:Lcom/android/mms/ui/ConversationListAdapter$OnContentChangedListener;

    .line 137
    return-void
.end method
