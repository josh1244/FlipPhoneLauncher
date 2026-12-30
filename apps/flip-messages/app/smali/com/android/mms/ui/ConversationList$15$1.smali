.class Lcom/android/mms/ui/ConversationList$15$1;
.super Ljava/lang/Object;
.source "ConversationList.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/ConversationList$15;->onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/mms/ui/ConversationList$15;

.field final synthetic val$callBack:Ljava/lang/Runnable;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$handler:Lcom/android/mms/data/Conversation$ConversationQueryHandler;

.field final synthetic val$threadIds:Ljava/util/Collection;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/ConversationList$15;Ljava/lang/Runnable;Landroid/content/Context;Ljava/util/Collection;Lcom/android/mms/data/Conversation$ConversationQueryHandler;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/ConversationList$15$1;->this$1:Lcom/android/mms/ui/ConversationList$15;

    iput-object p2, p0, Lcom/android/mms/ui/ConversationList$15$1;->val$callBack:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/android/mms/ui/ConversationList$15$1;->val$context:Landroid/content/Context;

    iput-object p4, p0, Lcom/android/mms/ui/ConversationList$15$1;->val$threadIds:Ljava/util/Collection;

    iput-object p5, p0, Lcom/android/mms/ui/ConversationList$15$1;->val$handler:Lcom/android/mms/data/Conversation$ConversationQueryHandler;

    .line 1254
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 1257
    const/16 v1, 0x709

    .line 1258
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList$15$1;->val$callBack:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 1259
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList$15$1;->val$callBack:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1261
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList$15$1;->val$context:Landroid/content/Context;

    instance-of v0, v0, Lcom/android/mms/ui/ConversationList;

    if-eqz v0, :cond_1

    .line 1262
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList$15$1;->val$context:Landroid/content/Context;

    check-cast v0, Lcom/android/mms/ui/ConversationList;

    iget-object v2, p0, Lcom/android/mms/ui/ConversationList$15$1;->val$threadIds:Ljava/util/Collection;

    invoke-static {v0, v2}, Lcom/android/mms/ui/ConversationList;->-wrap9(Lcom/android/mms/ui/ConversationList;Ljava/util/Collection;)V

    .line 1264
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList$15$1;->val$threadIds:Ljava/util/Collection;

    if-nez v0, :cond_2

    .line 1265
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList$15$1;->val$handler:Lcom/android/mms/data/Conversation$ConversationQueryHandler;

    invoke-static {v0, v1, v4}, Lcom/android/mms/data/Conversation;->startDeleteAll(Lcom/android/mms/data/Conversation$ConversationQueryHandler;IZ)V

    .line 1266
    invoke-static {}, Lcom/android/mms/util/DraftCache;->getInstance()Lcom/android/mms/util/DraftCache;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/util/DraftCache;->refresh()V

    .line 1277
    :goto_0
    return-void

    .line 1268
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList$15$1;->val$threadIds:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v2

    .line 1269
    if-lez v2, :cond_3

    iget-object v0, p0, Lcom/android/mms/ui/ConversationList$15$1;->val$callBack:Ljava/lang/Runnable;

    if-eqz v0, :cond_3

    .line 1272
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList$15$1;->val$threadIds:Ljava/util/Collection;

    new-array v3, v2, [Ljava/lang/Long;

    invoke-interface {v0, v3}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Long;

    add-int/lit8 v2, v2, -0x1

    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/android/mms/ui/ConversationList;->-set6(J)J

    .line 1274
    :cond_3
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList$15$1;->val$handler:Lcom/android/mms/data/Conversation$ConversationQueryHandler;

    .line 1275
    iget-object v2, p0, Lcom/android/mms/ui/ConversationList$15$1;->val$threadIds:Ljava/util/Collection;

    .line 1274
    invoke-static {v0, v1, v4, v2}, Lcom/android/mms/data/Conversation;->startDelete(Lcom/android/mms/data/Conversation$ConversationQueryHandler;IZLjava/util/Collection;)V

    goto :goto_0
.end method
