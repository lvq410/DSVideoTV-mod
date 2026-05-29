.class Lcom/synology/dsvideo/ui/TVShowDetailsFragment$5;
.super Ljava/lang/Object;
.source "TVShowDetailsFragment.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->getTVShowEpisodes()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
        "Lcom/synology/dsvideo/model/VideoItems;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)V
    .locals 0

    .line 222
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$5;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/VideoItems;)V
    .locals 1

    .line 224
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$5;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItems;->getItems()Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$802(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;Ljava/util/List;)Ljava/util/List;

    .line 225
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$5;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$800(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Ljava/util/List;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$900(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;Ljava/util/List;)V

    .line 226
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$5;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$800(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Ljava/util/List;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$1000(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;Ljava/util/List;)V

    .line 227
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$5;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$800(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Ljava/util/List;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$1100(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;Ljava/util/List;)V

    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 222
    check-cast p1, Lcom/synology/dsvideo/model/VideoItems;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$5;->onComplete(Lcom/synology/dsvideo/model/VideoItems;)V

    return-void
.end method
