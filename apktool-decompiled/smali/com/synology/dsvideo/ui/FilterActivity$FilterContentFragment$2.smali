.class Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$2;
.super Lcom/synology/sylib/net/NetworkTask;
.source "FilterActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->loadDataFromDS()V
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
        "Lcom/synology/dsvideo/model/vo/MetadataV2Vo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;)V
    .locals 0

    .line 356
    iput-object p1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$2;->this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;

    invoke-direct {p0}, Lcom/synology/sylib/net/NetworkTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected doNetworkAction()Lcom/synology/dsvideo/model/vo/MetadataV2Vo;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 358
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    .line 359
    invoke-static {}, Lcom/synology/dsvideo/data/FilterShareData;->getInstance()Lcom/synology/dsvideo/data/FilterShareData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/data/FilterShareData;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    .line 360
    iget-object v2, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$2;->this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;

    invoke-static {v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->access$600(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getMetaDatas(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)Lcom/synology/dsvideo/model/vo/MetadataV2Vo;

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

    .line 356
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$2;->doNetworkAction()Lcom/synology/dsvideo/model/vo/MetadataV2Vo;

    move-result-object v0

    return-object v0
.end method
