.class Lcom/synology/dsvideo/ui/HomePageRowsFragment$4;
.super Ljava/lang/Object;
.source "HomePageRowsFragment.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/HomePageRowsFragment;->loadCustomLibraries()V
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

    .line 173
    iput-object p1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$4;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/vo/LibraryListVo;)V
    .locals 1

    .line 175
    invoke-static {}, Lcom/synology/dsvideo/CacheManager;->getInstance()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/CacheManager;->setLoadedLibraries(Lcom/synology/dsvideo/model/vo/LibraryListVo;)V

    .line 176
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$4;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

    invoke-static {v0, p1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->access$500(Lcom/synology/dsvideo/ui/HomePageRowsFragment;Lcom/synology/dsvideo/model/vo/LibraryListVo;)V

    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 173
    check-cast p1, Lcom/synology/dsvideo/model/vo/LibraryListVo;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment$4;->onComplete(Lcom/synology/dsvideo/model/vo/LibraryListVo;)V

    return-void
.end method
