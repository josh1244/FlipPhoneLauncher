.class Lcom/android/mms/ui/MultiPickContactGroups$QueryHandler;
.super Landroid/content/AsyncQueryHandler;
.source "MultiPickContactGroups.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/ui/MultiPickContactGroups;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "QueryHandler"
.end annotation


# instance fields
.field protected mActivity:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/android/mms/ui/MultiPickContactGroups;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/android/mms/ui/MultiPickContactGroups;


# direct methods
.method public constructor <init>(Lcom/android/mms/ui/MultiPickContactGroups;Landroid/content/Context;)V
    .locals 1

    .prologue
    .line 349
    iput-object p1, p0, Lcom/android/mms/ui/MultiPickContactGroups$QueryHandler;->this$0:Lcom/android/mms/ui/MultiPickContactGroups;

    .line 350
    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/content/AsyncQueryHandler;-><init>(Landroid/content/ContentResolver;)V

    .line 351
    new-instance v0, Ljava/lang/ref/WeakReference;

    .line 352
    check-cast p2, Lcom/android/mms/ui/MultiPickContactGroups;

    .line 351
    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/mms/ui/MultiPickContactGroups$QueryHandler;->mActivity:Ljava/lang/ref/WeakReference;

    .line 353
    return-void
.end method


# virtual methods
.method protected onQueryComplete(ILjava/lang/Object;Landroid/database/Cursor;)V
    .locals 10

    .prologue
    const/4 v9, -0x1

    const/4 v8, 0x0

    const/4 v1, 0x0

    .line 357
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactGroups$QueryHandler;->this$0:Lcom/android/mms/ui/MultiPickContactGroups;

    invoke-static {v0}, Lcom/android/mms/ui/MultiPickContactGroups;->-get5(Lcom/android/mms/ui/MultiPickContactGroups;)Landroid/database/Cursor;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 358
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactGroups$QueryHandler;->this$0:Lcom/android/mms/ui/MultiPickContactGroups;

    invoke-static {v0}, Lcom/android/mms/ui/MultiPickContactGroups;->-get5(Lcom/android/mms/ui/MultiPickContactGroups;)Landroid/database/Cursor;

    move-result-object v0

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 359
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactGroups$QueryHandler;->this$0:Lcom/android/mms/ui/MultiPickContactGroups;

    invoke-static {v0, v1}, Lcom/android/mms/ui/MultiPickContactGroups;->-set0(Lcom/android/mms/ui/MultiPickContactGroups;Landroid/database/Cursor;)Landroid/database/Cursor;

    .line 362
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactGroups$QueryHandler;->this$0:Lcom/android/mms/ui/MultiPickContactGroups;

    invoke-static {v0, p3}, Lcom/android/mms/ui/MultiPickContactGroups;->-set0(Lcom/android/mms/ui/MultiPickContactGroups;Landroid/database/Cursor;)Landroid/database/Cursor;

    .line 363
    if-eqz p3, :cond_1

    invoke-interface {p3}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-nez v0, :cond_2

    .line 364
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactGroups$QueryHandler;->this$0:Lcom/android/mms/ui/MultiPickContactGroups;

    invoke-static {v0}, Lcom/android/mms/ui/MultiPickContactGroups;->-get2(Lcom/android/mms/ui/MultiPickContactGroups;)Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0a01b3

    invoke-static {v0, v1, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 370
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactGroups$QueryHandler;->mActivity:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactGroups$QueryHandler;->mActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_4

    .line 371
    :cond_3
    new-instance v0, Ljava/lang/ref/WeakReference;

    .line 372
    iget-object v1, p0, Lcom/android/mms/ui/MultiPickContactGroups$QueryHandler;->this$0:Lcom/android/mms/ui/MultiPickContactGroups;

    .line 371
    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/mms/ui/MultiPickContactGroups$QueryHandler;->mActivity:Ljava/lang/ref/WeakReference;

    .line 374
    :cond_4
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactGroups$QueryHandler;->mActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/MultiPickContactGroups;

    .line 375
    const/16 v1, 0x37

    if-ne p1, v1, :cond_6

    .line 376
    invoke-static {v0}, Lcom/android/mms/ui/MultiPickContactGroups;->-get0(Lcom/android/mms/ui/MultiPickContactGroups;)Lcom/android/mms/ui/MultiPickContactGroups$LocalGroupListAdapter;

    move-result-object v0

    invoke-virtual {v0, p3}, Lcom/android/mms/ui/MultiPickContactGroups$LocalGroupListAdapter;->changeCursor(Landroid/database/Cursor;)V

    .line 395
    :cond_5
    :goto_0
    return-void

    .line 377
    :cond_6
    const/16 v1, 0x38

    if-ne p1, v1, :cond_5

    if-eqz p3, :cond_5

    .line 378
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 379
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 380
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 381
    invoke-interface {p3, v9}, Landroid/database/Cursor;->moveToPosition(I)Z

    .line 382
    const-string/jumbo v4, "MultiPickContactGroups"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "query phone count"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {p3}, Landroid/database/Cursor;->getCount()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 383
    :goto_1
    invoke-interface {p3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_7

    .line 385
    invoke-interface {p3, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    .line 384
    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    .line 387
    const/4 v5, 0x1

    invoke-interface {p3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 386
    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    .line 388
    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 390
    :cond_7
    const-string/jumbo v4, "result"

    invoke-virtual {v2, v4, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 391
    invoke-virtual {v1, v2}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 392
    invoke-virtual {v0, v9, v1}, Lcom/android/mms/ui/MultiPickContactGroups;->setResult(ILandroid/content/Intent;)V

    .line 393
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactGroups$QueryHandler;->this$0:Lcom/android/mms/ui/MultiPickContactGroups;

    invoke-virtual {v0}, Lcom/android/mms/ui/MultiPickContactGroups;->finish()V

    goto :goto_0
.end method
