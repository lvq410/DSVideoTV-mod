.class public Lcom/synology/dsvideo/ui/TabContainerFragment;
.super Landroid/support/v17/leanback/app/BrandedSupportFragment;
.source "TabContainerFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapterProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/TabContainerFragment$TitleListener;,
        Lcom/synology/dsvideo/ui/TabContainerFragment$TabSelectedListener;
    }
.end annotation


# instance fields
.field private mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

.field mBadgeView:Landroid/widget/ImageView;

.field mBrowseFrame:Landroid/support/v17/leanback/widget/BrowseFrameLayout;

.field private mContentFragment:Landroid/support/v4/app/Fragment;

.field private mCurrentSelectTab:Lcom/synology/dsvideo/ui/widget/Tab;

.field mHeader:Landroid/view/View;

.field private mLibrary:Lcom/synology/dsvideo/model/vo/Library;

.field private mSelectedPosition:I

.field mTabLayout:Lcom/synology/dsvideo/ui/widget/TabHost;

.field private mTitleListener:Lcom/synology/dsvideo/ui/TabContainerFragment$TitleListener;

.field mTitleView:Landroid/widget/TextView;

.field mToolBar:Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

.field private mainFragmentAdapter:Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;

.field protected toolBarItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/support/v17/leanback/widget/SearchOrbView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Landroid/support/v17/leanback/app/BrandedSupportFragment;-><init>()V

    .line 45
    new-instance v0, Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;

    invoke-direct {v0, p0}, Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;-><init>(Landroid/support/v4/app/Fragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mainFragmentAdapter:Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;

    const/4 v0, 0x0

    .line 48
    iput v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mSelectedPosition:I

    .line 51
    new-instance v0, Lcom/synology/dsvideo/ui/TabContainerFragment$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/TabContainerFragment$1;-><init>(Lcom/synology/dsvideo/ui/TabContainerFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mTitleListener:Lcom/synology/dsvideo/ui/TabContainerFragment$TitleListener;

    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/ui/TabContainerFragment;)Landroid/support/v4/app/Fragment;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mContentFragment:Landroid/support/v4/app/Fragment;

    return-object p0
.end method

.method static synthetic access$100(Lcom/synology/dsvideo/ui/TabContainerFragment;)Lcom/synology/dsvideo/model/vo/Library;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    return-object p0
.end method

.method static synthetic access$200(Lcom/synology/dsvideo/ui/TabContainerFragment;)Lcom/synology/dsvideo/ui/widget/Tab;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mCurrentSelectTab:Lcom/synology/dsvideo/ui/widget/Tab;

    return-object p0
.end method

.method static synthetic access$202(Lcom/synology/dsvideo/ui/TabContainerFragment;Lcom/synology/dsvideo/ui/widget/Tab;)Lcom/synology/dsvideo/ui/widget/Tab;
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mCurrentSelectTab:Lcom/synology/dsvideo/ui/widget/Tab;

    return-object p1
.end method

.method static synthetic access$402(Lcom/synology/dsvideo/ui/TabContainerFragment;I)I
    .locals 0

    .line 35
    iput p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mSelectedPosition:I

    return p1
.end method

.method static synthetic access$500(Lcom/synology/dsvideo/ui/TabContainerFragment;Z)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/TabContainerFragment;->refresh(Z)V

    return-void
.end method

.method private getBadgeRes()I
    .locals 3

    .line 234
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/Library;->getVideoType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "tv_record"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x3

    goto :goto_0

    :sswitch_1
    const-string v1, "home_video"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_2
    const-string v1, "movie"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_3
    const-string v1, "tvshow"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    :goto_0
    const v0, 0x7f080098

    packed-switch v2, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    const v0, 0x7f0800a0

    goto :goto_1

    :pswitch_1
    const v0, 0x7f080096

    goto :goto_1

    :pswitch_2
    const v0, 0x7f08009e

    :goto_1
    :pswitch_3
    return v0

    :sswitch_data_0
    .sparse-switch
        -0x33592781 -> :sswitch_3
        0x6343f30 -> :sswitch_2
        0x4a04091b -> :sswitch_1
        0x7a8364ae -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_3
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static newInstance(Lcom/synology/dsvideo/model/vo/Library;I)Lcom/synology/dsvideo/ui/TabContainerFragment;
    .locals 2

    .line 74
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "library"

    .line 75
    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    const-string p0, "position"

    .line 76
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 77
    new-instance p0, Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-direct {p0}, Lcom/synology/dsvideo/ui/TabContainerFragment;-><init>()V

    .line 78
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method

.method private refresh(Z)V
    .locals 2

    .line 252
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mCurrentSelectTab:Lcom/synology/dsvideo/ui/widget/Tab;

    if-nez p1, :cond_0

    return-void

    .line 255
    :cond_0
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/Tab;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const v0, 0x7f100193

    if-ne p1, v0, :cond_1

    .line 257
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->newInstance(Lcom/synology/dsvideo/model/vo/Library;)Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    move-result-object p1

    .line 258
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mTitleListener:Lcom/synology/dsvideo/ui/TabContainerFragment$TitleListener;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->setTitleListener(Lcom/synology/dsvideo/ui/TabContainerFragment$TitleListener;)V

    .line 259
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mContentFragment:Landroid/support/v4/app/Fragment;

    goto :goto_0

    .line 261
    :cond_1
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mCurrentSelectTab:Lcom/synology/dsvideo/ui/widget/Tab;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/widget/Tab;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {p1, v0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->newInstance(Lcom/synology/dsvideo/model/vo/Library;I)Lcom/synology/dsvideo/ui/VideoGridFragment;

    move-result-object p1

    .line 262
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mTitleListener:Lcom/synology/dsvideo/ui/TabContainerFragment$TitleListener;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->setTitleListener(Lcom/synology/dsvideo/ui/TabContainerFragment$TitleListener;)V

    .line 263
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mContentFragment:Landroid/support/v4/app/Fragment;

    .line 265
    :goto_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object p1

    const v0, 0x7f0a016f

    iget-object v1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mContentFragment:Landroid/support/v4/app/Fragment;

    invoke-virtual {p1, v0, v1}, Landroid/support/v4/app/FragmentTransaction;->replace(ILandroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private setupTabs()V
    .locals 8

    .line 270
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/Library;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "tv_record"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v4, 0x3

    goto :goto_0

    :sswitch_1
    const-string v1, "home_video"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v4, 0x2

    goto :goto_0

    :sswitch_2
    const-string v1, "movie"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v4, 0x1

    goto :goto_0

    :sswitch_3
    const-string v1, "tvshow"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v4, 0x0

    :goto_0
    const/4 v0, 0x5

    const/4 v1, 0x0

    packed-switch v4, :pswitch_data_0

    move-object v0, v1

    goto :goto_1

    .line 283
    :pswitch_0
    invoke-static {}, Lcom/synology/dsvideo/Utils;->supportByChannelOrProgram()Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x4

    new-array v0, v0, [I

    .line 284
    fill-array-data v0, :array_0

    goto :goto_1

    :cond_4
    new-array v0, v2, [I

    .line 286
    fill-array-data v0, :array_1

    goto :goto_1

    .line 276
    :pswitch_1
    invoke-static {}, Lcom/synology/dsvideo/Utils;->supportHomeVideoTimeline()Z

    move-result v2

    if-eqz v2, :cond_5

    new-array v0, v0, [I

    .line 277
    fill-array-data v0, :array_2

    goto :goto_1

    :cond_5
    new-array v0, v0, [I

    .line 279
    fill-array-data v0, :array_3

    goto :goto_1

    :pswitch_2
    new-array v0, v0, [I

    .line 273
    fill-array-data v0, :array_4

    :goto_1
    if-eqz v0, :cond_6

    .line 291
    array-length v2, v0

    :goto_2
    if-ge v3, v2, :cond_6

    aget v4, v0, v3

    .line 292
    invoke-virtual {p0, v4}, Lcom/synology/dsvideo/ui/TabContainerFragment;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 293
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v6

    const v7, 0x7f0c00ae

    invoke-static {v6, v7, v1}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/synology/dsvideo/ui/widget/Tab;

    .line 294
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v6, v4}, Lcom/synology/dsvideo/ui/widget/Tab;->setTag(Ljava/lang/Object;)V

    .line 295
    invoke-virtual {v6, v5}, Lcom/synology/dsvideo/ui/widget/Tab;->setText(Ljava/lang/CharSequence;)V

    .line 296
    iget-object v4, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mTabLayout:Lcom/synology/dsvideo/ui/widget/TabHost;

    invoke-virtual {v4, v6}, Lcom/synology/dsvideo/ui/widget/TabHost;->addTab(Lcom/synology/dsvideo/ui/widget/Tab;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 299
    :cond_6
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mTabLayout:Lcom/synology/dsvideo/ui/widget/TabHost;

    new-instance v2, Lcom/synology/dsvideo/ui/TabContainerFragment$TabSelectedListener;

    invoke-direct {v2, p0, v1}, Lcom/synology/dsvideo/ui/TabContainerFragment$TabSelectedListener;-><init>(Lcom/synology/dsvideo/ui/TabContainerFragment;Lcom/synology/dsvideo/ui/TabContainerFragment$1;)V

    invoke-virtual {v0, v2}, Lcom/synology/dsvideo/ui/widget/TabHost;->setOnTabSelectedListener(Lcom/synology/dsvideo/ui/widget/TabHost$OnTabSelectedListener;)V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x33592781 -> :sswitch_3
        0x6343f30 -> :sswitch_2
        0x4a04091b -> :sswitch_1
        0x7a8364ae -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :array_0
    .array-data 4
        0x7f100117
        0x7f100020
        0x7f100093
        0x7f100099
    .end array-data

    :array_1
    .array-data 4
        0x7f100117
        0x7f100020
    .end array-data

    # [MOD] home_video (with timeline): 最近观看 → 刚添加 → 时间线 → 全部 → 按文件夹
    :array_2
    .array-data 4
        0x7f100117
        0x7f100114
        0x7f100193
        0x7f100020
        0x7f100029
    .end array-data

    # [MOD] home_video (without timeline): 最近观看 → 刚添加 → 最近录制 → 全部 → 按文件夹
    :array_3
    .array-data 4
        0x7f100117
        0x7f100114
        0x7f100115
        0x7f100020
        0x7f100029
    .end array-data

    # [MOD] Tab 顺序调整：最近观看 → 刚添加 → 最近上映 → 全部 → 按文件夹
    :array_4
    .array-data 4
        0x7f100117
        0x7f100114
        0x7f100116
        0x7f100020
        0x7f100029
    .end array-data
.end method

.method private setupTitleView()V
    .locals 2

    .line 151
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mBadgeView:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->getBadgeRes()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 152
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mTitleView:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Library;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private setupToolBar()V
    .locals 4

    .line 156
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->toolBarItems:Ljava/util/List;

    .line 160
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mToolBar:Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

    const v1, 0x7f0a0116

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/SearchOrbView;

    .line 161
    new-instance v1, Lcom/synology/dsvideo/ui/TabContainerFragment$3;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/TabContainerFragment$3;-><init>(Lcom/synology/dsvideo/ui/TabContainerFragment;)V

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/SearchOrbView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 170
    new-instance v1, Landroid/support/v17/leanback/widget/SearchOrbView$Colors;

    const/high16 v2, -0x1000000

    invoke-direct {v1, v2}, Landroid/support/v17/leanback/widget/SearchOrbView$Colors;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/SearchOrbView;->setOrbColors(Landroid/support/v17/leanback/widget/SearchOrbView$Colors;)V

    .line 171
    iget-object v1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->toolBarItems:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 173
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mToolBar:Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

    const v1, 0x7f0a0114

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/SearchOrbView;

    .line 174
    new-instance v1, Lcom/synology/dsvideo/ui/TabContainerFragment$4;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/TabContainerFragment$4;-><init>(Lcom/synology/dsvideo/ui/TabContainerFragment;)V

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/SearchOrbView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 184
    new-instance v1, Landroid/support/v17/leanback/widget/SearchOrbView$Colors;

    invoke-direct {v1, v2}, Landroid/support/v17/leanback/widget/SearchOrbView$Colors;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/SearchOrbView;->setOrbColors(Landroid/support/v17/leanback/widget/SearchOrbView$Colors;)V

    .line 185
    iget-object v1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->toolBarItems:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 187
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mToolBar:Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

    const v1, 0x7f0a0115

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/SearchOrbView;

    .line 188
    new-instance v1, Lcom/synology/dsvideo/ui/TabContainerFragment$5;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/TabContainerFragment$5;-><init>(Lcom/synology/dsvideo/ui/TabContainerFragment;)V

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/SearchOrbView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 199
    new-instance v1, Landroid/support/v17/leanback/widget/SearchOrbView$Colors;

    invoke-direct {v1, v2}, Landroid/support/v17/leanback/widget/SearchOrbView$Colors;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/SearchOrbView;->setOrbColors(Landroid/support/v17/leanback/widget/SearchOrbView$Colors;)V

    .line 200
    iget-object v1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->toolBarItems:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    # [MOD] 初始化随机推荐按钮
    # 通过 Resources.getIdentifier 动态获取 orb_random 的 ID
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "orb_random"
    const-string v2, "id"
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v2
    invoke-virtual {v2}, Landroid/support/v4/app/FragmentActivity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const-string v3, "id"
    invoke-virtual {v0, v1, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    if-eqz v1, :cond_mod_skip_random

    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mToolBar:Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;
    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/support/v17/leanback/widget/SearchOrbView;

    new-instance v1, Lcom/synology/dsvideo/ui/TabContainerFragment$7;
    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/TabContainerFragment$7;-><init>(Lcom/synology/dsvideo/ui/TabContainerFragment;)V
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/SearchOrbView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/support/v17/leanback/widget/SearchOrbView$Colors;
    const/high16 v2, -0x1000000
    invoke-direct {v1, v2}, Landroid/support/v17/leanback/widget/SearchOrbView$Colors;-><init>(I)V
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/SearchOrbView;->setOrbColors(Landroid/support/v17/leanback/widget/SearchOrbView$Colors;)V

    iget-object v1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->toolBarItems:Ljava/util/List;
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_mod_skip_random

    .line 202
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mToolBar:Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

    new-instance v1, Lcom/synology/dsvideo/ui/TabContainerFragment$6;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/TabContainerFragment$6;-><init>(Lcom/synology/dsvideo/ui/TabContainerFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;->setOnFocusSearchListener(Landroid/support/v17/leanback/widget/BrowseFrameLayout$OnFocusSearchListener;)V

    return-void
.end method


# virtual methods
.method public getLibrary()Lcom/synology/dsvideo/model/vo/Library;
    .locals 1

    .line 321
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    return-object v0
.end method

.method public getMainFragmentAdapter()Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mainFragmentAdapter:Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;

    return-object v0
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 1

    .line 135
    invoke-super {p0, p1}, Landroid/support/v17/leanback/app/BrandedSupportFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 136
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mTabLayout:Lcom/synology/dsvideo/ui/widget/TabHost;

    iget v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mSelectedPosition:I

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/ui/widget/TabHost;->selectTab(I)Lcom/synology/dsvideo/ui/widget/Tab;

    return-void
.end method

.method public onBackPressed()Z
    .locals 2

    .line 316
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    const v1, 0x7f0a016f

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentManager;->findFragmentById(I)Landroid/support/v4/app/Fragment;

    move-result-object v0

    .line 317
    instance-of v1, v0, Lcom/synology/dsvideo/ui/VideoGridFragment;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/synology/dsvideo/ui/VideoGridFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->onBackPressed()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 83
    invoke-super {p0, p1}, Landroid/support/v17/leanback/app/BrandedSupportFragment;->onCreate(Landroid/os/Bundle;)V

    .line 84
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "library"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/model/vo/Library;

    iput-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    .line 85
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "position"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mSelectedPosition:I

    .line 86
    new-instance p1, Lcom/synology/dsvideo/BackgroundHelper;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/BackgroundHelper;-><init>(Landroid/support/v4/app/Fragment;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0032

    const/4 v0, 0x0

    .line 92
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 94
    invoke-static {p0, p1}, Lbutterknife/ButterKnife;->bind(Ljava/lang/Object;Landroid/view/View;)Lbutterknife/Unbinder;

    .line 96
    iget-object p2, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mBrowseFrame:Landroid/support/v17/leanback/widget/BrowseFrameLayout;

    new-instance p3, Lcom/synology/dsvideo/ui/TabContainerFragment$2;

    invoke-direct {p3, p0}, Lcom/synology/dsvideo/ui/TabContainerFragment$2;-><init>(Lcom/synology/dsvideo/ui/TabContainerFragment;)V

    invoke-virtual {p2, p3}, Landroid/support/v17/leanback/widget/BrowseFrameLayout;->setOnFocusSearchListener(Landroid/support/v17/leanback/widget/BrowseFrameLayout$OnFocusSearchListener;)V

    .line 122
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->setupTabs()V

    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/BackgroundHelper;->clearBackgroundTask()V

    .line 147
    invoke-super {p0}, Landroid/support/v17/leanback/app/BrandedSupportFragment;->onDestroy()V

    return-void
.end method

.method public onStop()V
    .locals 0

    .line 141
    invoke-super {p0}, Landroid/support/v17/leanback/app/BrandedSupportFragment;->onStop()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    .line 128
    invoke-super {p0, p1, p2}, Landroid/support/v17/leanback/app/BrandedSupportFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 129
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->getMainFragmentAdapter()Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;

    move-result-object p1

    # [MOD] null 检查
    if-eqz p1, :cond_mod_skip_title
    invoke-virtual {p1}, Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;->getFragmentHost()Landroid/support/v17/leanback/app/BrowseSupportFragment$FragmentHost;

    move-result-object p1

    if-eqz p1, :cond_mod_skip_title
    const/4 p2, 0x0

    invoke-interface {p1, p2}, Landroid/support/v17/leanback/app/BrowseSupportFragment$FragmentHost;->showTitleView(Z)V
    :cond_mod_skip_title

    .line 130
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->setupTitleView()V

    .line 131
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->setupToolBar()V

    return-void
.end method

.method public showTitle(Z)V
    .locals 1

    .line 303
    invoke-super {p0, p1}, Landroid/support/v17/leanback/app/BrandedSupportFragment;->showTitle(Z)V

    if-eqz p1, :cond_0

    .line 305
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mHeader:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 306
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mTabLayout:Lcom/synology/dsvideo/ui/widget/TabHost;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/ui/widget/TabHost;->setVisibility(I)V

    .line 307
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mToolBar:Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 309
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mHeader:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 310
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mTabLayout:Lcom/synology/dsvideo/ui/widget/TabHost;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/ui/widget/TabHost;->setVisibility(I)V

    .line 311
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mToolBar:Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method
