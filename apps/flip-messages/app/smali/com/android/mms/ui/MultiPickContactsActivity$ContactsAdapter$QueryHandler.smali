.class Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter$QueryHandler;
.super Landroid/content/AsyncQueryHandler;
.source "MultiPickContactsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "QueryHandler"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;


# direct methods
.method public constructor <init>(Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;Landroid/content/ContentResolver;)V
    .locals 0

    .prologue
    .line 324
    iput-object p1, p0, Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter$QueryHandler;->this$1:Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;

    .line 325
    invoke-direct {p0, p2}, Landroid/content/AsyncQueryHandler;-><init>(Landroid/content/ContentResolver;)V

    .line 326
    return-void
.end method


# virtual methods
.method protected onQueryComplete(ILjava/lang/Object;Landroid/database/Cursor;)V
    .locals 2

    .prologue
    .line 330
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter$QueryHandler;->this$1:Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;

    invoke-static {v0}, Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;->-get0(Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;)Lcom/android/mms/ui/MultiPickContactsActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter$QueryHandler;->this$1:Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;

    invoke-static {v0}, Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;->-get0(Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;)Lcom/android/mms/ui/MultiPickContactsActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/ui/MultiPickContactsActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 331
    :cond_0
    if-eqz p3, :cond_1

    .line 332
    invoke-interface {p3}, Landroid/database/Cursor;->close()V

    .line 334
    :cond_1
    const-string/jumbo v0, "MultiPickContacts"

    const-string/jumbo v1, "onQueryComplete activity finished."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 335
    return-void

    .line 337
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter$QueryHandler;->this$1:Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;

    invoke-static {v0}, Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;->-get0(Lcom/android/mms/ui/MultiPickContactsActivity$ContactsAdapter;)Lcom/android/mms/ui/MultiPickContactsActivity;

    move-result-object v0

    invoke-static {v0, p3}, Lcom/android/mms/ui/MultiPickContactsActivity;->-wrap2(Lcom/android/mms/ui/MultiPickContactsActivity;Landroid/database/Cursor;)V

    .line 338
    return-void
.end method
