.class public Lcom/android/mms/util/ContactRecipientEntryUtils;
.super Ljava/lang/Object;
.source "ContactRecipientEntryUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/util/ContactRecipientEntryUtils$GroupQuery;,
        Lcom/android/mms/util/ContactRecipientEntryUtils$PhoneQuery;
    }
.end annotation


# static fields
.field public static final AUTHORITY_URI:Landroid/net/Uri;

.field public static final CONTENT_FILTER_MMS_URI:Landroid/net/Uri;

.field public static final CONTENT_URI:Landroid/net/Uri;

.field public static final CONTENT_URI_O:Landroid/net/Uri;

.field private static final GROUP_MEMBER_PROJECTION:[Ljava/lang/String;

.field private static final GROUP_PROJECTION:[Ljava/lang/String;

.field public static final NAME_ADDR_EMAIL_PATTERN:Ljava/util/regex/Pattern;

.field private static sPermissions:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 297
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    sput-object v0, Lcom/android/mms/util/ContactRecipientEntryUtils;->sPermissions:Ljava/util/Hashtable;

    .line 324
    const-string/jumbo v0, "content://com.android.contacts"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/android/mms/util/ContactRecipientEntryUtils;->AUTHORITY_URI:Landroid/net/Uri;

    .line 325
    sget-object v0, Lcom/android/mms/util/ContactRecipientEntryUtils;->AUTHORITY_URI:Landroid/net/Uri;

    const-string/jumbo v1, "data"

    invoke-static {v0, v1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/android/mms/util/ContactRecipientEntryUtils;->CONTENT_URI_O:Landroid/net/Uri;

    .line 326
    sget-object v0, Lcom/android/mms/util/ContactRecipientEntryUtils;->CONTENT_URI_O:Landroid/net/Uri;

    .line 327
    const-string/jumbo v1, "phones"

    .line 326
    invoke-static {v0, v1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/android/mms/util/ContactRecipientEntryUtils;->CONTENT_URI:Landroid/net/Uri;

    .line 328
    sget-object v0, Lcom/android/mms/util/ContactRecipientEntryUtils;->CONTENT_URI:Landroid/net/Uri;

    .line 329
    const-string/jumbo v1, "mms"

    .line 328
    invoke-static {v0, v1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/android/mms/util/ContactRecipientEntryUtils;->CONTENT_FILTER_MMS_URI:Landroid/net/Uri;

    .line 472
    const-string/jumbo v0, "\\s*(\"[^\"]*\"|[^<>\"]+)\\s*<([^<>]+)>\\s*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 471
    sput-object v0, Lcom/android/mms/util/ContactRecipientEntryUtils;->NAME_ADDR_EMAIL_PATTERN:Ljava/util/regex/Pattern;

    .line 483
    new-array v0, v5, [Ljava/lang/String;

    .line 484
    const-string/jumbo v1, "contact_id"

    aput-object v1, v0, v2

    .line 485
    const-string/jumbo v1, "display_name"

    aput-object v1, v0, v3

    .line 486
    const-string/jumbo v1, "data1"

    aput-object v1, v0, v4

    .line 483
    sput-object v0, Lcom/android/mms/util/ContactRecipientEntryUtils;->GROUP_MEMBER_PROJECTION:[Ljava/lang/String;

    .line 489
    new-array v0, v5, [Ljava/lang/String;

    .line 490
    const-string/jumbo v1, "_id"

    aput-object v1, v0, v2

    .line 491
    const-string/jumbo v1, "title"

    aput-object v1, v0, v3

    .line 492
    const-string/jumbo v1, "summ_phones"

    aput-object v1, v0, v4

    .line 489
    sput-object v0, Lcom/android/mms/util/ContactRecipientEntryUtils;->GROUP_PROJECTION:[Ljava/lang/String;

    .line 57
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static constructSendToDestinationEntry(Ljava/lang/String;)Lcom/android/ex/chips/RecipientEntry;
    .locals 14

    .prologue
    const-wide/16 v6, -0x3e9

    const/4 v1, 0x0

    .line 150
    const/16 v2, 0x28

    .line 151
    const/4 v4, -0x1

    .line 153
    const/4 v12, 0x1

    move-object v3, p0

    move-object v5, v1

    move-object v8, v1

    move-wide v9, v6

    move-object v11, v1

    move-object v13, v1

    .line 150
    invoke-static/range {v1 .. v13}, Lcom/android/ex/chips/RecipientEntry;->constructTopLevelEntry(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;JLjava/lang/Long;JLandroid/net/Uri;ZLjava/lang/String;)Lcom/android/ex/chips/RecipientEntry;

    move-result-object v1

    return-object v1
.end method

.method private static createGroupMemberSelection()Ljava/lang/String;
    .locals 2

    .prologue
    .line 542
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 543
    const-string/jumbo v1, "raw_contact_id IN ( SELECT DISTINCT raw_contact_id FROM view_data WHERE mimetype=? AND data1=?)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 546
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static createGroupMemberSelectionArgs(J)[Ljava/lang/String;
    .locals 2

    .prologue
    .line 550
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 551
    const-string/jumbo v1, "vnd.android.cursor.item/group_membership"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 552
    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 553
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method private static createGroupRecipientEntry(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;JLjava/lang/String;JLjava/lang/String;Z)Lcom/android/ex/chips/RecipientEntry;
    .locals 14

    .prologue
    .line 260
    const/4 v0, 0x2

    .line 262
    const/4 v8, 0x0

    const/4 v12, 0x1

    move-object v1, p0

    move v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p4

    move-wide/from16 v6, p5

    move-wide/from16 v9, p8

    move-object/from16 v11, p10

    move-object/from16 v13, p7

    .line 260
    invoke-static/range {v0 .. v13}, Lcom/android/ex/chips/RecipientEntry;->constructTopLevelEntryForGroup(ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;JLjava/lang/Long;JLjava/lang/String;ZLjava/lang/String;)Lcom/android/ex/chips/RecipientEntry;

    move-result-object v0

    return-object v0
.end method

.method private static createGroupSelection(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 364
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 365
    const-string/jumbo v1, "account_type NOT NULL AND account_name NOT NULL AND deleted!=1 AND title like \'%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 366
    const-string/jumbo v2, "%\'"

    .line 365
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 367
    const-string/jumbo v1, " AND (summ_phones<>0)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 368
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static createInvalideRecipientEntry(Ljava/lang/String;Z)Lcom/android/ex/chips/RecipientEntry;
    .locals 1

    .prologue
    .line 214
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/ex/chips/RecipientEntry;->constructInvalideTopLevelEntry(Ljava/lang/String;Z)Lcom/android/ex/chips/RecipientEntry;

    move-result-object v0

    return-object v0
.end method

.method public static createInvalideRecipientEntryForPhoneQuery(Ljava/lang/String;Z)Lcom/android/ex/chips/RecipientEntry;
    .locals 1

    .prologue
    .line 183
    invoke-static {p0, p1}, Lcom/android/mms/util/ContactRecipientEntryUtils;->createInvalideRecipientEntry(Ljava/lang/String;Z)Lcom/android/ex/chips/RecipientEntry;

    move-result-object v0

    return-object v0
.end method

.method public static createRecipientEntry(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;JLjava/lang/String;JLjava/lang/String;Z)Lcom/android/ex/chips/RecipientEntry;
    .locals 13

    .prologue
    .line 226
    if-eqz p11, :cond_0

    .line 228
    const/4 v7, 0x0

    .line 229
    const/4 v11, 0x1

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move-wide/from16 v5, p5

    move-wide/from16 v8, p8

    move-object/from16 v10, p10

    move-object/from16 v12, p7

    .line 227
    invoke-static/range {v0 .. v12}, Lcom/android/ex/chips/RecipientEntry;->constructTopLevelEntry(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;JLjava/lang/Long;JLjava/lang/String;ZLjava/lang/String;)Lcom/android/ex/chips/RecipientEntry;

    move-result-object v0

    return-object v0

    .line 232
    :cond_0
    const/4 v7, 0x0

    .line 233
    const/4 v11, 0x1

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move-wide/from16 v5, p5

    move-wide/from16 v8, p8

    move-object/from16 v10, p10

    move-object/from16 v12, p7

    .line 231
    invoke-static/range {v0 .. v12}, Lcom/android/ex/chips/RecipientEntry;->constructSecondLevelEntry(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;JLjava/lang/Long;JLjava/lang/String;ZLjava/lang/String;)Lcom/android/ex/chips/RecipientEntry;

    move-result-object v0

    return-object v0
.end method

.method public static createRecipientEntryByContact(Lcom/android/mms/data/Contact;Z)Lcom/android/ex/chips/RecipientEntry;
    .locals 12

    .prologue
    const/4 v10, 0x0

    .line 193
    invoke-virtual {p0}, Lcom/android/mms/data/Contact;->getPersonId()J

    move-result-wide v5

    .line 194
    invoke-virtual {p0}, Lcom/android/mms/data/Contact;->getName()Ljava/lang/String;

    move-result-object v0

    .line 196
    invoke-virtual {p0}, Lcom/android/mms/data/Contact;->getThumbnailUri()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 197
    invoke-virtual {p0}, Lcom/android/mms/data/Contact;->getThumbnailUri()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v10

    .line 199
    :cond_0
    invoke-virtual {p0}, Lcom/android/mms/data/Contact;->getNumber()Ljava/lang/String;

    move-result-object v2

    .line 200
    invoke-virtual {p0}, Lcom/android/mms/data/Contact;->getContactMethodType()I

    move-result v3

    .line 201
    invoke-virtual {p0}, Lcom/android/mms/data/Contact;->getLabel()Ljava/lang/String;

    move-result-object v4

    .line 202
    invoke-virtual {p0}, Lcom/android/mms/data/Contact;->getLookup()Ljava/lang/String;

    move-result-object v7

    .line 203
    invoke-virtual {p0}, Lcom/android/mms/data/Contact;->getContactMethodId()J

    move-result-wide v8

    .line 206
    const/16 v1, 0x28

    move v11, p1

    .line 205
    invoke-static/range {v0 .. v11}, Lcom/android/mms/util/ContactRecipientEntryUtils;->createRecipientEntry(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;JLjava/lang/String;JLjava/lang/String;Z)Lcom/android/ex/chips/RecipientEntry;

    move-result-object v0

    return-object v0
.end method

.method public static createRecipientEntryForGroupQuery(Landroid/content/Context;Landroid/database/Cursor;Z)Lcom/android/ex/chips/RecipientEntry;
    .locals 12

    .prologue
    const/4 v4, 0x0

    .line 244
    const-string/jumbo v0, "title"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 243
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 246
    const-string/jumbo v1, "summ_phones"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    .line 245
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 247
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    .line 248
    const/4 v5, 0x0

    aput-object v1, v3, v5

    const v1, 0x7f0a0241

    .line 247
    invoke-virtual {v2, v1, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 253
    const-wide/16 v8, -0x1

    .line 251
    const/16 v1, 0x28

    .line 252
    const/4 v3, -0x1

    const-wide/16 v5, -0x3ea

    move-object v7, v4

    move-object v10, v4

    move v11, p2

    .line 250
    invoke-static/range {v0 .. v11}, Lcom/android/mms/util/ContactRecipientEntryUtils;->createGroupRecipientEntry(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;JLjava/lang/String;JLjava/lang/String;Z)Lcom/android/ex/chips/RecipientEntry;

    move-result-object v0

    return-object v0
.end method

.method public static createRecipientEntryForPhoneQuery(Landroid/database/Cursor;Z)Lcom/android/ex/chips/RecipientEntry;
    .locals 13

    .prologue
    .line 162
    const/4 v1, 0x0

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 163
    const/4 v1, 0x1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 164
    const/4 v2, 0x2

    invoke-interface {p0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 165
    const/4 v2, 0x3

    invoke-interface {p0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 166
    const/4 v2, 0x4

    invoke-interface {p0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 167
    const/4 v2, 0x5

    invoke-interface {p0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 168
    const/4 v2, 0x6

    invoke-interface {p0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 174
    const/16 v2, 0x28

    move-wide v9, v6

    move v12, p1

    .line 173
    invoke-static/range {v1 .. v12}, Lcom/android/mms/util/ContactRecipientEntryUtils;->createRecipientEntry(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;JLjava/lang/String;JLjava/lang/String;Z)Lcom/android/ex/chips/RecipientEntry;

    move-result-object v1

    return-object v1
.end method

.method public static extractAddrSpec(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 475
    sget-object v0, Lcom/android/mms/util/ContactRecipientEntryUtils;->NAME_ADDR_EMAIL_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 477
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 478
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 480
    :cond_0
    return-object p0
.end method

.method public static filterDestination(Landroid/content/Context;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6

    .prologue
    const/4 v1, 0x0

    .line 270
    const-string/jumbo v0, "android.permission.READ_CONTACTS"

    invoke-static {p0, v0}, Lcom/android/mms/util/ContactRecipientEntryUtils;->hasPermission(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    move-object v0, p0

    move-object v2, v1

    move-object v3, v1

    move-object v4, v1

    move-object v5, v1

    .line 271
    invoke-static/range {v0 .. v5}, Lcom/android/mms/util/ContactRecipientEntryUtils;->performSynchronousQuery(Landroid/content/Context;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 273
    :cond_0
    invoke-static {p0, p1}, Lcom/android/mms/util/ContactRecipientEntryUtils;->filterPhones(Landroid/content/Context;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public static filterGroupDestination(Landroid/content/Context;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6

    .prologue
    const/4 v1, 0x0

    .line 291
    const-string/jumbo v0, "android.permission.READ_CONTACTS"

    invoke-static {p0, v0}, Lcom/android/mms/util/ContactRecipientEntryUtils;->hasPermission(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    move-object v0, p0

    move-object v2, v1

    move-object v3, v1

    move-object v4, v1

    move-object v5, v1

    .line 292
    invoke-static/range {v0 .. v5}, Lcom/android/mms/util/ContactRecipientEntryUtils;->performSynchronousQuery(Landroid/content/Context;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 294
    :cond_0
    invoke-static {p0, p1}, Lcom/android/mms/util/ContactRecipientEntryUtils;->filterGroups(Landroid/content/Context;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method private static filterGroups(Landroid/content/Context;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6

    .prologue
    const/4 v4, 0x0

    .line 358
    sget-object v1, Landroid/provider/ContactsContract$Groups;->CONTENT_SUMMARY_URI:Landroid/net/Uri;

    .line 359
    sget-object v2, Lcom/android/mms/util/ContactRecipientEntryUtils$GroupQuery;->PROJECTION:[Ljava/lang/String;

    .line 360
    invoke-static {p1}, Lcom/android/mms/util/ContactRecipientEntryUtils;->createGroupSelection(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v0, p0

    move-object v5, v4

    .line 359
    invoke-static/range {v0 .. v5}, Lcom/android/mms/util/ContactRecipientEntryUtils;->performSynchronousQuery(Landroid/content/Context;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method private static filterPhones(Landroid/content/Context;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6

    .prologue
    const/4 v3, 0x0

    .line 349
    sget-object v0, Lcom/android/mms/util/ContactRecipientEntryUtils;->CONTENT_FILTER_MMS_URI:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 351
    const-string/jumbo v1, "directory"

    const-wide/16 v4, 0x0

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    .line 349
    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v1

    .line 353
    sget-object v2, Lcom/android/mms/util/ContactRecipientEntryUtils$PhoneQuery;->PROJECTION:[Ljava/lang/String;

    .line 354
    const-string/jumbo v5, "sort_key"

    move-object v0, p0

    move-object v4, v3

    .line 353
    invoke-static/range {v0 .. v5}, Lcom/android/mms/util/ContactRecipientEntryUtils;->performSynchronousQuery(Landroid/content/Context;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public static formatDestination(Lcom/android/ex/chips/RecipientEntry;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 402
    invoke-virtual {p0}, Lcom/android/ex/chips/RecipientEntry;->getDestination()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/mms/util/ContactRecipientEntryUtils;->formatForDisplay(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static formatForDisplay(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .prologue
    .line 414
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 415
    const-string/jumbo v0, "\\D"

    const-string/jumbo v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x6

    if-ge v0, v1, :cond_1

    .line 416
    :cond_0
    return-object p0

    .line 418
    :cond_1
    invoke-static {}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->getInstance()Lcom/google/i18n/phonenumbers/PhoneNumberUtil;

    move-result-object v1

    .line 419
    invoke-static {}, Lcom/android/mms/util/ContactRecipientEntryUtils;->getLocaleCountry()Ljava/lang/String;

    move-result-object v0

    .line 420
    invoke-virtual {v1, v0}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->getCountryCodeForRegion(Ljava/lang/String;)I

    move-result v2

    .line 422
    :try_start_0
    invoke-virtual {v1, p0, v0}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->parse(Ljava/lang/String;Ljava/lang/String;)Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;

    move-result-object v3

    .line 424
    if-lez v2, :cond_2

    invoke-virtual {v3}, Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;->getCountryCode()I

    move-result v0

    if-ne v0, v2, :cond_2

    .line 425
    sget-object v0, Lcom/google/i18n/phonenumbers/PhoneNumberUtil$PhoneNumberFormat;->NATIONAL:Lcom/google/i18n/phonenumbers/PhoneNumberUtil$PhoneNumberFormat;

    .line 426
    :goto_0
    invoke-virtual {v1, v3, v0}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->format(Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;Lcom/google/i18n/phonenumbers/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 425
    :cond_2
    sget-object v0, Lcom/google/i18n/phonenumbers/PhoneNumberUtil$PhoneNumberFormat;->INTERNATIONAL:Lcom/google/i18n/phonenumbers/PhoneNumberUtil$PhoneNumberFormat;
    :try_end_0
    .catch Lcom/google/i18n/phonenumbers/NumberParseException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 427
    :catch_0
    move-exception v0

    .line 428
    return-object p0
.end method

.method public static getDisplayNameForContactList(Landroid/content/Context;Lcom/android/ex/chips/RecipientEntry;)Ljava/lang/String;
    .locals 4

    .prologue
    .line 391
    invoke-virtual {p1}, Lcom/android/ex/chips/RecipientEntry;->getContactId()J

    move-result-wide v0

    const-wide/16 v2, -0x3e9

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 392
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    .line 393
    invoke-static {p1}, Lcom/android/mms/util/ContactRecipientEntryUtils;->formatDestination(Lcom/android/ex/chips/RecipientEntry;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const v2, 0x7f0a0239

    .line 392
    invoke-virtual {v0, v2, v1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 394
    :cond_0
    invoke-virtual {p1}, Lcom/android/ex/chips/RecipientEntry;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 395
    invoke-virtual {p1}, Lcom/android/ex/chips/RecipientEntry;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 397
    :cond_1
    invoke-static {p1}, Lcom/android/mms/util/ContactRecipientEntryUtils;->formatDestination(Lcom/android/ex/chips/RecipientEntry;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getGroupId(Landroid/content/Context;Ljava/lang/String;)J
    .locals 8

    .prologue
    const/4 v4, 0x0

    .line 522
    const-wide/16 v6, -0x1

    .line 524
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 525
    const-string/jumbo v0, "account_type NOT NULL AND account_name NOT NULL AND deleted!=1 AND title=\'"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 527
    const-string/jumbo v1, "\'"

    .line 525
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 528
    const-string/jumbo v0, " AND (summ_phones<>0)"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 530
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Landroid/provider/ContactsContract$Groups;->CONTENT_SUMMARY_URI:Landroid/net/Uri;

    .line 531
    sget-object v2, Lcom/android/mms/util/ContactRecipientEntryUtils;->GROUP_PROJECTION:[Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v5, v4

    .line 530
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 532
    if-eqz v2, :cond_1

    move-wide v0, v6

    .line 533
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 534
    const-string/jumbo v0, "_id"

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    goto :goto_0

    .line 536
    :cond_0
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 538
    :goto_1
    return-wide v0

    :cond_1
    move-wide v0, v6

    goto :goto_1
.end method

.method public static getGroupsMembers(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List",
            "<",
            "Lcom/android/ex/chips/RecipientEntry;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v5, 0x0

    .line 497
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 499
    invoke-static {p0, p1}, Lcom/android/mms/util/ContactRecipientEntryUtils;->getGroupId(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v8

    .line 500
    const-wide/16 v0, -0x1

    cmp-long v0, v8, v0

    if-nez v0, :cond_0

    .line 501
    return-object v5

    .line 504
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 505
    sget-object v1, Landroid/provider/ContactsContract$CommonDataKinds$Phone;->CONTENT_URI:Landroid/net/Uri;

    sget-object v2, Lcom/android/mms/util/ContactRecipientEntryUtils;->GROUP_MEMBER_PROJECTION:[Ljava/lang/String;

    .line 506
    invoke-static {}, Lcom/android/mms/util/ContactRecipientEntryUtils;->createGroupMemberSelection()Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v9}, Lcom/android/mms/util/ContactRecipientEntryUtils;->createGroupMemberSelectionArgs(J)[Ljava/lang/String;

    move-result-object v4

    .line 504
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 507
    if-eqz v0, :cond_2

    .line 508
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 510
    const-string/jumbo v1, "display_name"

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    .line 509
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 511
    const-string/jumbo v2, "data1"

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 513
    const/4 v3, 0x1

    .line 512
    invoke-static {v1, v2, v3}, Lcom/android/ex/chips/RecipientEntry;->constructGeneratedEntry(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/ex/chips/RecipientEntry;

    move-result-object v1

    .line 514
    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 516
    :cond_1
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 518
    :cond_2
    return-object v6
.end method

.method private static getLocaleCountry()Ljava/lang/String;
    .locals 2

    .prologue
    .line 437
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v0

    .line 438
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 439
    const/4 v0, 0x0

    return-object v0

    .line 441
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static hasPermission(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 306
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x17

    if-lt v0, v3, :cond_3

    .line 310
    sget-object v0, Lcom/android/mms/util/ContactRecipientEntryUtils;->sPermissions:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 311
    sget-object v0, Lcom/android/mms/util/ContactRecipientEntryUtils;->sPermissions:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v3, -0x1

    if-ne v0, v3, :cond_1

    .line 313
    :cond_0
    invoke-virtual {p0, p1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    .line 314
    sget-object v3, Lcom/android/mms/util/ContactRecipientEntryUtils;->sPermissions:Ljava/util/Hashtable;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, p1, v0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 316
    :cond_1
    sget-object v0, Lcom/android/mms/util/ContactRecipientEntryUtils;->sPermissions:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_2

    move v0, v1

    :goto_0
    return v0

    :cond_2
    move v0, v2

    goto :goto_0

    .line 318
    :cond_3
    return v1
.end method

.method public static isEmailAddress(Ljava/lang/String;)Z
    .locals 2

    .prologue
    .line 458
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 459
    const/4 v0, 0x0

    return v0

    .line 462
    :cond_0
    invoke-static {p0}, Lcom/android/mms/util/ContactRecipientEntryUtils;->extractAddrSpec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 463
    sget-object v1, Landroid/util/Patterns;->EMAIL_ADDRESS:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 464
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    return v0
.end method

.method public static isSendToDestinationContact(Lcom/android/ex/chips/RecipientEntry;)Z
    .locals 4

    .prologue
    .line 142
    invoke-virtual {p0}, Lcom/android/ex/chips/RecipientEntry;->getContactId()J

    move-result-wide v0

    const-wide/16 v2, -0x3e9

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static isValidSmsMmsDestination(Ljava/lang/String;)Z
    .locals 1

    .prologue
    .line 448
    invoke-static {p0}, Landroid/telephony/PhoneNumberUtils;->isWellFormedSmsAddress(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 449
    invoke-static {p0}, Lcom/android/mms/util/ContactRecipientEntryUtils;->isEmailAddress(Ljava/lang/String;)Z

    move-result v0

    .line 448
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private static performSynchronousQuery(Landroid/content/Context;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6

    .prologue
    const/4 v0, 0x0

    .line 374
    if-nez p1, :cond_0

    .line 375
    return-object v0

    .line 377
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method
