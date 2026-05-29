.class Lcom/synology/dsvideo/ui/SearchGlobalFragment$9;
.super Ljava/lang/Object;
.source "SearchGlobalFragment.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/SearchGlobalFragment;->loadVideos()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lcom/synology/dsvideo/model/VideoItems;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/SearchGlobalFragment;

.field final synthetic val$library:Lcom/synology/dsvideo/model/vo/Library;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/SearchGlobalFragment;Lcom/synology/dsvideo/model/vo/Library;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 344
    iput-object p1, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment$9;->this$0:Lcom/synology/dsvideo/ui/SearchGlobalFragment;

    iput-object p2, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment$9;->val$library:Lcom/synology/dsvideo/model/vo/Library;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Lcom/synology/dsvideo/model/VideoItems;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 346
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment$9;->this$0:Lcom/synology/dsvideo/ui/SearchGlobalFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->access$200(Lcom/synology/dsvideo/ui/SearchGlobalFragment;)Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment$9;->val$library:Lcom/synology/dsvideo/model/vo/Library;

    const/4 v2, 0x0

    const/16 v3, 0x3e8

    const-string v4, "recently_added"

    invoke-virtual {v0, v1, v4, v2, v3}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getVideoList(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;II)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 344
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment$9;->call()Lcom/synology/dsvideo/model/VideoItems;

    move-result-object v0

    return-object v0
.end method
