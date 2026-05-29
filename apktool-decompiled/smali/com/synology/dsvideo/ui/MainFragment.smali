.class public Lcom/synology/dsvideo/ui/MainFragment;
.super Landroid/support/v17/leanback/app/BrowseSupportFragment;
.source "MainFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/MainFragment$PageRowFragmentFactory;
    }
.end annotation


# static fields
.field private static final TAB_STATE:Ljava/lang/String; = "tab_state"

.field private static final TAG:Ljava/lang/String; = "MainFragment"


# instance fields
.field private mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

.field private mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

.field private mDrawerItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/DrawerItem;",
            ">;"
        }
    .end annotation
.end field

.field private mHeadersAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

.field private mIsRestoreByOS:Z

.field private mProgressDialog:Landroid/app/ProgressDialog;

.field private mTabContentState:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field mTask:Lcom/synology/sylib/net/NetworkTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Lcom/synology/dsvideo/model/vo/LibraryListVo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 52
    invoke-direct {p0}, Landroid/support/v17/leanback/app/BrowseSupportFragment;-><init>()V

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment;->mDrawerItems:Ljava/util/List;

    return-void
.end method

.method static synthetic access$100(Lcom/synology/dsvideo/ui/MainFragment;)Lcom/synology/dsvideo/net/WebApiConnectionManager;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/synology/dsvideo/ui/MainFragment;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    return-object p0
.end method

.method static synthetic access$200(Lcom/synology/dsvideo/ui/MainFragment;Ljava/util/List;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/MainFragment;->addLoadedLibrary(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$300(Lcom/synology/dsvideo/ui/MainFragment;)Ljava/util/HashMap;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/synology/dsvideo/ui/MainFragment;->mTabContentState:Ljava/util/HashMap;

    return-object p0
.end method

.method private addCommonFixLibraries()V
    .locals 3

    .line 177
    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment;->mDrawerItems:Ljava/util/List;

    new-instance v1, Lcom/synology/dsvideo/model/DrawerItem$Builder;

    const v2, 0x7f10012b

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/MainFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/synology/dsvideo/model/DrawerItem$Builder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x1

    .line 178
    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->type(I)Lcom/synology/dsvideo/model/DrawerItem$Builder;

    move-result-object v1

    const v2, 0x7f08009b

    .line 179
    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->icon(I)Lcom/synology/dsvideo/model/DrawerItem$Builder;

    move-result-object v1

    .line 180
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->build()Lcom/synology/dsvideo/model/DrawerItem;

    move-result-object v1

    .line 177
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 181
    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment;->mDrawerItems:Ljava/util/List;

    new-instance v1, Lcom/synology/dsvideo/model/DrawerItem$Builder;

    const v2, 0x7f10018e

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/MainFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/synology/dsvideo/model/DrawerItem$Builder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x3

    .line 182
    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->type(I)Lcom/synology/dsvideo/model/DrawerItem$Builder;

    move-result-object v1

    const v2, 0x7f080093

    .line 183
    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->icon(I)Lcom/synology/dsvideo/model/DrawerItem$Builder;

    move-result-object v1

    .line 184
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->build()Lcom/synology/dsvideo/model/DrawerItem;

    move-result-object v1

    .line 181
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 185
    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment;->mDrawerItems:Ljava/util/List;

    new-instance v1, Lcom/synology/dsvideo/model/DrawerItem$Builder;

    const v2, 0x7f100110

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/MainFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/synology/dsvideo/model/DrawerItem$Builder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x4

    .line 186
    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->type(I)Lcom/synology/dsvideo/model/DrawerItem$Builder;

    move-result-object v1

    const v2, 0x7f080099

    .line 187
    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->icon(I)Lcom/synology/dsvideo/model/DrawerItem$Builder;

    move-result-object v1

    .line 188
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->build()Lcom/synology/dsvideo/model/DrawerItem;

    move-result-object v1

    .line 185
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private addFixLibrariesV1()V
    .locals 7

    .line 154
    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment;->mDrawerItems:Ljava/util/List;

    new-instance v1, Lcom/synology/dsvideo/model/DrawerItem$Builder;

    const v2, 0x7f100190

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/MainFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/synology/dsvideo/model/DrawerItem$Builder;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x2

    .line 155
    invoke-virtual {v1, v3}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->type(I)Lcom/synology/dsvideo/model/DrawerItem$Builder;

    move-result-object v1

    const v4, 0x7f080097

    .line 156
    invoke-virtual {v1, v4}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->icon(I)Lcom/synology/dsvideo/model/DrawerItem$Builder;

    move-result-object v1

    new-instance v4, Lcom/synology/dsvideo/model/vo/Library;

    const-string v5, "movie"

    .line 157
    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/MainFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v6, "0"

    invoke-direct {v4, v6, v5, v2}, Lcom/synology/dsvideo/model/vo/Library;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->library(Lcom/synology/dsvideo/model/vo/Library;)Lcom/synology/dsvideo/model/DrawerItem$Builder;

    move-result-object v1

    .line 158
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->build()Lcom/synology/dsvideo/model/DrawerItem;

    move-result-object v1

    .line 154
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 159
    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment;->mDrawerItems:Ljava/util/List;

    new-instance v1, Lcom/synology/dsvideo/model/DrawerItem$Builder;

    const v2, 0x7f100192

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/MainFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Lcom/synology/dsvideo/model/DrawerItem$Builder;-><init>(Ljava/lang/String;)V

    .line 160
    invoke-virtual {v1, v3}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->type(I)Lcom/synology/dsvideo/model/DrawerItem$Builder;

    move-result-object v1

    const v4, 0x7f08009d

    .line 161
    invoke-virtual {v1, v4}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->icon(I)Lcom/synology/dsvideo/model/DrawerItem$Builder;

    move-result-object v1

    new-instance v4, Lcom/synology/dsvideo/model/vo/Library;

    const-string v5, "tvshow"

    .line 162
    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/MainFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v6, v5, v2}, Lcom/synology/dsvideo/model/vo/Library;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->library(Lcom/synology/dsvideo/model/vo/Library;)Lcom/synology/dsvideo/model/DrawerItem$Builder;

    move-result-object v1

    .line 163
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->build()Lcom/synology/dsvideo/model/DrawerItem;

    move-result-object v1

    .line 159
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 164
    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment;->mDrawerItems:Ljava/util/List;

    new-instance v1, Lcom/synology/dsvideo/model/DrawerItem$Builder;

    const v2, 0x7f10018f

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/MainFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Lcom/synology/dsvideo/model/DrawerItem$Builder;-><init>(Ljava/lang/String;)V

    .line 165
    invoke-virtual {v1, v3}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->type(I)Lcom/synology/dsvideo/model/DrawerItem$Builder;

    move-result-object v1

    const v4, 0x7f080095

    .line 166
    invoke-virtual {v1, v4}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->icon(I)Lcom/synology/dsvideo/model/DrawerItem$Builder;

    move-result-object v1

    new-instance v4, Lcom/synology/dsvideo/model/vo/Library;

    const-string v5, "home_video"

    .line 167
    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/MainFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v6, v5, v2}, Lcom/synology/dsvideo/model/vo/Library;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->library(Lcom/synology/dsvideo/model/vo/Library;)Lcom/synology/dsvideo/model/DrawerItem$Builder;

    move-result-object v1

    .line 168
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->build()Lcom/synology/dsvideo/model/DrawerItem;

    move-result-object v1

    .line 164
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 169
    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment;->mDrawerItems:Ljava/util/List;

    new-instance v1, Lcom/synology/dsvideo/model/DrawerItem$Builder;

    const v2, 0x7f100191

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/MainFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Lcom/synology/dsvideo/model/DrawerItem$Builder;-><init>(Ljava/lang/String;)V

    .line 170
    invoke-virtual {v1, v3}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->type(I)Lcom/synology/dsvideo/model/DrawerItem$Builder;

    move-result-object v1

    const v3, 0x7f08009f

    .line 171
    invoke-virtual {v1, v3}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->icon(I)Lcom/synology/dsvideo/model/DrawerItem$Builder;

    move-result-object v1

    new-instance v3, Lcom/synology/dsvideo/model/vo/Library;

    const-string v4, "tv_record"

    .line 172
    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/MainFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v6, v4, v2}, Lcom/synology/dsvideo/model/vo/Library;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->library(Lcom/synology/dsvideo/model/vo/Library;)Lcom/synology/dsvideo/model/DrawerItem$Builder;

    move-result-object v1

    .line 173
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->build()Lcom/synology/dsvideo/model/DrawerItem;

    move-result-object v1

    .line 169
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private addLoadedLibrary(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/Library;",
            ">;)V"
        }
    .end annotation

    .line 192
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 194
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x3

    if-eqz v1, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/vo/Library;

    .line 195
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Library;->initFilterData()V

    .line 196
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Library;->isVisible()Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    .line 200
    :cond_0
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Library;->getVideoType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, -0x1

    sparse-switch v4, :sswitch_data_0

    :goto_1
    const/4 v2, -0x1

    goto :goto_2

    :sswitch_0
    const-string v4, "tv_record"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_1

    :sswitch_1
    const-string v2, "home_video"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x2

    goto :goto_2

    :sswitch_2
    const-string v2, "movie"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x1

    goto :goto_2

    :sswitch_3
    const-string v2, "tvshow"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    :cond_4
    :goto_2
    const-string v3, "0"

    packed-switch v2, :pswitch_data_0

    goto :goto_3

    .line 220
    :pswitch_0
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Library;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    const v2, 0x7f100191

    .line 221
    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/MainFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/model/vo/Library;->setTitle(Ljava/lang/String;)V

    :cond_5
    const v6, 0x7f08009f

    goto :goto_3

    .line 214
    :pswitch_1
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Library;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    const v2, 0x7f10018f

    .line 215
    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/MainFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/model/vo/Library;->setTitle(Ljava/lang/String;)V

    :cond_6
    const v6, 0x7f080095

    goto :goto_3

    .line 202
    :pswitch_2
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Library;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    const v2, 0x7f100190

    .line 203
    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/MainFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/model/vo/Library;->setTitle(Ljava/lang/String;)V

    :cond_7
    const v6, 0x7f080097

    goto :goto_3

    .line 208
    :pswitch_3
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Library;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    const v2, 0x7f100192

    .line 209
    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/MainFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/model/vo/Library;->setTitle(Ljava/lang/String;)V

    :cond_8
    const v6, 0x7f08009d

    .line 226
    :goto_3
    new-instance v2, Lcom/synology/dsvideo/model/DrawerItem$Builder;

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Library;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/synology/dsvideo/model/DrawerItem$Builder;-><init>(Ljava/lang/String;)V

    .line 227
    invoke-virtual {v2, v5}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->type(I)Lcom/synology/dsvideo/model/DrawerItem$Builder;

    move-result-object v2

    .line 228
    invoke-virtual {v2, v6}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->icon(I)Lcom/synology/dsvideo/model/DrawerItem$Builder;

    move-result-object v2

    .line 229
    invoke-virtual {v2, v1}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->library(Lcom/synology/dsvideo/model/vo/Library;)Lcom/synology/dsvideo/model/DrawerItem$Builder;

    move-result-object v1

    .line 230
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->build()Lcom/synology/dsvideo/model/DrawerItem;

    move-result-object v1

    .line 231
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 234
    :cond_9
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_b

    invoke-static {}, Lcom/synology/dsvideo/Utils;->supportLibraryV2()Z

    move-result p1

    if-eqz p1, :cond_b

    .line 235
    iget-object p1, p0, Lcom/synology/dsvideo/ui/MainFragment;->mDrawerItems:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 236
    :cond_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 237
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/DrawerItem;

    .line 238
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/DrawerItem;->getType()I

    move-result v1

    if-ne v1, v2, :cond_a

    .line 239
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    .line 244
    :cond_b
    iget-object p1, p0, Lcom/synology/dsvideo/ui/MainFragment;->mDrawerItems:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 245
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/MainFragment;->setupHeaders()V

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
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private loadLibraries(I)V
    .locals 2

    .line 124
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/MainFragment;->showProgressDialog()V

    .line 125
    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment;->mTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 126
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 128
    :cond_0
    invoke-static {}, Lcom/synology/dsvideo/CacheManager;->getInstance()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/CacheManager;->getLoadedLibraries()Lcom/synology/dsvideo/model/vo/LibraryListVo;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 129
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/MainFragment;->dismissProgressDialog()V

    .line 130
    invoke-static {}, Lcom/synology/dsvideo/CacheManager;->getInstance()Lcom/synology/dsvideo/CacheManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/CacheManager;->getLoadedLibraries()Lcom/synology/dsvideo/model/vo/LibraryListVo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/LibraryListVo;->getLibraries()Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/MainFragment;->addLoadedLibrary(Ljava/util/List;)V

    return-void

    .line 133
    :cond_1
    new-instance v0, Lcom/synology/dsvideo/ui/MainFragment$1;

    invoke-direct {v0, p0, p1}, Lcom/synology/dsvideo/ui/MainFragment$1;-><init>(Lcom/synology/dsvideo/ui/MainFragment;I)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment;->mTask:Lcom/synology/sylib/net/NetworkTask;

    .line 138
    new-instance p1, Lcom/synology/dsvideo/ui/MainFragment$2;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/ui/MainFragment$2;-><init>(Lcom/synology/dsvideo/ui/MainFragment;)V

    invoke-virtual {v0, p1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 145
    iget-object p1, p0, Lcom/synology/dsvideo/ui/MainFragment;->mTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v0, Lcom/synology/dsvideo/ui/MainFragment$3;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/MainFragment$3;-><init>(Lcom/synology/dsvideo/ui/MainFragment;)V

    invoke-virtual {p1, v0}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 150
    iget-object p1, p0, Lcom/synology/dsvideo/ui/MainFragment;->mTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {p1, v0, v1}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private setupEventListeners()V
    .locals 1

    .line 288
    new-instance v0, Lcom/synology/dsvideo/ui/MainFragment$5;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/MainFragment$5;-><init>(Lcom/synology/dsvideo/ui/MainFragment;)V

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/MainFragment;->setOnSearchClickedListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private setupHeaders()V
    .locals 5

    .line 250
    new-instance v0, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    new-instance v1, Landroid/support/v17/leanback/widget/ListRowPresenter;

    invoke-direct {v1}, Landroid/support/v17/leanback/widget/ListRowPresenter;-><init>()V

    invoke-direct {v0, v1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;-><init>(Landroid/support/v17/leanback/widget/Presenter;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment;->mHeadersAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 252
    :goto_0
    iget-object v2, p0, Lcom/synology/dsvideo/ui/MainFragment;->mDrawerItems:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 253
    iget-object v2, p0, Lcom/synology/dsvideo/ui/MainFragment;->mDrawerItems:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/dsvideo/model/DrawerItem;

    .line 254
    iget-object v3, p0, Lcom/synology/dsvideo/ui/MainFragment;->mHeadersAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    new-instance v4, Landroid/support/v17/leanback/widget/PageRow;

    invoke-direct {v4, v2}, Landroid/support/v17/leanback/widget/PageRow;-><init>(Landroid/support/v17/leanback/widget/HeaderItem;)V

    invoke-virtual {v3, v1, v4}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->add(ILjava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 259
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment;->mHeadersAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/MainFragment;->setAdapter(Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    .line 263
    iget-boolean v0, p0, Lcom/synology/dsvideo/ui/MainFragment;->mIsRestoreByOS:Z

    if-nez v0, :cond_1

    .line 264
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 265
    new-instance v1, Lcom/synology/dsvideo/ui/MainFragment$4;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/MainFragment$4;-><init>(Lcom/synology/dsvideo/ui/MainFragment;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method private setupUIElements()V
    .locals 3

    const/4 v0, 0x1

    .line 275
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/MainFragment;->setHeadersState(I)V

    .line 276
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/MainFragment;->setHeadersTransitionOnBackEnabled(Z)V

    .line 279
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/MainFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f06003d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/MainFragment;->setBrandColor(I)V

    .line 281
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/MainFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060022

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/MainFragment;->setSearchAffordanceColor(I)V

    .line 282
    new-instance v0, Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    invoke-direct {v0}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;-><init>()V

    const-class v1, Landroid/support/v17/leanback/widget/DividerRow;

    new-instance v2, Landroid/support/v17/leanback/widget/DividerPresenter;

    invoke-direct {v2}, Landroid/support/v17/leanback/widget/DividerPresenter;-><init>()V

    .line 283
    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;->addClassPresenter(Ljava/lang/Class;Landroid/support/v17/leanback/widget/Presenter;)Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    move-result-object v0

    const-class v1, Landroid/support/v17/leanback/widget/Row;

    new-instance v2, Lcom/synology/dsvideo/ui/IconHeaderItemPresenter;

    invoke-direct {v2}, Lcom/synology/dsvideo/ui/IconHeaderItemPresenter;-><init>()V

    .line 284
    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;->addClassPresenter(Ljava/lang/Class;Landroid/support/v17/leanback/widget/Presenter;)Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    move-result-object v0

    .line 282
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/MainFragment;->setHeaderPresenterSelector(Landroid/support/v17/leanback/widget/PresenterSelector;)V

    return-void
.end method


# virtual methods
.method public dismissProgressDialog()V
    .locals 1

    .line 305
    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/MainFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 306
    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 2

    .line 88
    invoke-super {p0, p1}, Landroid/support/v17/leanback/app/BrowseSupportFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 89
    new-instance p1, Landroid/app/ProgressDialog;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/MainFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/MainFragment;->mProgressDialog:Landroid/app/ProgressDialog;

    .line 90
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/MainFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1000e0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 91
    iget-object p1, p0, Lcom/synology/dsvideo/ui/MainFragment;->mProgressDialog:Landroid/app/ProgressDialog;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 92
    iget-object p1, p0, Lcom/synology/dsvideo/ui/MainFragment;->mProgressDialog:Landroid/app/ProgressDialog;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 93
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/MainFragment;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    .line 95
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/MainFragment;->addCommonFixLibraries()V

    .line 96
    invoke-static {}, Lcom/synology/dsvideo/Utils;->supportLibraryV2()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x2

    .line 97
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/MainFragment;->loadLibraries(I)V

    goto :goto_0

    .line 99
    :cond_0
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/MainFragment;->addFixLibrariesV1()V

    .line 100
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/ui/MainFragment;->loadLibraries(I)V

    .line 103
    :goto_0
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/MainFragment;->setupUIElements()V

    .line 105
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/MainFragment;->setupEventListeners()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 68
    invoke-super {p0, p1}, Landroid/support/v17/leanback/app/BrowseSupportFragment;->onCreate(Landroid/os/Bundle;)V

    if-eqz p1, :cond_0

    const-string v0, "tab_state"

    .line 70
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Ljava/util/HashMap;

    iput-object p1, p0, Lcom/synology/dsvideo/ui/MainFragment;->mTabContentState:Ljava/util/HashMap;

    const/4 p1, 0x1

    .line 71
    iput-boolean p1, p0, Lcom/synology/dsvideo/ui/MainFragment;->mIsRestoreByOS:Z

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 73
    iput-boolean p1, p0, Lcom/synology/dsvideo/ui/MainFragment;->mIsRestoreByOS:Z

    .line 75
    :goto_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/MainFragment;->getMainFragmentRegistry()Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapterRegistry;

    move-result-object p1

    const-class v0, Landroid/support/v17/leanback/widget/PageRow;

    new-instance v1, Lcom/synology/dsvideo/ui/MainFragment$PageRowFragmentFactory;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/synology/dsvideo/ui/MainFragment$PageRowFragmentFactory;-><init>(Lcom/synology/dsvideo/ui/MainFragment;Lcom/synology/dsvideo/ui/MainFragment$1;)V

    invoke-virtual {p1, v0, v1}, Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapterRegistry;->registerFragment(Ljava/lang/Class;Landroid/support/v17/leanback/app/BrowseSupportFragment$FragmentFactory;)V

    .line 77
    new-instance p1, Lcom/synology/dsvideo/BackgroundHelper;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/BackgroundHelper;-><init>(Landroid/support/v4/app/Fragment;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/MainFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    .line 82
    invoke-super {p0, p1, p2, p3}, Landroid/support/v17/leanback/app/BrowseSupportFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    .line 115
    invoke-super {p0}, Landroid/support/v17/leanback/app/BrowseSupportFragment;->onDestroy()V

    .line 116
    invoke-static {}, Lcom/synology/dsvideo/CacheManager;->getInstance()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/CacheManager;->clear()V

    .line 117
    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/BackgroundHelper;->clearBackgroundTask()V

    .line 118
    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment;->mTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 119
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    :cond_0
    return-void
.end method

.method public onStop()V
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/BackgroundHelper;->release()V

    .line 111
    invoke-super {p0}, Landroid/support/v17/leanback/app/BrowseSupportFragment;->onStop()V

    return-void
.end method

.method public showProgressDialog()V
    .locals 1

    .line 299
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/MainFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 300
    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    :cond_0
    return-void
.end method
