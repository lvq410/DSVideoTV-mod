.class public Lcom/synology/dsvideo/player/Subtitle;
.super Ljava/lang/Object;
.source "Subtitle.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/player/Subtitle$Line;
    }
.end annotation


# instance fields
.field subs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/player/Subtitle$Line;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/player/Subtitle;->subs:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getSubs()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/player/Subtitle$Line;",
            ">;"
        }
    .end annotation

    .line 10
    iget-object v0, p0, Lcom/synology/dsvideo/player/Subtitle;->subs:Ljava/util/List;

    return-object v0
.end method
