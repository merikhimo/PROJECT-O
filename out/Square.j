.bytecode 49.0
.class public Square
.super Rectangle


.method public <init>(I)V
    .limit stack 64
    .limit locals 2
    aload_0
    invokespecial Rectangle/<init>()V
    aload_0
    iload 1
    putfield Square/width I
    aload_0
    iload 1
    putfield Square/height I
    return
.end method

.method public static main([Ljava/lang/String;)V
    .limit stack 64
    .limit locals 2
    new Square
    dup
    aload_0
    ldc 0
    aaload
    invokestatic java/lang/Integer/parseInt(Ljava/lang/String;)I
    invokespecial Square/<init>(I)V
    pop
    return
.end method

