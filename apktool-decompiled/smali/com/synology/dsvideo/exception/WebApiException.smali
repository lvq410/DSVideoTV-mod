.class public Lcom/synology/dsvideo/exception/WebApiException;
.super Ljava/io/IOException;
.source "WebApiException.java"


# static fields
.field private static final serialVersionUID:J = 0x41ef7330b0480d25L


# instance fields
.field protected mErrorCode:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 14
    invoke-static {p1}, Lcom/synology/dsvideo/net/ErrorCode;->getErrStrWithCode(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(Ljava/lang/String;)V

    .line 15
    iput p1, p0, Lcom/synology/dsvideo/exception/WebApiException;->mErrorCode:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getError()I
    .locals 1

    .line 27
    iget v0, p0, Lcom/synology/dsvideo/exception/WebApiException;->mErrorCode:I

    return v0
.end method

.method public getErrorString()Ljava/lang/String;
    .locals 1

    .line 23
    invoke-virtual {p0}, Lcom/synology/dsvideo/exception/WebApiException;->getMessage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
