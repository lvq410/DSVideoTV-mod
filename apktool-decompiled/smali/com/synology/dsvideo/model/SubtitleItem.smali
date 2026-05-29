.class public Lcom/synology/dsvideo/model/SubtitleItem;
.super Ljava/lang/Object;
.source "SubtitleItem.java"


# instance fields
.field private id:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private uri:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput-object p1, p0, Lcom/synology/dsvideo/model/SubtitleItem;->id:Ljava/lang/String;

    .line 10
    iput-object p2, p0, Lcom/synology/dsvideo/model/SubtitleItem;->name:Ljava/lang/String;

    .line 11
    iput-object p3, p0, Lcom/synology/dsvideo/model/SubtitleItem;->uri:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/synology/dsvideo/model/SubtitleItem;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/synology/dsvideo/model/SubtitleItem;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getUri()Ljava/lang/String;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/synology/dsvideo/model/SubtitleItem;->uri:Ljava/lang/String;

    return-object v0
.end method

.method public setUri(Ljava/lang/String;)V
    .locals 0

    .line 23
    iput-object p1, p0, Lcom/synology/dsvideo/model/SubtitleItem;->uri:Ljava/lang/String;

    return-void
.end method
