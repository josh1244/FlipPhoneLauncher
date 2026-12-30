.class Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;
.super Landroid/content/AsyncQueryHandler;
.source "MmsNotificationMessageManagementActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "QueryHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;


# direct methods
.method public constructor <init>(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;Landroid/content/ContentResolver;)V
    .locals 0

    .prologue
    .line 225
    iput-object p1, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;->this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;

    .line 226
    invoke-direct {p0, p2}, Landroid/content/AsyncQueryHandler;-><init>(Landroid/content/ContentResolver;)V

    .line 228
    return-void
.end method


# virtual methods
.method protected onDeleteComplete(ILjava/lang/Object;I)V
    .locals 1

    .prologue
    .line 254
    invoke-super {p0, p1, p2, p3}, Landroid/content/AsyncQueryHandler;->onDeleteComplete(ILjava/lang/Object;I)V

    .line 255
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;->this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->-wrap0(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;)V

    .line 256
    return-void
.end method

.method protected onQueryComplete(ILjava/lang/Object;Landroid/database/Cursor;)V
    .locals 3

    .prologue
    .line 233
    invoke-super {p0, p1, p2, p3}, Landroid/content/AsyncQueryHandler;->onQueryComplete(ILjava/lang/Object;Landroid/database/Cursor;)V

    .line 234
    if-eqz p3, :cond_0

    invoke-interface {p3}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-nez v0, :cond_1

    .line 235
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;->this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;

    invoke-virtual {v0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->finish()V

    .line 237
    :cond_1
    const-string/jumbo v0, "Mms"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "on mms noti query complete data count= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p3}, Landroid/database/Cursor;->getCount()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    packed-switch p1, :pswitch_data_0

    .line 250
    :goto_0
    return-void

    .line 240
    :pswitch_0
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;->this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->-get1(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;)Lcom/android/mms/ui/MmsNotificationMessageListAdapter;

    move-result-object v0

    if-nez v0, :cond_2

    .line 241
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;->this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;

    new-instance v1, Lcom/android/mms/ui/MmsNotificationMessageListAdapter;

    invoke-static {}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->-get0()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, p3}, Lcom/android/mms/ui/MmsNotificationMessageListAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;)V

    invoke-static {v0, v1}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->-set0(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;Lcom/android/mms/ui/MmsNotificationMessageListAdapter;)Lcom/android/mms/ui/MmsNotificationMessageListAdapter;

    .line 242
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;->this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->-get1(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;)Lcom/android/mms/ui/MmsNotificationMessageListAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;->this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;

    invoke-static {v1}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->-get2(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;)Lcom/android/mms/ui/MmsNotificationMessageListAdapter$OnContentChangedListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MmsNotificationMessageListAdapter;->setOnContentChangedListener(Lcom/android/mms/ui/MmsNotificationMessageListAdapter$OnContentChangedListener;)V

    .line 243
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;->this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;

    invoke-virtual {v0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->getListView()Landroid/widget/ListView;

    move-result-object v0

    iget-object v1, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;->this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;

    invoke-static {v1}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->-get1(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;)Lcom/android/mms/ui/MmsNotificationMessageListAdapter;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 247
    :goto_1
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;->this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;

    invoke-virtual {v0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->requestFocus()Z

    goto :goto_0

    .line 245
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$QueryHandler;->this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->-get1(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;)Lcom/android/mms/ui/MmsNotificationMessageListAdapter;

    move-result-object v0

    invoke-virtual {v0, p3}, Lcom/android/mms/ui/MmsNotificationMessageListAdapter;->changeCursor(Landroid/database/Cursor;)V

    goto :goto_1

    .line 238
    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_0
    .end packed-switch
.end method
