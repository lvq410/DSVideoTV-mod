.class public Lcom/synology/dsvideo/ui/CollectionGirdFragment_ViewBinding;
.super Ljava/lang/Object;
.source "CollectionGirdFragment_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/synology/dsvideo/ui/CollectionGirdFragment;


# direct methods
.method public constructor <init>(Lcom/synology/dsvideo/ui/CollectionGirdFragment;Landroid/view/View;)V
    .locals 3

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment_ViewBinding;->target:Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    const-string v0, "field \'mToolBar\'"

    .line 24
    const-class v1, Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

    const v2, 0x7f0a017f

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

    iput-object v0, p1, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mToolBar:Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

    const-string v0, "field \'mOrbRefresh\'"

    .line 25
    const-class v1, Landroid/support/v17/leanback/widget/SearchOrbView;

    const v2, 0x7f0a0115

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/SearchOrbView;

    iput-object v0, p1, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mOrbRefresh:Landroid/support/v17/leanback/widget/SearchOrbView;

    const-string v0, "field \'mTitleText\'"

    .line 26
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a0188

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mTitleText:Landroid/widget/TextView;

    const-string v0, "field \'mBrowseFrame\'"

    .line 27
    const-class v1, Landroid/support/v17/leanback/widget/BrowseFrameLayout;

    const v2, 0x7f0a0095

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/BrowseFrameLayout;

    iput-object p2, p1, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mBrowseFrame:Landroid/support/v17/leanback/widget/BrowseFrameLayout;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 33
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment_ViewBinding;->target:Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 35
    iput-object v1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment_ViewBinding;->target:Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    .line 37
    iput-object v1, v0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mToolBar:Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

    .line 38
    iput-object v1, v0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mOrbRefresh:Landroid/support/v17/leanback/widget/SearchOrbView;

    .line 39
    iput-object v1, v0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mTitleText:Landroid/widget/TextView;

    .line 40
    iput-object v1, v0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mBrowseFrame:Landroid/support/v17/leanback/widget/BrowseFrameLayout;

    return-void

    .line 34
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
