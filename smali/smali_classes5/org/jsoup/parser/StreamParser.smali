.class public Lorg/jsoup/parser/StreamParser;
.super Ljava/lang/Object;
.source "StreamParser.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jsoup/parser/StreamParser$ElementIterator;
    }
.end annotation


# instance fields
.field private document:Lorg/jsoup/nodes/Document;

.field private final it:Lorg/jsoup/parser/StreamParser$ElementIterator;

.field private final parser:Lorg/jsoup/parser/Parser;

.field private stopped:Z

.field private final treeBuilder:Lorg/jsoup/parser/TreeBuilder;


# direct methods
.method public constructor <init>(Lorg/jsoup/parser/Parser;)V
    .locals 2
    .param p1, "parser"    # Lorg/jsoup/parser/Parser;

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    new-instance v0, Lorg/jsoup/parser/StreamParser$ElementIterator;

    invoke-direct {v0, p0}, Lorg/jsoup/parser/StreamParser$ElementIterator;-><init>(Lorg/jsoup/parser/StreamParser;)V

    iput-object v0, p0, Lorg/jsoup/parser/StreamParser;->it:Lorg/jsoup/parser/StreamParser$ElementIterator;

    .line 62
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/jsoup/parser/StreamParser;->stopped:Z

    .line 69
    iput-object p1, p0, Lorg/jsoup/parser/StreamParser;->parser:Lorg/jsoup/parser/Parser;

    .line 70
    invoke-virtual {p1}, Lorg/jsoup/parser/Parser;->getTreeBuilder()Lorg/jsoup/parser/TreeBuilder;

    move-result-object v0

    iput-object v0, p0, Lorg/jsoup/parser/StreamParser;->treeBuilder:Lorg/jsoup/parser/TreeBuilder;

    .line 71
    iget-object v0, p0, Lorg/jsoup/parser/StreamParser;->treeBuilder:Lorg/jsoup/parser/TreeBuilder;

    iget-object v1, p0, Lorg/jsoup/parser/StreamParser;->it:Lorg/jsoup/parser/StreamParser$ElementIterator;

    invoke-virtual {v0, v1}, Lorg/jsoup/parser/TreeBuilder;->nodeListener(Lorg/jsoup/select/NodeVisitor;)V

    .line 72
    return-void
.end method

.method static synthetic access$000(Lorg/jsoup/parser/StreamParser;)Z
    .locals 1
    .param p0, "x0"    # Lorg/jsoup/parser/StreamParser;

    .line 57
    iget-boolean v0, p0, Lorg/jsoup/parser/StreamParser;->stopped:Z

    return v0
.end method

.method static synthetic access$002(Lorg/jsoup/parser/StreamParser;Z)Z
    .locals 0
    .param p0, "x0"    # Lorg/jsoup/parser/StreamParser;
    .param p1, "x1"    # Z

    .line 57
    iput-boolean p1, p0, Lorg/jsoup/parser/StreamParser;->stopped:Z

    return p1
.end method

.method static synthetic access$100(Lorg/jsoup/parser/StreamParser;)Lorg/jsoup/parser/TreeBuilder;
    .locals 1
    .param p0, "x0"    # Lorg/jsoup/parser/StreamParser;

    .line 57
    iget-object v0, p0, Lorg/jsoup/parser/StreamParser;->treeBuilder:Lorg/jsoup/parser/TreeBuilder;

    return-object v0
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 171
    iget-object v0, p0, Lorg/jsoup/parser/StreamParser;->treeBuilder:Lorg/jsoup/parser/TreeBuilder;

    invoke-virtual {v0}, Lorg/jsoup/parser/TreeBuilder;->completeParse()V

    .line 172
    return-void
.end method

.method public complete()Lorg/jsoup/nodes/Document;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 191
    invoke-virtual {p0}, Lorg/jsoup/parser/StreamParser;->document()Lorg/jsoup/nodes/Document;

    move-result-object v0

    .line 192
    .local v0, "doc":Lorg/jsoup/nodes/Document;
    iget-object v1, p0, Lorg/jsoup/parser/StreamParser;->treeBuilder:Lorg/jsoup/parser/TreeBuilder;

    invoke-virtual {v1}, Lorg/jsoup/parser/TreeBuilder;->runParser()V

    .line 193
    return-object v0
.end method

.method public completeFragment()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jsoup/nodes/Node;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 204
    iget-object v0, p0, Lorg/jsoup/parser/StreamParser;->treeBuilder:Lorg/jsoup/parser/TreeBuilder;

    invoke-virtual {v0}, Lorg/jsoup/parser/TreeBuilder;->runParser()V

    .line 205
    iget-object v0, p0, Lorg/jsoup/parser/StreamParser;->treeBuilder:Lorg/jsoup/parser/TreeBuilder;

    invoke-virtual {v0}, Lorg/jsoup/parser/TreeBuilder;->completeParseFragment()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public document()Lorg/jsoup/nodes/Document;
    .locals 2

    .line 180
    iget-object v0, p0, Lorg/jsoup/parser/StreamParser;->treeBuilder:Lorg/jsoup/parser/TreeBuilder;

    iget-object v0, v0, Lorg/jsoup/parser/TreeBuilder;->doc:Lorg/jsoup/nodes/Document;

    iput-object v0, p0, Lorg/jsoup/parser/StreamParser;->document:Lorg/jsoup/nodes/Document;

    .line 181
    iget-object v0, p0, Lorg/jsoup/parser/StreamParser;->document:Lorg/jsoup/nodes/Document;

    const-string v1, "Must run parse() before calling."

    invoke-static {v0, v1}, Lorg/jsoup/helper/Validate;->notNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 182
    iget-object v0, p0, Lorg/jsoup/parser/StreamParser;->document:Lorg/jsoup/nodes/Document;

    return-object v0
.end method

.method public expectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;
    .locals 3
    .param p1, "query"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 229
    nop

    .line 230
    invoke-virtual {p0, p1}, Lorg/jsoup/parser/StreamParser;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    .line 229
    const-string v2, "No elements matched the query \'%s\' in the document."

    invoke-static {v0, v2, v1}, Lorg/jsoup/helper/Validate;->expectNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jsoup/nodes/Element;

    return-object v0
.end method

.method public expectNext(Ljava/lang/String;)Lorg/jsoup/nodes/Element;
    .locals 3
    .param p1, "query"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 277
    nop

    .line 278
    invoke-virtual {p0, p1}, Lorg/jsoup/parser/StreamParser;->selectNext(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    .line 277
    const-string v2, "No elements matched the query \'%s\' in the document."

    invoke-static {v0, v2, v1}, Lorg/jsoup/helper/Validate;->expectNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jsoup/nodes/Element;

    return-object v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/jsoup/nodes/Element;",
            ">;"
        }
    .end annotation

    .line 153
    iget-object v0, p0, Lorg/jsoup/parser/StreamParser;->it:Lorg/jsoup/parser/StreamParser$ElementIterator;

    return-object v0
.end method

.method public parse(Ljava/io/Reader;Ljava/lang/String;)Lorg/jsoup/parser/StreamParser;
    .locals 2
    .param p1, "input"    # Ljava/io/Reader;
    .param p2, "baseUri"    # Ljava/lang/String;

    .line 81
    invoke-virtual {p0}, Lorg/jsoup/parser/StreamParser;->close()V

    .line 82
    iget-object v0, p0, Lorg/jsoup/parser/StreamParser;->it:Lorg/jsoup/parser/StreamParser$ElementIterator;

    invoke-virtual {v0}, Lorg/jsoup/parser/StreamParser$ElementIterator;->reset()V

    .line 83
    iget-object v0, p0, Lorg/jsoup/parser/StreamParser;->treeBuilder:Lorg/jsoup/parser/TreeBuilder;

    iget-object v1, p0, Lorg/jsoup/parser/StreamParser;->parser:Lorg/jsoup/parser/Parser;

    invoke-virtual {v0, p1, p2, v1}, Lorg/jsoup/parser/TreeBuilder;->initialiseParse(Ljava/io/Reader;Ljava/lang/String;Lorg/jsoup/parser/Parser;)V

    .line 84
    iget-object v0, p0, Lorg/jsoup/parser/StreamParser;->treeBuilder:Lorg/jsoup/parser/TreeBuilder;

    iget-object v0, v0, Lorg/jsoup/parser/TreeBuilder;->doc:Lorg/jsoup/nodes/Document;

    iput-object v0, p0, Lorg/jsoup/parser/StreamParser;->document:Lorg/jsoup/nodes/Document;

    .line 85
    return-object p0
.end method

.method public parse(Ljava/lang/String;Ljava/lang/String;)Lorg/jsoup/parser/StreamParser;
    .locals 1
    .param p1, "input"    # Ljava/lang/String;
    .param p2, "baseUri"    # Ljava/lang/String;

    .line 95
    new-instance v0, Ljava/io/StringReader;

    invoke-direct {v0, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, p2}, Lorg/jsoup/parser/StreamParser;->parse(Ljava/io/Reader;Ljava/lang/String;)Lorg/jsoup/parser/StreamParser;

    move-result-object v0

    return-object v0
.end method

.method public parseFragment(Ljava/io/Reader;Lorg/jsoup/nodes/Element;Ljava/lang/String;)Lorg/jsoup/parser/StreamParser;
    .locals 1
    .param p1, "input"    # Ljava/io/Reader;
    .param p2, "context"    # Lorg/jsoup/nodes/Element;
    .param p3, "baseUri"    # Ljava/lang/String;

    .line 107
    invoke-virtual {p0, p1, p3}, Lorg/jsoup/parser/StreamParser;->parse(Ljava/io/Reader;Ljava/lang/String;)Lorg/jsoup/parser/StreamParser;

    .line 108
    iget-object v0, p0, Lorg/jsoup/parser/StreamParser;->treeBuilder:Lorg/jsoup/parser/TreeBuilder;

    invoke-virtual {v0, p2}, Lorg/jsoup/parser/TreeBuilder;->initialiseParseFragment(Lorg/jsoup/nodes/Element;)V

    .line 109
    return-object p0
.end method

.method public parseFragment(Ljava/lang/String;Lorg/jsoup/nodes/Element;Ljava/lang/String;)Lorg/jsoup/parser/StreamParser;
    .locals 1
    .param p1, "input"    # Ljava/lang/String;
    .param p2, "context"    # Lorg/jsoup/nodes/Element;
    .param p3, "baseUri"    # Ljava/lang/String;

    .line 121
    new-instance v0, Ljava/io/StringReader;

    invoke-direct {v0, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, p2, p3}, Lorg/jsoup/parser/StreamParser;->parseFragment(Ljava/io/Reader;Lorg/jsoup/nodes/Element;Ljava/lang/String;)Lorg/jsoup/parser/StreamParser;

    move-result-object v0

    return-object v0
.end method

.method public selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;
    .locals 1
    .param p1, "query"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 217
    invoke-static {p1}, Lorg/jsoup/select/Selector;->evaluatorOf(Ljava/lang/String;)Lorg/jsoup/select/Evaluator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jsoup/parser/StreamParser;->selectFirst(Lorg/jsoup/select/Evaluator;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    return-object v0
.end method

.method public selectFirst(Lorg/jsoup/select/Evaluator;)Lorg/jsoup/nodes/Element;
    .locals 3
    .param p1, "eval"    # Lorg/jsoup/select/Evaluator;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 247
    invoke-virtual {p0}, Lorg/jsoup/parser/StreamParser;->document()Lorg/jsoup/nodes/Document;

    move-result-object v0

    .line 250
    .local v0, "doc":Lorg/jsoup/nodes/Document;
    invoke-virtual {v0, p1}, Lorg/jsoup/nodes/Document;->selectFirst(Lorg/jsoup/select/Evaluator;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    .line 251
    .local v1, "first":Lorg/jsoup/nodes/Element;
    if-eqz v1, :cond_0

    return-object v1

    .line 253
    :cond_0
    invoke-virtual {p0, p1}, Lorg/jsoup/parser/StreamParser;->selectNext(Lorg/jsoup/select/Evaluator;)Lorg/jsoup/nodes/Element;

    move-result-object v2

    return-object v2
.end method

.method public selectNext(Ljava/lang/String;)Lorg/jsoup/nodes/Element;
    .locals 1
    .param p1, "query"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 265
    invoke-static {p1}, Lorg/jsoup/select/Selector;->evaluatorOf(Ljava/lang/String;)Lorg/jsoup/select/Evaluator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jsoup/parser/StreamParser;->selectNext(Lorg/jsoup/select/Evaluator;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    return-object v0
.end method

.method public selectNext(Lorg/jsoup/select/Evaluator;)Lorg/jsoup/nodes/Element;
    .locals 3
    .param p1, "eval"    # Lorg/jsoup/select/Evaluator;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 296
    :try_start_0
    invoke-virtual {p0}, Lorg/jsoup/parser/StreamParser;->document()Lorg/jsoup/nodes/Document;

    move-result-object v0

    .line 297
    .local v0, "doc":Lorg/jsoup/nodes/Document;
    invoke-virtual {p0}, Lorg/jsoup/parser/StreamParser;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    .line 298
    invoke-virtual {p1, v0}, Lorg/jsoup/select/Evaluator;->asPredicate(Lorg/jsoup/nodes/Element;)Ljava/util/function/Predicate;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 299
    invoke-interface {v1}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v1

    .line 300
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jsoup/nodes/Element;
    :try_end_0
    .catch Ljava/io/UncheckedIOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 297
    return-object v1

    .line 301
    .end local v0    # "doc":Lorg/jsoup/nodes/Document;
    :catch_0
    move-exception v0

    .line 303
    .local v0, "e":Ljava/io/UncheckedIOException;
    invoke-virtual {v0}, Ljava/io/UncheckedIOException;->getCause()Ljava/io/IOException;

    move-result-object v1

    throw v1
.end method

.method public stop()Lorg/jsoup/parser/StreamParser;
    .locals 1

    .line 161
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/jsoup/parser/StreamParser;->stopped:Z

    .line 162
    return-object p0
.end method

.method public stream()Ljava/util/stream/Stream;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Stream<",
            "Lorg/jsoup/nodes/Element;",
            ">;"
        }
    .end annotation

    .line 136
    iget-object v0, p0, Lorg/jsoup/parser/StreamParser;->it:Lorg/jsoup/parser/StreamParser$ElementIterator;

    .line 137
    const/16 v1, 0x111

    invoke-static {v0, v1}, Ljava/util/Spliterators;->spliteratorUnknownSize(Ljava/util/Iterator;I)Ljava/util/Spliterator;

    move-result-object v0

    .line 136
    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/stream/StreamSupport;->stream(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object v0

    return-object v0
.end method
