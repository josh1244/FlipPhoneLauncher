.class Lcom/android/ex/chips/RecipientEditTextView$10;
.super Landroid/os/AsyncTask;
.source "RecipientEditTextView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/ex/chips/RecipientEditTextView;->showAlternates(Lcom/android/ex/chips/recipientchip/DrawableRecipientChip;Landroid/widget/ListPopupWindow;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Landroid/widget/ListAdapter;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/ex/chips/RecipientEditTextView;

.field final synthetic val$alternatesPopup:Landroid/widget/ListPopupWindow;

.field final synthetic val$currentChip:Lcom/android/ex/chips/recipientchip/DrawableRecipientChip;


# direct methods
.method constructor <init>(Lcom/android/ex/chips/RecipientEditTextView;Lcom/android/ex/chips/recipientchip/DrawableRecipientChip;Landroid/widget/ListPopupWindow;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->this$0:Lcom/android/ex/chips/RecipientEditTextView;

    iput-object p2, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->val$currentChip:Lcom/android/ex/chips/recipientchip/DrawableRecipientChip;

    iput-object p3, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->val$alternatesPopup:Landroid/widget/ListPopupWindow;

    .line 2100
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Landroid/widget/ListAdapter;
    .locals 2

    .prologue
    .line 2103
    iget-object v0, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->this$0:Lcom/android/ex/chips/RecipientEditTextView;

    iget-object v1, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->val$currentChip:Lcom/android/ex/chips/recipientchip/DrawableRecipientChip;

    invoke-virtual {v0, v1}, Lcom/android/ex/chips/RecipientEditTextView;->createAlternatesAdapter(Lcom/android/ex/chips/recipientchip/DrawableRecipientChip;)Landroid/widget/ListAdapter;

    move-result-object v0

    return-object v0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 2101
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/ex/chips/RecipientEditTextView$10;->doInBackground([Ljava/lang/Void;)Landroid/widget/ListAdapter;

    move-result-object v0

    return-object v0
.end method

.method protected onPostExecute(Landroid/widget/ListAdapter;)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    const/4 v3, -0x1

    .line 2108
    iget-object v0, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->this$0:Lcom/android/ex/chips/RecipientEditTextView;

    invoke-static {v0}, Lcom/android/ex/chips/RecipientEditTextView;->-get5(Lcom/android/ex/chips/RecipientEditTextView;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2109
    return-void

    .line 2111
    :cond_0
    iget-object v0, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->this$0:Lcom/android/ex/chips/RecipientEditTextView;

    invoke-virtual {v0}, Lcom/android/ex/chips/RecipientEditTextView;->getLayout()Landroid/text/Layout;

    move-result-object v0

    iget-object v1, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->this$0:Lcom/android/ex/chips/RecipientEditTextView;

    iget-object v2, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->val$currentChip:Lcom/android/ex/chips/recipientchip/DrawableRecipientChip;

    invoke-static {v1, v2}, Lcom/android/ex/chips/RecipientEditTextView;->-wrap5(Lcom/android/ex/chips/RecipientEditTextView;Lcom/android/ex/chips/recipientchip/DrawableRecipientChip;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v0

    .line 2112
    iget-object v1, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->this$0:Lcom/android/ex/chips/RecipientEditTextView;

    invoke-static {v1, v0}, Lcom/android/ex/chips/RecipientEditTextView;->-wrap4(Lcom/android/ex/chips/RecipientEditTextView;I)I

    move-result v1

    .line 2116
    iget-object v2, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->val$alternatesPopup:Landroid/widget/ListPopupWindow;

    iget-object v0, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->this$0:Lcom/android/ex/chips/RecipientEditTextView;

    invoke-static {v0}, Lcom/android/ex/chips/RecipientEditTextView;->-get2(Lcom/android/ex/chips/RecipientEditTextView;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2117
    iget-object v0, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->this$0:Lcom/android/ex/chips/RecipientEditTextView;

    invoke-static {v0}, Lcom/android/ex/chips/RecipientEditTextView;->-get2(Lcom/android/ex/chips/RecipientEditTextView;)Landroid/view/View;

    move-result-object v0

    .line 2116
    :goto_0
    invoke-virtual {v2, v0}, Landroid/widget/ListPopupWindow;->setAnchorView(Landroid/view/View;)V

    .line 2118
    iget-object v0, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->val$alternatesPopup:Landroid/widget/ListPopupWindow;

    invoke-virtual {v0, v1}, Landroid/widget/ListPopupWindow;->setVerticalOffset(I)V

    .line 2119
    iget-object v0, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->val$alternatesPopup:Landroid/widget/ListPopupWindow;

    invoke-virtual {v0, p1}, Landroid/widget/ListPopupWindow;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 2120
    iget-object v0, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->val$alternatesPopup:Landroid/widget/ListPopupWindow;

    iget-object v1, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->this$0:Lcom/android/ex/chips/RecipientEditTextView;

    invoke-static {v1}, Lcom/android/ex/chips/RecipientEditTextView;->-get3(Lcom/android/ex/chips/RecipientEditTextView;)Landroid/widget/AdapterView$OnItemClickListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ListPopupWindow;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 2122
    iget-object v0, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->this$0:Lcom/android/ex/chips/RecipientEditTextView;

    invoke-static {v0, v3}, Lcom/android/ex/chips/RecipientEditTextView;->-set1(Lcom/android/ex/chips/RecipientEditTextView;I)I

    .line 2123
    iget-object v0, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->val$alternatesPopup:Landroid/widget/ListPopupWindow;

    invoke-virtual {v0}, Landroid/widget/ListPopupWindow;->show()V

    .line 2124
    iget-object v0, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->val$alternatesPopup:Landroid/widget/ListPopupWindow;

    invoke-virtual {v0}, Landroid/widget/ListPopupWindow;->getListView()Landroid/widget/ListView;

    move-result-object v0

    .line 2125
    invoke-virtual {v0, v4}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 2130
    iget-object v1, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->this$0:Lcom/android/ex/chips/RecipientEditTextView;

    invoke-static {v1}, Lcom/android/ex/chips/RecipientEditTextView;->-get6(Lcom/android/ex/chips/RecipientEditTextView;)I

    move-result v1

    if-eq v1, v3, :cond_1

    .line 2131
    iget-object v1, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->this$0:Lcom/android/ex/chips/RecipientEditTextView;

    invoke-static {v1}, Lcom/android/ex/chips/RecipientEditTextView;->-get6(Lcom/android/ex/chips/RecipientEditTextView;)I

    move-result v1

    invoke-virtual {v0, v1, v4}, Landroid/widget/ListView;->setItemChecked(IZ)V

    .line 2132
    iget-object v0, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->this$0:Lcom/android/ex/chips/RecipientEditTextView;

    invoke-static {v0, v3}, Lcom/android/ex/chips/RecipientEditTextView;->-set1(Lcom/android/ex/chips/RecipientEditTextView;I)I

    .line 2134
    :cond_1
    return-void

    .line 2117
    :cond_2
    iget-object v0, p0, Lcom/android/ex/chips/RecipientEditTextView$10;->this$0:Lcom/android/ex/chips/RecipientEditTextView;

    goto :goto_0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 2106
    check-cast p1, Landroid/widget/ListAdapter;

    invoke-virtual {p0, p1}, Lcom/android/ex/chips/RecipientEditTextView$10;->onPostExecute(Landroid/widget/ListAdapter;)V

    return-void
.end method
