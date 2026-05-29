.class Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$ExpandPreLayout;
.super Ljava/lang/Object;
.source "CustomRowsFragment.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ExpandPreLayout"
.end annotation


# static fields
.field static final STATE_FIRST_DRAW:I = 0x1

.field static final STATE_INIT:I = 0x0

.field static final STATE_SECOND_DRAW:I = 0x2


# instance fields
.field final mCallback:Ljava/lang/Runnable;

.field mState:I

.field final mVerticalView:Landroid/view/View;

.field final synthetic this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;Ljava/lang/Runnable;)V
    .locals 0

    .line 506
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$ExpandPreLayout;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 507
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$ExpandPreLayout;->mVerticalView:Landroid/view/View;

    .line 508
    iput-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$ExpandPreLayout;->mCallback:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method execute()V
    .locals 3

    .line 512
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$ExpandPreLayout;->mVerticalView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 515
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$ExpandPreLayout;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->setExpand(Z)V

    .line 516
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$ExpandPreLayout;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->setExpand(Z)V

    .line 517
    iput v1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$ExpandPreLayout;->mState:I

    return-void
.end method

.method public onPreDraw()Z
    .locals 2

    .line 522
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$ExpandPreLayout;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$ExpandPreLayout;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 526
    :cond_0
    iget v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$ExpandPreLayout;->mState:I

    if-nez v0, :cond_1

    .line 527
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$ExpandPreLayout;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->setExpand(Z)V

    .line 528
    iput v1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$ExpandPreLayout;->mState:I

    goto :goto_0

    :cond_1
    if-ne v0, v1, :cond_2

    .line 530
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$ExpandPreLayout;->mCallback:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 531
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$ExpandPreLayout;->mVerticalView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    const/4 v0, 0x2

    .line 532
    iput v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$ExpandPreLayout;->mState:I

    :cond_2
    :goto_0
    const/4 v0, 0x0

    return v0

    .line 523
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$ExpandPreLayout;->mVerticalView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    return v1
.end method
