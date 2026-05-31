.class public Lcom/synology/dsvideo/ui/SettingsGirdFragment;
.super Landroid/support/v17/leanback/app/VerticalGridSupportFragment;
.source "SettingsGirdFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapterProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;,
        Lcom/synology/dsvideo/ui/SettingsGirdFragment$ItemViewClickedListener;,
        Lcom/synology/dsvideo/ui/SettingsGirdFragment$ItemViewSelectedListener;
    }
.end annotation


# static fields
.field private static final NUM_COLUMNS:I = 0x5


# instance fields
.field private mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

.field private mSettingAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

.field private mainFragmentAdapter:Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Landroid/support/v17/leanback/app/VerticalGridSupportFragment;-><init>()V

    .line 27
    new-instance v0, Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;

    invoke-direct {v0, p0}, Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;-><init>(Landroid/support/v4/app/Fragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->mainFragmentAdapter:Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;

    return-void
.end method

.method private setupFragment()V
    .locals 2

    .line 68
    new-instance v0, Landroid/support/v17/leanback/widget/VerticalGridPresenter;

    invoke-direct {v0}, Landroid/support/v17/leanback/widget/VerticalGridPresenter;-><init>()V

    const/4 v1, 0x5

    .line 69
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridPresenter;->setNumberOfColumns(I)V

    .line 70
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->setGridPresenter(Landroid/support/v17/leanback/widget/VerticalGridPresenter;)V

    .line 72
    new-instance v0, Lcom/synology/dsvideo/ui/SettingsGirdFragment$ItemViewClickedListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/synology/dsvideo/ui/SettingsGirdFragment$ItemViewClickedListener;-><init>(Lcom/synology/dsvideo/ui/SettingsGirdFragment;Lcom/synology/dsvideo/ui/SettingsGirdFragment$1;)V

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->setOnItemViewClickedListener(Landroid/support/v17/leanback/widget/OnItemViewClickedListener;)V

    .line 73
    new-instance v0, Lcom/synology/dsvideo/ui/SettingsGirdFragment$ItemViewSelectedListener;

    invoke-direct {v0, p0, v1}, Lcom/synology/dsvideo/ui/SettingsGirdFragment$ItemViewSelectedListener;-><init>(Lcom/synology/dsvideo/ui/SettingsGirdFragment;Lcom/synology/dsvideo/ui/SettingsGirdFragment$1;)V

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->setOnItemViewSelectedListener(Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;)V

    return-void
.end method


# virtual methods
.method public getMainFragmentAdapter()Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->mainFragmentAdapter:Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;

    return-object v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 32
    invoke-super {p0, p1}, Landroid/support/v17/leanback/app/VerticalGridSupportFragment;->onCreate(Landroid/os/Bundle;)V

    .line 33
    new-instance p1, Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    invoke-direct {p1}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;-><init>()V

    .line 34
    const-class v0, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;

    new-instance v1, Lcom/synology/dsvideo/presenter/SettingCardPresenter;

    invoke-direct {v1}, Lcom/synology/dsvideo/presenter/SettingCardPresenter;-><init>()V

    invoke-virtual {p1, v0, v1}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;->addClassPresenter(Ljava/lang/Class;Landroid/support/v17/leanback/widget/Presenter;)Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    .line 35
    new-instance v0, Lcom/synology/dsvideo/BackgroundHelper;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/BackgroundHelper;-><init>(Landroid/support/v4/app/Fragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    .line 36
    new-instance v0, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-direct {v0, p1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;-><init>(Landroid/support/v17/leanback/widget/PresenterSelector;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->mSettingAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    .line 37
    new-instance p1, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {p1, v1, v2}, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->add(Ljava/lang/Object;)V

    .line 38
    iget-object p1, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->mSettingAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    new-instance v0, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->add(Ljava/lang/Object;)V

    .line 39
    invoke-static {}, Lcom/synology/dsvideo/Utils;->supportAutoDlSubtitle()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 40
    iget-object p1, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->mSettingAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    new-instance v0, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const/4 v3, 0x2

    invoke-direct {v0, v1, v3}, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->add(Ljava/lang/Object;)V

    .line 42
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->getMainFragmentAdapter()Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;

    move-result-object p1

    # [MOD] null 检查防止进程重建时 FragmentHost 为 null
    if-eqz p1, :cond_mod_skip_title
    invoke-virtual {p1}, Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;->getFragmentHost()Landroid/support/v17/leanback/app/BrowseSupportFragment$FragmentHost;

    move-result-object p1

    if-eqz p1, :cond_mod_skip_title
    invoke-interface {p1, v2}, Landroid/support/v17/leanback/app/BrowseSupportFragment$FragmentHost;->showTitleView(Z)V
    :cond_mod_skip_title

    .line 43
    iget-object p1, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->mSettingAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->setAdapter(Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    const p1, 0x7f10012b

    .line 45
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->setTitle(Ljava/lang/CharSequence;)V

    .line 47
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->setupFragment()V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/BackgroundHelper;->clearBackgroundTask()V

    .line 58
    invoke-super {p0}, Landroid/support/v17/leanback/app/VerticalGridSupportFragment;->onDestroy()V

    return-void
.end method

.method public onStop()V
    .locals 0

    .line 52
    invoke-super {p0}, Landroid/support/v17/leanback/app/VerticalGridSupportFragment;->onStop()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    .line 63
    invoke-super {p0, p1, p2}, Landroid/support/v17/leanback/app/VerticalGridSupportFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 64
    iget-object p1, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-virtual {p1}, Lcom/synology/dsvideo/BackgroundHelper;->setBackgroundToDefault()V

    return-void
.end method
