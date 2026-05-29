.class Lcom/synology/dsvideo/ui/HomePageRowsFragment$HomePageVideoAdapter;
.super Landroid/support/v17/leanback/widget/ArrayObjectAdapter;
.source "HomePageRowsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/HomePageRowsFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HomePageVideoAdapter"
.end annotation


# instance fields
.field mLibrary:Lcom/synology/dsvideo/model/vo/Library;

.field final synthetic this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/HomePageRowsFragment;Lcom/synology/dsvideo/model/vo/Library;)V
    .locals 0

    .line 358
    iput-object p1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$HomePageVideoAdapter;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

    .line 359
    new-instance p1, Lcom/synology/dsvideo/presenter/VideoCardPresenter;

    invoke-direct {p1}, Lcom/synology/dsvideo/presenter/VideoCardPresenter;-><init>()V

    invoke-direct {p0, p1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;-><init>(Landroid/support/v17/leanback/widget/Presenter;)V

    .line 360
    iput-object p2, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$HomePageVideoAdapter;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    return-void
.end method


# virtual methods
.method public getLibrary()Lcom/synology/dsvideo/model/vo/Library;
    .locals 1

    .line 364
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$HomePageVideoAdapter;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    return-object v0
.end method
