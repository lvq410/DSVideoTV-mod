.class public Lcom/synology/dsvideo/exception/ApiVersionNotSupportException;
.super Ljava/io/IOException;
.source "ApiVersionNotSupportException.java"


# instance fields
.field private mApiName:Ljava/lang/String;

.field private mVersion:I


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 2

    .line 10
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupport API version"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " version:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 11
    iput-object p1, p0, Lcom/synology/dsvideo/exception/ApiVersionNotSupportException;->mApiName:Ljava/lang/String;

    .line 12
    iput p2, p0, Lcom/synology/dsvideo/exception/ApiVersionNotSupportException;->mVersion:I

    return-void
.end method
