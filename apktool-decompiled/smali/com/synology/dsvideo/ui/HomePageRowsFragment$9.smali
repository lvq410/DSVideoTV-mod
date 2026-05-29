.class Lcom/synology/dsvideo/ui/HomePageRowsFragment$9;
.super Lcom/synology/sylib/net/NetworkTask;
.source "HomePageRowsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/HomePageRowsFragment;->loadVideos(Lcom/synology/dsvideo/model/vo/Library;Landroid/support/v17/leanback/widget/ArrayObjectAdapter;Landroid/support/v17/leanback/widget/ListRow;)Lcom/synology/sylib/net/NetworkTask;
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
.field final synthetic this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

.field final synthetic val$library:Lcom/synology/dsvideo/model/vo/Library;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/HomePageRowsFragment;Lcom/synology/dsvideo/model/vo/Library;)V
    .locals 0

    .line 277
    iput-object p1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$9;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

    iput-object p2, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$9;->val$library:Lcom/synology/dsvideo/model/vo/Library;

    invoke-direct {p0}, Lcom/synology/sylib/net/NetworkTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected doNetworkAction()Lcom/synology/dsvideo/model/VideoItems;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 279
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$9;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->access$400(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$9;->val$library:Lcom/synology/dsvideo/model/vo/Library;

    const/4 v2, 0x0

    const/16 v3, 0x1e

    invoke-virtual {v0, v1, v2, v3}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getHomePageVideos(Lcom/synology/dsvideo/model/vo/Library;II)Lcom/synology/dsvideo/model/VideoItems;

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

    .line 277
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment$9;->doNetworkAction()Lcom/synology/dsvideo/model/VideoItems;

    move-result-object v0

    return-object v0
.end method
