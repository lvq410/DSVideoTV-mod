.class Lcom/synology/dsvideo/ui/TabContainerFragment$7;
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
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$7;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

# [MOD] 随机推荐按钮点击：获取当前 Library → FilterShareData → 启动 FilterVideosActivity(random_mode=true)
# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$7;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    # 获取当前 Library
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/TabContainerFragment;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;
    move-result-object v0
    if-eqz v0, :cond_done

    # 创建一个干净的 Library（仅 id + type，不带 filter）用于拉全量视频
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/Library;->getId()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/Library;->getVideoType()Ljava/lang/String;
    move-result-object v2
    new-instance v3, Lcom/synology/dsvideo/model/vo/Library;
    invoke-direct {v3, v1, v2}, Lcom/synology/dsvideo/model/vo/Library;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    # 设入 FilterShareData
    invoke-static {}, Lcom/synology/dsvideo/data/FilterShareData;->getInstance()Lcom/synology/dsvideo/data/FilterShareData;
    move-result-object v0
    invoke-virtual {v0, v3}, Lcom/synology/dsvideo/data/FilterShareData;->setLibrary(Lcom/synology/dsvideo/model/vo/Library;)V

    # 启动 FilterVideosActivity with random_mode=true
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$7;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/TabContainerFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v0

    new-instance v1, Landroid/content/Intent;
    const-class v2, Lcom/synology/dsvideo/ui/FilterVideosActivity;
    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "random_mode"
    const/4 v3, 0x1
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {p1, v1}, Lcom/synology/dsvideo/ui/TabContainerFragment;->startActivity(Landroid/content/Intent;)V

    :cond_done
    return-void
.end method
