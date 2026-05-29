.class public interface abstract Lcom/synology/dsvideo/PlayQueueHelper$VideoLoadListener;
.super Ljava/lang/Object;
.source "PlayQueueHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/PlayQueueHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "VideoLoadListener"
.end annotation


# virtual methods
.method public abstract onVideoLoaded(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/VideoItem;",
            ">;)V"
        }
    .end annotation
.end method
