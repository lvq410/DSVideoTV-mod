.class Lcom/synology/dsvideo/ui/HomePageRowsFragment$6;
.super Lcom/synology/sylib/net/NetworkTask;
.source "HomePageRowsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/HomePageRowsFragment;->loadHomeLibraries()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/synology/sylib/net/NetworkTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Lcom/synology/dsvideo/model/vo/LibraryListVo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)V
    .locals 0

    .line 206
    iput-object p1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$6;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

    invoke-direct {p0}, Lcom/synology/sylib/net/NetworkTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected doNetworkAction()Lcom/synology/dsvideo/model/vo/LibraryListVo;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$6;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;
    invoke-static {v0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->access$400(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)Lcom/synology/dsvideo/net/WebApiConnectionManager;
    move-result-object v0
    invoke-virtual {v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getHomePageLibraries()Lcom/synology/dsvideo/model/vo/LibraryListVo;
    move-result-object v0

    # [MOD] "最近观看"模式：并行获取每个库的 last_watched 并排序
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->getHomePageSort()Ljava/lang/String;
    move-result-object v1
    const-string v2, "recently_watched"
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :cond_skip

    iget-object v1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$6;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;
    invoke-static {v1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->access$400(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)Lcom/synology/dsvideo/net/WebApiConnectionManager;
    move-result-object v1
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/LibraryListVo;->getLibraries()Ljava/util/List;
    move-result-object v2
    invoke-static {v1, v2}, Lcom/synology/dsvideo/LibraryWatchTimeHelper;->sortLibrariesByLastWatched(Lcom/synology/dsvideo/net/WebApiConnectionManager;Ljava/util/List;)V

    :cond_skip
    return-object v0
.end method

.method protected bridge synthetic doNetworkAction()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 206
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment$6;->doNetworkAction()Lcom/synology/dsvideo/model/vo/LibraryListVo;

    move-result-object v0

    return-object v0
.end method
