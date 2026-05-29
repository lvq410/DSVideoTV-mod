.class public Lcom/synology/dsvideo/model/vo/PreviewVideo;
.super Ljava/lang/Object;
.source "PreviewVideo.java"


# instance fields
.field id:Ljava/lang/String;

.field type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .locals 1

    .line 8
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/PreviewVideo;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 12
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/PreviewVideo;->type:Ljava/lang/String;

    return-object v0
.end method
