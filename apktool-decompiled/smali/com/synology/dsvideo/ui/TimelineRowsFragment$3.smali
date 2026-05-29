.class Lcom/synology/dsvideo/ui/TimelineRowsFragment$3;
.super Ljava/lang/Object;
.source "TimelineRowsFragment.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/TimelineRowsFragment;->loadHomeVideoTimeline()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
        "Lcom/synology/dsvideo/model/vo/TimelineVo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V
    .locals 0

    .line 174
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$3;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/vo/TimelineVo;)V
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$3;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/TimelineVo;->getTimeline()Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->access$500(Lcom/synology/dsvideo/ui/TimelineRowsFragment;Ljava/util/List;)V

    .line 177
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$3;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->access$600(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V

    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 174
    check-cast p1, Lcom/synology/dsvideo/model/vo/TimelineVo;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/TimelineRowsFragment$3;->onComplete(Lcom/synology/dsvideo/model/vo/TimelineVo;)V

    return-void
.end method
