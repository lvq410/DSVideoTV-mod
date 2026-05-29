.class public interface abstract Lcom/synology/dsvideo/PlayControlHelper$SearchSubtitleListener;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/PlayControlHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "SearchSubtitleListener"
.end annotation


# virtual methods
.method public abstract onSearchFail(Ljava/lang/Exception;)V
.end method

.method public abstract onSubtitleSearch(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/SubtitleSearchItem;",
            ">;)V"
        }
    .end annotation
.end method
