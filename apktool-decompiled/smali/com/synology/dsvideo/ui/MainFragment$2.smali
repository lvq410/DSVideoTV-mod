.class Lcom/synology/dsvideo/ui/MainFragment$2;
.super Ljava/lang/Object;
.source "MainFragment.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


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
        "Ljava/lang/Object;",
        "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
        "Lcom/synology/dsvideo/model/vo/LibraryListVo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/MainFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/MainFragment;)V
    .locals 0

    .line 138
    iput-object p1, p0, Lcom/synology/dsvideo/ui/MainFragment$2;->this$0:Lcom/synology/dsvideo/ui/MainFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/vo/LibraryListVo;)V
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment$2;->this$0:Lcom/synology/dsvideo/ui/MainFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/MainFragment;->dismissProgressDialog()V

    .line 141
    invoke-static {}, Lcom/synology/dsvideo/CacheManager;->getInstance()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/CacheManager;->setLoadedLibraries(Lcom/synology/dsvideo/model/vo/LibraryListVo;)V

    .line 142
    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment$2;->this$0:Lcom/synology/dsvideo/ui/MainFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/LibraryListVo;->getLibraries()Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/synology/dsvideo/ui/MainFragment;->access$200(Lcom/synology/dsvideo/ui/MainFragment;Ljava/util/List;)V

    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 138
    check-cast p1, Lcom/synology/dsvideo/model/vo/LibraryListVo;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/MainFragment$2;->onComplete(Lcom/synology/dsvideo/model/vo/LibraryListVo;)V

    return-void
.end method
