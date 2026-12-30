.class Lcom/android/mms/ui/ConversationList$15;
.super Ljava/lang/Object;
.source "ConversationList.java"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/ConversationList;->remove(Lcom/android/mms/ui/ConversationList$DeleteThreadListener;Ljava/util/Collection;Ljava/lang/Runnable;ZLcom/android/mms/data/Conversation$ConversationQueryHandler;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/ConversationList;

.field final synthetic val$callBack:Ljava/lang/Runnable;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$handler:Lcom/android/mms/data/Conversation$ConversationQueryHandler;

.field final synthetic val$threadIds:Ljava/util/Collection;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/ConversationList;Landroid/content/Context;Ljava/util/Collection;Ljava/lang/Runnable;Lcom/android/mms/data/Conversation$ConversationQueryHandler;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/ConversationList$15;->this$0:Lcom/android/mms/ui/ConversationList;

    iput-object p2, p0, Lcom/android/mms/ui/ConversationList$15;->val$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/android/mms/ui/ConversationList$15;->val$threadIds:Ljava/util/Collection;

    iput-object p4, p0, Lcom/android/mms/ui/ConversationList$15;->val$callBack:Ljava/lang/Runnable;

    iput-object p5, p0, Lcom/android/mms/ui/ConversationList$15;->val$handler:Lcom/android/mms/data/Conversation$ConversationQueryHandler;

    .line 1235
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 10

    .prologue
    const/4 v9, 0x0

    const/4 v8, 0x1

    .line 1238
    const/4 v0, 0x4

    if-ne p2, v0, :cond_0

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v8, :cond_0

    .line 1239
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1241
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList$15;->this$0:Lcom/android/mms/ui/ConversationList;

    invoke-static {v0}, Lcom/android/mms/ui/ConversationList;->-get10(Lcom/android/mms/ui/ConversationList;)Landroid/widget/MenuBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/MenuBar;->refreshMenuBar()V

    .line 1243
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList$15;->this$0:Lcom/android/mms/ui/ConversationList;

    invoke-static {v0, v9}, Lcom/android/mms/ui/ConversationList;->-set5(Lcom/android/mms/ui/ConversationList;Z)Z

    .line 1244
    return v8

    .line 1245
    :cond_0
    if-ne p2, v8, :cond_1

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v8, :cond_1

    .line 1246
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1247
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList$15;->this$0:Lcom/android/mms/ui/ConversationList;

    invoke-static {v0}, Lcom/android/mms/ui/ConversationList;->-get10(Lcom/android/mms/ui/ConversationList;)Landroid/widget/MenuBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/MenuBar;->refreshMenuBar()V

    .line 1248
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList$15;->this$0:Lcom/android/mms/ui/ConversationList;

    invoke-static {v0, v9}, Lcom/android/mms/ui/ConversationList;->-set5(Lcom/android/mms/ui/ConversationList;Z)Z

    .line 1251
    return v8

    .line 1252
    :cond_1
    const/4 v0, 0x2

    if-ne p2, v0, :cond_2

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v8, :cond_2

    .line 1253
    iget-object v6, p0, Lcom/android/mms/ui/ConversationList$15;->val$context:Landroid/content/Context;

    iget-object v7, p0, Lcom/android/mms/ui/ConversationList$15;->val$threadIds:Ljava/util/Collection;

    .line 1254
    new-instance v0, Lcom/android/mms/ui/ConversationList$15$1;

    iget-object v2, p0, Lcom/android/mms/ui/ConversationList$15;->val$callBack:Ljava/lang/Runnable;

    iget-object v3, p0, Lcom/android/mms/ui/ConversationList$15;->val$context:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/mms/ui/ConversationList$15;->val$threadIds:Ljava/util/Collection;

    iget-object v5, p0, Lcom/android/mms/ui/ConversationList$15;->val$handler:Lcom/android/mms/data/Conversation$ConversationQueryHandler;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/android/mms/ui/ConversationList$15$1;-><init>(Lcom/android/mms/ui/ConversationList$15;Ljava/lang/Runnable;Landroid/content/Context;Ljava/util/Collection;Lcom/android/mms/data/Conversation$ConversationQueryHandler;)V

    const/16 v1, 0x81

    .line 1253
    invoke-static {v6, v7, v1, v0}, Lcom/android/mms/ui/MessageUtils;->handleReadReport(Landroid/content/Context;Ljava/util/Collection;ILjava/lang/Runnable;)V

    .line 1279
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1280
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList$15;->this$0:Lcom/android/mms/ui/ConversationList;

    invoke-static {v0}, Lcom/android/mms/ui/ConversationList;->-get10(Lcom/android/mms/ui/ConversationList;)Landroid/widget/MenuBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/MenuBar;->refreshMenuBar()V

    .line 1281
    iget-object v0, p0, Lcom/android/mms/ui/ConversationList$15;->this$0:Lcom/android/mms/ui/ConversationList;

    invoke-static {v0, v9}, Lcom/android/mms/ui/ConversationList;->-set5(Lcom/android/mms/ui/ConversationList;Z)Z

    .line 1282
    return v8

    .line 1284
    :cond_2
    return v9
.end method
