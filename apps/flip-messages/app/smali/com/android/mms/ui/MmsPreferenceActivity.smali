.class public Lcom/android/mms/ui/MmsPreferenceActivity;
.super Landroid/preference/PreferenceActivity;
.source "MmsPreferenceActivity.java"


# static fields
.field private static MMS_DELIVERY_REPORTS:Ljava/lang/String;

.field private static MMS_READ_REPORTS:Ljava/lang/String;

.field private static MSG_TYPE:Ljava/lang/String;

.field private static TAG:Ljava/lang/String;

.field private static TYPE_MMS:Ljava/lang/String;


# instance fields
.field private mMmsAutoRetrievialPref:Landroid/preference/SwitchPreference;

.field private mMmsDeliveryReportPref:Landroid/preference/Preference;

.field private mMmsDeliveryReportPrefSS:Landroid/preference/SwitchPreference;

.field private mMmsDeliveryReportPrefSub1:Landroid/preference/SwitchPreference;

.field private mMmsDeliveryReportPrefSub2:Landroid/preference/SwitchPreference;

.field private mMmsDuringPref:Landroid/preference/SwitchPreference;

.field private mMmsExpiryCard1Pref:Landroid/preference/ListPreference;

.field private mMmsExpiryCard2Pref:Landroid/preference/ListPreference;

.field private mMmsExpiryNoMultiPref:Landroid/preference/ListPreference;

.field private mMmsReadReportPref:Landroid/preference/Preference;

.field private mMmsReadReportPrefSS:Landroid/preference/SwitchPreference;

.field private mMmsReadReportPrefSub1:Landroid/preference/SwitchPreference;

.field private mMmsReadReportPrefSub2:Landroid/preference/SwitchPreference;

.field private mMmsSettingsPref:Landroid/preference/PreferenceScreen;

.field private mMmsValidityPref:Landroid/preference/Preference;


# direct methods
.method static synthetic -get0(Lcom/android/mms/ui/MmsPreferenceActivity;)Landroid/preference/ListPreference;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryCard1Pref:Landroid/preference/ListPreference;

    return-object v0
.end method

.method static synthetic -get1(Lcom/android/mms/ui/MmsPreferenceActivity;)Landroid/preference/ListPreference;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryCard2Pref:Landroid/preference/ListPreference;

    return-object v0
.end method

.method static synthetic -get2(Lcom/android/mms/ui/MmsPreferenceActivity;)Landroid/preference/ListPreference;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryNoMultiPref:Landroid/preference/ListPreference;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 45
    const-string/jumbo v0, "MmsPreferenceActivity"

    sput-object v0, Lcom/android/mms/ui/MmsPreferenceActivity;->TAG:Ljava/lang/String;

    .line 74
    const-string/jumbo v0, "mms_read_reports"

    sput-object v0, Lcom/android/mms/ui/MmsPreferenceActivity;->MMS_READ_REPORTS:Ljava/lang/String;

    .line 76
    const-string/jumbo v0, "mms_delivery_reports"

    sput-object v0, Lcom/android/mms/ui/MmsPreferenceActivity;->MMS_DELIVERY_REPORTS:Ljava/lang/String;

    .line 78
    const-string/jumbo v0, "mms"

    sput-object v0, Lcom/android/mms/ui/MmsPreferenceActivity;->TYPE_MMS:Ljava/lang/String;

    .line 80
    const-string/jumbo v0, "msg_type"

    sput-object v0, Lcom/android/mms/ui/MmsPreferenceActivity;->MSG_TYPE:Ljava/lang/String;

    .line 44
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 44
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    return-void
.end method

.method private createResource()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 107
    const v0, 0x7f050004

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsPreferenceActivity;->addPreferencesFromResource(I)V

    .line 108
    const-string/jumbo v0, "pref_key_mms_settings"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/PreferenceScreen;

    iput-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    .line 109
    const-string/jumbo v0, "pref_key_mms_delivery_reports"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPref:Landroid/preference/Preference;

    .line 110
    const-string/jumbo v0, "pref_key_mms_delivery_reports_ss"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/SwitchPreference;

    iput-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPrefSS:Landroid/preference/SwitchPreference;

    .line 112
    const-string/jumbo v0, "pref_key_mms_delivery_reports_card1"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 111
    check-cast v0, Landroid/preference/SwitchPreference;

    iput-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPrefSub1:Landroid/preference/SwitchPreference;

    .line 114
    const-string/jumbo v0, "pref_key_mms_delivery_reports_card2"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 113
    check-cast v0, Landroid/preference/SwitchPreference;

    iput-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPrefSub2:Landroid/preference/SwitchPreference;

    .line 115
    const-string/jumbo v0, "pref_key_mms_read_reports"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPref:Landroid/preference/Preference;

    .line 116
    const-string/jumbo v0, "pref_key_mms_read_reports_ss"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/SwitchPreference;

    iput-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPrefSS:Landroid/preference/SwitchPreference;

    .line 118
    const-string/jumbo v0, "pref_key_mms_read_reports_card1"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 117
    check-cast v0, Landroid/preference/SwitchPreference;

    iput-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPrefSub1:Landroid/preference/SwitchPreference;

    .line 120
    const-string/jumbo v0, "pref_key_mms_read_reports_card2"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 119
    check-cast v0, Landroid/preference/SwitchPreference;

    iput-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPrefSub2:Landroid/preference/SwitchPreference;

    .line 121
    const-string/jumbo v0, "pref_key_mms_auto_retrieval"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/SwitchPreference;

    iput-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsAutoRetrievialPref:Landroid/preference/SwitchPreference;

    .line 122
    const-string/jumbo v0, "pref_key_mms_retrieval_during_roaming"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/SwitchPreference;

    iput-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDuringPref:Landroid/preference/SwitchPreference;

    .line 123
    const-string/jumbo v0, "pref_key_mms_expiry"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsValidityPref:Landroid/preference/Preference;

    .line 124
    const-string/jumbo v0, "pref_key_mms_expiry_no_multi"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/ListPreference;

    iput-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryNoMultiPref:Landroid/preference/ListPreference;

    .line 125
    const-string/jumbo v0, "pref_key_mms_expiry_sim1"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/ListPreference;

    iput-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryCard1Pref:Landroid/preference/ListPreference;

    .line 126
    const-string/jumbo v0, "pref_key_mms_expiry_sim2"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/ListPreference;

    iput-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryCard2Pref:Landroid/preference/ListPreference;

    .line 127
    invoke-direct {p0}, Lcom/android/mms/ui/MmsPreferenceActivity;->setMmsExpiryPref()V

    .line 128
    invoke-static {}, Lcom/android/mms/MmsConfig;->getSMSDeliveryReportsEnabled()Z

    move-result v0

    if-nez v0, :cond_2

    .line 129
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 130
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPrefSS:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 131
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPrefSub1:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 132
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPrefSub2:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 167
    :cond_0
    :goto_0
    invoke-static {}, Lcom/android/mms/MmsConfig;->getMMSReadReportsEnabled()Z

    move-result v0

    if-nez v0, :cond_7

    .line 168
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 169
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPrefSS:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 170
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPrefSub1:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 171
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPrefSub2:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 200
    :cond_1
    :goto_1
    return-void

    .line 134
    :cond_2
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMultiSimEnabledMms()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 135
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPrefSS:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 136
    invoke-static {v2}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    if-nez v0, :cond_3

    .line 137
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 138
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    .line 139
    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPrefSub1:Landroid/preference/SwitchPreference;

    .line 138
    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 141
    :cond_3
    invoke-static {v3}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    if-nez v0, :cond_4

    .line 142
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 143
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    .line 144
    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPrefSub2:Landroid/preference/SwitchPreference;

    .line 143
    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 146
    :cond_4
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMsimIccCardActive()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 147
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    .line 148
    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPrefSub1:Landroid/preference/SwitchPreference;

    .line 147
    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 149
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    .line 150
    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPrefSub2:Landroid/preference/SwitchPreference;

    .line 149
    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 152
    :cond_5
    invoke-static {v2}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 153
    invoke-static {v3}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 152
    if-eqz v0, :cond_0

    .line 154
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    .line 155
    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPrefSub1:Landroid/preference/SwitchPreference;

    .line 154
    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 156
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    .line 157
    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPrefSub2:Landroid/preference/SwitchPreference;

    .line 156
    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 158
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 159
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPref:Landroid/preference/Preference;

    invoke-virtual {v0, v2}, Landroid/preference/Preference;->setEnabled(Z)V

    goto/16 :goto_0

    .line 162
    :cond_6
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 163
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPrefSub1:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 164
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPrefSub2:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto/16 :goto_0

    .line 173
    :cond_7
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMultiSimEnabledMms()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 174
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPrefSS:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 175
    invoke-static {v2}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    if-nez v0, :cond_8

    .line 176
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 177
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPrefSub1:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 179
    :cond_8
    invoke-static {v3}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    if-nez v0, :cond_9

    .line 180
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 181
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPrefSub2:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 183
    :cond_9
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMsimIccCardActive()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 184
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPrefSub1:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 185
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPrefSub2:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 187
    :cond_a
    invoke-static {v2}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 188
    invoke-static {v3}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 187
    if-eqz v0, :cond_1

    .line 189
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPrefSub1:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 190
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPrefSub2:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 191
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 192
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPref:Landroid/preference/Preference;

    invoke-virtual {v0, v2}, Landroid/preference/Preference;->setEnabled(Z)V

    goto/16 :goto_1

    .line 195
    :cond_b
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 196
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPrefSub1:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 197
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPrefSub2:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto/16 :goto_1
.end method

.method private setMmsExpiryPref()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 203
    invoke-virtual {p0}, Lcom/android/mms/ui/MmsPreferenceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080013

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 204
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMultiSimEnabledMms()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 205
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryNoMultiPref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 206
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMsimIccCardActive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 207
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryCard1Pref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 208
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryCard2Pref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 236
    :goto_0
    return-void

    .line 209
    :cond_0
    invoke-static {v2}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 210
    invoke-static {v3}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 209
    if-eqz v0, :cond_1

    .line 211
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryCard2Pref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 212
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsValidityPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 213
    invoke-direct {p0, v2}, Lcom/android/mms/ui/MmsPreferenceActivity;->setMmsExpirySummary(I)V

    goto :goto_0

    .line 214
    :cond_1
    invoke-static {v2}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    if-nez v0, :cond_2

    .line 215
    invoke-static {v3}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    .line 214
    if-eqz v0, :cond_2

    .line 216
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryCard1Pref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 217
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsValidityPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 218
    invoke-direct {p0, v3}, Lcom/android/mms/ui/MmsPreferenceActivity;->setMmsExpirySummary(I)V

    goto :goto_0

    .line 220
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryCard1Pref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 221
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryCard2Pref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 222
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsValidityPref:Landroid/preference/Preference;

    invoke-virtual {v0, v2}, Landroid/preference/Preference;->setEnabled(Z)V

    goto :goto_0

    .line 225
    :cond_3
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryCard1Pref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 226
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryCard2Pref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 227
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsValidityPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 228
    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/android/mms/ui/MmsPreferenceActivity;->setMmsExpirySummary(I)V

    goto :goto_0

    .line 231
    :cond_4
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryCard1Pref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 232
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryCard2Pref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 233
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryNoMultiPref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 234
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsSettingsPref:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsValidityPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto/16 :goto_0
.end method

.method private setMmsExpirySummary(I)V
    .locals 2

    .prologue
    .line 239
    packed-switch p1, :pswitch_data_0

    .line 292
    :goto_0
    return-void

    .line 241
    :pswitch_0
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryNoMultiPref:Landroid/preference/ListPreference;

    .line 242
    new-instance v1, Lcom/android/mms/ui/MmsPreferenceActivity$1;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/MmsPreferenceActivity$1;-><init>(Lcom/android/mms/ui/MmsPreferenceActivity;)V

    .line 241
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 255
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryNoMultiPref:Landroid/preference/ListPreference;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryNoMultiPref:Landroid/preference/ListPreference;

    invoke-virtual {v1}, Landroid/preference/ListPreference;->getEntry()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 258
    :pswitch_1
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryCard1Pref:Landroid/preference/ListPreference;

    .line 259
    new-instance v1, Lcom/android/mms/ui/MmsPreferenceActivity$2;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/MmsPreferenceActivity$2;-><init>(Lcom/android/mms/ui/MmsPreferenceActivity;)V

    .line 258
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 271
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryCard1Pref:Landroid/preference/ListPreference;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryCard1Pref:Landroid/preference/ListPreference;

    invoke-virtual {v1}, Landroid/preference/ListPreference;->getEntry()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 274
    :pswitch_2
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryCard2Pref:Landroid/preference/ListPreference;

    .line 275
    new-instance v1, Lcom/android/mms/ui/MmsPreferenceActivity$3;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/MmsPreferenceActivity$3;-><init>(Lcom/android/mms/ui/MmsPreferenceActivity;)V

    .line 274
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 287
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryCard2Pref:Landroid/preference/ListPreference;

    iget-object v1, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsExpiryCard2Pref:Landroid/preference/ListPreference;

    invoke-virtual {v1}, Landroid/preference/ListPreference;->getEntry()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 239
    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method private startMmsDownload()V
    .locals 4

    .prologue
    .line 339
    new-instance v0, Landroid/content/Intent;

    const-string/jumbo v1, "android.intent.action.ACTION_ENABLE_AUTO_RETRIEVE"

    .line 340
    const-class v2, Lcom/android/mms/transaction/TransactionService;

    const/4 v3, 0x0

    .line 339
    invoke-direct {v0, v1, v3, p0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsPreferenceActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 341
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .prologue
    .line 99
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    .line 100
    invoke-direct {p0}, Lcom/android/mms/ui/MmsPreferenceActivity;->createResource()V

    .line 101
    invoke-virtual {p0}, Lcom/android/mms/ui/MmsPreferenceActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    .line 102
    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayOptions(I)V

    .line 104
    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .prologue
    .line 345
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onDestroy()V

    .line 346
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 1

    .prologue
    .line 301
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 309
    const/4 v0, 0x0

    return v0

    .line 306
    :pswitch_0
    invoke-virtual {p0}, Lcom/android/mms/ui/MmsPreferenceActivity;->finish()V

    .line 307
    const/4 v0, 0x1

    return v0

    .line 301
    :pswitch_data_0
    .packed-switch 0x102002c
        :pswitch_0
    .end packed-switch
.end method

.method public onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
    .locals 3

    .prologue
    .line 315
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsDeliveryReportPref:Landroid/preference/Preference;

    if-ne p2, v0, :cond_1

    .line 316
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/MessagingReportsPreferenceActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 317
    sget-object v1, Lcom/android/mms/ui/MmsPreferenceActivity;->MSG_TYPE:Ljava/lang/String;

    sget-object v2, Lcom/android/mms/ui/MmsPreferenceActivity;->MMS_DELIVERY_REPORTS:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 318
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsPreferenceActivity;->startActivity(Landroid/content/Intent;)V

    .line 332
    :cond_0
    :goto_0
    invoke-super {p0, p1, p2}, Landroid/preference/PreferenceActivity;->onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z

    move-result v0

    return v0

    .line 319
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsReadReportPref:Landroid/preference/Preference;

    if-ne p2, v0, :cond_2

    .line 320
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/MessagingReportsPreferenceActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 321
    sget-object v1, Lcom/android/mms/ui/MmsPreferenceActivity;->MSG_TYPE:Ljava/lang/String;

    sget-object v2, Lcom/android/mms/ui/MmsPreferenceActivity;->MMS_READ_REPORTS:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 322
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsPreferenceActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 323
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsAutoRetrievialPref:Landroid/preference/SwitchPreference;

    if-ne p2, v0, :cond_3

    .line 324
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsAutoRetrievialPref:Landroid/preference/SwitchPreference;

    invoke-virtual {v0}, Landroid/preference/SwitchPreference;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 325
    invoke-direct {p0}, Lcom/android/mms/ui/MmsPreferenceActivity;->startMmsDownload()V

    goto :goto_0

    .line 327
    :cond_3
    iget-object v0, p0, Lcom/android/mms/ui/MmsPreferenceActivity;->mMmsValidityPref:Landroid/preference/Preference;

    if-ne p2, v0, :cond_0

    .line 328
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/MessagingExpiryPreferenceActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 329
    sget-object v1, Lcom/android/mms/ui/MmsPreferenceActivity;->MSG_TYPE:Ljava/lang/String;

    sget-object v2, Lcom/android/mms/ui/MmsPreferenceActivity;->TYPE_MMS:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 330
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/MmsPreferenceActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0
.end method

.method protected onResume()V
    .locals 0

    .prologue
    .line 296
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onResume()V

    .line 297
    return-void
.end method
