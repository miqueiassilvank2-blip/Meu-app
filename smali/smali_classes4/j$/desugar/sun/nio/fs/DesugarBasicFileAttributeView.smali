.class Lj$/desugar/sun/nio/fs/DesugarBasicFileAttributeView;
.super Lj$/desugar/sun/nio/fs/DesugarAbstractBasicFileAttributeView;
.source "DesugarBasicFileAttributeView.java"


# instance fields
.field private final path:Ljava/nio/file/Path;


# direct methods
.method public constructor <init>(Ljava/nio/file/Path;)V
    .locals 0
    .param p1, "path"    # Ljava/nio/file/Path;

    .line 37
    invoke-direct {p0}, Lj$/desugar/sun/nio/fs/DesugarAbstractBasicFileAttributeView;-><init>()V

    .line 38
    iput-object p1, p0, Lj$/desugar/sun/nio/fs/DesugarBasicFileAttributeView;->path:Ljava/nio/file/Path;

    .line 39
    return-void
.end method


# virtual methods
.method public readAttributes()Ljava/nio/file/attribute/BasicFileAttributes;
    .locals 3

    .line 43
    iget-object v0, p0, Lj$/desugar/sun/nio/fs/DesugarBasicFileAttributeView;->path:Ljava/nio/file/Path;

    invoke-interface {v0}, Ljava/nio/file/Path;->getFileSystem()Ljava/nio/file/FileSystem;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/file/FileSystem;->provider()Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    iget-object v1, p0, Lj$/desugar/sun/nio/fs/DesugarBasicFileAttributeView;->path:Ljava/nio/file/Path;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/nio/file/AccessMode;

    invoke-virtual {v0, v1, v2}, Ljava/nio/file/spi/FileSystemProvider;->checkAccess(Ljava/nio/file/Path;[Ljava/nio/file/AccessMode;)V

    .line 44
    iget-object v0, p0, Lj$/desugar/sun/nio/fs/DesugarBasicFileAttributeView;->path:Ljava/nio/file/Path;

    invoke-interface {v0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lj$/desugar/sun/nio/fs/DesugarBasicFileAttributes;->create(Ljava/io/File;)Lj$/desugar/sun/nio/fs/DesugarBasicFileAttributes;

    move-result-object v0

    return-object v0
.end method

.method public setTimes(Ljava/nio/file/attribute/FileTime;Ljava/nio/file/attribute/FileTime;Ljava/nio/file/attribute/FileTime;)V
    .locals 5
    .param p1, "lastModifiedTime"    # Ljava/nio/file/attribute/FileTime;
    .param p2, "lastAccessTime"    # Ljava/nio/file/attribute/FileTime;
    .param p3, "createTime"    # Ljava/nio/file/attribute/FileTime;

    .line 51
    if-nez p1, :cond_0

    if-nez p2, :cond_0

    .line 53
    return-void

    .line 55
    :cond_0
    iget-object v0, p0, Lj$/desugar/sun/nio/fs/DesugarBasicFileAttributeView;->path:Ljava/nio/file/Path;

    invoke-interface {v0}, Ljava/nio/file/Path;->getFileSystem()Ljava/nio/file/FileSystem;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/file/FileSystem;->provider()Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    iget-object v1, p0, Lj$/desugar/sun/nio/fs/DesugarBasicFileAttributeView;->path:Ljava/nio/file/Path;

    sget-object v2, Ljava/nio/file/AccessMode;->WRITE:Ljava/nio/file/AccessMode;

    filled-new-array {v2}, [Ljava/nio/file/AccessMode;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/nio/file/spi/FileSystemProvider;->checkAccess(Ljava/nio/file/Path;[Ljava/nio/file/AccessMode;)V

    .line 56
    iget-object v0, p0, Lj$/desugar/sun/nio/fs/DesugarBasicFileAttributeView;->path:Ljava/nio/file/Path;

    invoke-interface {v0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v0

    .line 57
    .local v0, "file":Ljava/io/File;
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p1, v1}, Ljava/nio/file/attribute/FileTime;->to(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/io/File;->setLastModified(J)Z

    move-result v1

    .line 58
    .local v1, "setLastModifiedSuccessfully":Z
    if-eqz v1, :cond_1

    .line 61
    return-void

    .line 59
    :cond_1
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "File.setLastModified did not succeed on "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lj$/desugar/sun/nio/fs/DesugarBasicFileAttributeView;->path:Ljava/nio/file/Path;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
.end method
