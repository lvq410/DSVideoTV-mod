.class public Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment;
.super Landroid/support/v17/preference/LeanbackSettingsFragment;
.source "AudioSubtitleChooseFragment.java"

# interfaces
.implements Landroid/support/v7/preference/DialogPreference$TargetFragment;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;
    }
.end annotation


# static fields
.field public static final PREF_AUDIO_CHOOSE_KEY:Ljava/lang/String; = "pref_audio_choose_key"

.field public static final PREF_SUBTITLE_CHOOSE_KEY:Ljava/lang/String; = "pref_subtitle_choose_key"

.field private static final fragments:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Landroid/app/Fragment;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 51
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    sput-object v0, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment;->fragments:Ljava/util/Stack;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Landroid/support/v17/preference/LeanbackSettingsFragment;-><init>()V

    return-void
.end method

.method static synthetic access$100()Ljava/util/Stack;
    .locals 1

    .line 45
    sget-object v0, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment;->fragments:Ljava/util/Stack;

    return-object v0
.end method

.method private buildPreferenceFragment(ILjava/lang/String;)Landroid/support/v14/preference/PreferenceFragment;
    .locals 3

    .line 78
    new-instance v0, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;

    invoke-direct {v0}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;-><init>()V

    .line 79
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "preferenceResource"

    .line 80
    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "root"

    .line 81
    invoke-virtual {v1, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    invoke-virtual {v0, v1}, Landroid/support/v14/preference/PreferenceFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method


# virtual methods
.method public findPreference(Ljava/lang/CharSequence;)Landroid/support/v7/preference/Preference;
    .locals 1

    .line 74
    sget-object v0, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment;->fragments:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/support/v14/preference/PreferenceFragment;

    invoke-virtual {v0, p1}, Landroid/support/v14/preference/PreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/support/v7/preference/Preference;

    move-result-object p1

    return-object p1
.end method

.method public onPause()V
    .locals 1

    .line 92
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 93
    invoke-super {p0}, Landroid/support/v17/preference/LeanbackSettingsFragment;->onPause()V

    return-void
.end method

.method public onPreferenceDisplayDialog(Landroid/support/v14/preference/PreferenceFragment;Landroid/support/v7/preference/Preference;)Z
    .locals 3

    .line 107
    instance-of v0, p2, Landroid/support/v7/preference/ListPreference;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 108
    check-cast p2, Landroid/support/v7/preference/ListPreference;

    .line 109
    invoke-virtual {p2}, Landroid/support/v7/preference/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v0

    const-string v2, "pref_subtitle_choose_key"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 110
    invoke-virtual {p2}, Landroid/support/v7/preference/ListPreference;->getKey()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->newInstanceSingle(Ljava/lang/String;)Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;

    move-result-object p2

    .line 111
    invoke-virtual {p2, p1, v1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->setTargetFragment(Landroid/app/Fragment;I)V

    .line 112
    invoke-virtual {p0, p2}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment;->startPreferenceFragment(Landroid/app/Fragment;)V

    goto :goto_0

    .line 114
    :cond_0
    invoke-virtual {p2}, Landroid/support/v7/preference/ListPreference;->getKey()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/support/v17/preference/LeanbackListPreferenceDialogFragment;->newInstanceSingle(Ljava/lang/String;)Landroid/support/v17/preference/LeanbackListPreferenceDialogFragment;

    move-result-object p2

    .line 115
    invoke-virtual {p2, p1, v1}, Landroid/support/v17/preference/LeanbackListPreferenceDialogFragment;->setTargetFragment(Landroid/app/Fragment;I)V

    .line 116
    invoke-virtual {p0, p2}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment;->startPreferenceFragment(Landroid/app/Fragment;)V

    goto :goto_0

    .line 119
    :cond_1
    instance-of v0, p2, Landroid/support/v14/preference/MultiSelectListPreference;

    if-nez v0, :cond_2

    return v1

    .line 123
    :cond_2
    check-cast p2, Landroid/support/v14/preference/MultiSelectListPreference;

    .line 124
    invoke-virtual {p2}, Landroid/support/v14/preference/MultiSelectListPreference;->getKey()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/support/v17/preference/LeanbackListPreferenceDialogFragment;->newInstanceMulti(Ljava/lang/String;)Landroid/support/v17/preference/LeanbackListPreferenceDialogFragment;

    move-result-object p2

    .line 125
    invoke-virtual {p2, p1, v1}, Landroid/support/v17/preference/LeanbackListPreferenceDialogFragment;->setTargetFragment(Landroid/app/Fragment;I)V

    .line 126
    invoke-virtual {p0, p2}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment;->startPreferenceFragment(Landroid/app/Fragment;)V

    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public onPreferenceStartFragment(Landroid/support/v14/preference/PreferenceFragment;Landroid/support/v7/preference/Preference;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onPreferenceStartInitialScreen()V
    .locals 2

    const/high16 v0, 0x7f140000

    const/4 v1, 0x0

    .line 55
    invoke-direct {p0, v0, v1}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment;->buildPreferenceFragment(ILjava/lang/String;)Landroid/support/v14/preference/PreferenceFragment;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment;->startPreferenceFragment(Landroid/app/Fragment;)V

    return-void
.end method

.method public onPreferenceStartScreen(Landroid/support/v14/preference/PreferenceFragment;Landroid/support/v7/preference/PreferenceScreen;)Z
    .locals 0

    const/high16 p1, 0x7f140000

    .line 67
    invoke-virtual {p2}, Landroid/support/v7/preference/PreferenceScreen;->getKey()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment;->buildPreferenceFragment(ILjava/lang/String;)Landroid/support/v14/preference/PreferenceFragment;

    move-result-object p1

    .line 68
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment;->startPreferenceFragment(Landroid/app/Fragment;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onResume()V
    .locals 1

    .line 87
    invoke-super {p0}, Landroid/support/v17/preference/LeanbackSettingsFragment;->onResume()V

    .line 88
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 1

    .line 98
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result p1

    const v0, -0x4a2b9d24

    if-eq p1, v0, :cond_1

    const v0, 0x3e3a2aa2

    if-eq p1, v0, :cond_0

    goto :goto_1

    :cond_0
    const-string p1, "pref_subtitle_choose_key"

    :goto_0
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    const-string p1, "pref_audio_choose_key"

    goto :goto_0

    :goto_1
    return-void
.end method
