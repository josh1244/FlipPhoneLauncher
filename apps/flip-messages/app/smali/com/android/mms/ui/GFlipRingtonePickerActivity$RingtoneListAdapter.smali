.class Lcom/android/mms/ui/GFlipRingtonePickerActivity$RingtoneListAdapter;
.super Landroid/widget/BaseAdapter;
.source "GFlipRingtonePickerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/ui/GFlipRingtonePickerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "RingtoneListAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/GFlipRingtonePickerActivity;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/GFlipRingtonePickerActivity;)V
    .locals 0

    .prologue
    .line 246
    iput-object p1, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity$RingtoneListAdapter;->this$0:Lcom/android/mms/ui/GFlipRingtonePickerActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .prologue
    .line 249
    iget-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity$RingtoneListAdapter;->this$0:Lcom/android/mms/ui/GFlipRingtonePickerActivity;

    invoke-static {v0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->-get0(Lcom/android/mms/ui/GFlipRingtonePickerActivity;)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity$RingtoneListAdapter;->this$0:Lcom/android/mms/ui/GFlipRingtonePickerActivity;

    invoke-static {v0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->-get0(Lcom/android/mms/ui/GFlipRingtonePickerActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 255
    const/4 v0, 0x0

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2

    .prologue
    .line 261
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    .prologue
    const/4 v2, 0x0

    .line 266
    if-nez p2, :cond_0

    .line 267
    iget-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity$RingtoneListAdapter;->this$0:Lcom/android/mms/ui/GFlipRingtonePickerActivity;

    invoke-virtual {v0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f040050

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 269
    :cond_0
    const v0, 0x7f0f013b

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 270
    const v1, 0x7f0f007c

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 271
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v3, p1, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v3, ". "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 272
    iget-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity$RingtoneListAdapter;->this$0:Lcom/android/mms/ui/GFlipRingtonePickerActivity;

    invoke-static {v0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->-get0(Lcom/android/mms/ui/GFlipRingtonePickerActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const-string/jumbo v2, "title"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 274
    return-object p2
.end method
