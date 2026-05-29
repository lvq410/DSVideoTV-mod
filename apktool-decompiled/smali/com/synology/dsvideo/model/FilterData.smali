.class public Lcom/synology/dsvideo/model/FilterData;
.super Ljava/lang/Object;
.source "FilterData.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/model/FilterData$FilterSelectMode;,
        Lcom/synology/dsvideo/model/FilterData$Condition;
    }
.end annotation


# static fields
.field public static final MAX_DISPLAY_ITEMS:I = 0x64

.field public static final SEPARATOR:Ljava/lang/String; = ","

.field public static final TYPE_ACTOR:Ljava/lang/String; = "actor"

.field public static final TYPE_CERTIFICATE:Ljava/lang/String; = "certificate"

.field public static final TYPE_CHANNEL_NAME:Ljava/lang/String; = "channel_name"

.field public static final TYPE_CONTAINER:Ljava/lang/String; = "container"

.field public static final TYPE_DATE:Ljava/lang/String; = "date"

.field public static final TYPE_DIRECTOR:Ljava/lang/String; = "director"

.field public static final TYPE_DUATION:Ljava/lang/String; = "duration"

.field public static final TYPE_FILE_COUNT:Ljava/lang/String; = "filecount"

.field public static final TYPE_GENRE:Ljava/lang/String; = "genre"

.field public static final TYPE_RATING:Ljava/lang/String; = "rating"

.field public static final TYPE_RESOLUTION:Ljava/lang/String; = "resolution"

.field public static final TYPE_TITLE:Ljava/lang/String; = "title"

.field public static final TYPE_WATCH_STATUS:Ljava/lang/String; = "watchedstatus"

.field public static final TYPE_WRITER:Ljava/lang/String; = "writer"

.field public static final TYPE_YEAR:Ljava/lang/String; = "year"


# instance fields
.field private mFilterSelectMode:Lcom/synology/dsvideo/model/FilterData$FilterSelectMode;

.field private mFilters:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/FilterData$Condition;",
            ">;>;"
        }
    .end annotation
.end field

.field private mKeyword:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    sget-object v0, Lcom/synology/dsvideo/model/FilterData$FilterSelectMode;->SINGLE:Lcom/synology/dsvideo/model/FilterData$FilterSelectMode;

    iput-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mFilterSelectMode:Lcom/synology/dsvideo/model/FilterData$FilterSelectMode;

    const/4 v0, 0x1

    .line 86
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/model/FilterData;->setSelectMultiple(Z)V

    .line 88
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mFilters:Ljava/util/Map;

    .line 89
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "actor"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mFilters:Ljava/util/Map;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "director"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mFilters:Ljava/util/Map;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "writer"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mFilters:Ljava/util/Map;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "genre"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mFilters:Ljava/util/Map;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "year"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mFilters:Ljava/util/Map;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "date"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mFilters:Ljava/util/Map;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "channel_name"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mFilters:Ljava/util/Map;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "title"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mFilters:Ljava/util/Map;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "resolution"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mFilters:Ljava/util/Map;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "watchedstatus"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mFilters:Ljava/util/Map;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "filecount"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mFilters:Ljava/util/Map;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "container"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mFilters:Ljava/util/Map;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "duration"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mFilters:Ljava/util/Map;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "certificate"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    invoke-static {}, Lcom/synology/dsvideo/Utils;->supportEditRating()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 108
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mFilters:Ljava/util/Map;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "rating"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public static addMetadataParams(Ljava/util/List;Ljava/lang/String;Lcom/synology/dsvideo/model/FilterData;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/synology/dsvideo/model/FilterData;",
            ")V"
        }
    .end annotation

    const-string v0, "actor"

    .line 281
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 282
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-virtual {p2, v0}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    const-string v0, "director"

    .line 284
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 285
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-virtual {p2, v0}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    const-string v0, "writer"

    .line 287
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 288
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-virtual {p2, v0}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    const-string v0, "genre"

    .line 290
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 291
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-virtual {p2, v0}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    const-string v0, "year"

    .line 293
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 294
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-virtual {p2, v0}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    const-string v0, "date"

    .line 297
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 298
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-virtual {p2, v0}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    const-string v0, "channel_name"

    .line 300
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 301
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-virtual {p2, v0}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    const-string v0, "title"

    .line 303
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 304
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-virtual {p2, v0}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    const-string v0, "resolution"

    .line 307
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    .line 308
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-virtual {p2, v0}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8
    const-string v0, "watchedstatus"

    .line 310
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 311
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-virtual {p2, v0}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    const-string v0, "filecount"

    .line 313
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    .line 314
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-virtual {p2, v0}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a
    const-string v0, "container"

    .line 316
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    .line 317
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-virtual {p2, v0}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_b
    const-string v0, "duration"

    .line 319
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    .line 320
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-virtual {p2, v0}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_c
    const-string v0, "certificate"

    .line 322
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    .line 323
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-virtual {p2, v0}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 326
    :cond_d
    invoke-static {}, Lcom/synology/dsvideo/Utils;->supportEditRating()Z

    move-result v0

    if-eqz v0, :cond_e

    const-string v0, "rating"

    .line 327
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e

    .line 328
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-virtual {p2, v0}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 332
    :cond_e
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/FilterData;->getKeyword()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_f

    .line 333
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v0, "keyword"

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/FilterData;->getKeyword()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, v0, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_f
    return-void
.end method

.method private getDisplayTitles(Ljava/util/List;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/FilterData$Condition;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 236
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 237
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x64

    if-lt v1, v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    :goto_0
    const/4 v1, 0x0

    :goto_1
    if-ge v1, v2, :cond_3

    .line 239
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/synology/dsvideo/model/FilterData$Condition;

    .line 240
    invoke-virtual {v3}, Lcom/synology/dsvideo/model/FilterData$Condition;->getTitle()Ljava/lang/String;

    move-result-object v3

    .line 241
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "0"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 242
    :cond_1
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f100197

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 244
    :cond_2
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    return-object v0
.end method

.method private getValues(Ljava/util/List;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/FilterData$Condition;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 228
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 229
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/FilterData$Condition;

    .line 230
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/FilterData$Condition;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private setSelectMultiple(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 114
    sget-object p1, Lcom/synology/dsvideo/model/FilterData$FilterSelectMode;->MULTIPLE:Lcom/synology/dsvideo/model/FilterData$FilterSelectMode;

    iput-object p1, p0, Lcom/synology/dsvideo/model/FilterData;->mFilterSelectMode:Lcom/synology/dsvideo/model/FilterData$FilterSelectMode;

    goto :goto_0

    .line 116
    :cond_0
    sget-object p1, Lcom/synology/dsvideo/model/FilterData$FilterSelectMode;->SINGLE:Lcom/synology/dsvideo/model/FilterData$FilterSelectMode;

    iput-object p1, p0, Lcom/synology/dsvideo/model/FilterData;->mFilterSelectMode:Lcom/synology/dsvideo/model/FilterData$FilterSelectMode;

    :goto_0
    return-void
.end method


# virtual methods
.method public addAllConditionInCategory(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/FilterData$Condition;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/FilterData$Condition;",
            ">;"
        }
    .end annotation

    .line 183
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/model/FilterData;->clearAllConditionInCategory(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 184
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mFilterSelectMode:Lcom/synology/dsvideo/model/FilterData$FilterSelectMode;

    sget-object v1, Lcom/synology/dsvideo/model/FilterData$FilterSelectMode;->MULTIPLE:Lcom/synology/dsvideo/model/FilterData$FilterSelectMode;

    if-ne v0, v1, :cond_0

    .line 185
    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_0
    return-object p1
.end method

.method public addCondition(Ljava/lang/String;Lcom/synology/dsvideo/model/FilterData$Condition;)V
    .locals 2

    .line 148
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/model/FilterData;->getFilterByCategory(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 150
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mFilterSelectMode:Lcom/synology/dsvideo/model/FilterData$FilterSelectMode;

    sget-object v1, Lcom/synology/dsvideo/model/FilterData$FilterSelectMode;->SINGLE:Lcom/synology/dsvideo/model/FilterData$FilterSelectMode;

    if-ne v0, v1, :cond_0

    .line 151
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 153
    :cond_0
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 154
    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    :cond_1
    return-void
.end method

.method public clearAllConditionInCategory(Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/FilterData$Condition;",
            ">;"
        }
    .end annotation

    .line 191
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/model/FilterData;->getFilterByCategory(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 193
    invoke-interface {p1}, Ljava/util/List;->clear()V

    :cond_0
    return-object p1
.end method

.method public createVersion2FilterParams()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;",
            ">;"
        }
    .end annotation

    .line 250
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 251
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "actor"

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 252
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "director"

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 253
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "writer"

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 254
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "genre"

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 255
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "year"

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 257
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "date"

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 258
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "channel_name"

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 259
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "title"

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 261
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "resolution"

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 262
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "watchedstatus"

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 263
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "filecount"

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 264
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "container"

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 265
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "duration"

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 267
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "certificate"

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 269
    invoke-static {}, Lcom/synology/dsvideo/Utils;->supportEditRating()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 270
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "rating"

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/model/FilterData;->getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 274
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/FilterData;->getKeyword()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 275
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "keyword"

    invoke-virtual {p0}, Lcom/synology/dsvideo/model/FilterData;->getKeyword()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-object v0
.end method

.method public getFilterByCategory(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/FilterData$Condition;",
            ">;"
        }
    .end annotation

    .line 224
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mFilters:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public getKeyword()Ljava/lang/String;
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mKeyword:Ljava/lang/String;

    return-object v0
.end method

.method public getTitleString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 205
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/model/FilterData;->getFilterByCategory(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/synology/dsvideo/model/FilterData;->getDisplayTitles(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    const-string v0, ","

    .line 206
    invoke-static {p1, v0}, Lorg/apache/commons/lang3/StringUtils;->join(Ljava/lang/Iterable;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getValueJsonArray(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 219
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/model/FilterData;->getValues(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 220
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v0, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getValueString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 210
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/model/FilterData;->getFilterByCategory(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/synology/dsvideo/model/FilterData;->getValues(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    const-string v0, ","

    .line 211
    invoke-static {p1, v0}, Lorg/apache/commons/lang3/StringUtils;->join(Ljava/lang/Iterable;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getValues(Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 215
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/model/FilterData;->getFilterByCategory(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/synology/dsvideo/model/FilterData;->getValues(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public hasAnyCondition()Z
    .locals 2

    .line 137
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mFilters:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 138
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public hasAnyConditionOrKeyword()Z
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mKeyword:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/synology/dsvideo/model/FilterData;->hasAnyCondition()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public isConditionExist(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 171
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/model/FilterData;->getFilterByCategory(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 173
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/FilterData$Condition;

    .line 174
    invoke-virtual {v0, p2}, Lcom/synology/dsvideo/model/FilterData$Condition;->isSameCondition(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public isMultiple()Z
    .locals 2

    .line 121
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mFilterSelectMode:Lcom/synology/dsvideo/model/FilterData$FilterSelectMode;

    sget-object v1, Lcom/synology/dsvideo/model/FilterData$FilterSelectMode;->MULTIPLE:Lcom/synology/dsvideo/model/FilterData$FilterSelectMode;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public removeCondition(Ljava/lang/String;Lcom/synology/dsvideo/model/FilterData$Condition;)V
    .locals 3

    .line 159
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/model/FilterData;->getFilterByCategory(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 161
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/FilterData$Condition;

    .line 162
    invoke-virtual {p2, v1}, Lcom/synology/dsvideo/model/FilterData$Condition;->isSameCondition(Lcom/synology/dsvideo/model/FilterData$Condition;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 163
    invoke-interface {p1, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public resetFilters()V
    .locals 2

    .line 199
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData;->mFilters:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 200
    invoke-interface {v1}, Ljava/util/List;->clear()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setKeyword(Ljava/lang/String;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/synology/dsvideo/model/FilterData;->mKeyword:Ljava/lang/String;

    return-void
.end method
