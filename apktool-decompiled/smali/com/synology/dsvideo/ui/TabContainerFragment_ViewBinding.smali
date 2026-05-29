.class public Lcom/synology/dsvideo/ui/TabContainerFragment_ViewBinding;
.super Ljava/lang/Object;
.source "TabContainerFragment_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/synology/dsvideo/ui/TabContainerFragment;


# direct methods
.method public constructor <init>(Lcom/synology/dsvideo/ui/TabContainerFragment;Landroid/view/View;)V
    .locals 3

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment_ViewBinding;->target:Lcom/synology/dsvideo/ui/TabContainerFragment;

    const-string v0, "field \'mToolBar\'"

    .line 25
    const-class v1, Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

    const v2, 0x7f0a017f

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

    iput-object v0, p1, Lcom/synology/dsvideo/ui/TabContainerFragment;->mToolBar:Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

    const v0, 0x7f0a00b2

    const-string v1, "field \'mHeader\'"

    .line 26
    invoke-static {p2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p1, Lcom/synology/dsvideo/ui/TabContainerFragment;->mHeader:Landroid/view/View;

    const-string v0, "field \'mBadgeView\'"

    .line 27
    const-class v1, Landroid/widget/ImageView;

    const v2, 0x7f0a00c6

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/synology/dsvideo/ui/TabContainerFragment;->mBadgeView:Landroid/widget/ImageView;

    const-string v0, "field \'mTitleView\'"

    .line 28
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a0188

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/synology/dsvideo/ui/TabContainerFragment;->mTitleView:Landroid/widget/TextView;

    const-string v0, "field \'mTabLayout\'"

    .line 29
    const-class v1, Lcom/synology/dsvideo/ui/widget/TabHost;

    const v2, 0x7f0a016d

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/ui/widget/TabHost;

    iput-object v0, p1, Lcom/synology/dsvideo/ui/TabContainerFragment;->mTabLayout:Lcom/synology/dsvideo/ui/widget/TabHost;

    const-string v0, "field \'mBrowseFrame\'"

    .line 30
    const-class v1, Landroid/support/v17/leanback/widget/BrowseFrameLayout;

    const v2, 0x7f0a0095

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/BrowseFrameLayout;

    iput-object p2, p1, Lcom/synology/dsvideo/ui/TabContainerFragment;->mBrowseFrame:Landroid/support/v17/leanback/widget/BrowseFrameLayout;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 36
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment_ViewBinding;->target:Lcom/synology/dsvideo/ui/TabContainerFragment;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 38
    iput-object v1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment_ViewBinding;->target:Lcom/synology/dsvideo/ui/TabContainerFragment;

    .line 40
    iput-object v1, v0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mToolBar:Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

    .line 41
    iput-object v1, v0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mHeader:Landroid/view/View;

    .line 42
    iput-object v1, v0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mBadgeView:Landroid/widget/ImageView;

    .line 43
    iput-object v1, v0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mTitleView:Landroid/widget/TextView;

    .line 44
    iput-object v1, v0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mTabLayout:Lcom/synology/dsvideo/ui/widget/TabHost;

    .line 45
    iput-object v1, v0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mBrowseFrame:Landroid/support/v17/leanback/widget/BrowseFrameLayout;

    return-void

    .line 37
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
