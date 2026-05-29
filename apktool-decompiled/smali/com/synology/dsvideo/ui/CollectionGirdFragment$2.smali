.class Lcom/synology/dsvideo/ui/CollectionGirdFragment$2;
.super Ljava/lang/Object;
.source "CollectionGirdFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/BrowseFrameLayout$OnFocusSearchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/CollectionGirdFragment;->setupToolBar()V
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

    .line 105
    iput-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment$2;->this$0:Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusSearch(Landroid/view/View;I)Landroid/view/View;
    .locals 1

    const/16 v0, 0x82

    if-ne p2, v0, :cond_0

    .line 109
    iget-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment$2;->this$0:Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    iget-object p1, p1, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mBrowseFrame:Landroid/support/v17/leanback/widget/BrowseFrameLayout;

    return-object p1

    .line 111
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment$2;->this$0:Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mToolBar:Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/view/ViewParent;->focusSearch(Landroid/view/View;I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method
