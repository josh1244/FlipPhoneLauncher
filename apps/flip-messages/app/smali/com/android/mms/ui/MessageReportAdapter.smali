.class public Lcom/android/mms/ui/MessageReportAdapter;
.super Landroid/widget/ArrayAdapter;
.source "MessageReportAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter",
        "<",
        "Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List",
            "<",
            "Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 32
    const v0, 0x7f040034

    const v1, 0x7f0f008d

    invoke-direct {p0, p1, v0, v1, p2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;IILjava/util/List;)V

    .line 33
    return-void
.end method

.method private bind(Landroid/view/View;Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;)V
    .locals 8

    .prologue
    const/16 v7, 0x8

    const/4 v6, 0x0

    .line 51
    const v0, 0x7f0f008d

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 52
    const v1, 0x7f0f0073

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 53
    const v2, 0x7f0f00ed

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 54
    const v3, 0x7f0f00ec

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 55
    iget-object v4, p2, Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;->recipient:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 56
    const-string/jumbo v3, ""

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    :goto_0
    iget v0, p2, Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;->resId:I

    if-eqz v0, :cond_0

    .line 72
    iget v0, p2, Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;->resId:I

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 74
    :cond_0
    iget-object v0, p2, Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;->statusText:Ljava/lang/String;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 75
    return-void

    .line 58
    :cond_1
    iget-object v4, p2, Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;->recipient:Ljava/lang/String;

    invoke-static {v4, v6}, Lcom/android/mms/data/Contact;->get(Ljava/lang/String;Z)Lcom/android/mms/data/Contact;

    move-result-object v4

    .line 59
    invoke-virtual {v4}, Lcom/android/mms/data/Contact;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 60
    invoke-virtual {v4}, Lcom/android/mms/data/Contact;->existsInDatabase()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 61
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 62
    iget-object v4, p2, Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;->recipient:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 64
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 66
    :cond_2
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 68
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    .prologue
    .line 37
    invoke-virtual {p0, p1}, Lcom/android/mms/ui/MessageReportAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;

    .line 39
    if-nez p2, :cond_0

    .line 40
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageReportAdapter;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 41
    const v2, 0x7f040034

    .line 42
    const/4 v3, 0x0

    .line 41
    invoke-virtual {v1, v2, p3, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 45
    :cond_0
    invoke-direct {p0, p2, v0}, Lcom/android/mms/ui/MessageReportAdapter;->bind(Landroid/view/View;Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;)V

    .line 47
    return-object p2
.end method
