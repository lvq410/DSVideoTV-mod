.class public Lcom/synology/dsvideo/ui/HistoryActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "HistoryActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/HistoryActivity$HistoryListFragment;,
        Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;,
        Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 43
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    if-nez p1, :cond_0

    .line 45
    new-instance p1, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryListFragment;

    invoke-direct {p1}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryListFragment;-><init>()V

    const v0, 0x1020002

    invoke-static {p0, p1, v0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->addAsRoot(Landroid/support/v4/app/FragmentActivity;Landroid/support/v17/leanback/app/GuidedStepSupportFragment;I)I

    :cond_0
    return-void
.end method
