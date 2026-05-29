.class Lcom/synology/dsvideo/ui/MainFragment$1;
.super Lcom/synology/sylib/net/NetworkTask;
.source "MainFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/MainFragment;->loadLibraries(I)V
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
.field final synthetic this$0:Lcom/synology/dsvideo/ui/MainFragment;

.field final synthetic val$version:I


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/MainFragment;I)V
    .locals 0

    .line 133
    iput-object p1, p0, Lcom/synology/dsvideo/ui/MainFragment$1;->this$0:Lcom/synology/dsvideo/ui/MainFragment;

    iput p2, p0, Lcom/synology/dsvideo/ui/MainFragment$1;->val$version:I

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

    .line 135
    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment$1;->this$0:Lcom/synology/dsvideo/ui/MainFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/MainFragment;->access$100(Lcom/synology/dsvideo/ui/MainFragment;)Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    iget v1, p0, Lcom/synology/dsvideo/ui/MainFragment$1;->val$version:I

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

    .line 133
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/MainFragment$1;->doNetworkAction()Lcom/synology/dsvideo/model/vo/LibraryListVo;

    move-result-object v0

    return-object v0
.end method
