.class public Lcom/android/mms/ui/SmsPreferenceActivity;
.super Landroid/preference/PreferenceActivity;
.source "SmsPreferenceActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/ui/SmsPreferenceActivity$1;,
        Lcom/android/mms/ui/SmsPreferenceActivity$MyAlertDialogFragment;,
        Lcom/android/mms/ui/SmsPreferenceActivity$MyEditDialogFragment;,
        Lcom/android/mms/ui/SmsPreferenceActivity$SmscHandler;
    }
.end annotation


# static fields
.field private static MSG_TYPE:Ljava/lang/String;

.field private static SMS_CENTER_NUMBER_SIM1:Ljava/lang/String;

.field private static SMS_CENTER_NUMBER_SIM2:Ljava/lang/String;

.field private static SMS_DELIVERY_REPORTS:Ljava/lang/String;

.field private static TAG:Ljava/lang/String;

.field private static TYPE_SMS:Ljava/lang/String;

.field private static mHandler:Lcom/android/mms/ui/SmsPreferenceActivity$SmscHandler;


# instance fields
.field private mManageSim1Pref:Landroid/preference/Preference;

.field private mManageSim2Pref:Landroid/preference/Preference;

.field private mManageSimNoMultiPref:Landroid/preference/Preference;

.field private mManageSimPref:Landroid/preference/Preference;

.field private mReceiver:Landroid/content/BroadcastReceiver;

.field private mSmsCenterNumber:Landroid/preference/Preference;

.field private mSmsCenterNumberSS:Landroid/preference/Preference;

.field private mSmsCenterNumberSim1:Landroid/preference/Preference;

.field private mSmsCenterNumberSim2:Landroid/preference/Preference;

.field private mSmsDeliveryReportNoMultiPref:Landroid/preference/Preference;

.field private mSmsDeliveryReportPref:Landroid/preference/Preference;

.field private mSmsDeliveryReportSim1Pref:Landroid/preference/SwitchPreference;

.field private mSmsDeliveryReportSim2Pref:Landroid/preference/SwitchPreference;

.field private mSmsSignatureEditPref:Landroid/preference/EditTextPreference;

.field private mSmsSignaturePref:Landroid/preference/SwitchPreference;

.field private mSmsStorePref1:Landroid/preference/ListPreference;

.field private mSmsStorePref2:Landroid/preference/ListPreference;

.field private mSmsStorePrefDualSim:Landroid/preference/Preference;

.field private mSmsStorePrefSingleSim:Landroid/preference/ListPreference;

.field private mSmsTemplatePref:Landroid/preference/Preference;

.field private mSmsValidityNoMultiPref:Landroid/preference/ListPreference;

.field private mSmsValidityPref:Landroid/preference/Preference;

.field private mSmsValiditysim1Pref:Landroid/preference/ListPreference;

.field private mSmsValiditysim2Pref:Landroid/preference/ListPreference;

.field private mSmscPrefList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Landroid/preference/Preference;",
            ">;"
        }
    .end annotation
.end field

.field private mWapPushPref:Landroid/preference/SwitchPreference;

.field private prefSmsSettings:Landroid/preference/PreferenceScreen;


# direct methods
.method static synthetic -get0()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/android/mms/ui/SmsPreferenceActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic -get1()Lcom/android/mms/ui/SmsPreferenceActivity$SmscHandler;
    .locals 1

    sget-object v0, Lcom/android/mms/ui/SmsPreferenceActivity;->mHandler:Lcom/android/mms/ui/SmsPreferenceActivity$SmscHandler;

    return-object v0
.end method

.method static synthetic -get2(Lcom/android/mms/ui/SmsPreferenceActivity;)Landroid/preference/ListPreference;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePref1:Landroid/preference/ListPreference;

    return-object v0
.end method

.method static synthetic -get3(Lcom/android/mms/ui/SmsPreferenceActivity;)Landroid/preference/ListPreference;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePref2:Landroid/preference/ListPreference;

    return-object v0
.end method

.method static synthetic -get4(Lcom/android/mms/ui/SmsPreferenceActivity;)Landroid/preference/ListPreference;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePrefSingleSim:Landroid/preference/ListPreference;

    return-object v0
.end method

.method static synthetic -get5(Lcom/android/mms/ui/SmsPreferenceActivity;)Landroid/preference/ListPreference;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValidityNoMultiPref:Landroid/preference/ListPreference;

    return-object v0
.end method

.method static synthetic -get6(Lcom/android/mms/ui/SmsPreferenceActivity;)Landroid/preference/ListPreference;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValiditysim1Pref:Landroid/preference/ListPreference;

    return-object v0
.end method

.method static synthetic -get7(Lcom/android/mms/ui/SmsPreferenceActivity;)Landroid/preference/ListPreference;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValiditysim2Pref:Landroid/preference/ListPreference;

    return-object v0
.end method

.method static synthetic -wrap0(Lcom/android/mms/ui/SmsPreferenceActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-direct {p0, p1}, Lcom/android/mms/ui/SmsPreferenceActivity;->adjustSMSC(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic -wrap1(Landroid/content/Context;ILjava/lang/String;Landroid/os/Message;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/android/mms/ui/SmsPreferenceActivity;->putSmscIntoPref(Landroid/content/Context;ILjava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method static synthetic -wrap2(Lcom/android/mms/ui/SmsPreferenceActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/SmsPreferenceActivity;->showToast(I)V

    return-void
.end method

.method static synthetic -wrap3(Lcom/android/mms/ui/SmsPreferenceActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->updateSMSCPref()V

    return-void
.end method

.method static synthetic -wrap4(Lcom/android/mms/ui/SmsPreferenceActivity;Landroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/SmsPreferenceActivity;->updateSmscFromBundle(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic -wrap5(Lcom/android/mms/ui/SmsPreferenceActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/SmsPreferenceActivity;->updateSmscFromPreference(I)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 63
    const-string/jumbo v0, "SmsPreferenceActivity"

    sput-object v0, Lcom/android/mms/ui/SmsPreferenceActivity;->TAG:Ljava/lang/String;

    .line 94
    const-string/jumbo v0, "0"

    sput-object v0, Lcom/android/mms/ui/SmsPreferenceActivity;->SMS_CENTER_NUMBER_SIM1:Ljava/lang/String;

    .line 96
    const-string/jumbo v0, "1"

    sput-object v0, Lcom/android/mms/ui/SmsPreferenceActivity;->SMS_CENTER_NUMBER_SIM2:Ljava/lang/String;

    .line 98
    const-string/jumbo v0, "sms_delivery_reports"

    sput-object v0, Lcom/android/mms/ui/SmsPreferenceActivity;->SMS_DELIVERY_REPORTS:Ljava/lang/String;

    .line 100
    const-string/jumbo v0, "sms"

    sput-object v0, Lcom/android/mms/ui/SmsPreferenceActivity;->TYPE_SMS:Ljava/lang/String;

    .line 102
    const-string/jumbo v0, "msg_type"

    sput-object v0, Lcom/android/mms/ui/SmsPreferenceActivity;->MSG_TYPE:Ljava/lang/String;

    .line 137
    const/4 v0, 0x0

    sput-object v0, Lcom/android/mms/ui/SmsPreferenceActivity;->mHandler:Lcom/android/mms/ui/SmsPreferenceActivity$SmscHandler;

    .line 62
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 62
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    .line 129
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmscPrefList:Ljava/util/ArrayList;

    .line 138
    new-instance v0, Lcom/android/mms/ui/SmsPreferenceActivity$1;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/SmsPreferenceActivity$1;-><init>(Lcom/android/mms/ui/SmsPreferenceActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 62
    return-void
.end method

.method private adjustSMSC(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 702
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 703
    return-object v0
.end method

.method private createResource()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 157
    const v0, 0x7f05000d

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->addPreferencesFromResource(I)V

    .line 158
    const-string/jumbo v0, "pref_key_sms_settings"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/PreferenceScreen;

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    .line 159
    const-string/jumbo v0, "pref_key_sms_delivery_reports"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportPref:Landroid/preference/Preference;

    .line 161
    const-string/jumbo v0, "pref_key_sms_delivery_reports_no_multi"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 160
    check-cast v0, Landroid/preference/SwitchPreference;

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportNoMultiPref:Landroid/preference/Preference;

    .line 163
    const-string/jumbo v0, "pref_key_sms_delivery_reports_sim1"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 162
    check-cast v0, Landroid/preference/SwitchPreference;

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportSim1Pref:Landroid/preference/SwitchPreference;

    .line 165
    const-string/jumbo v0, "pref_key_sms_delivery_reports_sim2"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 164
    check-cast v0, Landroid/preference/SwitchPreference;

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportSim2Pref:Landroid/preference/SwitchPreference;

    .line 166
    const-string/jumbo v0, "pref_key_message_template"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsTemplatePref:Landroid/preference/Preference;

    .line 167
    const-string/jumbo v0, "pref_key_enable_signature"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/SwitchPreference;

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsSignaturePref:Landroid/preference/SwitchPreference;

    .line 168
    const-string/jumbo v0, "pref_key_edit_signature"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/EditTextPreference;

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsSignatureEditPref:Landroid/preference/EditTextPreference;

    .line 169
    const-string/jumbo v0, "pref_key_manage_sim_messages"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSimPref:Landroid/preference/Preference;

    .line 170
    const-string/jumbo v0, "pref_key_manage_sim_messages_no_multi"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSimNoMultiPref:Landroid/preference/Preference;

    .line 171
    const-string/jumbo v0, "pref_key_manage_sim_messages_slot1"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSim1Pref:Landroid/preference/Preference;

    .line 172
    const-string/jumbo v0, "pref_key_manage_sim_messages_slot2"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSim2Pref:Landroid/preference/Preference;

    .line 173
    const-string/jumbo v0, "pref_key_sms_validity_period"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValidityPref:Landroid/preference/Preference;

    .line 174
    const-string/jumbo v0, "pref_key_sms_validity_period_sim1"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/ListPreference;

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValiditysim1Pref:Landroid/preference/ListPreference;

    .line 175
    const-string/jumbo v0, "pref_key_sms_validity_period_sim2"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/ListPreference;

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValiditysim2Pref:Landroid/preference/ListPreference;

    .line 177
    const-string/jumbo v0, "pref_key_sms_validity_period_no_multi"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 176
    check-cast v0, Landroid/preference/ListPreference;

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValidityNoMultiPref:Landroid/preference/ListPreference;

    .line 178
    const-string/jumbo v0, "pref_key_enable_wap_push"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/SwitchPreference;

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mWapPushPref:Landroid/preference/SwitchPreference;

    .line 179
    const-string/jumbo v0, "pref_key_sms_center_number"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumber:Landroid/preference/Preference;

    .line 180
    const-string/jumbo v0, "pref_key_sms_center_number_no_multi"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumberSS:Landroid/preference/Preference;

    .line 181
    sget-object v0, Lcom/android/mms/ui/SmsPreferenceActivity;->SMS_CENTER_NUMBER_SIM1:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumberSim1:Landroid/preference/Preference;

    .line 182
    sget-object v0, Lcom/android/mms/ui/SmsPreferenceActivity;->SMS_CENTER_NUMBER_SIM2:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumberSim2:Landroid/preference/Preference;

    .line 183
    const-string/jumbo v0, "pref_key_sms_store_single"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/ListPreference;

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePrefSingleSim:Landroid/preference/ListPreference;

    .line 184
    const-string/jumbo v0, "pref_key_sms_store_dual"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePrefDualSim:Landroid/preference/Preference;

    .line 185
    const-string/jumbo v0, "pref_key_sms_store_card1"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/ListPreference;

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePref1:Landroid/preference/ListPreference;

    .line 186
    const-string/jumbo v0, "pref_key_sms_store_card2"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/ListPreference;

    iput-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePref2:Landroid/preference/ListPreference;

    .line 187
    invoke-direct {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->setSmsValidityPeriodPref()V

    .line 188
    invoke-direct {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->setMessagePriorityPref()V

    .line 189
    invoke-direct {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->showSmscPref()V

    .line 190
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMultiSimEnabledMms()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 191
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSimNoMultiPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 192
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMsimIccCardActive()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 193
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSim1Pref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 194
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSim2Pref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 218
    :goto_0
    invoke-static {}, Lcom/android/mms/MmsConfig;->getSMSDeliveryReportsEnabled()Z

    move-result v0

    if-nez v0, :cond_7

    .line 219
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportSim1Pref:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 220
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportSim2Pref:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 221
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 222
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportNoMultiPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 260
    :cond_0
    :goto_1
    invoke-virtual {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f08000c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 261
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMultiSimEnabledMms()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 262
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePrefSingleSim:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 263
    invoke-static {v2}, Lcom/android/mms/ui/MessageUtils;->hasIccCard(I)Z

    move-result v0

    if-nez v0, :cond_c

    .line 264
    invoke-static {v3}, Lcom/android/mms/ui/MessageUtils;->hasIccCard(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 263
    if-eqz v0, :cond_c

    .line 265
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePrefDualSim:Landroid/preference/Preference;

    invoke-virtual {v0, v2}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 266
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePref1:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 267
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePref2:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 299
    :cond_1
    :goto_2
    return-void

    .line 195
    :cond_2
    invoke-static {v2}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 196
    invoke-static {v3}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 195
    if-eqz v0, :cond_3

    .line 197
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSim2Pref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 198
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSimPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto :goto_0

    .line 199
    :cond_3
    invoke-static {v2}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    if-nez v0, :cond_4

    .line 200
    invoke-static {v3}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    .line 199
    if-eqz v0, :cond_4

    .line 201
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSim1Pref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 202
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSimPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto/16 :goto_0

    .line 204
    :cond_4
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSim1Pref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 205
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSim2Pref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 206
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSimPref:Landroid/preference/Preference;

    invoke-virtual {v0, v2}, Landroid/preference/Preference;->setEnabled(Z)V

    goto/16 :goto_0

    .line 209
    :cond_5
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSim1Pref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 210
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSim2Pref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 211
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSimPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 212
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->hasIccCard()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 213
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSimNoMultiPref:Landroid/preference/Preference;

    invoke-virtual {v0, v3}, Landroid/preference/Preference;->setEnabled(Z)V

    goto/16 :goto_0

    .line 215
    :cond_6
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSimNoMultiPref:Landroid/preference/Preference;

    invoke-virtual {v0, v2}, Landroid/preference/Preference;->setEnabled(Z)V

    goto/16 :goto_0

    .line 224
    :cond_7
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMultiSimEnabledMms()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 225
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportNoMultiPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 226
    invoke-static {v2}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    if-nez v0, :cond_8

    .line 227
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    .line 228
    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportSim1Pref:Landroid/preference/SwitchPreference;

    .line 227
    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 229
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 231
    :cond_8
    invoke-static {v3}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    if-nez v0, :cond_9

    .line 232
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    .line 233
    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportSim2Pref:Landroid/preference/SwitchPreference;

    .line 232
    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 234
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 236
    :cond_9
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMsimIccCardActive()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 237
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    .line 238
    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportSim1Pref:Landroid/preference/SwitchPreference;

    .line 237
    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 239
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    .line 240
    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportSim2Pref:Landroid/preference/SwitchPreference;

    .line 239
    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 242
    :cond_a
    invoke-static {v2}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 243
    invoke-static {v3}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 242
    if-eqz v0, :cond_0

    .line 244
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    .line 245
    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportSim1Pref:Landroid/preference/SwitchPreference;

    .line 244
    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 246
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    .line 247
    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportSim2Pref:Landroid/preference/SwitchPreference;

    .line 246
    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 248
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 249
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportPref:Landroid/preference/Preference;

    invoke-virtual {v0, v2}, Landroid/preference/Preference;->setEnabled(Z)V

    goto/16 :goto_1

    .line 252
    :cond_b
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportSim1Pref:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 253
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportSim2Pref:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 254
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 255
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->hasIccCard()Z

    move-result v0

    if-nez v0, :cond_0

    .line 256
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportNoMultiPref:Landroid/preference/Preference;

    invoke-virtual {v0, v2}, Landroid/preference/Preference;->setEnabled(Z)V

    goto/16 :goto_1

    .line 268
    :cond_c
    invoke-static {v2}, Lcom/android/mms/ui/MessageUtils;->hasIccCard(I)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 269
    invoke-static {v3}, Lcom/android/mms/ui/MessageUtils;->hasIccCard(I)Z

    move-result v0

    .line 268
    if-eqz v0, :cond_d

    .line 270
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePref1:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 271
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePref2:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto/16 :goto_2

    .line 272
    :cond_d
    invoke-static {v2}, Lcom/android/mms/ui/MessageUtils;->hasIccCard(I)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 273
    invoke-static {v3}, Lcom/android/mms/ui/MessageUtils;->hasIccCard(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 272
    if-eqz v0, :cond_e

    .line 274
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePrefDualSim:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 275
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePref2:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 276
    invoke-direct {p0, v2}, Lcom/android/mms/ui/SmsPreferenceActivity;->setSmsPrefStorageSummary(I)V

    goto/16 :goto_2

    .line 277
    :cond_e
    invoke-static {v2}, Lcom/android/mms/ui/MessageUtils;->hasIccCard(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 278
    invoke-static {v3}, Lcom/android/mms/ui/MessageUtils;->hasIccCard(I)Z

    move-result v0

    .line 277
    if-eqz v0, :cond_1

    .line 279
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePrefDualSim:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 280
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePref1:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 281
    invoke-direct {p0, v3}, Lcom/android/mms/ui/SmsPreferenceActivity;->setSmsPrefStorageSummary(I)V

    goto/16 :goto_2

    .line 284
    :cond_f
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePref1:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 285
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePref2:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 286
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePrefDualSim:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 287
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->hasIccCard()Z

    move-result v0

    if-nez v0, :cond_10

    .line 288
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePrefSingleSim:Landroid/preference/ListPreference;

    invoke-virtual {v0, v2}, Landroid/preference/ListPreference;->setEnabled(Z)V

    goto/16 :goto_2

    .line 290
    :cond_10
    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->setSmsPrefStorageSummary(I)V

    goto/16 :goto_2

    .line 294
    :cond_11
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePrefSingleSim:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 295
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePrefDualSim:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 296
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePref1:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 297
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePref2:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto/16 :goto_2
.end method

.method private getSMSCDialogTitle(II)Ljava/lang/String;
    .locals 1

    .prologue
    .line 429
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMultiSimEnabledMms()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 430
    const v0, 0x7f0a0193

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 431
    :goto_0
    return-object v0

    .line 430
    :cond_0
    const v0, 0x7f0a0192

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method private getSMSCPrefOnClickListener(I)Landroid/preference/Preference$OnPreferenceClickListener;
    .locals 1

    .prologue
    .line 367
    new-instance v0, Lcom/android/mms/ui/SmsPreferenceActivity$5;

    invoke-direct {v0, p0, p1}, Lcom/android/mms/ui/SmsPreferenceActivity$5;-><init>(Lcom/android/mms/ui/SmsPreferenceActivity;I)V

    return-object v0
.end method

.method private isAirPlaneModeOn()Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 851
    invoke-virtual {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 852
    const-string/jumbo v2, "airplane_mode_on"

    .line 851
    invoke-static {v1, v2, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private static putSmscIntoPref(Landroid/content/Context;ILjava/lang/String;Landroid/os/Message;)V
    .locals 3

    .prologue
    .line 832
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 834
    const-string/jumbo v1, "pref_key_default_smsc"

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 835
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 836
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 838
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 839
    const-string/jumbo v0, "slot"

    invoke-virtual {v1, v0, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 840
    const-string/jumbo v0, "smsc"

    invoke-virtual {v1, v0, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 842
    const-string/jumbo v2, "userobj"

    iget-object v0, p3, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/Parcelable;

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 843
    iput-object v1, p3, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 845
    invoke-virtual {p3}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 846
    invoke-virtual {p3}, Landroid/os/Message;->sendToTarget()V

    .line 848
    :cond_0
    return-void
.end method

.method private registerListeners()V
    .locals 2

    .prologue
    .line 868
    new-instance v0, Landroid/content/IntentFilter;

    .line 869
    const-string/jumbo v1, "android.intent.action.SIM_STATE_CHANGED"

    .line 868
    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 870
    const-string/jumbo v1, "android.intent.action.AIRPLANE_MODE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 871
    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 872
    return-void
.end method

.method private setMessagePriorityPref()V
    .locals 2

    .prologue
    .line 623
    invoke-virtual {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f08000d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 624
    const-string/jumbo v0, "pref_key_sms_cdma_priority"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 625
    invoke-virtual {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v1

    .line 626
    invoke-virtual {v1, v0}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 628
    :cond_0
    return-void
.end method

.method private setSMSCPrefState(IZ)V
    .locals 5

    .prologue
    const v4, 0x7f08002d

    const/4 v3, 0x1

    .line 479
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMultiSimEnabledMms()Z

    move-result v0

    if-nez v0, :cond_2

    .line 480
    if-eqz p2, :cond_0

    .line 481
    invoke-virtual {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 482
    invoke-direct {p0, p1}, Lcom/android/mms/ui/SmsPreferenceActivity;->updateSmscFromPreference(I)V

    .line 511
    :cond_0
    :goto_0
    return-void

    .line 484
    :cond_1
    sget-object v0, Lcom/android/mms/ui/SmsPreferenceActivity;->mHandler:Lcom/android/mms/ui/SmsPreferenceActivity$SmscHandler;

    invoke-virtual {v0, v3}, Lcom/android/mms/ui/SmsPreferenceActivity$SmscHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 486
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 487
    const-string/jumbo v2, "slot"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 488
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 489
    invoke-static {p0, p1, v0}, Lcom/android/mms/ui/MessageUtils;->getSmscFromSub(Landroid/content/Context;ILandroid/os/Message;)V

    goto :goto_0

    .line 493
    :cond_2
    if-eqz p2, :cond_4

    .line 494
    sget-object v0, Lcom/android/mms/ui/SmsPreferenceActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "get SMSC from sub= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 495
    invoke-virtual {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 496
    invoke-direct {p0, p1}, Lcom/android/mms/ui/SmsPreferenceActivity;->updateSmscFromPreference(I)V

    .line 508
    :goto_1
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmscPrefList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/preference/Preference;

    invoke-virtual {v0, p2}, Landroid/preference/Preference;->setEnabled(Z)V

    goto :goto_0

    .line 498
    :cond_3
    sget-object v0, Lcom/android/mms/ui/SmsPreferenceActivity;->mHandler:Lcom/android/mms/ui/SmsPreferenceActivity$SmscHandler;

    invoke-virtual {v0, v3}, Lcom/android/mms/ui/SmsPreferenceActivity$SmscHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 500
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 501
    const-string/jumbo v2, "slot"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 502
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 503
    invoke-static {p0, p1, v0}, Lcom/android/mms/ui/MessageUtils;->getSmscFromSub(Landroid/content/Context;ILandroid/os/Message;)V

    goto :goto_1

    .line 506
    :cond_4
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmscPrefList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/preference/Preference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_1
.end method

.method private setSmsPrefStorageSummary(I)V
    .locals 2

    .prologue
    .line 302
    packed-switch p1, :pswitch_data_0

    .line 356
    :goto_0
    return-void

    .line 304
    :pswitch_0
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePref1:Landroid/preference/ListPreference;

    .line 305
    new-instance v1, Lcom/android/mms/ui/SmsPreferenceActivity$2;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/SmsPreferenceActivity$2;-><init>(Lcom/android/mms/ui/SmsPreferenceActivity;)V

    .line 304
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 318
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePref1:Landroid/preference/ListPreference;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePref1:Landroid/preference/ListPreference;

    invoke-virtual {v1}, Landroid/preference/ListPreference;->getEntry()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 321
    :pswitch_1
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePref2:Landroid/preference/ListPreference;

    .line 322
    new-instance v1, Lcom/android/mms/ui/SmsPreferenceActivity$3;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/SmsPreferenceActivity$3;-><init>(Lcom/android/mms/ui/SmsPreferenceActivity;)V

    .line 321
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 335
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePref2:Landroid/preference/ListPreference;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePref2:Landroid/preference/ListPreference;

    invoke-virtual {v1}, Landroid/preference/ListPreference;->getEntry()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 338
    :pswitch_2
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePrefSingleSim:Landroid/preference/ListPreference;

    .line 339
    new-instance v1, Lcom/android/mms/ui/SmsPreferenceActivity$4;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/SmsPreferenceActivity$4;-><init>(Lcom/android/mms/ui/SmsPreferenceActivity;)V

    .line 338
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 352
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePrefSingleSim:Landroid/preference/ListPreference;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePrefSingleSim:Landroid/preference/ListPreference;

    invoke-virtual {v1}, Landroid/preference/ListPreference;->getEntry()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 302
    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private setSmsPreferValiditySummary(I)V
    .locals 2

    .prologue
    .line 564
    packed-switch p1, :pswitch_data_0

    .line 620
    :goto_0
    return-void

    .line 566
    :pswitch_0
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValidityNoMultiPref:Landroid/preference/ListPreference;

    .line 567
    new-instance v1, Lcom/android/mms/ui/SmsPreferenceActivity$6;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/SmsPreferenceActivity$6;-><init>(Lcom/android/mms/ui/SmsPreferenceActivity;)V

    .line 566
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 580
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValidityNoMultiPref:Landroid/preference/ListPreference;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValidityNoMultiPref:Landroid/preference/ListPreference;

    invoke-virtual {v1}, Landroid/preference/ListPreference;->getEntry()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 584
    :pswitch_1
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValiditysim1Pref:Landroid/preference/ListPreference;

    .line 585
    new-instance v1, Lcom/android/mms/ui/SmsPreferenceActivity$7;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/SmsPreferenceActivity$7;-><init>(Lcom/android/mms/ui/SmsPreferenceActivity;)V

    .line 584
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 598
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValiditysim1Pref:Landroid/preference/ListPreference;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValiditysim1Pref:Landroid/preference/ListPreference;

    invoke-virtual {v1}, Landroid/preference/ListPreference;->getEntry()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 601
    :pswitch_2
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValiditysim2Pref:Landroid/preference/ListPreference;

    .line 602
    new-instance v1, Lcom/android/mms/ui/SmsPreferenceActivity$8;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/SmsPreferenceActivity$8;-><init>(Lcom/android/mms/ui/SmsPreferenceActivity;)V

    .line 601
    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 615
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValiditysim2Pref:Landroid/preference/ListPreference;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValiditysim2Pref:Landroid/preference/ListPreference;

    invoke-virtual {v1}, Landroid/preference/ListPreference;->getEntry()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 564
    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method private setSmsValidityPeriodPref()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 528
    invoke-virtual {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080012

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 529
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMultiSimEnabledMms()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 530
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValidityNoMultiPref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 531
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMsimIccCardActive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 532
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValiditysim1Pref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 533
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValiditysim2Pref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 561
    :goto_0
    return-void

    .line 534
    :cond_0
    invoke-static {v2}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 535
    invoke-static {v3}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 534
    if-eqz v0, :cond_1

    .line 536
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValiditysim2Pref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 537
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValidityPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 538
    invoke-direct {p0, v2}, Lcom/android/mms/ui/SmsPreferenceActivity;->setSmsPreferValiditySummary(I)V

    goto :goto_0

    .line 539
    :cond_1
    invoke-static {v2}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    if-nez v0, :cond_2

    .line 540
    invoke-static {v3}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated(I)Z

    move-result v0

    .line 539
    if-eqz v0, :cond_2

    .line 541
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValiditysim1Pref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 542
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValidityPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 543
    invoke-direct {p0, v3}, Lcom/android/mms/ui/SmsPreferenceActivity;->setSmsPreferValiditySummary(I)V

    goto :goto_0

    .line 545
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValiditysim1Pref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 546
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValiditysim2Pref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 547
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValidityPref:Landroid/preference/Preference;

    invoke-virtual {v0, v2}, Landroid/preference/Preference;->setEnabled(Z)V

    goto :goto_0

    .line 550
    :cond_3
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValiditysim1Pref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 551
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValiditysim2Pref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 552
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValidityPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 553
    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->setSmsPreferValiditySummary(I)V

    goto :goto_0

    .line 556
    :cond_4
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValiditysim1Pref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 557
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValiditysim2Pref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 558
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValidityPref:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 559
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValidityNoMultiPref:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto/16 :goto_0
.end method

.method private showSmscPref()V
    .locals 8

    .prologue
    const v7, 0x7f080026

    const/4 v6, 0x0

    const/4 v1, 0x0

    .line 382
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMultiSimEnabledMms()Z

    move-result v0

    if-nez v0, :cond_3

    .line 384
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v2, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumber:Landroid/preference/Preference;

    invoke-virtual {v0, v2}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 385
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v2, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumberSim1:Landroid/preference/Preference;

    invoke-virtual {v0, v2}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 386
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v2, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumberSim2:Landroid/preference/Preference;

    invoke-virtual {v0, v2}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 387
    invoke-virtual {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 388
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumberSS:Landroid/preference/Preference;

    invoke-virtual {v0, v6}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 392
    :goto_0
    invoke-static {v1}, Lcom/android/mms/ui/MessageUtils;->isCDMAPhone(I)Z

    move-result v0

    .line 393
    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->isAirPlaneModeOn()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 394
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumberSS:Landroid/preference/Preference;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 425
    :cond_0
    :goto_1
    invoke-direct {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->updateSMSCPref()V

    .line 426
    return-void

    .line 390
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumberSS:Landroid/preference/Preference;

    invoke-direct {p0, v1}, Lcom/android/mms/ui/SmsPreferenceActivity;->getSMSCPrefOnClickListener(I)Landroid/preference/Preference$OnPreferenceClickListener;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    goto :goto_0

    .line 396
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumberSS:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setEnabled(Z)V

    goto :goto_1

    .line 399
    :cond_3
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v2, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumberSS:Landroid/preference/Preference;

    invoke-virtual {v0, v2}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 400
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v2, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumber:Landroid/preference/Preference;

    invoke-virtual {v0, v2}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 401
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->getPhoneCount()I

    move-result v3

    move v2, v1

    .line 402
    :goto_2
    if-ge v2, v3, :cond_0

    .line 403
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v4

    .line 404
    invoke-direct {p0, v3, v2}, Lcom/android/mms/ui/SmsPreferenceActivity;->getSMSCDialogTitle(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/preference/Preference;->setTitle(Ljava/lang/CharSequence;)V

    .line 405
    invoke-virtual {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 406
    invoke-virtual {v4, v6}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 411
    :goto_3
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmscPrefList:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 413
    invoke-static {v2}, Lcom/android/mmswrapper/SubscriptionManagerWrapper;->getSubId(I)[I

    move-result-object v0

    .line 414
    if-eqz v0, :cond_5

    array-length v5, v0

    if-eqz v5, :cond_5

    .line 415
    aget v0, v0, v1

    invoke-static {v0}, Lcom/android/mms/ui/MessageUtils;->isCDMAPhone(I)Z

    move-result v0

    .line 417
    :goto_4
    if-nez v0, :cond_6

    invoke-direct {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->isAirPlaneModeOn()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_6

    invoke-static {v2}, Lcom/android/mms/ui/MessageUtils;->hasActivatedIccCard(I)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 418
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    invoke-virtual {v0, v4}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 402
    :goto_5
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_2

    .line 408
    :cond_4
    invoke-virtual {v4}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->getSMSCPrefOnClickListener(I)Landroid/preference/Preference$OnPreferenceClickListener;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    goto :goto_3

    :cond_5
    move v0, v1

    .line 414
    goto :goto_4

    .line 420
    :cond_6
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    invoke-virtual {v0, v4}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto :goto_5
.end method

.method private showToast(I)V
    .locals 1

    .prologue
    .line 856
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 857
    return-void
.end method

.method private updateSMSCPref()V
    .locals 7

    .prologue
    const/4 v6, 0x1

    const/4 v1, 0x0

    .line 435
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMultiSimEnabledMms()Z

    move-result v0

    if-nez v0, :cond_1

    .line 436
    invoke-static {v1}, Lcom/android/mms/ui/MessageUtils;->isCDMAPhone(I)Z

    move-result v0

    .line 437
    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->isAirPlaneModeOn()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 438
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumberSS:Landroid/preference/Preference;

    invoke-virtual {v0, v6}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 439
    invoke-direct {p0, v1, v6}, Lcom/android/mms/ui/SmsPreferenceActivity;->setSMSCPrefState(IZ)V

    .line 475
    :goto_0
    return-void

    .line 441
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumberSS:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setEnabled(Z)V

    goto :goto_0

    .line 445
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmscPrefList:Ljava/util/ArrayList;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmscPrefList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_3

    .line 446
    :cond_2
    return-void

    .line 448
    :cond_3
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->getPhoneCount()I

    move-result v5

    move v4, v1

    move v0, v1

    .line 450
    :goto_1
    if-ge v4, v5, :cond_7

    .line 452
    invoke-static {v4}, Lcom/android/mmswrapper/SubscriptionManagerWrapper;->getSubId(I)[I

    move-result-object v2

    .line 453
    if-eqz v2, :cond_4

    array-length v3, v2

    if-eqz v3, :cond_4

    .line 454
    aget v2, v2, v1

    invoke-static {v2}, Lcom/android/mms/ui/MessageUtils;->isCDMAPhone(I)Z

    move-result v2

    move v3, v2

    .line 456
    :goto_2
    if-nez v3, :cond_5

    invoke-direct {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->isAirPlaneModeOn()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_5

    .line 457
    invoke-static {v4}, Lcom/android/mms/ui/MessageUtils;->hasActivatedIccCard(I)Z

    move-result v2

    .line 456
    if-eqz v2, :cond_a

    .line 458
    add-int/lit8 v0, v0, 0x1

    move v2, v0

    .line 460
    :goto_3
    if-nez v3, :cond_6

    invoke-direct {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->isAirPlaneModeOn()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_6

    .line 461
    invoke-static {v4}, Lcom/android/mms/ui/MessageUtils;->hasActivatedIccCard(I)Z

    move-result v0

    .line 460
    :goto_4
    invoke-direct {p0, v4, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->setSMSCPrefState(IZ)V

    .line 450
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    move v0, v2

    goto :goto_1

    :cond_4
    move v3, v1

    .line 453
    goto :goto_2

    :cond_5
    move v2, v0

    .line 457
    goto :goto_3

    :cond_6
    move v0, v1

    .line 460
    goto :goto_4

    .line 463
    :cond_7
    if-nez v0, :cond_8

    .line 464
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v2, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumber:Landroid/preference/Preference;

    invoke-virtual {v0, v2}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 465
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumber:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setEnabled(Z)V

    goto :goto_0

    .line 466
    :cond_8
    const/4 v1, 0x2

    if-ne v0, v1, :cond_9

    .line 467
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumber:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 468
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumberSim1:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 469
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumberSim2:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 470
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumber:Landroid/preference/Preference;

    invoke-virtual {v0, v6}, Landroid/preference/Preference;->setEnabled(Z)V

    goto/16 :goto_0

    .line 472
    :cond_9
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->prefSmsSettings:Landroid/preference/PreferenceScreen;

    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumber:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto/16 :goto_0

    :cond_a
    move v2, v0

    goto :goto_3
.end method

.method private updateSignatureStatus()V
    .locals 2

    .prologue
    .line 362
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsSignaturePref:Landroid/preference/SwitchPreference;

    invoke-virtual {v0}, Landroid/preference/SwitchPreference;->isChecked()Z

    move-result v0

    .line 363
    iget-object v1, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsSignatureEditPref:Landroid/preference/EditTextPreference;

    invoke-virtual {v1, v0}, Landroid/preference/EditTextPreference;->setEnabled(Z)V

    .line 364
    return-void
.end method

.method private updateSmscFromBundle(Landroid/os/Bundle;)V
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v1, -0x1

    const/4 v2, 0x0

    .line 809
    if-eqz p1, :cond_1

    .line 810
    const-string/jumbo v0, "slot"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 811
    if-eq v0, v1, :cond_1

    .line 813
    const-string/jumbo v1, "smsc"

    .line 812
    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 814
    if-nez v1, :cond_0

    .line 815
    return-void

    .line 817
    :cond_0
    sget-object v2, Lcom/android/mms/ui/SmsPreferenceActivity;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "Update SMSC: sub= "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string/jumbo v4, " SMSC= "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 818
    const-string/jumbo v2, "\""

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    .line 819
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMultiSimEnabledMms()Z

    move-result v3

    if-nez v3, :cond_3

    .line 820
    iget-object v3, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumberSS:Landroid/preference/Preference;

    if-lez v2, :cond_2

    invoke-virtual {v1, v5, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v3, v0}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 827
    :cond_1
    :goto_1
    return-void

    :cond_2
    move-object v0, v1

    .line 820
    goto :goto_0

    .line 822
    :cond_3
    iget-object v3, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmscPrefList:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/preference/Preference;

    .line 823
    if-lez v2, :cond_4

    invoke-virtual {v1, v5, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 822
    :cond_4
    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_1
.end method

.method private updateSmscFromPreference(I)V
    .locals 3

    .prologue
    .line 514
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 515
    const-string/jumbo v1, "pref_key_default_smsc"

    const-string/jumbo v2, ""

    .line 514
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 518
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMultiSimEnabledMms()Z

    move-result v0

    if-nez v0, :cond_1

    .line 519
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumberSS:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 525
    :cond_0
    :goto_0
    return-void

    .line 521
    :cond_1
    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 522
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmscPrefList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .prologue
    .line 148
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    .line 149
    new-instance v0, Lcom/android/mms/ui/SmsPreferenceActivity$SmscHandler;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/SmsPreferenceActivity$SmscHandler;-><init>(Lcom/android/mms/ui/SmsPreferenceActivity;)V

    sput-object v0, Lcom/android/mms/ui/SmsPreferenceActivity;->mHandler:Lcom/android/mms/ui/SmsPreferenceActivity$SmscHandler;

    .line 150
    invoke-direct {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->createResource()V

    .line 151
    invoke-virtual {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    .line 152
    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayOptions(I)V

    .line 154
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .prologue
    .line 932
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 933
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onDestroy()V

    .line 934
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 1

    .prologue
    .line 876
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 884
    const/4 v0, 0x0

    return v0

    .line 881
    :pswitch_0
    invoke-virtual {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->finish()V

    .line 882
    const/4 v0, 0x1

    return v0

    .line 876
    :pswitch_data_0
    .packed-switch 0x102002c
        :pswitch_0
    .end packed-switch
.end method

.method public onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
    .locals 3

    .prologue
    .line 890
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsDeliveryReportPref:Landroid/preference/Preference;

    if-ne p2, v0, :cond_1

    .line 891
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/MessagingReportsPreferenceActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 892
    sget-object v1, Lcom/android/mms/ui/SmsPreferenceActivity;->MSG_TYPE:Ljava/lang/String;

    sget-object v2, Lcom/android/mms/ui/SmsPreferenceActivity;->SMS_DELIVERY_REPORTS:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 893
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->startActivity(Landroid/content/Intent;)V

    .line 919
    :cond_0
    :goto_0
    invoke-super {p0, p1, p2}, Landroid/preference/PreferenceActivity;->onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z

    move-result v0

    return v0

    .line 894
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsTemplatePref:Landroid/preference/Preference;

    if-ne p2, v0, :cond_2

    .line 895
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/MessageTemplate;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 896
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsSignaturePref:Landroid/preference/SwitchPreference;

    if-ne p2, v0, :cond_3

    .line 897
    invoke-direct {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->updateSignatureStatus()V

    goto :goto_0

    .line 898
    :cond_3
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSimPref:Landroid/preference/Preference;

    if-ne p2, v0, :cond_4

    .line 899
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/ManageSimSMSPreferenceActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 900
    :cond_4
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSimNoMultiPref:Landroid/preference/Preference;

    if-ne p2, v0, :cond_5

    .line 901
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/ManageSimMessages;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 902
    :cond_5
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSim1Pref:Landroid/preference/Preference;

    if-ne p2, v0, :cond_6

    .line 903
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/ManageSimMessages;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 904
    const-string/jumbo v1, "slot"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 905
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 906
    :cond_6
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mManageSim2Pref:Landroid/preference/Preference;

    if-ne p2, v0, :cond_7

    .line 907
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/ManageSimMessages;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 908
    const-string/jumbo v1, "slot"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 909
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 910
    :cond_7
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsValidityPref:Landroid/preference/Preference;

    if-ne p2, v0, :cond_8

    .line 911
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/MessagingExpiryPreferenceActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 912
    sget-object v1, Lcom/android/mms/ui/SmsPreferenceActivity;->MSG_TYPE:Ljava/lang/String;

    sget-object v2, Lcom/android/mms/ui/SmsPreferenceActivity;->TYPE_SMS:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 913
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 914
    :cond_8
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsCenterNumber:Landroid/preference/Preference;

    if-ne p2, v0, :cond_9

    .line 915
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/SMSCPreferenceActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 916
    :cond_9
    iget-object v0, p0, Lcom/android/mms/ui/SmsPreferenceActivity;->mSmsStorePrefDualSim:Landroid/preference/Preference;

    if-ne p2, v0, :cond_0

    .line 917
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/SMSPreferStoragePreferenceActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SmsPreferenceActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_0
.end method

.method protected onResume()V
    .locals 0

    .prologue
    .line 862
    invoke-direct {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->updateSignatureStatus()V

    .line 863
    invoke-direct {p0}, Lcom/android/mms/ui/SmsPreferenceActivity;->registerListeners()V

    .line 864
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onResume()V

    .line 865
    return-void
.end method
