.class Lcom/synology/dsvideo/PlayControlHelper$17$1;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper$17;->onComplete(Lcom/synology/dsvideo/model/VideoItems;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/synology/dsvideo/model/VideoItem;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/synology/dsvideo/PlayControlHelper$17;

.field final synthetic val$sdf:Ljava/text/SimpleDateFormat;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper$17;Ljava/text/SimpleDateFormat;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 508
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$17$1;->this$1:Lcom/synology/dsvideo/PlayControlHelper$17;

    iput-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$17$1;->val$sdf:Ljava/text/SimpleDateFormat;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/synology/dsvideo/model/VideoItem;Lcom/synology/dsvideo/model/VideoItem;)I
    .locals 1

    .line 511
    :try_start_0
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$17$1;->val$sdf:Ljava/text/SimpleDateFormat;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getDate()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    .line 512
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$17$1;->val$sdf:Ljava/text/SimpleDateFormat;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getDate()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p2

    .line 513
    invoke-virtual {p1, p2}, Ljava/util/Date;->compareTo(Ljava/util/Date;)I

    move-result p1
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 515
    invoke-virtual {p1}, Ljava/text/ParseException;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 508
    check-cast p1, Lcom/synology/dsvideo/model/VideoItem;

    check-cast p2, Lcom/synology/dsvideo/model/VideoItem;

    invoke-virtual {p0, p1, p2}, Lcom/synology/dsvideo/PlayControlHelper$17$1;->compare(Lcom/synology/dsvideo/model/VideoItem;Lcom/synology/dsvideo/model/VideoItem;)I

    move-result p1

    return p1
.end method
