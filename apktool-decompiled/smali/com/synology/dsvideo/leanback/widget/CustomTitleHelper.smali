.class public Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;
.super Ljava/lang/Object;
.source "CustomTitleHelper.java"


# instance fields
.field private final mOnFocusSearchListener:Landroid/support/v17/leanback/widget/BrowseFrameLayout$OnFocusSearchListener;

.field private mSceneRoot:Landroid/view/ViewGroup;

.field private mSceneWithTitle:Ljava/lang/Object;

.field private mSceneWithoutTitle:Ljava/lang/Object;

.field private mTitleDownTransition:Ljava/lang/Object;

.field private mTitleUpTransition:Ljava/lang/Object;

.field private mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;Lcom/synology/dsvideo/leanback/widget/CustomTitleView;)V
    .locals 1

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper$1;-><init>(Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;)V

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->mOnFocusSearchListener:Landroid/support/v17/leanback/widget/BrowseFrameLayout$OnFocusSearchListener;

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 65
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->mSceneRoot:Landroid/view/ViewGroup;

    .line 66
    iput-object p2, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    .line 67
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->createTransitions()V

    return-void

    .line 63
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Views may not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;)Lcom/synology/dsvideo/leanback/widget/CustomTitleView;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;)Landroid/view/ViewGroup;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->mSceneRoot:Landroid/view/ViewGroup;

    return-object p0
.end method

.method private createTransitions()V
    .locals 2

    .line 71
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->mSceneRoot:Landroid/view/ViewGroup;

    .line 72
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 71
    invoke-static {v0}, Landroid/support/v17/leanback/transition/LeanbackTransitionHelper;->loadTitleOutTransition(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->mTitleUpTransition:Ljava/lang/Object;

    .line 73
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->mSceneRoot:Landroid/view/ViewGroup;

    .line 74
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 73
    invoke-static {v0}, Landroid/support/v17/leanback/transition/LeanbackTransitionHelper;->loadTitleInTransition(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->mTitleDownTransition:Ljava/lang/Object;

    .line 75
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->mSceneRoot:Landroid/view/ViewGroup;

    new-instance v1, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper$2;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper$2;-><init>(Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;)V

    invoke-static {v0, v1}, Landroid/support/v17/leanback/transition/TransitionHelper;->createScene(Landroid/view/ViewGroup;Ljava/lang/Runnable;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->mSceneWithTitle:Ljava/lang/Object;

    .line 81
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->mSceneRoot:Landroid/view/ViewGroup;

    new-instance v1, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper$3;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper$3;-><init>(Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;)V

    invoke-static {v0, v1}, Landroid/support/v17/leanback/transition/TransitionHelper;->createScene(Landroid/view/ViewGroup;Ljava/lang/Runnable;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->mSceneWithoutTitle:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public getOnFocusSearchListener()Landroid/support/v17/leanback/widget/BrowseFrameLayout$OnFocusSearchListener;
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->mOnFocusSearchListener:Landroid/support/v17/leanback/widget/BrowseFrameLayout$OnFocusSearchListener;

    return-object v0
.end method

.method public getSceneRoot()Landroid/view/ViewGroup;
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->mSceneRoot:Landroid/view/ViewGroup;

    return-object v0
.end method

.method public getTitleView()Lcom/synology/dsvideo/leanback/widget/CustomTitleView;
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    return-object v0
.end method

.method public showTitle(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 94
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->mSceneWithTitle:Ljava/lang/Object;

    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->mTitleDownTransition:Ljava/lang/Object;

    invoke-static {p1, v0}, Landroid/support/v17/leanback/transition/TransitionHelper;->runTransition(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    .line 96
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->mSceneWithoutTitle:Ljava/lang/Object;

    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->mTitleUpTransition:Ljava/lang/Object;

    invoke-static {p1, v0}, Landroid/support/v17/leanback/transition/TransitionHelper;->runTransition(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_0
    return-void
.end method
