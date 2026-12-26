.class public final Lcom/zellolab/research/ResearchVoiceFormant;
.super Ljava/lang/Object;
.source "ResearchVoiceFormant.java"


# static fields
.field private static final SLOTS:I = 0x6

.field private static volatile handles:[J

.field private static final leased:Ljava/util/concurrent/atomic/AtomicIntegerArray;

.field private static final started:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static volatile state:Ljava/lang/String;


# instance fields
.field private handle:J

.field private slot:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 9
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lcom/zellolab/research/ResearchVoiceFormant;->started:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 10
    new-instance v0, Ljava/util/concurrent/atomic/AtomicIntegerArray;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicIntegerArray;-><init>(I)V

    sput-object v0, Lcom/zellolab/research/ResearchVoiceFormant;->leased:Ljava/util/concurrent/atomic/AtomicIntegerArray;

    .line 12
    const-string v0, "Velvet Smooth prepares when the voice menu opens."

    sput-object v0, Lcom/zellolab/research/ResearchVoiceFormant;->state:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    const/4 v0, -0x1

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceFormant;->slot:I

    return-void
.end method

.method static synthetic access$000()J
    .locals 2

    .line 7
    invoke-static {}, Lcom/zellolab/research/ResearchVoiceFormant;->create()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$102([J)[J
    .locals 0

    .line 7
    sput-object p0, Lcom/zellolab/research/ResearchVoiceFormant;->handles:[J

    return-object p0
.end method

.method static synthetic access$202(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 7
    sput-object p0, Lcom/zellolab/research/ResearchVoiceFormant;->state:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300([J)V
    .locals 0

    .line 7
    invoke-static {p0}, Lcom/zellolab/research/ResearchVoiceFormant;->cleanup([J)V

    return-void
.end method

.method static activeSlots()I
    .locals 3

    .line 44
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x6

    if-ge v0, v2, :cond_0

    sget-object v2, Lcom/zellolab/research/ResearchVoiceFormant;->leased:Ljava/util/concurrent/atomic/AtomicIntegerArray;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicIntegerArray;->get(I)I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v1
.end method

.method private static cleanup([J)V
    .locals 6

    .line 31
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-wide v2, p0, v1

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-eqz v4, :cond_0

    invoke-static {v2, v3}, Lcom/zellolab/research/ResearchVoiceFormant;->destroy(J)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static native create()J
.end method

.method private static native destroy(J)V
.end method

.method public static prepare()V
    .locals 4

    .line 16
    sget-object v0, Lcom/zellolab/research/ResearchVoiceFormant;->started:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 17
    :cond_0
    const-string v0, "Preparing Velvet Smooth; existing voices stay available."

    sput-object v0, Lcom/zellolab/research/ResearchVoiceFormant;->state:Ljava/lang/String;

    .line 18
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/zellolab/research/ResearchVoiceFormant$1;

    invoke-direct {v1}, Lcom/zellolab/research/ResearchVoiceFormant$1;-><init>()V

    const-string v3, "Voice preparation"

    invoke-direct {v0, v1, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 29
    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setPriority(I)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 30
    return-void
.end method

.method private static native processNative(J[S[FIIF)V
.end method

.method public static ready()Z
    .locals 1

    .line 32
    sget-object v0, Lcom/zellolab/research/ResearchVoiceFormant;->handles:[J

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static native reset(JI)V
.end method

.method public static status()Ljava/lang/String;
    .locals 1

    .line 33
    sget-object v0, Lcom/zellolab/research/ResearchVoiceFormant;->state:Ljava/lang/String;

    return-object v0
.end method

.method private static supports(I)Z
    .locals 1

    .line 34
    const/16 v0, 0x1f40

    if-eq p0, v0, :cond_1

    const/16 v0, 0x2b11

    if-eq p0, v0, :cond_1

    const/16 v0, 0x2ee0

    if-eq p0, v0, :cond_1

    const/16 v0, 0x3e80

    if-eq p0, v0, :cond_1

    const/16 v0, 0x5622

    if-eq p0, v0, :cond_1

    const/16 v0, 0x5dc0

    if-eq p0, v0, :cond_1

    const/16 v0, 0x7d00

    if-eq p0, v0, :cond_1

    const v0, 0xac44

    if-eq p0, v0, :cond_1

    const v0, 0xbb80

    if-eq p0, v0, :cond_1

    const v0, 0x15888

    if-eq p0, v0, :cond_1

    const v0, 0x17700

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method


# virtual methods
.method acquire(I)Z
    .locals 5

    .line 36
    invoke-virtual {p0}, Lcom/zellolab/research/ResearchVoiceFormant;->release()V

    sget-object v0, Lcom/zellolab/research/ResearchVoiceFormant;->handles:[J

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-static {p1}, Lcom/zellolab/research/ResearchVoiceFormant;->supports(I)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 37
    :cond_0
    move v2, v1

    :goto_0
    const/4 v3, 0x6

    if-ge v2, v3, :cond_2

    sget-object v3, Lcom/zellolab/research/ResearchVoiceFormant;->leased:Ljava/util/concurrent/atomic/AtomicIntegerArray;

    const/4 v4, 0x1

    invoke-virtual {v3, v2, v1, v4}, Ljava/util/concurrent/atomic/AtomicIntegerArray;->compareAndSet(III)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 38
    iput v2, p0, Lcom/zellolab/research/ResearchVoiceFormant;->slot:I

    aget-wide v1, v0, v2

    iput-wide v1, p0, Lcom/zellolab/research/ResearchVoiceFormant;->handle:J

    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceFormant;->handle:J

    invoke-static {v0, v1, p1}, Lcom/zellolab/research/ResearchVoiceFormant;->reset(JI)V

    return v4

    .line 37
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 40
    :cond_2
    return v1

    .line 36
    :cond_3
    :goto_1
    return v1
.end method

.method process([S[FIIF)V
    .locals 7

    .line 43
    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceFormant;->handle:J

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-static/range {v0 .. v6}, Lcom/zellolab/research/ResearchVoiceFormant;->processNative(J[S[FIIF)V

    return-void
.end method

.method release()V
    .locals 3

    .line 42
    iget v0, p0, Lcom/zellolab/research/ResearchVoiceFormant;->slot:I

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/zellolab/research/ResearchVoiceFormant;->slot:I

    const/4 v1, -0x1

    iput v1, p0, Lcom/zellolab/research/ResearchVoiceFormant;->slot:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/zellolab/research/ResearchVoiceFormant;->handle:J

    sget-object v1, Lcom/zellolab/research/ResearchVoiceFormant;->leased:Ljava/util/concurrent/atomic/AtomicIntegerArray;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Ljava/util/concurrent/atomic/AtomicIntegerArray;->set(II)V

    :cond_0
    return-void
.end method
