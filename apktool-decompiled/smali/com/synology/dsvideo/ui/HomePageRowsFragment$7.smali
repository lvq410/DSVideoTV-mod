.class Lcom/synology/dsvideo/ui/HomePageRowsFragment$7;
.super Ljava/lang/Object;
.source "HomePageRowsFragment.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/HomePageRowsFragment;->loadHomeLibraries()V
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
.field final synthetic this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)V
    .locals 0

    .line 211
    iput-object p1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$7;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/vo/LibraryListVo;)V
    .locals 2

    .line 213
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$7;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/LibraryListVo;->getLibraries()Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->access$600(Lcom/synology/dsvideo/ui/HomePageRowsFragment;Ljava/util/List;)V

    .line 214
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$7;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->access$700(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/CacheManager;->setHomePageLibraries(Lcom/synology/dsvideo/model/vo/LibraryListVo;)V

    .line 215
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$7;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/LibraryListVo;->getLibraries()Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->access$800(Lcom/synology/dsvideo/ui/HomePageRowsFragment;Ljava/util/List;)V

    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 211
    check-cast p1, Lcom/synology/dsvideo/model/vo/LibraryListVo;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment$7;->onComplete(Lcom/synology/dsvideo/model/vo/LibraryListVo;)V

    return-void
.end method
