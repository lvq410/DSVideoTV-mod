.class Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask$1;
.super Ljava/lang/Object;
.source "SubtitleDisplayer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask;

.field final synthetic val$sb:Ljava/lang/StringBuilder;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask;Ljava/lang/StringBuilder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 93
    iput-object p1, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask$1;->this$1:Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask;

    iput-object p2, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask$1;->val$sb:Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 95
    iget-object v0, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask$1;->this$1:Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask;

    iget-object v0, v0, Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask;->this$0:Lcom/synology/dsvideo/player/SubtitleDisplayer;

    invoke-static {v0}, Lcom/synology/dsvideo/player/SubtitleDisplayer;->access$300(Lcom/synology/dsvideo/player/SubtitleDisplayer;)Lcom/synology/dsvideo/player/SubtitleDisplayer$SubtitleUpdateListener;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask$1;->val$sb:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/synology/dsvideo/player/SubtitleDisplayer$SubtitleUpdateListener;->onSubtitleUpdate(Ljava/lang/String;)V

    return-void
.end method
