.class public Lcom/synology/dsvideo/model/vo/prarms/FileParam;
.super Ljava/lang/Object;
.source "FileParam.java"


# instance fields
.field private id:I

.field private path:Ljava/lang/String;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x0

    .line 8
    invoke-direct {p0, p1, v0}, Lcom/synology/dsvideo/model/vo/prarms/FileParam;-><init>(ILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput p1, p0, Lcom/synology/dsvideo/model/vo/prarms/FileParam;->id:I

    .line 13
    iput-object p2, p0, Lcom/synology/dsvideo/model/vo/prarms/FileParam;->path:Ljava/lang/String;

    return-void
.end method
