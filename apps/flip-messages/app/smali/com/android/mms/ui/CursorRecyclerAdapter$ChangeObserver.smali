.class Lcom/android/mms/ui/CursorRecyclerAdapter$ChangeObserver;
.super Landroid/database/ContentObserver;
.source "CursorRecyclerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/ui/CursorRecyclerAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ChangeObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/CursorRecyclerAdapter;


# direct methods
.method public constructor <init>(Lcom/android/mms/ui/CursorRecyclerAdapter;)V
    .locals 1

    .prologue
    .line 304
    iput-object p1, p0, Lcom/android/mms/ui/CursorRecyclerAdapter$ChangeObserver;->this$0:Lcom/android/mms/ui/CursorRecyclerAdapter;

    .line 305
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    invoke-direct {p0, v0}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 306
    return-void
.end method


# virtual methods
.method public deliverSelfNotifications()Z
    .locals 1

    .prologue
    .line 310
    const/4 v0, 0x1

    return v0
.end method

.method public onChange(Z)V
    .locals 1

    .prologue
    .line 315
    iget-object v0, p0, Lcom/android/mms/ui/CursorRecyclerAdapter$ChangeObserver;->this$0:Lcom/android/mms/ui/CursorRecyclerAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/CursorRecyclerAdapter;->onContentChanged()V

    .line 316
    return-void
.end method
