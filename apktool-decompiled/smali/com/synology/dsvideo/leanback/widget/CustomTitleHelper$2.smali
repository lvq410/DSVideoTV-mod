.class Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper$2;
.super Ljava/lang/Object;
.source "CustomTitleHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->createTransitions()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper$2;->this$0:Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 78
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper$2;->this$0:Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->access$000(Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;)Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->setVisibility(I)V

    return-void
.end method
