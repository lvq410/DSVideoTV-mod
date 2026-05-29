.class public Lcom/synology/dsvideo/model/API;
.super Ljava/lang/Object;
.source "API.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = -0x5fe8dd3431d492aaL


# instance fields
.field private maxVersion:I

.field private minVersion:I

.field private path:Ljava/lang/String;


# direct methods
.method public constructor <init>(IILjava/lang/String;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput p1, p0, Lcom/synology/dsvideo/model/API;->maxVersion:I

    .line 28
    iput p2, p0, Lcom/synology/dsvideo/model/API;->minVersion:I

    .line 29
    iput-object p3, p0, Lcom/synology/dsvideo/model/API;->path:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getMaxVersion()I
    .locals 1

    .line 13
    iget v0, p0, Lcom/synology/dsvideo/model/API;->maxVersion:I

    return v0
.end method

.method public getMinVersion()I
    .locals 1

    .line 18
    iget v0, p0, Lcom/synology/dsvideo/model/API;->minVersion:I

    return v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/synology/dsvideo/model/API;->path:Ljava/lang/String;

    return-object v0
.end method
