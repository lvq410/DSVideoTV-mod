.class Lcom/synology/dsvideo/ui/HomePageRowsFragment$3;
.super Lcom/synology/sylib/net/NetworkTask;
.source "HomePageRowsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/HomePageRowsFragment;->loadCustomLibraries()V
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

    .line 168
    iput-object p1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$3;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

    invoke-direct {p0}, Lcom/synology/sylib/net/NetworkTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected doNetworkAction()Lcom/synology/dsvideo/model/vo/LibraryListVo;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 170
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$3;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->access$400(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getLibraryList(I)Lcom/synology/dsvideo/model/vo/LibraryListVo;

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

    .line 168
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment$3;->doNetworkAction()Lcom/synology/dsvideo/model/vo/LibraryListVo;

    move-result-object v0

    return-object v0
.end method
