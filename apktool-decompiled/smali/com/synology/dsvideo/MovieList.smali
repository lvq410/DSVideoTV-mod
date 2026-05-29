.class public final Lcom/synology/dsvideo/MovieList;
.super Ljava/lang/Object;
.source "MovieList.java"


# static fields
.field public static final MOVIE_CATEGORY:[Ljava/lang/String;

.field public static list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/Movie;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const-string v0, "Category Zero"

    const-string v1, "Category One"

    const-string v2, "Category Two"

    const-string v3, "Category Three"

    const-string v4, "Category Four"

    const-string v5, "Category Five"

    .line 7
    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/synology/dsvideo/MovieList;->MOVIE_CATEGORY:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildMovieInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/Movie;
    .locals 3

    .line 74
    new-instance v0, Lcom/synology/dsvideo/Movie;

    invoke-direct {v0}, Lcom/synology/dsvideo/Movie;-><init>()V

    .line 75
    invoke-static {}, Lcom/synology/dsvideo/Movie;->getCount()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/synology/dsvideo/Movie;->setId(J)V

    .line 76
    invoke-static {}, Lcom/synology/dsvideo/Movie;->incCount()V

    .line 77
    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/Movie;->setTitle(Ljava/lang/String;)V

    .line 78
    invoke-virtual {v0, p2}, Lcom/synology/dsvideo/Movie;->setDescription(Ljava/lang/String;)V

    .line 79
    invoke-virtual {v0, p3}, Lcom/synology/dsvideo/Movie;->setStudio(Ljava/lang/String;)V

    .line 80
    invoke-virtual {v0, p0}, Lcom/synology/dsvideo/Movie;->setCategory(Ljava/lang/String;)V

    .line 81
    invoke-virtual {v0, p5}, Lcom/synology/dsvideo/Movie;->setCardImageUrl(Ljava/lang/String;)V

    .line 82
    invoke-virtual {v0, p6}, Lcom/synology/dsvideo/Movie;->setBackgroundImageUrl(Ljava/lang/String;)V

    .line 83
    invoke-virtual {v0, p4}, Lcom/synology/dsvideo/Movie;->setVideoUrl(Ljava/lang/String;)V

    return-object v0
.end method

.method public static setupMovies()Ljava/util/List;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/Movie;",
            ">;"
        }
    .end annotation

    .line 19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/synology/dsvideo/MovieList;->list:Ljava/util/List;

    const-string v1, "Introducing Google Fiber to the Pole"

    const-string v2, "Introducing Google Nose"

    const-string v3, "Zeitgeist 2010_ Year in Review"

    const-string v4, "Google Demo Slam_ 20ft Search"

    const-string v5, "Introducing Gmail Blue"

    .line 20
    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v9, "Fusce id nisi turpis. Praesent viverra bibendum semper. Donec tristique, orci sed semper lacinia, quam erat rhoncus massa, non congue tellus est quis tellus. Sed mollis orci venenatis quam scelerisque accumsan. Curabitur a massa sit amet mi accumsan mollis sed et magna. Vivamus sed aliquam risus. Nulla eget dolor in elit facilisis mattis. Ut aliquet luctus lacus. Phasellus nec commodo erat. Praesent tempus id lectus ac scelerisque. Maecenas pretium cursus lectus id volutpat."

    const-string v2, "http://commondatastorage.googleapis.com/android-tv/Sample%20videos/April%20Fool\'s%202013/Introducing%20Google%20Fiber%20to%20the%20Pole.mp4"

    const-string v3, "http://commondatastorage.googleapis.com/android-tv/Sample%20videos/April%20Fool\'s%202013/Introducing%20Google%20Nose.mp4"

    const-string v4, "http://commondatastorage.googleapis.com/android-tv/Sample%20videos/Zeitgeist/Zeitgeist%202010_%20Year%20in%20Review.mp4"

    const-string v5, "http://commondatastorage.googleapis.com/android-tv/Sample%20videos/Demo%20Slam/Google%20Demo%20Slam_%2020ft%20Search.mp4"

    const-string v6, "http://commondatastorage.googleapis.com/android-tv/Sample%20videos/April%20Fool\'s%202013/Introducing%20Gmail%20Blue.mp4"

    .line 35
    filled-new-array {v4, v5, v6, v2, v3}, [Ljava/lang/String;

    move-result-object v10

    const-string v2, "http://commondatastorage.googleapis.com/android-tv/Sample%20videos/April%20Fool\'s%202013/Introducing%20Google%20Fiber%20to%20the%20Pole/bg.jpg"

    const-string v3, "http://commondatastorage.googleapis.com/android-tv/Sample%20videos/April%20Fool\'s%202013/Introducing%20Google%20Nose/bg.jpg"

    const-string v4, "http://commondatastorage.googleapis.com/android-tv/Sample%20videos/Zeitgeist/Zeitgeist%202010_%20Year%20in%20Review/bg.jpg"

    const-string v5, "http://commondatastorage.googleapis.com/android-tv/Sample%20videos/Demo%20Slam/Google%20Demo%20Slam_%2020ft%20Search/bg.jpg"

    const-string v6, "http://commondatastorage.googleapis.com/android-tv/Sample%20videos/April%20Fool\'s%202013/Introducing%20Gmail%20Blue/bg.jpg"

    .line 42
    filled-new-array {v4, v5, v6, v2, v3}, [Ljava/lang/String;

    move-result-object v11

    const-string v2, "http://commondatastorage.googleapis.com/android-tv/Sample%20videos/April%20Fool\'s%202013/Introducing%20Google%20Fiber%20to%20the%20Pole/card.jpg"

    const-string v3, "http://commondatastorage.googleapis.com/android-tv/Sample%20videos/April%20Fool\'s%202013/Introducing%20Google%20Nose/card.jpg"

    const-string v4, "http://commondatastorage.googleapis.com/android-tv/Sample%20videos/Zeitgeist/Zeitgeist%202010_%20Year%20in%20Review/card.jpg"

    const-string v5, "http://commondatastorage.googleapis.com/android-tv/Sample%20videos/Demo%20Slam/Google%20Demo%20Slam_%2020ft%20Search/card.jpg"

    const-string v6, "http://commondatastorage.googleapis.com/android-tv/Sample%20videos/April%20Fool\'s%202013/Introducing%20Gmail%20Blue/card.jpg"

    .line 49
    filled-new-array {v4, v5, v6, v2, v3}, [Ljava/lang/String;

    move-result-object v12

    const-string v2, "category"

    const/4 v3, 0x0

    .line 57
    aget-object v4, v1, v3

    const-string v5, "Studio Zero"

    aget-object v6, v10, v3

    aget-object v7, v12, v3

    aget-object v8, v11, v3

    move-object v3, v4

    move-object v4, v9

    invoke-static/range {v2 .. v8}, Lcom/synology/dsvideo/MovieList;->buildMovieInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/Movie;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 59
    sget-object v0, Lcom/synology/dsvideo/MovieList;->list:Ljava/util/List;

    const-string v2, "category"

    const/4 v3, 0x1

    aget-object v4, v1, v3

    const-string v5, "Studio One"

    aget-object v6, v10, v3

    aget-object v7, v12, v3

    aget-object v8, v11, v3

    move-object v3, v4

    move-object v4, v9

    invoke-static/range {v2 .. v8}, Lcom/synology/dsvideo/MovieList;->buildMovieInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/Movie;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 61
    sget-object v0, Lcom/synology/dsvideo/MovieList;->list:Ljava/util/List;

    const-string v2, "category"

    const/4 v3, 0x2

    aget-object v4, v1, v3

    const-string v5, "Studio Two"

    aget-object v6, v10, v3

    aget-object v7, v12, v3

    aget-object v8, v11, v3

    move-object v3, v4

    move-object v4, v9

    invoke-static/range {v2 .. v8}, Lcom/synology/dsvideo/MovieList;->buildMovieInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/Movie;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 63
    sget-object v0, Lcom/synology/dsvideo/MovieList;->list:Ljava/util/List;

    const-string v2, "category"

    const/4 v3, 0x3

    aget-object v4, v1, v3

    const-string v5, "Studio Three"

    aget-object v6, v10, v3

    aget-object v7, v12, v3

    aget-object v8, v11, v3

    move-object v3, v4

    move-object v4, v9

    invoke-static/range {v2 .. v8}, Lcom/synology/dsvideo/MovieList;->buildMovieInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/Movie;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 65
    sget-object v0, Lcom/synology/dsvideo/MovieList;->list:Ljava/util/List;

    const-string v2, "category"

    const/4 v3, 0x4

    aget-object v1, v1, v3

    const-string v5, "Studio Four"

    aget-object v6, v10, v3

    aget-object v7, v12, v3

    aget-object v8, v11, v3

    move-object v3, v1

    invoke-static/range {v2 .. v8}, Lcom/synology/dsvideo/MovieList;->buildMovieInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/Movie;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 68
    sget-object v0, Lcom/synology/dsvideo/MovieList;->list:Ljava/util/List;

    return-object v0
.end method
