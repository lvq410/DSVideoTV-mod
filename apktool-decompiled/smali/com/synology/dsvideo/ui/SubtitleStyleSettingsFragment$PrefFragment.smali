.class public Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment$PrefFragment;
.super Landroid/support/v17/preference/LeanbackPreferenceFragment;
.source "SubtitleStyleSettingsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PrefFragment"
.end annotation


# instance fields
.field private root:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 163
    invoke-direct {p0}, Landroid/support/v17/preference/LeanbackPreferenceFragment;-><init>()V

    return-void
.end method

.method private updateOffsetSummary()V
    .locals 3

    .line 202
    invoke-static {}, Lcom/synology/dsvideo/SubtitleOffsetManager;->getOffsetSec()F

    move-result v0

    .line 203
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment$PrefFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const v2, 0x7f10003b

    invoke-virtual {v0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "prefs_subtitle_offset_screen_key"

    .line 205
    invoke-virtual {p0, v1}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment$PrefFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/support/v7/preference/Preference;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 207
    invoke-virtual {v1, v0}, Landroid/support/v7/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onAttach(Landroid/app/Activity;)V
    .locals 1

    .line 184
    invoke-static {}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->access$000()Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    invoke-super {p0, p1}, Landroid/support/v17/preference/LeanbackPreferenceFragment;->onAttach(Landroid/app/Activity;)V

    return-void
.end method

.method public onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
    .locals 1

    .line 168
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment$PrefFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "root"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment$PrefFragment;->root:Ljava/lang/String;

    .line 169
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment$PrefFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "preferenceResource"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 170
    iget-object p2, p0, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment$PrefFragment;->root:Ljava/lang/String;

    if-nez p2, :cond_0

    .line 171
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment$PrefFragment;->addPreferencesFromResource(I)V

    goto :goto_0

    .line 173
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment$PrefFragment;->setPreferencesFromResource(ILjava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onDetach()V
    .locals 1

    .line 190
    invoke-static {}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->access$000()Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 191
    invoke-super {p0}, Landroid/support/v17/preference/LeanbackPreferenceFragment;->onDetach()V

    return-void
.end method

.method public onPreferenceTreeClick(Landroid/support/v7/preference/Preference;)Z
    .locals 0

    .line 179
    invoke-super {p0, p1}, Landroid/support/v17/preference/LeanbackPreferenceFragment;->onPreferenceTreeClick(Landroid/support/v7/preference/Preference;)Z

    move-result p1

    return p1
.end method

.method public onResume()V
    .locals 1

    .line 195
    invoke-super {p0}, Landroid/support/v17/preference/LeanbackPreferenceFragment;->onResume()V

    .line 196
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment$PrefFragment;->root:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 197
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment$PrefFragment;->updateOffsetSummary()V

    :cond_0
    return-void
.end method
