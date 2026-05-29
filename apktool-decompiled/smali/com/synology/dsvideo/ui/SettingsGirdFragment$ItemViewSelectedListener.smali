.class final Lcom/synology/dsvideo/ui/SettingsGirdFragment$ItemViewSelectedListener;
.super Ljava/lang/Object;
.source "SettingsGirdFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/SettingsGirdFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ItemViewSelectedListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/SettingsGirdFragment;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/ui/SettingsGirdFragment;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment$ItemViewSelectedListener;->this$0:Lcom/synology/dsvideo/ui/SettingsGirdFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/ui/SettingsGirdFragment;Lcom/synology/dsvideo/ui/SettingsGirdFragment$1;)V
    .locals 0

    .line 108
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/SettingsGirdFragment$ItemViewSelectedListener;-><init>(Lcom/synology/dsvideo/ui/SettingsGirdFragment;)V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V
    .locals 0

    return-void
.end method

.method public bridge synthetic onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 108
    check-cast p4, Landroid/support/v17/leanback/widget/Row;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/synology/dsvideo/ui/SettingsGirdFragment$ItemViewSelectedListener;->onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V

    return-void
.end method
