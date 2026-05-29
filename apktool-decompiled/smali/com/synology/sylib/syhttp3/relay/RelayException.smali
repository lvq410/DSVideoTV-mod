.class public Lcom/synology/sylib/syhttp3/relay/RelayException;
.super Ljava/io/IOException;
.source "RelayException.java"


# instance fields
.field private errno:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    .line 14
    iput p1, p0, Lcom/synology/sylib/syhttp3/relay/RelayException;->errno:I

    return-void
.end method


# virtual methods
.method public getErrno()I
    .locals 1

    .line 18
    iget v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayException;->errno:I

    return v0
.end method
