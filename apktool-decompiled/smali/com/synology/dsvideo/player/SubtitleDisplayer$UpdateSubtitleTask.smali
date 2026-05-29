.class Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask;
.super Ljava/util/TimerTask;
.source "SubtitleDisplayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/player/SubtitleDisplayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UpdateSubtitleTask"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/player/SubtitleDisplayer;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/player/SubtitleDisplayer;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask;->this$0:Lcom/synology/dsvideo/player/SubtitleDisplayer;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/player/SubtitleDisplayer;Lcom/synology/dsvideo/player/SubtitleDisplayer$1;)V
    .locals 0

    .line 74
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask;-><init>(Lcom/synology/dsvideo/player/SubtitleDisplayer;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 77
    iget-object v0, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask;->this$0:Lcom/synology/dsvideo/player/SubtitleDisplayer;

    invoke-static {v0}, Lcom/synology/dsvideo/player/SubtitleDisplayer;->access$100(Lcom/synology/dsvideo/player/SubtitleDisplayer;)Lcom/synology/dsvideo/player/VideoPlayer;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask;->this$0:Lcom/synology/dsvideo/player/SubtitleDisplayer;

    invoke-static {v0}, Lcom/synology/dsvideo/player/SubtitleDisplayer;->access$200(Lcom/synology/dsvideo/player/SubtitleDisplayer;)Lcom/synology/dsvideo/player/Subtitle;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 80
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask;->this$0:Lcom/synology/dsvideo/player/SubtitleDisplayer;

    invoke-static {v0}, Lcom/synology/dsvideo/player/SubtitleDisplayer;->access$100(Lcom/synology/dsvideo/player/SubtitleDisplayer;)Lcom/synology/dsvideo/player/VideoPlayer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/player/VideoPlayer;->getCurrentPosition()J

    move-result-wide v0

    .line 81
    invoke-static {}, Lcom/synology/dsvideo/SubtitleOffsetManager;->getOffset()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 82
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 83
    iget-object v3, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask;->this$0:Lcom/synology/dsvideo/player/SubtitleDisplayer;

    invoke-static {v3}, Lcom/synology/dsvideo/player/SubtitleDisplayer;->access$200(Lcom/synology/dsvideo/player/SubtitleDisplayer;)Lcom/synology/dsvideo/player/Subtitle;

    move-result-object v3

    invoke-virtual {v3}, Lcom/synology/dsvideo/player/Subtitle;->getSubs()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/synology/dsvideo/player/Subtitle$Line;

    .line 84
    invoke-virtual {v4}, Lcom/synology/dsvideo/player/Subtitle$Line;->getFrom()J

    move-result-wide v5

    cmp-long v7, v0, v5

    if-ltz v7, :cond_1

    invoke-virtual {v4}, Lcom/synology/dsvideo/player/Subtitle$Line;->getTo()J

    move-result-wide v5

    cmp-long v7, v0, v5

    if-gtz v7, :cond_1

    .line 85
    invoke-virtual {v4}, Lcom/synology/dsvideo/player/Subtitle$Line;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_2
    const-string v0, "\n"

    .line 88
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_3

    .line 90
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 92
    :cond_3
    iget-object v0, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask;->this$0:Lcom/synology/dsvideo/player/SubtitleDisplayer;

    invoke-static {v0}, Lcom/synology/dsvideo/player/SubtitleDisplayer;->access$300(Lcom/synology/dsvideo/player/SubtitleDisplayer;)Lcom/synology/dsvideo/player/SubtitleDisplayer$SubtitleUpdateListener;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 93
    iget-object v0, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask;->this$0:Lcom/synology/dsvideo/player/SubtitleDisplayer;

    invoke-static {v0}, Lcom/synology/dsvideo/player/SubtitleDisplayer;->access$400(Lcom/synology/dsvideo/player/SubtitleDisplayer;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask$1;

    invoke-direct {v1, p0, v2}, Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask$1;-><init>(Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask;Ljava/lang/StringBuilder;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_4
    :goto_1
    return-void
.end method
