.class public Lcom/synology/dsvideo/BrowseErrorActivity$SpinnerFragment;
.super Landroid/app/Fragment;
.source "BrowseErrorActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/BrowseErrorActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SpinnerFragment"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 66
    invoke-direct {p0}, Landroid/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    .line 70
    new-instance p1, Landroid/widget/ProgressBar;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p1, p3}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    .line 71
    instance-of p2, p2, Landroid/widget/FrameLayout;

    if-eqz p2, :cond_0

    .line 72
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    .line 73
    invoke-static {}, Lcom/synology/dsvideo/BrowseErrorActivity;->access$200()I

    move-result p3

    invoke-static {}, Lcom/synology/dsvideo/BrowseErrorActivity;->access$300()I

    move-result v0

    const/16 v1, 0x11

    invoke-direct {p2, p3, v0, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 74
    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-object p1
.end method
