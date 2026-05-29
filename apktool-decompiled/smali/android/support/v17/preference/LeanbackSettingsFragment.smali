.class public abstract Landroid/support/v17/preference/LeanbackSettingsFragment;
.super Landroid/app/Fragment;
.source "LeanbackSettingsFragment.java"

# interfaces
.implements Landroid/support/v14/preference/PreferenceFragment$OnPreferenceStartFragmentCallback;
.implements Landroid/support/v14/preference/PreferenceFragment$OnPreferenceStartScreenCallback;
.implements Landroid/support/v14/preference/PreferenceFragment$OnPreferenceDisplayDialogCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/support/v17/preference/LeanbackSettingsFragment$DummyFragment;,
        Landroid/support/v17/preference/LeanbackSettingsFragment$RootViewOnKeyListener;
    }
.end annotation


# static fields
.field private static final PREFERENCE_FRAGMENT_TAG:Ljava/lang/String; = "android.support.v17.preference.LeanbackSettingsFragment.PREFERENCE_FRAGMENT"


# instance fields
.field private final mRootViewOnKeyListener:Landroid/support/v17/preference/LeanbackSettingsFragment$RootViewOnKeyListener;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 55
    invoke-direct {p0}, Landroid/app/Fragment;-><init>()V

    .line 63
    new-instance v0, Landroid/support/v17/preference/LeanbackSettingsFragment$RootViewOnKeyListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/support/v17/preference/LeanbackSettingsFragment$RootViewOnKeyListener;-><init>(Landroid/support/v17/preference/LeanbackSettingsFragment;Landroid/support/v17/preference/LeanbackSettingsFragment$1;)V

    iput-object v0, p0, Landroid/support/v17/preference/LeanbackSettingsFragment;->mRootViewOnKeyListener:Landroid/support/v17/preference/LeanbackSettingsFragment$RootViewOnKeyListener;

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 68
    sget p3, Landroid/support/v17/preference/R$layout;->leanback_settings_fragment:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onPause()V
    .locals 2

    .line 93
    invoke-super {p0}, Landroid/app/Fragment;->onPause()V

    .line 94
    invoke-virtual {p0}, Landroid/support/v17/preference/LeanbackSettingsFragment;->getView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v17/preference/LeanbackSettingsRootView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 96
    invoke-virtual {v0, v1}, Landroid/support/v17/preference/LeanbackSettingsRootView;->setOnBackKeyListener(Landroid/view/View$OnKeyListener;)V

    :cond_0
    return-void
.end method

.method public onPreferenceDisplayDialog(Landroid/support/v14/preference/PreferenceFragment;Landroid/support/v7/preference/Preference;)Z
    .locals 2

    if-eqz p1, :cond_2

    .line 107
    instance-of v0, p2, Landroid/support/v7/preference/ListPreference;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 108
    check-cast p2, Landroid/support/v7/preference/ListPreference;

    .line 109
    invoke-virtual {p2}, Landroid/support/v7/preference/ListPreference;->getKey()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/support/v17/preference/LeanbackListPreferenceDialogFragment;->newInstanceSingle(Ljava/lang/String;)Landroid/support/v17/preference/LeanbackListPreferenceDialogFragment;

    move-result-object p2

    .line 110
    invoke-virtual {p2, p1, v1}, Landroid/app/Fragment;->setTargetFragment(Landroid/app/Fragment;I)V

    .line 111
    invoke-virtual {p0, p2}, Landroid/support/v17/preference/LeanbackSettingsFragment;->startPreferenceFragment(Landroid/app/Fragment;)V

    goto :goto_0

    .line 112
    :cond_0
    instance-of v0, p2, Landroid/support/v14/preference/MultiSelectListPreference;

    if-eqz v0, :cond_1

    .line 113
    check-cast p2, Landroid/support/v14/preference/MultiSelectListPreference;

    .line 114
    invoke-virtual {p2}, Landroid/support/v14/preference/MultiSelectListPreference;->getKey()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/support/v17/preference/LeanbackListPreferenceDialogFragment;->newInstanceMulti(Ljava/lang/String;)Landroid/support/v17/preference/LeanbackListPreferenceDialogFragment;

    move-result-object p2

    .line 115
    invoke-virtual {p2, p1, v1}, Landroid/app/Fragment;->setTargetFragment(Landroid/app/Fragment;I)V

    .line 116
    invoke-virtual {p0, p2}, Landroid/support/v17/preference/LeanbackSettingsFragment;->startPreferenceFragment(Landroid/app/Fragment;)V

    :goto_0
    const/4 p1, 0x1

    return p1

    :cond_1
    return v1

    .line 103
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot display dialog for preference "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ", Caller must not be null!"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public abstract onPreferenceStartInitialScreen()V
.end method

.method public onResume()V
    .locals 2

    .line 83
    invoke-super {p0}, Landroid/app/Fragment;->onResume()V

    .line 85
    invoke-virtual {p0}, Landroid/support/v17/preference/LeanbackSettingsFragment;->getView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v17/preference/LeanbackSettingsRootView;

    if-eqz v0, :cond_0

    .line 87
    iget-object v1, p0, Landroid/support/v17/preference/LeanbackSettingsFragment;->mRootViewOnKeyListener:Landroid/support/v17/preference/LeanbackSettingsFragment$RootViewOnKeyListener;

    invoke-virtual {v0, v1}, Landroid/support/v17/preference/LeanbackSettingsRootView;->setOnBackKeyListener(Landroid/view/View$OnKeyListener;)V

    :cond_0
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    .line 75
    invoke-super {p0, p1, p2}, Landroid/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    if-nez p2, :cond_0

    .line 77
    invoke-virtual {p0}, Landroid/support/v17/preference/LeanbackSettingsFragment;->onPreferenceStartInitialScreen()V

    :cond_0
    return-void
.end method

.method public startImmersiveFragment(Landroid/app/Fragment;)V
    .locals 4

    .line 164
    invoke-virtual {p0}, Landroid/support/v17/preference/LeanbackSettingsFragment;->getChildFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v0

    .line 166
    invoke-virtual {p0}, Landroid/support/v17/preference/LeanbackSettingsFragment;->getChildFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    const-string v2, "android.support.v17.preference.LeanbackSettingsFragment.PREFERENCE_FRAGMENT"

    invoke-virtual {v1, v2}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 167
    invoke-virtual {v1}, Landroid/app/Fragment;->isHidden()Z

    move-result v2

    if-nez v2, :cond_1

    .line 168
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x17

    if-ge v2, v3, :cond_0

    .line 170
    sget v2, Landroid/support/v17/preference/R$id;->settings_preference_fragment_container:I

    new-instance v3, Landroid/support/v17/preference/LeanbackSettingsFragment$DummyFragment;

    invoke-direct {v3}, Landroid/support/v17/preference/LeanbackSettingsFragment$DummyFragment;-><init>()V

    invoke-virtual {v0, v2, v3}, Landroid/app/FragmentTransaction;->add(ILandroid/app/Fragment;)Landroid/app/FragmentTransaction;

    .line 172
    :cond_0
    invoke-virtual {v0, v1}, Landroid/app/FragmentTransaction;->remove(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    .line 174
    :cond_1
    sget v1, Landroid/support/v17/preference/R$id;->settings_dialog_container:I

    .line 175
    invoke-virtual {v0, v1, p1}, Landroid/app/FragmentTransaction;->add(ILandroid/app/Fragment;)Landroid/app/FragmentTransaction;

    move-result-object p1

    const/4 v0, 0x0

    .line 176
    invoke-virtual {p1, v0}, Landroid/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/app/FragmentTransaction;

    move-result-object p1

    .line 177
    invoke-virtual {p1}, Landroid/app/FragmentTransaction;->commit()I

    return-void
.end method

.method public startPreferenceFragment(Landroid/app/Fragment;)V
    .locals 4

    .line 142
    invoke-virtual {p0}, Landroid/support/v17/preference/LeanbackSettingsFragment;->getChildFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v0

    .line 144
    invoke-virtual {p0}, Landroid/support/v17/preference/LeanbackSettingsFragment;->getChildFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    const-string v2, "android.support.v17.preference.LeanbackSettingsFragment.PREFERENCE_FRAGMENT"

    invoke-virtual {v1, v2}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    .line 147
    invoke-virtual {v0, v1}, Landroid/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/app/FragmentTransaction;

    move-result-object v1

    sget v3, Landroid/support/v17/preference/R$id;->settings_preference_fragment_container:I

    .line 148
    invoke-virtual {v1, v3, p1, v2}, Landroid/app/FragmentTransaction;->replace(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    goto :goto_0

    .line 151
    :cond_0
    sget v1, Landroid/support/v17/preference/R$id;->settings_preference_fragment_container:I

    .line 152
    invoke-virtual {v0, v1, p1, v2}, Landroid/app/FragmentTransaction;->add(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    .line 155
    :goto_0
    invoke-virtual {v0}, Landroid/app/FragmentTransaction;->commit()I

    return-void
.end method
