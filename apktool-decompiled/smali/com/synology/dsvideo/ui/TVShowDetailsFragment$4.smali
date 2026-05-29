.class Lcom/synology/dsvideo/ui/TVShowDetailsFragment$4;
.super Lcom/synology/sylib/net/NetworkTask;
.source "TVShowDetailsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->getTVShowEpisodes()V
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
        "Lcom/synology/dsvideo/model/VideoItems;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)V
    .locals 0

    .line 217
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$4;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-direct {p0}, Lcom/synology/sylib/net/NetworkTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected doNetworkAction()Lcom/synology/dsvideo/model/VideoItems;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 219
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$4;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$300(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$4;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-static {v1}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$400(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Lcom/synology/dsvideo/model/VideoItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/VideoItem;->getLibraryId()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$4;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-static {v2}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$100(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getTVShowEpisodes(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;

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

    .line 217
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$4;->doNetworkAction()Lcom/synology/dsvideo/model/VideoItems;

    move-result-object v0

    return-object v0
.end method
