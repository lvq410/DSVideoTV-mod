.class Lcom/synology/dsvideo/ui/TabContainerFragment$1;
.super Ljava/lang/Object;
.source "TabContainerFragment.java"

# interfaces
.implements Lcom/synology/dsvideo/ui/TabContainerFragment$TitleListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/TabContainerFragment;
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

    .line 51
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$1;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShowTitle(Z)V
    .locals 2

    .line 53
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$1;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/ui/TabContainerFragment;->showTitle(Z)V

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 55
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$1;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    iget-object p1, p1, Lcom/synology/dsvideo/ui/TabContainerFragment;->mTabLayout:Lcom/synology/dsvideo/ui/widget/TabHost;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/ui/widget/TabHost;->setVisibility(I)V

    .line 56
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$1;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->showTitle(Z)V

    goto :goto_0

    .line 58
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$1;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    iget-object p1, p1, Lcom/synology/dsvideo/ui/TabContainerFragment;->mTabLayout:Lcom/synology/dsvideo/ui/widget/TabHost;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Lcom/synology/dsvideo/ui/widget/TabHost;->setVisibility(I)V

    .line 59
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$1;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->showTitle(Z)V

    :goto_0
    return-void
.end method
