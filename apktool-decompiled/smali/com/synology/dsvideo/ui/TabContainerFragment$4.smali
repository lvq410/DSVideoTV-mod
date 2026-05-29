.class Lcom/synology/dsvideo/ui/TabContainerFragment$4;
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

    .line 174
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$4;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 177
    new-instance p1, Lcom/synology/dsvideo/model/vo/Library;

    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$4;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->access$100(Lcom/synology/dsvideo/ui/TabContainerFragment;)Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/Library;->getId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$4;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-static {v1}, Lcom/synology/dsvideo/ui/TabContainerFragment;->access$100(Lcom/synology/dsvideo/ui/TabContainerFragment;)Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Library;->getVideoType()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$4;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-static {v2}, Lcom/synology/dsvideo/ui/TabContainerFragment;->access$100(Lcom/synology/dsvideo/ui/TabContainerFragment;)Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v2

    invoke-virtual {v2}, Lcom/synology/dsvideo/model/vo/Library;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v0, v1, v2}, Lcom/synology/dsvideo/model/vo/Library;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    invoke-static {}, Lcom/synology/dsvideo/data/FilterShareData;->getInstance()Lcom/synology/dsvideo/data/FilterShareData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/data/FilterShareData;->setLibrary(Lcom/synology/dsvideo/model/vo/Library;)V

    .line 180
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$4;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/synology/dsvideo/ui/FilterActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 181
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$4;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/ui/TabContainerFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
