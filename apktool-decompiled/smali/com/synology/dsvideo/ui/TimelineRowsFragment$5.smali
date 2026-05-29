.class Lcom/synology/dsvideo/ui/TimelineRowsFragment$5;
.super Lcom/synology/sylib/net/NetworkTask;
.source "TimelineRowsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/TimelineRowsFragment;->loadHomeVideos()V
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
.field final synthetic this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V
    .locals 0

    .line 191
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$5;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-direct {p0}, Lcom/synology/sylib/net/NetworkTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected doNetworkAction()Lcom/synology/dsvideo/model/VideoItems;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 193
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$5;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->access$400(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$5;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-static {v1}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->access$300(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, -0x1

    const-string v4, "all"

    invoke-virtual {v0, v1, v4, v2, v3}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getVideoList(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;II)Lcom/synology/dsvideo/model/VideoItems;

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

    .line 191
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment$5;->doNetworkAction()Lcom/synology/dsvideo/model/VideoItems;

    move-result-object v0

    return-object v0
.end method
