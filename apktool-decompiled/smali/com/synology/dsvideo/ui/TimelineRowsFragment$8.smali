.class Lcom/synology/dsvideo/ui/TimelineRowsFragment$8;
.super Ljava/lang/Object;
.source "TimelineRowsFragment.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mergeData()V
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
.field final synthetic this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V
    .locals 0

    .line 253
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$8;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/synology/dsvideo/model/VideoItem;Lcom/synology/dsvideo/model/VideoItem;)I
    .locals 3

    .line 257
    :try_start_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 258
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getDate()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    .line 259
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getDate()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p2

    .line 260
    invoke-virtual {p1, p2}, Ljava/util/Date;->compareTo(Ljava/util/Date;)I

    move-result p1
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 262
    invoke-virtual {p1}, Ljava/text/ParseException;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 253
    check-cast p1, Lcom/synology/dsvideo/model/VideoItem;

    check-cast p2, Lcom/synology/dsvideo/model/VideoItem;

    invoke-virtual {p0, p1, p2}, Lcom/synology/dsvideo/ui/TimelineRowsFragment$8;->compare(Lcom/synology/dsvideo/model/VideoItem;Lcom/synology/dsvideo/model/VideoItem;)I

    move-result p1

    return p1
.end method
