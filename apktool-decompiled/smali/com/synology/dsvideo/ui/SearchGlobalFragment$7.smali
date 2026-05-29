.class Lcom/synology/dsvideo/ui/SearchGlobalFragment$7;
.super Ljava/lang/Object;
.source "SearchGlobalFragment.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/SearchGlobalFragment;->loadHomeLibraries()V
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
.field final synthetic this$0:Lcom/synology/dsvideo/ui/SearchGlobalFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/SearchGlobalFragment;)V
    .locals 0

    .line 312
    iput-object p1, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment$7;->this$0:Lcom/synology/dsvideo/ui/SearchGlobalFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/vo/LibraryListVo;)V
    .locals 1

    .line 314
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment$7;->this$0:Lcom/synology/dsvideo/ui/SearchGlobalFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->access$400(Lcom/synology/dsvideo/ui/SearchGlobalFragment;)Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/CacheManager;->setHomePageLibraries(Lcom/synology/dsvideo/model/vo/LibraryListVo;)V

    .line 315
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment$7;->this$0:Lcom/synology/dsvideo/ui/SearchGlobalFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/LibraryListVo;->getLibraries()Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->access$500(Lcom/synology/dsvideo/ui/SearchGlobalFragment;Ljava/util/List;)V

    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 312
    check-cast p1, Lcom/synology/dsvideo/model/vo/LibraryListVo;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/SearchGlobalFragment$7;->onComplete(Lcom/synology/dsvideo/model/vo/LibraryListVo;)V

    return-void
.end method
