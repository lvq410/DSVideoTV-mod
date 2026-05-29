.class Lcom/synology/dsvideo/ui/TabContainerFragment$5;
.super Ljava/lang/Object;
.source "TabContainerFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 188
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$5;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 191
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$5;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/TabContainerFragment;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p1

    const v0, 0x7f0a016f

    invoke-virtual {p1, v0}, Landroid/support/v4/app/FragmentManager;->findFragmentById(I)Landroid/support/v4/app/Fragment;

    move-result-object p1

    .line 192
    instance-of v0, p1, Lcom/synology/dsvideo/ui/VideoGridFragment;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 193
    check-cast p1, Lcom/synology/dsvideo/ui/VideoGridFragment;

    invoke-virtual {p1, v1}, Lcom/synology/dsvideo/ui/VideoGridFragment;->refresh(Z)V

    goto :goto_0

    .line 194
    :cond_0
    instance-of v0, p1, Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    if-eqz v0, :cond_1

    .line 195
    check-cast p1, Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-virtual {p1, v1}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->refresh(Z)V

    :cond_1
    :goto_0
    return-void
.end method
