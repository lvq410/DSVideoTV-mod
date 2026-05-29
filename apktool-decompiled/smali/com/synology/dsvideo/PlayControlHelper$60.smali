.class Lcom/synology/dsvideo/PlayControlHelper$60;
.super Lcom/synology/sylib/net/NetworkTask;
.source "PlayControlHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->setIsWatched(Z)V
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
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;

.field final synthetic val$watched:Z


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;Z)V
    .locals 0

    .line 1356
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$60;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iput-boolean p2, p0, Lcom/synology/dsvideo/PlayControlHelper$60;->val$watched:Z

    invoke-direct {p0}, Lcom/synology/sylib/net/NetworkTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doNetworkAction()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1356
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayControlHelper$60;->doNetworkAction()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected doNetworkAction()Ljava/lang/Void;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1358
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$60;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$200(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper$60;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v1}, Lcom/synology/dsvideo/PlayControlHelper;->access$000(Lcom/synology/dsvideo/PlayControlHelper;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper$60;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v2}, Lcom/synology/dsvideo/PlayControlHelper;->access$100(Lcom/synology/dsvideo/PlayControlHelper;)Ljava/lang/String;

    move-result-object v2

    iget-boolean v3, p0, Lcom/synology/dsvideo/PlayControlHelper$60;->val$watched:Z

    invoke-virtual {v0, v1, v2, v3}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->setIsWatched(Ljava/lang/String;Ljava/lang/String;Z)V

    const/4 v0, 0x0

    return-object v0
.end method
