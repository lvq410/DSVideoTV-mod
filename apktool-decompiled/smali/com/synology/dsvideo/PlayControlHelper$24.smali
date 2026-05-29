.class Lcom/synology/dsvideo/PlayControlHelper$24;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->getTrackInfo()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 650
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$24;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onException(Ljava/lang/Exception;)V
    .locals 1

    .line 652
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$24;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$2102(Lcom/synology/dsvideo/PlayControlHelper;Z)Z

    .line 653
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$24;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$2000(Lcom/synology/dsvideo/PlayControlHelper;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 654
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$24;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {p1}, Lcom/synology/dsvideo/PlayControlHelper;->openPlayerPage()V

    :cond_0
    return-void
.end method
