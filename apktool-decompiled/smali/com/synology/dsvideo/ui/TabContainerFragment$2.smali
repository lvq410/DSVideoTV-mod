.class Lcom/synology/dsvideo/ui/TabContainerFragment$2;
.super Ljava/lang/Object;
.source "TabContainerFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/BrowseFrameLayout$OnFocusSearchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/TabContainerFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/TabContainerFragment;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$2;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusSearch(Landroid/view/View;I)Landroid/view/View;
    .locals 2

    .line 99
    invoke-static {p1}, Landroid/support/v4/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    const/16 v0, 0x42

    goto :goto_1

    :cond_1
    const/16 v0, 0x11

    :goto_1
    const/16 v1, 0x82

    if-ne p2, v1, :cond_3

    .line 103
    instance-of v1, p1, Lcom/synology/dsvideo/ui/widget/Tab;

    if-eqz v1, :cond_3

    .line 104
    iget-object v1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$2;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-static {v1}, Lcom/synology/dsvideo/ui/TabContainerFragment;->access$000(Lcom/synology/dsvideo/ui/TabContainerFragment;)Landroid/support/v4/app/Fragment;

    move-result-object v1

    instance-of v1, v1, Lcom/synology/dsvideo/ui/VideoGridFragment;

    if-eqz v1, :cond_2

    .line 105
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$2;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/TabContainerFragment;->access$000(Lcom/synology/dsvideo/ui/TabContainerFragment;)Landroid/support/v4/app/Fragment;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/ui/VideoGridFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/VideoGridFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p1

    return-object p1

    .line 106
    :cond_2
    iget-object v1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$2;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-static {v1}, Lcom/synology/dsvideo/ui/TabContainerFragment;->access$000(Lcom/synology/dsvideo/ui/TabContainerFragment;)Landroid/support/v4/app/Fragment;

    move-result-object v1

    instance-of v1, v1, Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    if-eqz v1, :cond_3

    .line 107
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$2;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/TabContainerFragment;->access$000(Lcom/synology/dsvideo/ui/TabContainerFragment;)Landroid/support/v4/app/Fragment;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p1

    return-object p1

    :cond_3
    const/16 v1, 0x21

    if-eq p2, v1, :cond_4

    if-ne p2, v0, :cond_6

    .line 112
    :cond_4
    instance-of v0, p1, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$2;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mTabLayout:Lcom/synology/dsvideo/ui/widget/TabHost;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/widget/TabHost;->getVisibility()I

    move-result v0

    if-nez v0, :cond_5

    .line 113
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$2;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mTabLayout:Lcom/synology/dsvideo/ui/widget/TabHost;

    invoke-virtual {v0, p1, p2}, Lcom/synology/dsvideo/ui/widget/TabHost;->focusSearch(Landroid/view/View;I)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 115
    :cond_5
    instance-of v0, p1, Lcom/synology/dsvideo/ui/widget/Tab;

    if-eqz v0, :cond_6

    .line 116
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$2;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mToolBar:Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

    invoke-virtual {v0, p1, p2}, Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;->focusSearch(Landroid/view/View;I)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_6
    const/4 p1, 0x0

    return-object p1
.end method
