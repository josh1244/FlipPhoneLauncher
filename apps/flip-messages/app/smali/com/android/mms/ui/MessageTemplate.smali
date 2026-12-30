.class public Lcom/android/mms/ui/MessageTemplate;
.super Landroid/app/Activity;
.source "MessageTemplate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/ui/MessageTemplate$1;,
        Lcom/android/mms/ui/MessageTemplate$2;,
        Lcom/android/mms/ui/MessageTemplate$3;,
        Lcom/android/mms/ui/MessageTemplate$4;,
        Lcom/android/mms/ui/MessageTemplate$5;,
        Lcom/android/mms/ui/MessageTemplate$6;
    }
.end annotation


# instance fields
.field private final DBG:Z

.field private final TEMPLATE_MAX_LENGTH:I

.field private editSMSTempClick:Landroid/widget/AdapterView$OnItemClickListener;

.field private editSmsTempClickOK:Landroid/content/DialogInterface$OnClickListener;

.field private mAdapterContent:Landroid/widget/SimpleCursorAdapter;

.field private mEditDlg:Landroid/app/AlertDialog;

.field private mLvContent:Landroid/widget/ListView;

.field private mNewDlg:Landroid/app/AlertDialog;

.field private mNewSmsTemp:Landroid/widget/AdapterView$OnItemClickListener;

.field private final mTemplateWatcher:Landroid/text/TextWatcher;

.field private menuItemClickListener:Landroid/view/MenuItem$OnMenuItemClickListener;

.field public newSmsTempClickOK:Landroid/content/DialogInterface$OnClickListener;

.field private position:I


# direct methods
.method static synthetic -get0(Lcom/android/mms/ui/MessageTemplate;)Landroid/widget/SimpleCursorAdapter;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mAdapterContent:Landroid/widget/SimpleCursorAdapter;

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/mms/ui/MessageTemplate;)Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mLvContent:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic -get2(Lcom/android/mms/ui/MessageTemplate;)I
    .locals 1

    iget v0, p0, Lcom/android/mms/ui/MessageTemplate;->position:I

    return v0
.end method

.method static synthetic -set0(Lcom/android/mms/ui/MessageTemplate;I)I
    .locals 0

    iput p1, p0, Lcom/android/mms/ui/MessageTemplate;->position:I

    return p1
.end method

.method static synthetic -wrap0(Lcom/android/mms/ui/MessageTemplate;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/MessageTemplate;->createEditMessageDialog(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic -wrap1(Lcom/android/mms/ui/MessageTemplate;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/MessageTemplate;->createNewMessageDialog(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 93
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 96
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/mms/ui/MessageTemplate;->DBG:Z

    .line 100
    iput-object v1, p0, Lcom/android/mms/ui/MessageTemplate;->mLvContent:Landroid/widget/ListView;

    .line 101
    iput-object v1, p0, Lcom/android/mms/ui/MessageTemplate;->mAdapterContent:Landroid/widget/SimpleCursorAdapter;

    .line 102
    iput-object v1, p0, Lcom/android/mms/ui/MessageTemplate;->mEditDlg:Landroid/app/AlertDialog;

    .line 103
    iput-object v1, p0, Lcom/android/mms/ui/MessageTemplate;->mNewDlg:Landroid/app/AlertDialog;

    .line 104
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/mms/ui/MessageTemplate;->position:I

    .line 105
    const/16 v0, 0x3e8

    iput v0, p0, Lcom/android/mms/ui/MessageTemplate;->TEMPLATE_MAX_LENGTH:I

    .line 107
    new-instance v0, Lcom/android/mms/ui/MessageTemplate$1;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/MessageTemplate$1;-><init>(Lcom/android/mms/ui/MessageTemplate;)V

    iput-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->menuItemClickListener:Landroid/view/MenuItem$OnMenuItemClickListener;

    .line 133
    new-instance v0, Lcom/android/mms/ui/MessageTemplate$2;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/MessageTemplate$2;-><init>(Lcom/android/mms/ui/MessageTemplate;)V

    .line 132
    iput-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->editSMSTempClick:Landroid/widget/AdapterView$OnItemClickListener;

    .line 146
    new-instance v0, Lcom/android/mms/ui/MessageTemplate$3;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/MessageTemplate$3;-><init>(Lcom/android/mms/ui/MessageTemplate;)V

    iput-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->editSmsTempClickOK:Landroid/content/DialogInterface$OnClickListener;

    .line 187
    new-instance v0, Lcom/android/mms/ui/MessageTemplate$4;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/MessageTemplate$4;-><init>(Lcom/android/mms/ui/MessageTemplate;)V

    iput-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mNewSmsTemp:Landroid/widget/AdapterView$OnItemClickListener;

    .line 197
    new-instance v0, Lcom/android/mms/ui/MessageTemplate$5;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/MessageTemplate$5;-><init>(Lcom/android/mms/ui/MessageTemplate;)V

    .line 196
    iput-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->newSmsTempClickOK:Landroid/content/DialogInterface$OnClickListener;

    .line 343
    new-instance v0, Lcom/android/mms/ui/MessageTemplate$6;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/MessageTemplate$6;-><init>(Lcom/android/mms/ui/MessageTemplate;)V

    iput-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mTemplateWatcher:Landroid/text/TextWatcher;

    .line 93
    return-void
.end method

.method private createEditMessageDialog(Ljava/lang/String;)V
    .locals 3

    .prologue
    .line 385
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 386
    const v1, 0x7f04001c

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 387
    const v0, 0x7f0f0090

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 388
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 389
    iget-object v2, p0, Lcom/android/mms/ui/MessageTemplate;->mTemplateWatcher:Landroid/text/TextWatcher;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 390
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 391
    const v2, 0x7f0a0183

    invoke-virtual {p0, v2}, Lcom/android/mms/ui/MessageTemplate;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    .line 390
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 393
    iget-object v1, p0, Lcom/android/mms/ui/MessageTemplate;->editSmsTempClickOK:Landroid/content/DialogInterface$OnClickListener;

    const v2, 0x7f0a0099

    .line 390
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 395
    new-instance v1, Lcom/android/mms/ui/MessageTemplate$8;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/MessageTemplate$8;-><init>(Lcom/android/mms/ui/MessageTemplate;)V

    .line 394
    const v2, 0x7f0a009a

    .line 390
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mEditDlg:Landroid/app/AlertDialog;

    .line 399
    iget-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mEditDlg:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 400
    return-void
.end method

.method private createNewMessageDialog(Ljava/lang/String;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 362
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 363
    const v1, 0x7f04001c

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 364
    const v0, 0x7f0f0090

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 365
    iget-object v2, p0, Lcom/android/mms/ui/MessageTemplate;->mTemplateWatcher:Landroid/text/TextWatcher;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 366
    if-eqz p1, :cond_0

    .line 367
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 370
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setSelection(I)V

    .line 372
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 373
    const v2, 0x7f0a0184

    invoke-virtual {p0, v2}, Lcom/android/mms/ui/MessageTemplate;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    .line 372
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 375
    iget-object v1, p0, Lcom/android/mms/ui/MessageTemplate;->newSmsTempClickOK:Landroid/content/DialogInterface$OnClickListener;

    const v2, 0x104000a

    .line 372
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 377
    new-instance v1, Lcom/android/mms/ui/MessageTemplate$7;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/MessageTemplate$7;-><init>(Lcom/android/mms/ui/MessageTemplate;)V

    .line 376
    const/high16 v2, 0x1040000

    .line 372
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mNewDlg:Landroid/app/AlertDialog;

    .line 381
    iget-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mNewDlg:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 382
    return-void
.end method

.method private hideDialogSoftKeyboard(Landroid/app/Dialog;)V
    .locals 3

    .prologue
    .line 295
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 296
    const v0, 0x7f0f0090

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 298
    const-string/jumbo v1, "input_method"

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/MessageTemplate;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    .line 299
    invoke-virtual {v0}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 301
    :cond_0
    return-void
.end method

.method private resumePreviousDialog(Landroid/os/Bundle;)V
    .locals 1

    .prologue
    .line 330
    if-nez p1, :cond_0

    .line 331
    return-void

    .line 333
    :cond_0
    const-string/jumbo v0, "new_message"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 334
    const-string/jumbo v0, "new_message"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/mms/ui/MessageTemplate;->createNewMessageDialog(Ljava/lang/String;)V

    .line 337
    :cond_1
    const-string/jumbo v0, "edit_pos"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 338
    const-string/jumbo v0, "edit_pos"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/MessageTemplate;->position:I

    .line 339
    const-string/jumbo v0, "edit_message"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/mms/ui/MessageTemplate;->createEditMessageDialog(Ljava/lang/String;)V

    .line 341
    :cond_2
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 8

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x1

    const/4 v2, 0x0

    .line 225
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 226
    invoke-static {p0}, Lcom/android/mms/ui/MessageUtils;->checkPermissionsIfNeeded(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 227
    return-void

    .line 229
    :cond_0
    const v0, 0x7f040035

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MessageTemplate;->setContentView(I)V

    .line 231
    const v0, 0x7f0f00ef

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MessageTemplate;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mLvContent:Landroid/widget/ListView;

    .line 232
    const-string/jumbo v0, "content://com.ham.flipmessages.MessageTemplateProvider/messages"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    move-object v0, p0

    move-object v3, v2

    move-object v4, v2

    move-object v5, v2

    .line 233
    invoke-virtual/range {v0 .. v5}, Lcom/android/mms/ui/MessageTemplate;->managedQuery(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 234
    if-eqz v3, :cond_1

    .line 235
    new-instance v0, Landroid/widget/SimpleCursorAdapter;

    .line 238
    new-array v4, v6, [Ljava/lang/String;

    const-string/jumbo v1, "message"

    aput-object v1, v4, v7

    .line 239
    new-array v5, v6, [I

    const v1, 0x1020014

    aput v1, v5, v7

    .line 236
    const v2, 0x1090003

    move-object v1, p0

    .line 235
    invoke-direct/range {v0 .. v5}, Landroid/widget/SimpleCursorAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;[Ljava/lang/String;[I)V

    iput-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mAdapterContent:Landroid/widget/SimpleCursorAdapter;

    .line 240
    iget-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mLvContent:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/android/mms/ui/MessageTemplate;->mAdapterContent:Landroid/widget/SimpleCursorAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 241
    iget-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mLvContent:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/android/mms/ui/MessageTemplate;->editSMSTempClick:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 249
    :goto_0
    invoke-direct {p0, p1}, Lcom/android/mms/ui/MessageTemplate;->resumePreviousDialog(Landroid/os/Bundle;)V

    .line 251
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageTemplate;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    .line 252
    invoke-virtual {v0, v6}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 253
    return-void

    .line 245
    :cond_1
    const-string/jumbo v0, "MessageTemplate"

    const-string/jumbo v1, "Get message teamplate from content provider failed!"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 218
    const v0, 0x7f0a0185

    invoke-interface {p1, v0}, Landroid/view/ContextMenu;->setHeaderTitle(I)Landroid/view/ContextMenu;

    .line 219
    const v0, 0x7f0a0187

    invoke-interface {p1, v1, v1, v1, v0}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v0

    .line 220
    iget-object v1, p0, Lcom/android/mms/ui/MessageTemplate;->menuItemClickListener:Landroid/view/MenuItem$OnMenuItemClickListener;

    .line 219
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 221
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .prologue
    .line 277
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageTemplate;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0e0006

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 278
    const/4 v0, 0x1

    return v0
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 305
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 306
    iget-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mEditDlg:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    .line 307
    iget-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mEditDlg:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 308
    :cond_0
    iput-object v1, p0, Lcom/android/mms/ui/MessageTemplate;->mEditDlg:Landroid/app/AlertDialog;

    .line 309
    iget-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mNewDlg:Landroid/app/AlertDialog;

    if-eqz v0, :cond_1

    .line 310
    iget-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mNewDlg:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 311
    :cond_1
    iput-object v1, p0, Lcom/android/mms/ui/MessageTemplate;->mNewDlg:Landroid/app/AlertDialog;

    .line 312
    return-void
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    .prologue
    .line 404
    const/16 v0, 0x52

    if-ne p1, v0, :cond_0

    .line 406
    const/4 v0, 0x1

    return v0

    .line 408
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 283
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 291
    const/4 v0, 0x0

    return v0

    .line 285
    :sswitch_0
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/mms/ui/MessageTemplate;->createNewMessageDialog(Ljava/lang/String;)V

    .line 286
    return v1

    .line 288
    :sswitch_1
    invoke-virtual {p0}, Lcom/android/mms/ui/MessageTemplate;->finish()V

    .line 289
    return v1

    .line 283
    nop

    :sswitch_data_0
    .sparse-switch
        0x102002c -> :sswitch_1
        0x7f0f0187 -> :sswitch_0
    .end sparse-switch
.end method

.method public onPause()V
    .locals 1

    .prologue
    .line 263
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 264
    iget-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mLvContent:Landroid/widget/ListView;

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MessageTemplate;->unregisterForContextMenu(Landroid/view/View;)V

    .line 265
    return-void
.end method

.method public onResume()V
    .locals 1

    .prologue
    .line 257
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 258
    iget-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mLvContent:Landroid/widget/ListView;

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MessageTemplate;->registerForContextMenu(Landroid/view/View;)V

    .line 259
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 3

    .prologue
    const v2, 0x7f0f0090

    .line 316
    iget-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mNewDlg:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mNewDlg:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 317
    iget-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mNewDlg:Landroid/app/AlertDialog;

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 318
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    .line 319
    const-string/jumbo v1, "new_message"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 321
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mEditDlg:Landroid/app/AlertDialog;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mEditDlg:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 322
    iget-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mEditDlg:Landroid/app/AlertDialog;

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 323
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    .line 324
    const-string/jumbo v1, "edit_message"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 325
    const-string/jumbo v0, "edit_pos"

    iget v1, p0, Lcom/android/mms/ui/MessageTemplate;->position:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 327
    :cond_1
    return-void
.end method

.method protected onStop()V
    .locals 1

    .prologue
    .line 269
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 271
    iget-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mNewDlg:Landroid/app/AlertDialog;

    invoke-direct {p0, v0}, Lcom/android/mms/ui/MessageTemplate;->hideDialogSoftKeyboard(Landroid/app/Dialog;)V

    .line 272
    iget-object v0, p0, Lcom/android/mms/ui/MessageTemplate;->mEditDlg:Landroid/app/AlertDialog;

    invoke-direct {p0, v0}, Lcom/android/mms/ui/MessageTemplate;->hideDialogSoftKeyboard(Landroid/app/Dialog;)V

    .line 273
    return-void
.end method
