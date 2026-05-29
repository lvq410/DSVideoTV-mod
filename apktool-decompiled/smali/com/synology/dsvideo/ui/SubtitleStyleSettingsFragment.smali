.class public Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;
.super Landroid/support/v17/preference/LeanbackSettingsFragment;
.source "SubtitleStyleSettingsFragment.java"

# interfaces
.implements Landroid/support/v7/preference/DialogPreference$TargetFragment;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment$PrefFragment;
    }
.end annotation


# static fields
.field public static final PREF_SUBTITLE_BACKGROUND_COLOR_KEY:Ljava/lang/String; = "pref_subtitle_background_color_key"

.field public static final PREF_SUBTITLE_BACKGROUND_TRANSPARENCY_KEY:Ljava/lang/String; = "pref_subtitle_background_transparency_key"

.field public static final PREF_SUBTITLE_BORDER_STYLE_KEY:Ljava/lang/String; = "pref_subtitle_border_style_key"

.field public static final PREF_SUBTITLE_FONTS_KEY:Ljava/lang/String; = "pref_subtitle_fonts_key"

.field public static final PREF_SUBTITLE_FONT_COLOR_KEY:Ljava/lang/String; = "pref_subtitle_font_color_key"

.field public static final PREF_SUBTITLE_FONT_SIZE_KEY:Ljava/lang/String; = "pref_subtitle_font_size_key"

.field public static final PREF_SUBTITLE_OFFSET_KEY:Ljava/lang/String; = "prefs_subtitle_offset_key"

.field public static final PREF_SUBTITLE_OFFSET_SCREEN_KEY:Ljava/lang/String; = "prefs_subtitle_offset_screen_key"

.field public static final PREF_SUBTITLE_TRANSPARENCY_KEY:Ljava/lang/String; = "pref_subtitle_transparency_key"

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

    .line 52
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    sput-object v0, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->fragments:Ljava/util/Stack;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Landroid/support/v17/preference/LeanbackSettingsFragment;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/Stack;
    .locals 1

    .line 39
    sget-object v0, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->fragments:Ljava/util/Stack;

    return-object v0
.end method

.method private buildPreferenceFragment(ILjava/lang/String;)Landroid/support/v14/preference/PreferenceFragment;
    .locals 3

    .line 121
    new-instance v0, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment$PrefFragment;

    invoke-direct {v0}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment$PrefFragment;-><init>()V

    .line 122
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "preferenceResource"

    .line 123
    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "root"

    .line 124
    invoke-virtual {v1, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    invoke-virtual {v0, v1}, Landroid/support/v14/preference/PreferenceFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

.method private onSubtitleOffsetUpdated()V
    .locals 2

    .line 115
    new-instance v0, Landroid/content/Intent;

    const-string v1, "action_update_subtitle_offset"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 116
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 117
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->updateOffsetUI()V

    return-void
.end method

.method private updateOffsetUI()V
    .locals 2

    .line 156
    invoke-static {}, Lcom/synology/dsvideo/SubtitleOffsetManager;->getOffsetSec()F

    move-result v0

    const-string v1, "prefs_subtitle_offset_key"

    .line 157
    invoke-virtual {p0, v1}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/support/v7/preference/Preference;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 159
    check-cast v1, Lcom/synology/dsvideo/ui/widget/SubtitleOffsetPreference;

    invoke-virtual {v1, v0}, Lcom/synology/dsvideo/ui/widget/SubtitleOffsetPreference;->setOffset(F)V

    :cond_0
    return-void
.end method


# virtual methods
.method public findPreference(Ljava/lang/CharSequence;)Landroid/support/v7/preference/Preference;
    .locals 1

    .line 75
    sget-object v0, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->fragments:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/support/v14/preference/PreferenceFragment;

    invoke-virtual {v0, p1}, Landroid/support/v14/preference/PreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/support/v7/preference/Preference;

    move-result-object p1

    return-object p1
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 79
    sget-object p2, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->fragments:Ljava/util/Stack;

    invoke-virtual {p2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/support/v14/preference/PreferenceFragment;

    invoke-virtual {p2}, Landroid/support/v14/preference/PreferenceFragment;->getPreferenceScreen()Landroid/support/v7/preference/PreferenceScreen;

    move-result-object p2

    invoke-virtual {p2}, Landroid/support/v7/preference/PreferenceScreen;->getKey()Ljava/lang/String;

    move-result-object p2

    const-string v0, "prefs_subtitle_offset_screen_key"

    .line 80
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    const-string p2, "prefs_subtitle_offset_key"

    .line 81
    invoke-virtual {p0, p2}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/support/v7/preference/Preference;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/ui/widget/SubtitleOffsetPreference;

    const/16 v0, 0x15

    const/4 v1, 0x1

    if-eq p1, v0, :cond_1

    const/16 v0, 0x16

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 89
    :cond_0
    invoke-static {}, Lcom/synology/dsvideo/SubtitleOffsetManager;->increaseOffset()V

    .line 90
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->onSubtitleOffsetUpdated()V

    .line 91
    invoke-virtual {p2}, Lcom/synology/dsvideo/ui/widget/SubtitleOffsetPreference;->onIncreasePressDown()V

    return v1

    .line 84
    :cond_1
    invoke-static {}, Lcom/synology/dsvideo/SubtitleOffsetManager;->decreaseOffset()V

    .line 85
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->onSubtitleOffsetUpdated()V

    .line 86
    invoke-virtual {p2}, Lcom/synology/dsvideo/ui/widget/SubtitleOffsetPreference;->onDecreasePressDown()V

    return v1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 99
    sget-object p2, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->fragments:Ljava/util/Stack;

    invoke-virtual {p2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/support/v14/preference/PreferenceFragment;

    invoke-virtual {p2}, Landroid/support/v14/preference/PreferenceFragment;->getPreferenceScreen()Landroid/support/v7/preference/PreferenceScreen;

    move-result-object p2

    invoke-virtual {p2}, Landroid/support/v7/preference/PreferenceScreen;->getKey()Ljava/lang/String;

    move-result-object p2

    const-string v0, "prefs_subtitle_offset_screen_key"

    .line 100
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    const-string p2, "prefs_subtitle_offset_key"

    .line 101
    invoke-virtual {p0, p2}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/support/v7/preference/Preference;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/ui/widget/SubtitleOffsetPreference;

    const/16 v0, 0x15

    const/4 v1, 0x1

    if-eq p1, v0, :cond_1

    const/16 v0, 0x16

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 107
    :cond_0
    invoke-virtual {p2}, Lcom/synology/dsvideo/ui/widget/SubtitleOffsetPreference;->onIncreasePressUp()V

    return v1

    .line 104
    :cond_1
    invoke-virtual {p2}, Lcom/synology/dsvideo/ui/widget/SubtitleOffsetPreference;->onDecreasePressUp()V

    return v1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public onPause()V
    .locals 1

    .line 135
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 136
    invoke-super {p0}, Landroid/support/v17/preference/LeanbackSettingsFragment;->onPause()V

    return-void
.end method

.method public onPreferenceStartFragment(Landroid/support/v14/preference/PreferenceFragment;Landroid/support/v7/preference/Preference;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onPreferenceStartInitialScreen()V
    .locals 2

    const v0, 0x7f140002

    const/4 v1, 0x0

    .line 56
    invoke-direct {p0, v0, v1}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->buildPreferenceFragment(ILjava/lang/String;)Landroid/support/v14/preference/PreferenceFragment;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->startPreferenceFragment(Landroid/app/Fragment;)V

    return-void
.end method

.method public onPreferenceStartScreen(Landroid/support/v14/preference/PreferenceFragment;Landroid/support/v7/preference/PreferenceScreen;)Z
    .locals 0

    const p1, 0x7f140002

    .line 68
    invoke-virtual {p2}, Landroid/support/v7/preference/PreferenceScreen;->getKey()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->buildPreferenceFragment(ILjava/lang/String;)Landroid/support/v14/preference/PreferenceFragment;

    move-result-object p1

    .line 69
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->startPreferenceFragment(Landroid/app/Fragment;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onResume()V
    .locals 1

    .line 130
    invoke-super {p0}, Landroid/support/v17/preference/LeanbackSettingsFragment;->onResume()V

    .line 131
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 1

    .line 141
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result p1

    const/4 v0, -0x1

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string p1, "pref_subtitle_font_color_key"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x6

    goto :goto_0

    :sswitch_1
    const-string p1, "pref_subtitle_transparency_key"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x5

    goto :goto_0

    :sswitch_2
    const-string p1, "pref_subtitle_fonts_key"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x4

    goto :goto_0

    :sswitch_3
    const-string p1, "pref_subtitle_border_style_key"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x3

    goto :goto_0

    :sswitch_4
    const-string p1, "pref_subtitle_font_size_key"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v0, 0x2

    goto :goto_0

    :sswitch_5
    const-string p1, "pref_subtitle_background_transparency_key"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v0, 0x1

    goto :goto_0

    :sswitch_6
    const-string p1, "pref_subtitle_background_color_key"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_0

    :cond_6
    const/4 v0, 0x0

    :goto_0
    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 149
    :pswitch_0
    new-instance p1, Landroid/content/Intent;

    const-string p2, "action_update_subtitle_style"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 150
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->getActivity()Landroid/app/Activity;

    move-result-object p2

    invoke-static {p2}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    :goto_1
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6ce43da3 -> :sswitch_6
        -0x3cdd0b22 -> :sswitch_5
        -0x17a5133a -> :sswitch_4
        -0x2331f57 -> :sswitch_3
        0x2fc865d9 -> :sswitch_2
        0x64e8bb23 -> :sswitch_1
        0x7b82607e -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
