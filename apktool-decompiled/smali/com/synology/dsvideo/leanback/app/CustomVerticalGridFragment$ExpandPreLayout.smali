.class Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$ExpandPreLayout;
.super Ljava/lang/Object;
.source "CustomVerticalGridFragment.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;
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

.field final synthetic this$0:Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;Ljava/lang/Runnable;)V
    .locals 0

    .line 373
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$ExpandPreLayout;->this$0:Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 374
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$ExpandPreLayout;->mVerticalView:Landroid/view/View;

    .line 375
    iput-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$ExpandPreLayout;->mCallback:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method execute()V
    .locals 1

    .line 379
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$ExpandPreLayout;->mVerticalView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    const/4 v0, 0x0

    .line 380
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$ExpandPreLayout;->setExpand(Z)V

    .line 381
    iput v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$ExpandPreLayout;->mState:I

    return-void
.end method

.method public onPreDraw()Z
    .locals 2

    .line 386
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$ExpandPreLayout;->this$0:Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->getView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$ExpandPreLayout;->this$0:Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 390
    :cond_0
    iget v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$ExpandPreLayout;->mState:I

    if-nez v0, :cond_1

    .line 391
    invoke-virtual {p0, v1}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$ExpandPreLayout;->setExpand(Z)V

    .line 392
    iput v1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$ExpandPreLayout;->mState:I

    goto :goto_0

    :cond_1
    if-ne v0, v1, :cond_2

    .line 394
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$ExpandPreLayout;->mCallback:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 395
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$ExpandPreLayout;->mVerticalView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    const/4 v0, 0x2

    .line 396
    iput v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$ExpandPreLayout;->mState:I

    :cond_2
    :goto_0
    const/4 v0, 0x0

    return v0

    .line 387
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$ExpandPreLayout;->mVerticalView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    return v1
.end method

.method public setExpand(Z)V
    .locals 0

    .line 405
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$ExpandPreLayout;->this$0:Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p1

    .line 406
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/VerticalGridView;->invalidate()V

    return-void
.end method
