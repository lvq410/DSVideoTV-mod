.class Lcom/synology/dsvideo/ui/HomePageRowsFragment$10;
.super Ljava/lang/Object;
.source "HomePageRowsFragment.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/HomePageRowsFragment;->loadVideos(Lcom/synology/dsvideo/model/vo/Library;Landroid/support/v17/leanback/widget/ArrayObjectAdapter;Landroid/support/v17/leanback/widget/ListRow;)Lcom/synology/sylib/net/NetworkTask;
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
.field final synthetic this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

.field final synthetic val$adapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

.field final synthetic val$library:Lcom/synology/dsvideo/model/vo/Library;

.field final synthetic val$row:Landroid/support/v17/leanback/widget/ListRow;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/HomePageRowsFragment;Lcom/synology/dsvideo/model/vo/Library;Landroid/support/v17/leanback/widget/ArrayObjectAdapter;Landroid/support/v17/leanback/widget/ListRow;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 282
    iput-object p1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$10;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

    iput-object p2, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$10;->val$library:Lcom/synology/dsvideo/model/vo/Library;

    iput-object p3, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$10;->val$adapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    iput-object p4, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$10;->val$row:Landroid/support/v17/leanback/widget/ListRow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/VideoItems;)V
    .locals 3

    .line 284
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$10;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->access$700(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$10;->val$library:Lcom/synology/dsvideo/model/vo/Library;

    invoke-virtual {v0, v1, p1}, Lcom/synology/dsvideo/CacheManager;->putHomeVideoListCache(Lcom/synology/dsvideo/model/vo/Library;Lcom/synology/dsvideo/model/VideoItems;)V

    .line 285
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$10;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$10;->val$adapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    iget-object v2, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$10;->val$row:Landroid/support/v17/leanback/widget/ListRow;

    invoke-static {v0, v1, v2, p1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->access$900(Lcom/synology/dsvideo/ui/HomePageRowsFragment;Landroid/support/v17/leanback/widget/ArrayObjectAdapter;Landroid/support/v17/leanback/widget/ListRow;Lcom/synology/dsvideo/model/VideoItems;)V

    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 282
    check-cast p1, Lcom/synology/dsvideo/model/VideoItems;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment$10;->onComplete(Lcom/synology/dsvideo/model/VideoItems;)V

    return-void
.end method
