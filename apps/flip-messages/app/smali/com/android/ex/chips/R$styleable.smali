.class public final Lcom/android/ex/chips/R$styleable;
.super Ljava/lang/Object;
.source "R.java"


# static fields
.field public static final MaterialProgressBar:[I

.field public static final RecipientEditTextView:[I

.field public static final RecipientEditTextView_avatarPosition:I = 0x0

.field public static final RecipientEditTextView_chipBackground:I = 0x1

.field public static final RecipientEditTextView_chipDelete:I = 0x2

.field public static final RecipientEditTextView_chipFontSize:I = 0x3

.field public static final RecipientEditTextView_chipHeight:I = 0x4

.field public static final RecipientEditTextView_chipPadding:I = 0x5

.field public static final RecipientEditTextView_disableDelete:I = 0x6

.field public static final RecipientEditTextView_invalidChipBackground:I = 0x7

.field public static final RecipientEditTextView_unselectedChipBackgroundColor:I = 0x9

.field public static final RecipientEditTextView_unselectedChipTextColor:I = 0xa

.field public static final maxHeightScrollView:[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    .line 2933
    const/high16 v0, 0x7f010000

    const v1, 0x7f010001

    const v2, 0x7f010002

    const v3, 0x7f010003

    .line 2932
    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v0

    sput-object v0, Lcom/android/ex/chips/R$styleable;->MaterialProgressBar:[I

    .line 3024
    const/16 v0, 0xb

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/android/ex/chips/R$styleable;->RecipientEditTextView:[I

    .line 3177
    const/4 v0, 0x1

    new-array v0, v0, [I

    .line 3178
    const v1, 0x1010120

    const/4 v2, 0x0

    aput v1, v0, v2

    .line 3177
    sput-object v0, Lcom/android/ex/chips/R$styleable;->maxHeightScrollView:[I

    .line 2915
    return-void

    .line 3024
    :array_0
    .array-data 4
        0x7f010004
        0x7f010005
        0x7f010006
        0x7f010007
        0x7f010008
        0x7f010009
        0x7f01000a
        0x7f01000b
        0x7f01000c
        0x7f01000d
        0x7f01000e
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 2915
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
