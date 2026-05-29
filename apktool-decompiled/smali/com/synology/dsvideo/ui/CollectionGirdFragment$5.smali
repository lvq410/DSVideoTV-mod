.class Lcom/synology/dsvideo/ui/CollectionGirdFragment$5;
.super Ljava/lang/Object;
.source "CollectionGirdFragment.java"

# interfaces
.implements Lcom/synology/dsvideo/loader/OnItemListLoadListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/CollectionGirdFragment;->loadCollectionVideos()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/CollectionGirdFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/CollectionGirdFragment;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment$5;->this$0:Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGetError(I)V
    .locals 1

    const/16 v0, 0x69

    if-ne p1, v0, :cond_0

    .line 196
    iget-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment$5;->this$0:Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->isAdded()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 197
    iget-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment$5;->this$0:Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/synology/dsvideo/Utils;->showWelcomePage(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method public onVideoListLoaded(Lcom/synology/dsvideo/model/GeneralItems;)V
    .locals 1

    .line 190
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment$5;->this$0:Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/GeneralItems;->getItems()Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->access$100(Lcom/synology/dsvideo/ui/CollectionGirdFragment;Ljava/util/Collection;)V

    return-void
.end method
