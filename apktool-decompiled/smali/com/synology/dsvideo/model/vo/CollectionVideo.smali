.class public Lcom/synology/dsvideo/model/vo/CollectionVideo;
.super Ljava/lang/Object;
.source "CollectionVideo.java"


# instance fields
.field video_id:Ljava/lang/String;

.field video_type:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput-object p1, p0, Lcom/synology/dsvideo/model/vo/CollectionVideo;->video_id:Ljava/lang/String;

    .line 9
    iput-object p2, p0, Lcom/synology/dsvideo/model/vo/CollectionVideo;->video_type:Ljava/lang/String;

    return-void
.end method
