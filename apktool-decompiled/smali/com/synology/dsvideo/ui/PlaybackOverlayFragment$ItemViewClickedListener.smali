.class final Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$ItemViewClickedListener;
.super Ljava/lang/Object;
.source "PlaybackOverlayFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/OnItemViewClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ItemViewClickedListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V
    .locals 0

    .line 824
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$1;)V
    .locals 0

    .line 824
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$ItemViewClickedListener;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    return-void
.end method


# virtual methods
.method public onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V
    .locals 1

    .line 829
    instance-of p3, p2, Lcom/synology/dsvideo/model/Video;

    if-eqz p3, :cond_0

    .line 830
    check-cast p2, Lcom/synology/dsvideo/model/Video;

    .line 831
    new-instance p3, Landroid/content/Intent;

    iget-object p4, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-virtual {p4}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p4

    const-class v0, Lcom/synology/dsvideo/ui/PlaybackOverlayActivity;

    invoke-direct {p3, p4, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p4, "Video"

    .line 832
    invoke-virtual {p3, p4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 834
    iget-object p2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    .line 835
    invoke-virtual {p2}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    iget-object p1, p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    check-cast p1, Landroid/support/v17/leanback/widget/ImageCardView;

    .line 836
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object p1

    const-string p4, "hero"

    .line 834
    invoke-static {p2, p1, p4}, Landroid/support/v4/app/ActivityOptionsCompat;->makeSceneTransitionAnimation(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/support/v4/app/ActivityOptionsCompat;

    move-result-object p1

    .line 837
    invoke-virtual {p1}, Landroid/support/v4/app/ActivityOptionsCompat;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    .line 838
    iget-object p2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-virtual {p2}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2, p3, p1}, Landroid/support/v4/app/FragmentActivity;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 824
    check-cast p4, Landroid/support/v17/leanback/widget/Row;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$ItemViewClickedListener;->onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V

    return-void
.end method
