.class Lcom/synology/dsvideo/ui/TabContainerFragment$3;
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

    .line 161
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$3;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 164
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$3;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/synology/dsvideo/ui/SearchActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 165
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$3;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->access$100(Lcom/synology/dsvideo/ui/TabContainerFragment;)Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/Library;->getId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "library_id"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 166
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$3;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->access$100(Lcom/synology/dsvideo/ui/TabContainerFragment;)Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/Library;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "video_type"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 167
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$3;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/ui/TabContainerFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
