.class public Lcom/synology/dsvideo/model/vo/SubErrorsVo$SubError;
.super Ljava/lang/Object;
.source "SubErrorsVo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/model/vo/SubErrorsVo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SubError"
.end annotation


# instance fields
.field private code:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCode()I
    .locals 1

    .line 19
    iget v0, p0, Lcom/synology/dsvideo/model/vo/SubErrorsVo$SubError;->code:I

    return v0
.end method
