.class public interface abstract Lcom/synology/dsvideo/loader/OnItemListLoadListener;
.super Ljava/lang/Object;
.source "OnItemListLoadListener.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/synology/dsvideo/model/GeneralItems;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract onGetError(I)V
.end method

.method public abstract onVideoListLoaded(Lcom/synology/dsvideo/model/GeneralItems;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation
.end method
