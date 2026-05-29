.class Lcom/synology/dsvideo/ui/MainFragment$PageRowFragmentFactory;
.super Landroid/support/v17/leanback/app/BrowseSupportFragment$FragmentFactory;
.source "MainFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/MainFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PageRowFragmentFactory"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/MainFragment;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/ui/MainFragment;)V
    .locals 0

    .line 310
    iput-object p1, p0, Lcom/synology/dsvideo/ui/MainFragment$PageRowFragmentFactory;->this$0:Lcom/synology/dsvideo/ui/MainFragment;

    invoke-direct {p0}, Landroid/support/v17/leanback/app/BrowseSupportFragment$FragmentFactory;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/ui/MainFragment;Lcom/synology/dsvideo/ui/MainFragment$1;)V
    .locals 0

    .line 310
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/MainFragment$PageRowFragmentFactory;-><init>(Lcom/synology/dsvideo/ui/MainFragment;)V

    return-void
.end method


# virtual methods
.method public createFragment(Ljava/lang/Object;)Landroid/support/v4/app/Fragment;
    .locals 2

    .line 314
    check-cast p1, Landroid/support/v17/leanback/widget/Row;

    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/Row;->getHeaderItem()Landroid/support/v17/leanback/widget/HeaderItem;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/model/DrawerItem;

    .line 316
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/DrawerItem;->getType()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 p1, 0x3

    if-eq v0, p1, :cond_1

    const/4 p1, 0x4

    if-eq v0, p1, :cond_0

    .line 334
    new-instance p1, Landroid/support/v4/app/Fragment;

    invoke-direct {p1}, Landroid/support/v4/app/Fragment;-><init>()V

    return-object p1

    .line 328
    :cond_0
    new-instance p1, Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    invoke-direct {p1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;-><init>()V

    return-object p1

    .line 325
    :cond_1
    new-instance p1, Lcom/synology/dsvideo/ui/HomePageRowsFragment;

    invoke-direct {p1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;-><init>()V

    return-object p1

    .line 319
    :cond_2
    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment$PageRowFragmentFactory;->this$0:Lcom/synology/dsvideo/ui/MainFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/MainFragment;->access$300(Lcom/synology/dsvideo/ui/MainFragment;)Ljava/util/HashMap;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment$PageRowFragmentFactory;->this$0:Lcom/synology/dsvideo/ui/MainFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/MainFragment;->access$300(Lcom/synology/dsvideo/ui/MainFragment;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/DrawerItem;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Library;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 320
    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment$PageRowFragmentFactory;->this$0:Lcom/synology/dsvideo/ui/MainFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/MainFragment;->access$300(Lcom/synology/dsvideo/ui/MainFragment;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/DrawerItem;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Library;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    .line 322
    :goto_0
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/DrawerItem;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->newInstance(Lcom/synology/dsvideo/model/vo/Library;I)Lcom/synology/dsvideo/ui/TabContainerFragment;

    move-result-object p1

    return-object p1

    .line 331
    :cond_4
    new-instance p1, Lcom/synology/dsvideo/ui/SettingsGirdFragment;

    invoke-direct {p1}, Lcom/synology/dsvideo/ui/SettingsGirdFragment;-><init>()V

    return-object p1
.end method
