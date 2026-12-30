.class Landroid/support/v7/widget/RecyclerView$LayoutManager$2;
.super Ljava/lang/Object;
.source "RecyclerView.java"

# interfaces
.implements Landroid/support/v7/widget/ViewBoundsCheck$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/support/v7/widget/RecyclerView$LayoutManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Landroid/support/v7/widget/RecyclerView$LayoutManager;


# direct methods
.method constructor <init>(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Landroid/support/v7/widget/RecyclerView$LayoutManager$2;->this$1:Landroid/support/v7/widget/RecyclerView$LayoutManager;

    .line 7251
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public getChildAt(I)Landroid/view/View;
    .locals 1

    .prologue
    .line 7264
    iget-object v0, p0, Landroid/support/v7/widget/RecyclerView$LayoutManager$2;->this$1:Landroid/support/v7/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, p1}, Landroid/support/v7/widget/RecyclerView$LayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public getChildEnd(Landroid/view/View;)I
    .locals 2

    .prologue
    .line 7288
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 7287
    check-cast v0, Landroid/support/v7/widget/RecyclerView$LayoutParams;

    .line 7289
    iget-object v1, p0, Landroid/support/v7/widget/RecyclerView$LayoutManager$2;->this$1:Landroid/support/v7/widget/RecyclerView$LayoutManager;

    invoke-virtual {v1, p1}, Landroid/support/v7/widget/RecyclerView$LayoutManager;->getDecoratedBottom(Landroid/view/View;)I

    move-result v1

    iget v0, v0, Landroid/support/v7/widget/RecyclerView$LayoutParams;->bottomMargin:I

    add-int/2addr v0, v1

    return v0
.end method

.method public getChildStart(Landroid/view/View;)I
    .locals 2

    .prologue
    .line 7281
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 7280
    check-cast v0, Landroid/support/v7/widget/RecyclerView$LayoutParams;

    .line 7282
    iget-object v1, p0, Landroid/support/v7/widget/RecyclerView$LayoutManager$2;->this$1:Landroid/support/v7/widget/RecyclerView$LayoutManager;

    invoke-virtual {v1, p1}, Landroid/support/v7/widget/RecyclerView$LayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v1

    iget v0, v0, Landroid/support/v7/widget/RecyclerView$LayoutParams;->topMargin:I

    sub-int v0, v1, v0

    return v0
.end method

.method public getParentEnd()I
    .locals 2

    .prologue
    .line 7274
    iget-object v0, p0, Landroid/support/v7/widget/RecyclerView$LayoutManager$2;->this$1:Landroid/support/v7/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0}, Landroid/support/v7/widget/RecyclerView$LayoutManager;->getHeight()I

    move-result v0

    .line 7275
    iget-object v1, p0, Landroid/support/v7/widget/RecyclerView$LayoutManager$2;->this$1:Landroid/support/v7/widget/RecyclerView$LayoutManager;

    invoke-virtual {v1}, Landroid/support/v7/widget/RecyclerView$LayoutManager;->getPaddingBottom()I

    move-result v1

    .line 7274
    sub-int/2addr v0, v1

    return v0
.end method

.method public getParentStart()I
    .locals 1

    .prologue
    .line 7269
    iget-object v0, p0, Landroid/support/v7/widget/RecyclerView$LayoutManager$2;->this$1:Landroid/support/v7/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0}, Landroid/support/v7/widget/RecyclerView$LayoutManager;->getPaddingTop()I

    move-result v0

    return v0
.end method
