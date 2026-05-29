.class public Lcom/synology/dsvideo/exception/ApiNotFoundException;
.super Ljava/io/IOException;
.source "ApiNotFoundException.java"


# instance fields
.field private mApiName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "API not Found:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 10
    iput-object p1, p0, Lcom/synology/dsvideo/exception/ApiNotFoundException;->mApiName:Ljava/lang/String;

    return-void
.end method
