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
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 208
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$6;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->access$400(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getHomePageLibraries()Lcom/synology/dsvideo/model/vo/LibraryListVo;

    move-result-object v0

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
