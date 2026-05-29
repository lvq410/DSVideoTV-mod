.class Lcom/synology/dsvideo/loader/VideoSearchLoader$1;
.super Lcom/synology/sylib/net/NetworkTask;
.source "VideoSearchLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/loader/VideoSearchLoader;->loadVideoListInternal(IILcom/synology/dsvideo/loader/OnItemListLoadListener;)Lcom/synology/sylib/net/NetworkTask;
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
.field final synthetic this$0:Lcom/synology/dsvideo/loader/VideoSearchLoader;

.field final synthetic val$limit:I

.field final synthetic val$offset:I


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/loader/VideoSearchLoader;II)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/synology/dsvideo/loader/VideoSearchLoader$1;->this$0:Lcom/synology/dsvideo/loader/VideoSearchLoader;

    iput p2, p0, Lcom/synology/dsvideo/loader/VideoSearchLoader$1;->val$offset:I

    iput p3, p0, Lcom/synology/dsvideo/loader/VideoSearchLoader$1;->val$limit:I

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

    .line 46
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/loader/VideoSearchLoader$1;->this$0:Lcom/synology/dsvideo/loader/VideoSearchLoader;

    invoke-virtual {v1}, Lcom/synology/dsvideo/loader/VideoSearchLoader;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/loader/VideoSearchLoader$1;->this$0:Lcom/synology/dsvideo/loader/VideoSearchLoader;

    .line 47
    invoke-static {v2}, Lcom/synology/dsvideo/loader/VideoSearchLoader;->access$000(Lcom/synology/dsvideo/loader/VideoSearchLoader;)Lcom/synology/dsvideo/Common$VideoCategory;

    move-result-object v2

    invoke-virtual {v2}, Lcom/synology/dsvideo/Common$VideoCategory;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/synology/dsvideo/loader/VideoSearchLoader$1;->val$offset:I

    iget v4, p0, Lcom/synology/dsvideo/loader/VideoSearchLoader$1;->val$limit:I

    .line 46
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getVideoList(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;II)Lcom/synology/dsvideo/model/VideoItems;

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

    .line 43
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/VideoSearchLoader$1;->doNetworkAction()Lcom/synology/dsvideo/model/VideoItems;

    move-result-object v0

    return-object v0
.end method
