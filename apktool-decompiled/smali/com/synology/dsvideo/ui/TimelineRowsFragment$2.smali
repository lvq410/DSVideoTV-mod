.class Lcom/synology/dsvideo/ui/TimelineRowsFragment$2;
.super Lcom/synology/sylib/net/NetworkTask;
.source "TimelineRowsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/TimelineRowsFragment;->loadHomeVideoTimeline()V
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
        "Lcom/synology/dsvideo/model/vo/TimelineVo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$2;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-direct {p0}, Lcom/synology/sylib/net/NetworkTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected doNetworkAction()Lcom/synology/dsvideo/model/vo/TimelineVo;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 171
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$2;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->access$400(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$2;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-static {v1}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->access$300(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Library;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getHomeVideoTimeline(Ljava/lang/String;)Lcom/synology/dsvideo/model/vo/TimelineVo;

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

    .line 169
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment$2;->doNetworkAction()Lcom/synology/dsvideo/model/vo/TimelineVo;

    move-result-object v0

    return-object v0
.end method
