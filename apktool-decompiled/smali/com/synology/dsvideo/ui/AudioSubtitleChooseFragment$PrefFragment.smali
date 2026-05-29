.class public Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;
.super Landroid/support/v17/preference/LeanbackPreferenceFragment;
.source "AudioSubtitleChooseFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PrefFragment"
.end annotation


# instance fields
.field private mStyledContext:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 132
    invoke-direct {p0}, Landroid/support/v17/preference/LeanbackPreferenceFragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;)V
    .locals 0

    .line 132
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;->notifyAudioChanged()V

    return-void
.end method

.method private createAudioListPref()Landroid/support/v7/preference/ListPreference;
    .locals 10

    .line 161
    invoke-static {}, Lcom/synology/dsvideo/PlayControlHelper;->getInstance()Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v0

    .line 162
    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->getAudioTracks()[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 163
    array-length v2, v1

    if-lez v2, :cond_1

    .line 164
    array-length v2, v1

    .line 165
    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->getSelectedAudioTrackNumber()I

    move-result v3

    .line 166
    new-array v4, v2, [Ljava/lang/String;

    .line 167
    new-array v5, v2, [Ljava/lang/String;

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v2, :cond_0

    .line 169
    aget-object v8, v1, v7

    .line 170
    invoke-virtual {v8}, Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;->getDisplayName()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v4, v7

    .line 171
    invoke-virtual {v8}, Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;->getId()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v5, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 174
    :cond_0
    new-instance v2, Landroid/support/v7/preference/ListPreference;

    iget-object v7, p0, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;->mStyledContext:Landroid/content/Context;

    invoke-direct {v2, v7}, Landroid/support/v7/preference/ListPreference;-><init>(Landroid/content/Context;)V

    const v7, 0x7f100024

    .line 175
    invoke-virtual {v2, v7}, Landroid/support/v7/preference/ListPreference;->setDialogTitle(I)V

    .line 176
    invoke-virtual {v2, v7}, Landroid/support/v7/preference/ListPreference;->setTitle(I)V

    const-string v7, "pref_audio_choose_key"

    .line 177
    invoke-virtual {v2, v7}, Landroid/support/v7/preference/ListPreference;->setKey(Ljava/lang/String;)V

    .line 178
    invoke-virtual {v2, v6}, Landroid/support/v7/preference/ListPreference;->setPersistent(Z)V

    .line 179
    aget-object v6, v4, v3

    invoke-virtual {v2, v6}, Landroid/support/v7/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 180
    aget-object v3, v5, v3

    invoke-virtual {v2, v3}, Landroid/support/v7/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 181
    invoke-virtual {v2, v4}, Landroid/support/v7/preference/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 182
    invoke-virtual {v2, v5}, Landroid/support/v7/preference/ListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    .line 183
    new-instance v3, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment$1;

    invoke-direct {v3, p0, v1, v0, v2}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment$1;-><init>(Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;Lcom/synology/dsvideo/PlayControlHelper;Landroid/support/v7/preference/ListPreference;)V

    invoke-virtual {v2, v3}, Landroid/support/v7/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/support/v7/preference/Preference$OnPreferenceChangeListener;)V

    return-object v2

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private createSubtitleListPref()Landroid/support/v7/preference/ListPreference;
    .locals 2

    .line 203
    new-instance v0, Landroid/support/v7/preference/ListPreference;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;->mStyledContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/support/v7/preference/ListPreference;-><init>(Landroid/content/Context;)V

    const v1, 0x7f10018b

    .line 204
    invoke-virtual {v0, v1}, Landroid/support/v7/preference/ListPreference;->setDialogTitle(I)V

    .line 205
    invoke-virtual {v0, v1}, Landroid/support/v7/preference/ListPreference;->setTitle(I)V

    .line 206
    invoke-static {}, Lcom/synology/dsvideo/PlayControlHelper;->getInstance()Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/PlayControlHelper;->getSelectedSubtitleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v7/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    const-string v1, "pref_subtitle_choose_key"

    .line 207
    invoke-virtual {v0, v1}, Landroid/support/v7/preference/ListPreference;->setKey(Ljava/lang/String;)V

    return-object v0
.end method

.method private notifyAudioChanged()V
    .locals 2

    .line 212
    new-instance v0, Landroid/content/Intent;

    const-string v1, "action_update_selected_audio"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 213
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    return-void
.end method


# virtual methods
.method public onAttach(Landroid/app/Activity;)V
    .locals 1

    .line 223
    invoke-static {}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment;->access$100()Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    invoke-super {p0, p1}, Landroid/support/v17/preference/LeanbackPreferenceFragment;->onAttach(Landroid/app/Activity;)V

    return-void
.end method

.method public onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
    .locals 2

    .line 137
    new-instance p1, Landroid/util/TypedValue;

    invoke-direct {p1}, Landroid/util/TypedValue;-><init>()V

    .line 138
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;->getActivity()Landroid/app/Activity;

    move-result-object p2

    invoke-virtual {p2}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p2

    const v0, 0x7f04017c

    const/4 v1, 0x1

    invoke-virtual {p2, v0, p1, v1}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 139
    new-instance p2, Landroid/view/ContextThemeWrapper;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iget p1, p1, Landroid/util/TypedValue;->resourceId:I

    invoke-direct {p2, v0, p1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    iput-object p2, p0, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;->mStyledContext:Landroid/content/Context;

    .line 141
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "root"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 142
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    const-string v0, "preferenceResource"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    if-nez p1, :cond_2

    .line 144
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;->getPreferenceManager()Landroid/support/v7/preference/PreferenceManager;

    move-result-object p1

    iget-object p2, p0, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;->mStyledContext:Landroid/content/Context;

    const/high16 v0, 0x7f140000

    .line 145
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;->getPreferenceScreen()Landroid/support/v7/preference/PreferenceScreen;

    move-result-object v1

    .line 144
    invoke-virtual {p1, p2, v0, v1}, Landroid/support/v7/preference/PreferenceManager;->inflateFromResource(Landroid/content/Context;ILandroid/support/v7/preference/PreferenceScreen;)Landroid/support/v7/preference/PreferenceScreen;

    move-result-object p1

    .line 146
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;->createAudioListPref()Landroid/support/v7/preference/ListPreference;

    move-result-object p2

    .line 147
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;->createSubtitleListPref()Landroid/support/v7/preference/ListPreference;

    move-result-object v0

    if-eqz p2, :cond_0

    .line 149
    invoke-virtual {p1, p2}, Landroid/support/v7/preference/PreferenceScreen;->addPreference(Landroid/support/v7/preference/Preference;)Z

    :cond_0
    if-eqz v0, :cond_1

    .line 152
    invoke-virtual {p1, v0}, Landroid/support/v7/preference/PreferenceScreen;->addPreference(Landroid/support/v7/preference/Preference;)Z

    .line 154
    :cond_1
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;->setPreferenceScreen(Landroid/support/v7/preference/PreferenceScreen;)V

    goto :goto_0

    .line 156
    :cond_2
    invoke-virtual {p0, p2, p1}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;->setPreferencesFromResource(ILjava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onDetach()V
    .locals 1

    .line 229
    invoke-static {}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment;->access$100()Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 230
    invoke-super {p0}, Landroid/support/v17/preference/LeanbackPreferenceFragment;->onDetach()V

    return-void
.end method

.method public onPreferenceTreeClick(Landroid/support/v7/preference/Preference;)Z
    .locals 0

    .line 218
    invoke-super {p0, p1}, Landroid/support/v17/preference/LeanbackPreferenceFragment;->onPreferenceTreeClick(Landroid/support/v7/preference/Preference;)Z

    move-result p1

    return p1
.end method
