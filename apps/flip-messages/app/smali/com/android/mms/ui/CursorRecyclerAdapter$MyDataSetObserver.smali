.class Lcom/android/mms/ui/CursorRecyclerAdapter$MyDataSetObserver;
.super Landroid/database/DataSetObserver;
.source "CursorRecyclerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/ui/CursorRecyclerAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyDataSetObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/CursorRecyclerAdapter;


# direct methods
.method private constructor <init>(Lcom/android/mms/ui/CursorRecyclerAdapter;)V
    .locals 0

    .prologue
    .line 319
    iput-object p1, p0, Lcom/android/mms/ui/CursorRecyclerAdapter$MyDataSetObserver;->this$0:Lcom/android/mms/ui/CursorRecyclerAdapter;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/mms/ui/CursorRecyclerAdapter;Lcom/android/mms/ui/CursorRecyclerAdapter$MyDataSetObserver;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/CursorRecyclerAdapter$MyDataSetObserver;-><init>(Lcom/android/mms/ui/CursorRecyclerAdapter;)V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 2

    .prologue
    .line 322
    iget-object v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter$MyDataSetObserver;->this$0:Lcom/android/mms/ui/CursorRecyclerAdapter;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mDataValid:Z

    .line 323
    iget-object v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter$MyDataSetObserver;->this$0:Lcom/android/mms/ui/CursorRecyclerAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/CursorRecyclerAdapter;->notifyDataSetChanged()V

    .line 324
    return-void
.end method

.method public onInvalidated()V
    .locals 2

    .prologue
    .line 328
    iget-object v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter$MyDataSetObserver;->this$0:Lcom/android/mms/ui/CursorRecyclerAdapter;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/android/mms/ui/CursorRecyclerAdapter;->mDataValid:Z

    .line 329
    iget-object v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter$MyDataSetObserver;->this$0:Lcom/android/mms/ui/CursorRecyclerAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/CursorRecyclerAdapter;->notifyDataSetChanged()V

    .line 330
    return-void
.end method
