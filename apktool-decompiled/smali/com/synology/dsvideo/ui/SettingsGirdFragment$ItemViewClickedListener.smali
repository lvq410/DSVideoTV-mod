.class final Lcom/synology/dsvideo/ui/SettingsGirdFragment$ItemViewClickedListener;
.super Ljava/lang/Object;
.source "SettingsGirdFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/OnItemViewClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/SettingsGirdFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ItemViewClickedListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/SettingsGirdFragment;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/ui/SettingsGirdFragment;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/SettingsGirdFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/ui/SettingsGirdFragment;Lcom/synology/dsvideo/ui/SettingsGirdFragment$1;)V
    .locals 0

    .line 81
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/SettingsGirdFragment$ItemViewClickedListener;-><init>(Lcom/synology/dsvideo/ui/SettingsGirdFragment;)V

    return-void
.end method


# virtual methods
.method public onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V
    .locals 0

    .line 85
    instance-of p1, p2, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;

    if-eqz p1, :cond_3

    .line 86
    check-cast p2, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;

    .line 88
    invoke-virtual {p2}, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;->getType()I

    move-result p1

    if-eqz p1, :cond_2

    const/4 p2, 0x1

    if-eq p1, p2, :cond_1

    const/4 p2, 0x2

    if-eq p1, p2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 96
    :cond_0
    const-class p1, Lcom/synology/dsvideo/ui/SubtitleSettingsActivity;

    goto :goto_0

    .line 93
    :cond_1
    const-class p1, Lcom/synology/dsvideo/ui/VideoSettingsActivity;

    goto :goto_0

    .line 90
    :cond_2
    const-class p1, Lcom/synology/dsvideo/ui/LoginInfoActivity;

    .line 99
    :goto_0
    new-instance p2, Landroid/content/Intent;

    iget-object p3, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/SettingsGirdFragment;

    invoke-virtual {p3}, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 100
    iget-object p1, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/SettingsGirdFragment;

    .line 101
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    const/4 p3, 0x0

    new-array p3, p3, [Landroid/support/v4/util/Pair;

    invoke-static {p1, p3}, Landroid/support/v4/app/ActivityOptionsCompat;->makeSceneTransitionAnimation(Landroid/app/Activity;[Landroid/support/v4/util/Pair;)Landroid/support/v4/app/ActivityOptionsCompat;

    move-result-object p1

    .line 102
    invoke-virtual {p1}, Landroid/support/v4/app/ActivityOptionsCompat;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    .line 103
    iget-object p3, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/SettingsGirdFragment;

    invoke-virtual {p3, p2, p1}, Lcom/synology/dsvideo/ui/SettingsGirdFragment;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    :cond_3
    return-void
.end method

.method public bridge synthetic onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 81
    check-cast p4, Landroid/support/v17/leanback/widget/Row;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/synology/dsvideo/ui/SettingsGirdFragment$ItemViewClickedListener;->onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V

    return-void
.end method
