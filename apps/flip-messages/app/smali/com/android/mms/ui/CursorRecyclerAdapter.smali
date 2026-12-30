.class public abstract Lcom/android/mms/ui/CursorRecyclerAdapter;
.super Landroid/support/v7/widget/RecyclerView$Adapter;
.source "CursorRecyclerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/ui/CursorRecyclerAdapter$ChangeObserver;,
        Lcom/android/mms/ui/CursorRecyclerAdapter$MyDataSetObserver;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<VH:",
        "Landroid/support/v7/widget/RecyclerView$ViewHolder;",
        ">",
        "Landroid/support/v7/widget/RecyclerView$Adapter",
        "<TVH;>;"
    }
.end annotation


# instance fields
.field protected mAutoRequery:Z

.field protected mChangeObserver:Lcom/android/mms/ui/CursorRecyclerAdapter$ChangeObserver;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/mms/ui/CursorRecyclerAdapter",
            "<TVH;>.ChangeObserver;"
        }
    .end annotation
.end field

.field protected mContext:Landroid/content/Context;

.field protected mCursor:Landroid/database/Cursor;

.field protected mDataSetObserver:Landroid/database/DataSetObserver;

.field protected mDataValid:Z

.field protected mRowIDColumn:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/database/Cursor;I)V
    .locals 0

    .prologue
    .line 109
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$Adapter;-><init>()V

    .line 110
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/mms/ui/CursorRecyclerAdapter;->init(Landroid/content/Context;Landroid/database/Cursor;I)V

    .line 111
    return-void
.end method


# virtual methods
.method public abstract bindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;Landroid/content/Context;Landroid/database/Cursor;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TVH;",
            "Landroid/content/Context;",
            "Landroid/database/Cursor;",
            ")V"
        }
    .end annotation
.end method

.method public changeCursor(Landroid/database/Cursor;)V
    .locals 1

    .prologue
    .line 224
    invoke-virtual {p0, p1}, Lcom/android/mms/ui/CursorRecyclerAdapter;->swapCursor(Landroid/database/Cursor;)Landroid/database/Cursor;

    move-result-object v0

    .line 225
    if-eqz v0, :cond_0

    .line 226
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 228
    :cond_0
    return-void
.end method

.method public abstract createViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/view/ViewGroup;",
            "I)TVH;"
        }
    .end annotation
.end method

.method public getItemCount()I
    .locals 1

    .prologue
    .line 153
    iget-boolean v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mDataValid:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_0

    .line 154
    iget-object v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v0

    return v0

    .line 156
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getItemId(I)J
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    .line 177
    iget-boolean v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mDataValid:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_1

    .line 178
    iget-object v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0, p1}, Landroid/database/Cursor;->moveToPosition(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 179
    iget-object v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mCursor:Landroid/database/Cursor;

    iget v1, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mRowIDColumn:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    return-wide v0

    .line 181
    :cond_0
    return-wide v2

    .line 184
    :cond_1
    return-wide v2
.end method

.method init(Landroid/content/Context;Landroid/database/Cursor;I)V
    .locals 4

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    const/4 v3, 0x0

    .line 114
    and-int/lit8 v2, p3, 0x1

    if-ne v2, v0, :cond_2

    .line 115
    or-int/lit8 p3, p3, 0x2

    .line 116
    iput-boolean v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mAutoRequery:Z

    .line 120
    :goto_0
    if-eqz p2, :cond_3

    .line 121
    :goto_1
    iput-object p2, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mCursor:Landroid/database/Cursor;

    .line 122
    iput-boolean v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mDataValid:Z

    .line 123
    iput-object p1, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mContext:Landroid/content/Context;

    .line 124
    if-eqz v0, :cond_4

    const-string/jumbo v1, "_id"

    invoke-interface {p2, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    :goto_2
    iput v1, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mRowIDColumn:I

    .line 125
    and-int/lit8 v1, p3, 0x2

    const/4 v2, 0x2

    if-ne v1, v2, :cond_5

    .line 126
    new-instance v1, Lcom/android/mms/ui/CursorRecyclerAdapter$ChangeObserver;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/CursorRecyclerAdapter$ChangeObserver;-><init>(Lcom/android/mms/ui/CursorRecyclerAdapter;)V

    iput-object v1, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mChangeObserver:Lcom/android/mms/ui/CursorRecyclerAdapter$ChangeObserver;

    .line 127
    new-instance v1, Lcom/android/mms/ui/CursorRecyclerAdapter$MyDataSetObserver;

    invoke-direct {v1, p0, v3}, Lcom/android/mms/ui/CursorRecyclerAdapter$MyDataSetObserver;-><init>(Lcom/android/mms/ui/CursorRecyclerAdapter;Lcom/android/mms/ui/CursorRecyclerAdapter$MyDataSetObserver;)V

    iput-object v1, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mDataSetObserver:Landroid/database/DataSetObserver;

    .line 133
    :goto_3
    if-eqz v0, :cond_1

    .line 134
    iget-object v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mChangeObserver:Lcom/android/mms/ui/CursorRecyclerAdapter$ChangeObserver;

    if-eqz v0, :cond_0

    .line 135
    iget-object v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mChangeObserver:Lcom/android/mms/ui/CursorRecyclerAdapter$ChangeObserver;

    invoke-interface {p2, v0}, Landroid/database/Cursor;->registerContentObserver(Landroid/database/ContentObserver;)V

    .line 137
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mDataSetObserver:Landroid/database/DataSetObserver;

    if-eqz v0, :cond_1

    .line 138
    iget-object v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mDataSetObserver:Landroid/database/DataSetObserver;

    invoke-interface {p2, v0}, Landroid/database/Cursor;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 141
    :cond_1
    return-void

    .line 118
    :cond_2
    iput-boolean v1, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mAutoRequery:Z

    goto :goto_0

    :cond_3
    move v0, v1

    .line 120
    goto :goto_1

    .line 124
    :cond_4
    const/4 v1, -0x1

    goto :goto_2

    .line 129
    :cond_5
    iput-object v3, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mChangeObserver:Lcom/android/mms/ui/CursorRecyclerAdapter$ChangeObserver;

    .line 130
    iput-object v3, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mDataSetObserver:Landroid/database/DataSetObserver;

    goto :goto_3
.end method

.method public onBindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TVH;I)V"
        }
    .end annotation

    .prologue
    .line 195
    iget-boolean v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mDataValid:Z

    if-nez v0, :cond_0

    .line 196
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "this should only be called when the cursor is valid"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 198
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0, p2}, Landroid/database/Cursor;->moveToPosition(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 199
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "couldn\'t move cursor to position "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 201
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mCursor:Landroid/database/Cursor;

    invoke-virtual {p0, p1, v0, v1}, Lcom/android/mms/ui/CursorRecyclerAdapter;->bindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;Landroid/content/Context;Landroid/database/Cursor;)V

    .line 202
    return-void
.end method

.method protected onContentChanged()V
    .locals 1

    .prologue
    .line 295
    iget-boolean v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mAutoRequery:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->isClosed()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 299
    iget-object v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->requery()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mDataValid:Z

    .line 301
    :cond_0
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "I)TVH;"
        }
    .end annotation

    .prologue
    .line 190
    iget-object v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/mms/ui/CursorRecyclerAdapter;->createViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;

    move-result-object v0

    return-object v0
.end method

.method public swapCursor(Landroid/database/Cursor;)Landroid/database/Cursor;
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 241
    iget-object v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mCursor:Landroid/database/Cursor;

    if-ne p1, v0, :cond_0

    .line 242
    return-object v1

    .line 244
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mCursor:Landroid/database/Cursor;

    .line 245
    if-eqz v0, :cond_2

    .line 246
    iget-object v1, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mChangeObserver:Lcom/android/mms/ui/CursorRecyclerAdapter$ChangeObserver;

    if-eqz v1, :cond_1

    .line 247
    iget-object v1, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mChangeObserver:Lcom/android/mms/ui/CursorRecyclerAdapter$ChangeObserver;

    invoke-interface {v0, v1}, Landroid/database/Cursor;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 249
    :cond_1
    iget-object v1, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mDataSetObserver:Landroid/database/DataSetObserver;

    if-eqz v1, :cond_2

    .line 250
    iget-object v1, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mDataSetObserver:Landroid/database/DataSetObserver;

    invoke-interface {v0, v1}, Landroid/database/Cursor;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 253
    :cond_2
    iput-object p1, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mCursor:Landroid/database/Cursor;

    .line 254
    if-eqz p1, :cond_5

    .line 255
    iget-object v1, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mChangeObserver:Lcom/android/mms/ui/CursorRecyclerAdapter$ChangeObserver;

    if-eqz v1, :cond_3

    .line 256
    iget-object v1, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mChangeObserver:Lcom/android/mms/ui/CursorRecyclerAdapter$ChangeObserver;

    invoke-interface {p1, v1}, Landroid/database/Cursor;->registerContentObserver(Landroid/database/ContentObserver;)V

    .line 258
    :cond_3
    iget-object v1, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mDataSetObserver:Landroid/database/DataSetObserver;

    if-eqz v1, :cond_4

    .line 259
    iget-object v1, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mDataSetObserver:Landroid/database/DataSetObserver;

    invoke-interface {p1, v1}, Landroid/database/Cursor;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 261
    :cond_4
    const-string/jumbo v1, "_id"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mRowIDColumn:I

    .line 262
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mDataValid:Z

    .line 264
    invoke-virtual {p0}, Lcom/android/mms/ui/CursorRecyclerAdapter;->notifyDataSetChanged()V

    .line 271
    :goto_0
    return-object v0

    .line 266
    :cond_5
    const/4 v1, -0x1

    iput v1, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mRowIDColumn:I

    .line 267
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mDataValid:Z

    .line 269
    invoke-virtual {p0}, Lcom/android/mms/ui/CursorRecyclerAdapter;->notifyDataSetChanged()V

    goto :goto_0
.end method
