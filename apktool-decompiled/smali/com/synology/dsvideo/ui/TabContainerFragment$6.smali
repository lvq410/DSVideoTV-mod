.class Lcom/synology/dsvideo/ui/TabContainerFragment$6;
.super Ljava/lang/Object;
.source "TabContainerFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/BrowseFrameLayout$OnFocusSearchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/TabContainerFragment;->setupToolBar()V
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

    .line 202
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$6;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusSearch(Landroid/view/View;I)Landroid/view/View;
    .locals 5

    const/4 v0, 0x0

    const/16 v1, 0x11

    const/16 v2, 0x42

    if-eq p2, v2, :cond_3

    if-ne p2, v1, :cond_0

    goto :goto_0

    .line 219
    :cond_0
    instance-of v1, p1, Landroid/support/v17/leanback/widget/SearchOrbView;

    if-nez v1, :cond_1

    .line 220
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$6;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    iget-object p1, p1, Lcom/synology/dsvideo/ui/TabContainerFragment;->toolBarItems:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    return-object p1

    :cond_1
    const/16 v0, 0x82

    if-ne p2, v0, :cond_2

    .line 223
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$6;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/TabContainerFragment;->access$200(Lcom/synology/dsvideo/ui/TabContainerFragment;)Lcom/synology/dsvideo/ui/widget/Tab;

    move-result-object p1

    return-object p1

    .line 225
    :cond_2
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$6;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/TabContainerFragment;->mToolBar:Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/view/ViewParent;->focusSearch(Landroid/view/View;I)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 206
    :cond_3
    :goto_0
    invoke-static {p1}, Landroid/support/v4/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_4

    const/4 v0, 0x1

    :cond_4
    if-eqz v0, :cond_5

    const/16 v1, 0x42

    .line 210
    :cond_5
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$6;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/TabContainerFragment;->toolBarItems:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-ne p2, v1, :cond_6

    sub-int/2addr v0, v4

    goto :goto_1

    :cond_6
    add-int/2addr v0, v4

    :goto_1
    if-gez v0, :cond_7

    .line 213
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$6;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    iget-object p1, p1, Lcom/synology/dsvideo/ui/TabContainerFragment;->mToolBar:Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

    invoke-virtual {p1, p2}, Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;->focusSearch(I)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 214
    :cond_7
    iget-object p2, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$6;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    iget-object p2, p2, Lcom/synology/dsvideo/ui/TabContainerFragment;->toolBarItems:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-lt v0, p2, :cond_8

    return-object p1

    .line 217
    :cond_8
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$6;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    iget-object p1, p1, Lcom/synology/dsvideo/ui/TabContainerFragment;->toolBarItems:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    return-object p1
.end method
