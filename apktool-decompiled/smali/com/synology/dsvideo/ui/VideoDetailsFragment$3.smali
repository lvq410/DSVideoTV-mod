.class Lcom/synology/dsvideo/ui/VideoDetailsFragment$3;
.super Ljava/lang/Object;
.source "VideoDetailsFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/OnActionClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/VideoDetailsFragment;->setupAdapter()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)V
    .locals 0

    .line 244
    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$3;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActionClicked(Landroid/support/v17/leanback/widget/Action;)V
    .locals 4

    .line 247
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/Action;->getId()J

    move-result-wide v0

    long-to-int p1, v0

    const/4 v0, 0x1

    if-eq p1, v0, :cond_5

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-eq p1, v1, :cond_4

    const/4 v1, 0x3

    if-eq p1, v1, :cond_2

    const/4 v1, 0x4

    if-eq p1, v1, :cond_0

    goto/16 :goto_1

    .line 282
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$3;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$000(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/PlayControlHelper;->isInfoLoaded()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 283
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$3;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$000(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/PlayControlHelper;->getVideoItem()Lcom/synology/dsvideo/model/VideoItem;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->isWatched()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 284
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$3;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$000(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/synology/dsvideo/PlayControlHelper;->setIsWatched(Z)V

    goto/16 :goto_1

    .line 286
    :cond_1
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$3;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$000(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->setIsWatched(Z)V

    goto/16 :goto_1

    .line 264
    :cond_2
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$3;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$000(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/PlayControlHelper;->isInfoLoaded()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 265
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$3;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/synology/dsvideo/ui/CollectionAddActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 266
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$3;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$400(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "video_id"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 267
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$3;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$500(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "video_type"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 268
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 269
    iget-object v1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$3;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {v1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$000(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/PlayControlHelper;->getVideoItem()Lcom/synology/dsvideo/model/VideoItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/VideoItem;->getAdditional()Lcom/synology/dsvideo/model/VideoItem$Additional;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getCollections()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 271
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/synology/dsvideo/model/vo/Collection;

    .line 272
    invoke-virtual {v3}, Lcom/synology/dsvideo/model/vo/Collection;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    const-string v1, "collection_ids"

    .line 275
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 276
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$3;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    new-array v1, v2, [Landroid/support/v4/util/Pair;

    invoke-static {v0, v1}, Landroid/support/v4/app/ActivityOptionsCompat;->makeSceneTransitionAnimation(Landroid/app/Activity;[Landroid/support/v4/util/Pair;)Landroid/support/v4/app/ActivityOptionsCompat;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/ActivityOptionsCompat;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    .line 277
    iget-object v1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$3;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    const/16 v2, 0x62

    invoke-virtual {v1, p1, v2, v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->startActivityForResult(Landroid/content/Intent;ILandroid/os/Bundle;)V

    goto :goto_1

    .line 253
    :cond_4
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$3;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$000(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/PlayControlHelper;->readyToPlay()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 254
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$3;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/synology/dsvideo/ui/PlayFileSettingActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 255
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$3;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$000(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->getVideoItem()Lcom/synology/dsvideo/model/VideoItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem;->getAdditional()Lcom/synology/dsvideo/model/VideoItem$Additional;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getFiles()[Lcom/synology/dsvideo/model/VideoItem$File;

    move-result-object v0

    const-string v1, "video_files"

    .line 256
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 257
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$3;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$000(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->getSelectedFile()Lcom/synology/dsvideo/model/VideoItem$File;

    move-result-object v0

    const-string v1, "video_file"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 258
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$3;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    new-array v1, v2, [Landroid/support/v4/util/Pair;

    invoke-static {v0, v1}, Landroid/support/v4/app/ActivityOptionsCompat;->makeSceneTransitionAnimation(Landroid/app/Activity;[Landroid/support/v4/util/Pair;)Landroid/support/v4/app/ActivityOptionsCompat;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/ActivityOptionsCompat;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    .line 259
    iget-object v1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$3;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    const/16 v2, 0x61

    invoke-virtual {v1, p1, v2, v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->startActivityForResult(Landroid/content/Intent;ILandroid/os/Bundle;)V

    goto :goto_1

    .line 249
    :cond_5
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$3;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$000(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/PlayControlHelper;->openPlayerPage()V

    :cond_6
    :goto_1
    return-void
.end method
