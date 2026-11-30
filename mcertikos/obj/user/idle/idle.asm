
obj/user/idle/idle:     file format elf32-i386


Disassembly of section .text:

40000000 <main>:
#include <stdio.h>
#include <syscall.h>
#include <x86.h>

int main(int argc, char **argv)
{
40000000:	83 ec 08             	sub    $0x8,%esp
#if LAB <= 5
    printf("idle\n");
40000003:	c7 04 24 04 13 00 40 	movl   $0x40001304,(%esp)
4000000a:	e8 41 03 00 00       	call   40000350 <printf>

    pid_t ping_pid, pong_pid, ding_pid;

    if ((ping_pid = spawn(1, 1000)) != -1)
4000000f:	b9 e8 03 00 00       	mov    $0x3e8,%ecx
40000014:	89 4c 24 04          	mov    %ecx,0x4(%esp)
40000018:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
4000001f:	e8 ac 0a 00 00       	call   40000ad0 <spawn>
40000024:	83 f8 ff             	cmp    $0xffffffff,%eax
40000027:	74 6a                	je     40000093 <main+0x93>
        printf("ping in process %d.\n", ping_pid);
40000029:	89 44 24 04          	mov    %eax,0x4(%esp)
4000002d:	c7 04 24 0a 13 00 40 	movl   $0x4000130a,(%esp)
40000034:	e8 17 03 00 00       	call   40000350 <printf>
    else
        printf("Failed to launch ping.\n");

    if ((pong_pid = spawn(2, 1000)) != -1)
40000039:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
40000040:	ba e8 03 00 00       	mov    $0x3e8,%edx
40000045:	89 54 24 04          	mov    %edx,0x4(%esp)
40000049:	e8 82 0a 00 00       	call   40000ad0 <spawn>
4000004e:	83 f8 ff             	cmp    $0xffffffff,%eax
40000051:	74 5c                	je     400000af <main+0xaf>
        printf("pong in process %d.\n", pong_pid);
40000053:	89 44 24 04          	mov    %eax,0x4(%esp)
40000057:	c7 04 24 37 13 00 40 	movl   $0x40001337,(%esp)
4000005e:	e8 ed 02 00 00       	call   40000350 <printf>
    else
        printf("Failed to launch pong.\n");

    if ((ding_pid = spawn(3, 1000)) != -1)
40000063:	c7 04 24 03 00 00 00 	movl   $0x3,(%esp)
4000006a:	b8 e8 03 00 00       	mov    $0x3e8,%eax
4000006f:	89 44 24 04          	mov    %eax,0x4(%esp)
40000073:	e8 58 0a 00 00       	call   40000ad0 <spawn>
40000078:	83 f8 ff             	cmp    $0xffffffff,%eax
4000007b:	74 24                	je     400000a1 <main+0xa1>
        printf("ding in process %d.\n", ding_pid);
4000007d:	89 44 24 04          	mov    %eax,0x4(%esp)
40000081:	c7 04 24 64 13 00 40 	movl   $0x40001364,(%esp)
40000088:	e8 c3 02 00 00       	call   40000350 <printf>
    else
        printf("Failed to launch fstest.\n");
#endif

    return 0;
}
4000008d:	31 c0                	xor    %eax,%eax
4000008f:	83 c4 08             	add    $0x8,%esp
40000092:	c3                   	ret
        printf("Failed to launch ping.\n");
40000093:	c7 04 24 1f 13 00 40 	movl   $0x4000131f,(%esp)
4000009a:	e8 b1 02 00 00       	call   40000350 <printf>
4000009f:	eb 98                	jmp    40000039 <main+0x39>
        printf("Failed to launch ding.\n");
400000a1:	c7 04 24 79 13 00 40 	movl   $0x40001379,(%esp)
400000a8:	e8 a3 02 00 00       	call   40000350 <printf>
400000ad:	eb de                	jmp    4000008d <main+0x8d>
        printf("Failed to launch pong.\n");
400000af:	c7 04 24 4c 13 00 40 	movl   $0x4000134c,(%esp)
400000b6:	e8 95 02 00 00       	call   40000350 <printf>
400000bb:	eb a6                	jmp    40000063 <main+0x63>

400000bd <_start>:
_start:
	/*
	 * If there are arguments on the stack, then the current stack will not
	 * be aligned to a nice big power-of-two boundary.
	 */
	testl	$0x0fffffff, %esp
400000bd:	f7 c4 ff ff ff 0f    	test   $0xfffffff,%esp
	jnz	args_exist
400000c3:	75 04                	jne    400000c9 <args_exist>

400000c5 <noargs>:

noargs:
	/* If no arguments are on the stack, push two dummy zero. */
	pushl	$0
400000c5:	6a 00                	push   $0x0
	pushl	$0
400000c7:	6a 00                	push   $0x0

400000c9 <args_exist>:

args_exist:
	/* Jump to the C part. */
	call	main
400000c9:	e8 32 ff ff ff       	call   40000000 <main>

	/* When returning, push the return value on the stack. */
	pushl	%eax
400000ce:	50                   	push   %eax
	/* Give the CPU to another process once main returns. */
	call	yield
400000cf:	e8 1c 0a 00 00       	call   40000af0 <yield>

400000d4 <spin>:
spin:
	jmp	spin
400000d4:	eb fe                	jmp    400000d4 <spin>
400000d6:	66 90                	xchg   %ax,%ax
400000d8:	66 90                	xchg   %ax,%ax
400000da:	66 90                	xchg   %ax,%ax
400000dc:	66 90                	xchg   %ax,%ax
400000de:	66 90                	xchg   %ax,%ax

400000e0 <debug>:
#include <proc.h>
#include <stdarg.h>
#include <stdio.h>

void debug(const char *file, int line, const char *fmt, ...)
{
400000e0:	83 ec 0c             	sub    $0xc,%esp
    va_list ap;
    va_start(ap, fmt);
    printf("[D] %s:%d: ", file, line);
400000e3:	c7 04 24 c8 12 00 40 	movl   $0x400012c8,(%esp)
400000ea:	8b 44 24 14          	mov    0x14(%esp),%eax
400000ee:	89 44 24 08          	mov    %eax,0x8(%esp)
400000f2:	8b 44 24 10          	mov    0x10(%esp),%eax
400000f6:	89 44 24 04          	mov    %eax,0x4(%esp)
400000fa:	e8 51 02 00 00       	call   40000350 <printf>
    vcprintf(fmt, ap);
400000ff:	8d 44 24 1c          	lea    0x1c(%esp),%eax
40000103:	89 44 24 04          	mov    %eax,0x4(%esp)
40000107:	8b 44 24 18          	mov    0x18(%esp),%eax
4000010b:	89 04 24             	mov    %eax,(%esp)
4000010e:	e8 cd 01 00 00       	call   400002e0 <vcprintf>
    va_end(ap);
}
40000113:	83 c4 0c             	add    $0xc,%esp
40000116:	c3                   	ret
40000117:	90                   	nop
40000118:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000011f:	00 

40000120 <warn>:

void warn(const char *file, int line, const char *fmt, ...)
{
40000120:	83 ec 0c             	sub    $0xc,%esp
    va_list ap;
    va_start(ap, fmt);
    printf("[W] %s:%d: ", file, line);
40000123:	c7 04 24 d4 12 00 40 	movl   $0x400012d4,(%esp)
4000012a:	8b 44 24 14          	mov    0x14(%esp),%eax
4000012e:	89 44 24 08          	mov    %eax,0x8(%esp)
40000132:	8b 44 24 10          	mov    0x10(%esp),%eax
40000136:	89 44 24 04          	mov    %eax,0x4(%esp)
4000013a:	e8 11 02 00 00       	call   40000350 <printf>
    vcprintf(fmt, ap);
4000013f:	8d 44 24 1c          	lea    0x1c(%esp),%eax
40000143:	89 44 24 04          	mov    %eax,0x4(%esp)
40000147:	8b 44 24 18          	mov    0x18(%esp),%eax
4000014b:	89 04 24             	mov    %eax,(%esp)
4000014e:	e8 8d 01 00 00       	call   400002e0 <vcprintf>
    va_end(ap);
}
40000153:	83 c4 0c             	add    $0xc,%esp
40000156:	c3                   	ret
40000157:	90                   	nop
40000158:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000015f:	00 

40000160 <panic>:

void panic(const char *file, int line, const char *fmt, ...)
{
40000160:	83 ec 0c             	sub    $0xc,%esp
    va_list ap;
    va_start(ap, fmt);
    printf("[P] %s:%d: ", file, line);
40000163:	c7 04 24 e0 12 00 40 	movl   $0x400012e0,(%esp)
4000016a:	8b 44 24 14          	mov    0x14(%esp),%eax
4000016e:	89 44 24 08          	mov    %eax,0x8(%esp)
40000172:	8b 44 24 10          	mov    0x10(%esp),%eax
40000176:	89 44 24 04          	mov    %eax,0x4(%esp)
4000017a:	e8 d1 01 00 00       	call   40000350 <printf>
    vcprintf(fmt, ap);
4000017f:	8d 44 24 1c          	lea    0x1c(%esp),%eax
40000183:	89 44 24 04          	mov    %eax,0x4(%esp)
40000187:	8b 44 24 18          	mov    0x18(%esp),%eax
4000018b:	89 04 24             	mov    %eax,(%esp)
4000018e:	e8 4d 01 00 00       	call   400002e0 <vcprintf>
40000193:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
40000198:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000019f:	00 
    va_end(ap);

    while (1)
        yield();
400001a0:	e8 4b 09 00 00       	call   40000af0 <yield>
    while (1)
400001a5:	eb f9                	jmp    400001a0 <panic+0x40>
400001a7:	66 90                	xchg   %ax,%ax
400001a9:	66 90                	xchg   %ax,%ax
400001ab:	66 90                	xchg   %ax,%ax
400001ad:	66 90                	xchg   %ax,%ax
400001af:	66 90                	xchg   %ax,%ax
400001b1:	66 90                	xchg   %ax,%ax
400001b3:	66 90                	xchg   %ax,%ax
400001b5:	66 90                	xchg   %ax,%ax
400001b7:	66 90                	xchg   %ax,%ax
400001b9:	66 90                	xchg   %ax,%ax
400001bb:	66 90                	xchg   %ax,%ax
400001bd:	66 90                	xchg   %ax,%ax
400001bf:	90                   	nop

400001c0 <atoi>:
#include <stdlib.h>

int atoi(const char *buf, int *i)
{
400001c0:	83 ec 10             	sub    $0x10,%esp
400001c3:	89 1c 24             	mov    %ebx,(%esp)
400001c6:	8b 4c 24 14          	mov    0x14(%esp),%ecx
400001ca:	89 74 24 04          	mov    %esi,0x4(%esp)
400001ce:	89 7c 24 08          	mov    %edi,0x8(%esp)
    int loc = 0;
    int numstart = 0;
    int acc = 0;
    int negative = 0;
    if (buf[loc] == '+')
400001d2:	0f b6 01             	movzbl (%ecx),%eax
400001d5:	3c 2b                	cmp    $0x2b,%al
400001d7:	0f 84 a3 00 00 00    	je     40000280 <atoi+0xc0>
        loc++;
    else if (buf[loc] == '-') {
400001dd:	3c 2d                	cmp    $0x2d,%al
400001df:	74 67                	je     40000248 <atoi+0x88>
        negative = 1;
        loc++;
    }
    numstart = loc;
    // no grab the numbers
    while ('0' <= buf[loc] && buf[loc] <= '9') {
400001e1:	88 c2                	mov    %al,%dl
    int negative = 0;
400001e3:	31 f6                	xor    %esi,%esi
    while ('0' <= buf[loc] && buf[loc] <= '9') {
400001e5:	80 ea 30             	sub    $0x30,%dl
    int loc = 0;
400001e8:	31 db                	xor    %ebx,%ebx
    while ('0' <= buf[loc] && buf[loc] <= '9') {
400001ea:	80 fa 09             	cmp    $0x9,%dl
400001ed:	0f 87 81 00 00 00    	ja     40000274 <atoi+0xb4>
400001f3:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
    int loc = 0;
400001f7:	89 df                	mov    %ebx,%edi
    int acc = 0;
400001f9:	31 ed                	xor    %ebp,%ebp
400001fb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        acc = acc * 10 + (buf[loc] - '0');
40000200:	2c 30                	sub    $0x30,%al
        loc++;
40000202:	47                   	inc    %edi
        acc = acc * 10 + (buf[loc] - '0');
40000203:	8d 54 ad 00          	lea    0x0(%ebp,%ebp,4),%edx
40000207:	0f be c0             	movsbl %al,%eax
4000020a:	8d 2c 50             	lea    (%eax,%edx,2),%ebp
    while ('0' <= buf[loc] && buf[loc] <= '9') {
4000020d:	0f b6 04 39          	movzbl (%ecx,%edi,1),%eax
40000211:	88 c2                	mov    %al,%dl
40000213:	80 ea 30             	sub    $0x30,%dl
40000216:	80 fa 09             	cmp    $0x9,%dl
40000219:	76 e5                	jbe    40000200 <atoi+0x40>
    }
    if (numstart == loc) {
4000021b:	39 df                	cmp    %ebx,%edi
4000021d:	74 51                	je     40000270 <atoi+0xb0>
        // no numbers have actually been scanned
        return 0;
    }
    if (negative)
        acc = -acc;
4000021f:	89 e8                	mov    %ebp,%eax
40000221:	f7 d8                	neg    %eax
40000223:	85 f6                	test   %esi,%esi
40000225:	0f 45 e8             	cmovne %eax,%ebp
    *i = acc;
40000228:	8b 44 24 18          	mov    0x18(%esp),%eax
4000022c:	89 28                	mov    %ebp,(%eax)
4000022e:	8b 6c 24 0c          	mov    0xc(%esp),%ebp
    return loc;
}
40000232:	89 f8                	mov    %edi,%eax
40000234:	8b 1c 24             	mov    (%esp),%ebx
40000237:	8b 74 24 04          	mov    0x4(%esp),%esi
4000023b:	8b 7c 24 08          	mov    0x8(%esp),%edi
4000023f:	83 c4 10             	add    $0x10,%esp
40000242:	c3                   	ret
40000243:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    while ('0' <= buf[loc] && buf[loc] <= '9') {
40000248:	0f b6 41 01          	movzbl 0x1(%ecx),%eax
4000024c:	88 c2                	mov    %al,%dl
4000024e:	80 ea 30             	sub    $0x30,%dl
40000251:	80 fa 09             	cmp    $0x9,%dl
40000254:	77 1e                	ja     40000274 <atoi+0xb4>
40000256:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
        negative = 1;
4000025a:	be 01 00 00 00       	mov    $0x1,%esi
        loc++;
4000025f:	bb 01 00 00 00       	mov    $0x1,%ebx
40000264:	eb 91                	jmp    400001f7 <atoi+0x37>
40000266:	66 90                	xchg   %ax,%ax
40000268:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000026f:	00 
40000270:	8b 6c 24 0c          	mov    0xc(%esp),%ebp
        return 0;
40000274:	31 ff                	xor    %edi,%edi
40000276:	eb ba                	jmp    40000232 <atoi+0x72>
40000278:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000027f:	00 
    while ('0' <= buf[loc] && buf[loc] <= '9') {
40000280:	0f b6 41 01          	movzbl 0x1(%ecx),%eax
    int negative = 0;
40000284:	31 f6                	xor    %esi,%esi
        loc++;
40000286:	bb 01 00 00 00       	mov    $0x1,%ebx
    while ('0' <= buf[loc] && buf[loc] <= '9') {
4000028b:	88 c2                	mov    %al,%dl
4000028d:	80 ea 30             	sub    $0x30,%dl
40000290:	80 fa 09             	cmp    $0x9,%dl
40000293:	0f 86 5a ff ff ff    	jbe    400001f3 <atoi+0x33>
        return 0;
40000299:	31 ff                	xor    %edi,%edi
4000029b:	eb 95                	jmp    40000232 <atoi+0x72>
4000029d:	66 90                	xchg   %ax,%ax
4000029f:	90                   	nop

400002a0 <putch>:
    int cnt;            // total bytes printed so far
    char buf[MAX_BUF];
};

static void putch(int ch, struct printbuf *b)
{
400002a0:	53                   	push   %ebx
400002a1:	8b 54 24 0c          	mov    0xc(%esp),%edx
    b->buf[b->idx++] = ch;
400002a5:	0f b6 5c 24 08       	movzbl 0x8(%esp),%ebx
400002aa:	8b 02                	mov    (%edx),%eax
400002ac:	8d 48 01             	lea    0x1(%eax),%ecx
400002af:	89 0a                	mov    %ecx,(%edx)
    if (b->idx == MAX_BUF - 1) {
400002b1:	81 f9 ff 01 00 00    	cmp    $0x1ff,%ecx
    b->buf[b->idx++] = ch;
400002b7:	88 5c 02 08          	mov    %bl,0x8(%edx,%eax,1)
    if (b->idx == MAX_BUF - 1) {
400002bb:	75 14                	jne    400002d1 <putch+0x31>
        b->buf[b->idx] = 0;
400002bd:	c6 82 07 02 00 00 00 	movb   $0x0,0x207(%edx)
        puts(b->buf, b->idx);
400002c4:	8d 5a 08             	lea    0x8(%edx),%ebx
#include <x86.h>
#include <file.h>

static gcc_inline void sys_puts(const char *s, size_t len)
{
    asm volatile ("int %0"
400002c7:	31 c0                	xor    %eax,%eax
400002c9:	cd 30                	int    $0x30
        b->idx = 0;
400002cb:	c7 02 00 00 00 00    	movl   $0x0,(%edx)
    }
    b->cnt++;
400002d1:	ff 42 04             	incl   0x4(%edx)
}
400002d4:	5b                   	pop    %ebx
400002d5:	c3                   	ret
400002d6:	66 90                	xchg   %ax,%ax
400002d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
400002df:	00 

400002e0 <vcprintf>:

int vcprintf(const char *fmt, va_list ap)
{
400002e0:	81 ec 1c 02 00 00    	sub    $0x21c,%esp
    struct printbuf b;

    b.idx = 0;
400002e6:	31 c0                	xor    %eax,%eax
400002e8:	89 44 24 10          	mov    %eax,0x10(%esp)
    b.cnt = 0;
    vprintfmt((void *) putch, &b, fmt, ap);
400002ec:	8b 84 24 24 02 00 00 	mov    0x224(%esp),%eax
    b.cnt = 0;
400002f3:	31 d2                	xor    %edx,%edx
    vprintfmt((void *) putch, &b, fmt, ap);
400002f5:	c7 04 24 a0 02 00 40 	movl   $0x400002a0,(%esp)
{
400002fc:	89 9c 24 18 02 00 00 	mov    %ebx,0x218(%esp)
40000303:	8d 5c 24 18          	lea    0x18(%esp),%ebx
    b.cnt = 0;
40000307:	89 54 24 14          	mov    %edx,0x14(%esp)
    vprintfmt((void *) putch, &b, fmt, ap);
4000030b:	89 44 24 0c          	mov    %eax,0xc(%esp)
4000030f:	8b 84 24 20 02 00 00 	mov    0x220(%esp),%eax
40000316:	89 44 24 08          	mov    %eax,0x8(%esp)
4000031a:	8d 44 24 10          	lea    0x10(%esp),%eax
4000031e:	89 44 24 04          	mov    %eax,0x4(%esp)
40000322:	e8 89 01 00 00       	call   400004b0 <vprintfmt>

    b.buf[b.idx] = 0;
40000327:	8b 4c 24 10          	mov    0x10(%esp),%ecx
4000032b:	31 c0                	xor    %eax,%eax
4000032d:	c6 44 0c 18 00       	movb   $0x0,0x18(%esp,%ecx,1)
40000332:	cd 30                	int    $0x30
    puts(b.buf, b.idx);

    return b.cnt;
}
40000334:	8b 44 24 14          	mov    0x14(%esp),%eax
40000338:	8b 9c 24 18 02 00 00 	mov    0x218(%esp),%ebx
4000033f:	81 c4 1c 02 00 00    	add    $0x21c,%esp
40000345:	c3                   	ret
40000346:	66 90                	xchg   %ax,%ax
40000348:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000034f:	00 

40000350 <printf>:

int printf(const char *fmt, ...)
{
40000350:	83 ec 08             	sub    $0x8,%esp
    va_list ap;
    int cnt;

    va_start(ap, fmt);
    cnt = vcprintf(fmt, ap);
40000353:	8d 44 24 10          	lea    0x10(%esp),%eax
40000357:	89 44 24 04          	mov    %eax,0x4(%esp)
4000035b:	8b 44 24 0c          	mov    0xc(%esp),%eax
4000035f:	89 04 24             	mov    %eax,(%esp)
40000362:	e8 79 ff ff ff       	call   400002e0 <vcprintf>
    va_end(ap);

    return cnt;
}
40000367:	83 c4 08             	add    $0x8,%esp
4000036a:	c3                   	ret
4000036b:	66 90                	xchg   %ax,%ax
4000036d:	66 90                	xchg   %ax,%ax
4000036f:	66 90                	xchg   %ax,%ax
40000371:	66 90                	xchg   %ax,%ax
40000373:	66 90                	xchg   %ax,%ax
40000375:	66 90                	xchg   %ax,%ax
40000377:	66 90                	xchg   %ax,%ax
40000379:	66 90                	xchg   %ax,%ax
4000037b:	66 90                	xchg   %ax,%ax
4000037d:	66 90                	xchg   %ax,%ax
4000037f:	90                   	nop

40000380 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void *), void *putdat,
         unsigned long long num, unsigned base, int width, int padc)
{
40000380:	55                   	push   %ebp
40000381:	57                   	push   %edi
40000382:	89 d7                	mov    %edx,%edi
40000384:	56                   	push   %esi
40000385:	89 c6                	mov    %eax,%esi
40000387:	53                   	push   %ebx
40000388:	83 ec 2c             	sub    $0x2c,%esp
4000038b:	8b 6c 24 50          	mov    0x50(%esp),%ebp
4000038f:	8b 44 24 40          	mov    0x40(%esp),%eax
40000393:	8b 5c 24 48          	mov    0x48(%esp),%ebx
40000397:	8b 4c 24 44          	mov    0x44(%esp),%ecx
4000039b:	89 6c 24 20          	mov    %ebp,0x20(%esp)
    // first recursively print all preceding (more significant) digits
    if (num >= base) {
4000039f:	31 ed                	xor    %ebp,%ebp
{
400003a1:	8b 54 24 4c          	mov    0x4c(%esp),%edx
    if (num >= base) {
400003a5:	89 6c 24 18          	mov    %ebp,0x18(%esp)
{
400003a9:	89 44 24 1c          	mov    %eax,0x1c(%esp)
    if (num >= base) {
400003ad:	39 d8                	cmp    %ebx,%eax
400003af:	89 5c 24 14          	mov    %ebx,0x14(%esp)
400003b3:	89 c8                	mov    %ecx,%eax
400003b5:	1b 44 24 18          	sbb    0x18(%esp),%eax
        printnum(putch, putdat, num / base, base, width - 1, padc);
    } else {
        // print any needed pad characters before first digit
        while (--width > 0)
400003b9:	8d 6a ff             	lea    -0x1(%edx),%ebp
    if (num >= base) {
400003bc:	73 62                	jae    40000420 <printnum+0xa0>
        while (--width > 0)
400003be:	4a                   	dec    %edx
400003bf:	7e 1f                	jle    400003e0 <printnum+0x60>
400003c1:	89 eb                	mov    %ebp,%ebx
400003c3:	8b 6c 24 20          	mov    0x20(%esp),%ebp
400003c7:	89 4c 24 20          	mov    %ecx,0x20(%esp)
400003cb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
            putch(padc, putdat);
400003d0:	89 7c 24 04          	mov    %edi,0x4(%esp)
400003d4:	89 2c 24             	mov    %ebp,(%esp)
400003d7:	ff d6                	call   *%esi
        while (--width > 0)
400003d9:	4b                   	dec    %ebx
400003da:	75 f4                	jne    400003d0 <printnum+0x50>
400003dc:	8b 4c 24 20          	mov    0x20(%esp),%ecx
    }

    // then print this (the least significant) digit
    putch("0123456789abcdef"[num % base], putdat);
400003e0:	89 4c 24 04          	mov    %ecx,0x4(%esp)
400003e4:	8b 44 24 14          	mov    0x14(%esp),%eax
400003e8:	89 7c 24 44          	mov    %edi,0x44(%esp)
400003ec:	8b 54 24 18          	mov    0x18(%esp),%edx
400003f0:	89 44 24 08          	mov    %eax,0x8(%esp)
400003f4:	8b 44 24 1c          	mov    0x1c(%esp),%eax
400003f8:	89 54 24 0c          	mov    %edx,0xc(%esp)
400003fc:	89 04 24             	mov    %eax,(%esp)
400003ff:	e8 7c 0d 00 00       	call   40001180 <__umoddi3>
40000404:	0f be 80 ec 12 00 40 	movsbl 0x400012ec(%eax),%eax
4000040b:	89 44 24 40          	mov    %eax,0x40(%esp)
}
4000040f:	83 c4 2c             	add    $0x2c,%esp
    putch("0123456789abcdef"[num % base], putdat);
40000412:	89 f0                	mov    %esi,%eax
}
40000414:	5b                   	pop    %ebx
40000415:	5e                   	pop    %esi
40000416:	5f                   	pop    %edi
40000417:	5d                   	pop    %ebp
    putch("0123456789abcdef"[num % base], putdat);
40000418:	ff e0                	jmp    *%eax
4000041a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        printnum(putch, putdat, num / base, base, width - 1, padc);
40000420:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
40000424:	8b 44 24 20          	mov    0x20(%esp),%eax
40000428:	89 5c 24 08          	mov    %ebx,0x8(%esp)
4000042c:	8b 54 24 0c          	mov    0xc(%esp),%edx
40000430:	89 4c 24 04          	mov    %ecx,0x4(%esp)
40000434:	89 4c 24 28          	mov    %ecx,0x28(%esp)
40000438:	89 44 24 10          	mov    %eax,0x10(%esp)
4000043c:	8b 44 24 08          	mov    0x8(%esp),%eax
40000440:	89 54 24 24          	mov    %edx,0x24(%esp)
40000444:	8b 54 24 18          	mov    0x18(%esp),%edx
40000448:	89 44 24 20          	mov    %eax,0x20(%esp)
4000044c:	8b 44 24 14          	mov    0x14(%esp),%eax
40000450:	89 54 24 0c          	mov    %edx,0xc(%esp)
40000454:	8b 54 24 1c          	mov    0x1c(%esp),%edx
40000458:	89 44 24 08          	mov    %eax,0x8(%esp)
4000045c:	89 14 24             	mov    %edx,(%esp)
4000045f:	e8 fc 0b 00 00       	call   40001060 <__udivdi3>
40000464:	8b 4c 24 20          	mov    0x20(%esp),%ecx
40000468:	8b 5c 24 24          	mov    0x24(%esp),%ebx
4000046c:	89 4c 24 08          	mov    %ecx,0x8(%esp)
40000470:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
40000474:	89 04 24             	mov    %eax,(%esp)
40000477:	89 f0                	mov    %esi,%eax
40000479:	89 54 24 04          	mov    %edx,0x4(%esp)
4000047d:	89 fa                	mov    %edi,%edx
4000047f:	e8 fc fe ff ff       	call   40000380 <printnum>
40000484:	8b 4c 24 28          	mov    0x28(%esp),%ecx
40000488:	e9 53 ff ff ff       	jmp    400003e0 <printnum+0x60>
4000048d:	8d 76 00             	lea    0x0(%esi),%esi

40000490 <sprintputch>:
    char *ebuf;
    int cnt;
};

static void sprintputch(int ch, struct sprintbuf *b)
{
40000490:	8b 44 24 08          	mov    0x8(%esp),%eax
    b->cnt++;
    if (b->buf < b->ebuf)
40000494:	8b 10                	mov    (%eax),%edx
    b->cnt++;
40000496:	ff 40 08             	incl   0x8(%eax)
    if (b->buf < b->ebuf)
40000499:	3b 50 04             	cmp    0x4(%eax),%edx
4000049c:	73 0c                	jae    400004aa <sprintputch+0x1a>
        *b->buf++ = ch;
4000049e:	8d 4a 01             	lea    0x1(%edx),%ecx
400004a1:	89 08                	mov    %ecx,(%eax)
400004a3:	0f b6 44 24 04       	movzbl 0x4(%esp),%eax
400004a8:	88 02                	mov    %al,(%edx)
}
400004aa:	c3                   	ret
400004ab:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

400004b0 <vprintfmt>:
{
400004b0:	55                   	push   %ebp
400004b1:	57                   	push   %edi
400004b2:	56                   	push   %esi
400004b3:	53                   	push   %ebx
400004b4:	83 ec 30             	sub    $0x30,%esp
400004b7:	8b 74 24 44          	mov    0x44(%esp),%esi
400004bb:	8b 7c 24 48          	mov    0x48(%esp),%edi
400004bf:	8b 6c 24 4c          	mov    0x4c(%esp),%ebp
        while ((ch = *(unsigned char *) fmt++) != '%') {
400004c3:	0f b6 45 00          	movzbl 0x0(%ebp),%eax
400004c7:	8d 5d 01             	lea    0x1(%ebp),%ebx
400004ca:	83 f8 25             	cmp    $0x25,%eax
400004cd:	75 1c                	jne    400004eb <vprintfmt+0x3b>
400004cf:	eb 2f                	jmp    40000500 <vprintfmt+0x50>
400004d1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
            putch(ch, putdat);
400004d8:	89 04 24             	mov    %eax,(%esp)
        while ((ch = *(unsigned char *) fmt++) != '%') {
400004db:	43                   	inc    %ebx
            putch(ch, putdat);
400004dc:	89 7c 24 04          	mov    %edi,0x4(%esp)
400004e0:	ff d6                	call   *%esi
        while ((ch = *(unsigned char *) fmt++) != '%') {
400004e2:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
400004e6:	83 f8 25             	cmp    $0x25,%eax
400004e9:	74 15                	je     40000500 <vprintfmt+0x50>
            if (ch == '\0')
400004eb:	85 c0                	test   %eax,%eax
400004ed:	75 e9                	jne    400004d8 <vprintfmt+0x28>
}
400004ef:	83 c4 30             	add    $0x30,%esp
400004f2:	5b                   	pop    %ebx
400004f3:	5e                   	pop    %esi
400004f4:	5f                   	pop    %edi
400004f5:	5d                   	pop    %ebp
400004f6:	c3                   	ret
400004f7:	90                   	nop
400004f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
400004ff:	00 
        padc = ' ';
40000500:	c6 44 24 24 20       	movb   $0x20,0x24(%esp)
        altflag = 0;
40000505:	31 c0                	xor    %eax,%eax
        precision = -1;
40000507:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
        altflag = 0;
4000050c:	89 44 24 18          	mov    %eax,0x18(%esp)
        width = -1;
40000510:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
40000515:	89 44 24 14          	mov    %eax,0x14(%esp)
        lflag = 0;
40000519:	31 c0                	xor    %eax,%eax
4000051b:	89 44 24 20          	mov    %eax,0x20(%esp)
        switch (ch = *(unsigned char *) fmt++) {
4000051f:	0f b6 13             	movzbl (%ebx),%edx
40000522:	8d 6b 01             	lea    0x1(%ebx),%ebp
40000525:	88 d0                	mov    %dl,%al
40000527:	2c 23                	sub    $0x23,%al
40000529:	3c 55                	cmp    $0x55,%al
4000052b:	77 23                	ja     40000550 <vprintfmt+0xa0>
4000052d:	0f b6 c0             	movzbl %al,%eax
40000530:	ff 24 85 94 13 00 40 	jmp    *0x40001394(,%eax,4)
            lflag++;
40000537:	ff 44 24 20          	incl   0x20(%esp)
        switch (ch = *(unsigned char *) fmt++) {
4000053b:	89 eb                	mov    %ebp,%ebx
4000053d:	0f b6 13             	movzbl (%ebx),%edx
40000540:	8d 6b 01             	lea    0x1(%ebx),%ebp
40000543:	88 d0                	mov    %dl,%al
40000545:	2c 23                	sub    $0x23,%al
40000547:	3c 55                	cmp    $0x55,%al
40000549:	76 e2                	jbe    4000052d <vprintfmt+0x7d>
4000054b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
            putch('%', putdat);
40000550:	89 7c 24 04          	mov    %edi,0x4(%esp)
            for (fmt--; fmt[-1] != '%'; fmt--)
40000554:	89 dd                	mov    %ebx,%ebp
            putch('%', putdat);
40000556:	c7 04 24 25 00 00 00 	movl   $0x25,(%esp)
4000055d:	ff d6                	call   *%esi
            for (fmt--; fmt[-1] != '%'; fmt--)
4000055f:	80 7b ff 25          	cmpb   $0x25,-0x1(%ebx)
40000563:	0f 84 5a ff ff ff    	je     400004c3 <vprintfmt+0x13>
40000569:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40000570:	4d                   	dec    %ebp
40000571:	80 7d ff 25          	cmpb   $0x25,-0x1(%ebp)
40000575:	75 f9                	jne    40000570 <vprintfmt+0xc0>
40000577:	e9 47 ff ff ff       	jmp    400004c3 <vprintfmt+0x13>
4000057c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
                if (ch < '0' || ch > '9')
40000580:	0f be 43 01          	movsbl 0x1(%ebx),%eax
                precision = precision * 10 + ch - '0';
40000584:	8d 4a d0             	lea    -0x30(%edx),%ecx
        switch (ch = *(unsigned char *) fmt++) {
40000587:	89 eb                	mov    %ebp,%ebx
                if (ch < '0' || ch > '9')
40000589:	8d 50 d0             	lea    -0x30(%eax),%edx
4000058c:	83 fa 09             	cmp    $0x9,%edx
4000058f:	77 22                	ja     400005b3 <vprintfmt+0x103>
40000591:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40000598:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000059f:	00 
                precision = precision * 10 + ch - '0';
400005a0:	8d 14 89             	lea    (%ecx,%ecx,4),%edx
            for (precision = 0;; ++fmt) {
400005a3:	43                   	inc    %ebx
                precision = precision * 10 + ch - '0';
400005a4:	8d 4c 50 d0          	lea    -0x30(%eax,%edx,2),%ecx
                ch = *fmt;
400005a8:	0f be 03             	movsbl (%ebx),%eax
                if (ch < '0' || ch > '9')
400005ab:	8d 50 d0             	lea    -0x30(%eax),%edx
400005ae:	83 fa 09             	cmp    $0x9,%edx
400005b1:	76 ed                	jbe    400005a0 <vprintfmt+0xf0>
            if (width < 0)
400005b3:	8b 44 24 14          	mov    0x14(%esp),%eax
400005b7:	85 c0                	test   %eax,%eax
                width = precision, precision = -1;
400005b9:	0f 48 c1             	cmovs  %ecx,%eax
400005bc:	89 44 24 14          	mov    %eax,0x14(%esp)
400005c0:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
400005c5:	0f 48 c8             	cmovs  %eax,%ecx
400005c8:	e9 52 ff ff ff       	jmp    4000051f <vprintfmt+0x6f>
    if (lflag >= 2)
400005cd:	83 7c 24 20 01       	cmpl   $0x1,0x20(%esp)
        return va_arg(*ap, long long);
400005d2:	8b 44 24 50          	mov    0x50(%esp),%eax
    if (lflag >= 2)
400005d6:	0f 8f 85 02 00 00    	jg     40000861 <vprintfmt+0x3b1>
        return va_arg(*ap, long);
400005dc:	8b 4c 24 50          	mov    0x50(%esp),%ecx
400005e0:	8b 00                	mov    (%eax),%eax
400005e2:	83 c1 04             	add    $0x4,%ecx
400005e5:	89 4c 24 50          	mov    %ecx,0x50(%esp)
400005e9:	99                   	cltd
            num = getint(&ap, lflag);
400005ea:	89 d1                	mov    %edx,%ecx
            if ((long long) num < 0) {
400005ec:	bb 0a 00 00 00       	mov    $0xa,%ebx
400005f1:	85 c9                	test   %ecx,%ecx
            num = getint(&ap, lflag);
400005f3:	89 c2                	mov    %eax,%edx
            if ((long long) num < 0) {
400005f5:	79 29                	jns    40000620 <vprintfmt+0x170>
                putch('-', putdat);
400005f7:	89 7c 24 04          	mov    %edi,0x4(%esp)
400005fb:	c7 04 24 2d 00 00 00 	movl   $0x2d,(%esp)
40000602:	89 4c 24 1c          	mov    %ecx,0x1c(%esp)
40000606:	89 44 24 18          	mov    %eax,0x18(%esp)
4000060a:	ff d6                	call   *%esi
                num = -(long long) num;
4000060c:	8b 54 24 18          	mov    0x18(%esp),%edx
40000610:	31 c9                	xor    %ecx,%ecx
40000612:	f7 da                	neg    %edx
40000614:	1b 4c 24 1c          	sbb    0x1c(%esp),%ecx
40000618:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000061f:	00 
            printnum(putch, putdat, num, base, width, padc);
40000620:	89 14 24             	mov    %edx,(%esp)
40000623:	0f be 44 24 24       	movsbl 0x24(%esp),%eax
40000628:	89 fa                	mov    %edi,%edx
4000062a:	89 5c 24 08          	mov    %ebx,0x8(%esp)
4000062e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
40000632:	89 44 24 10          	mov    %eax,0x10(%esp)
40000636:	8b 44 24 14          	mov    0x14(%esp),%eax
4000063a:	89 44 24 0c          	mov    %eax,0xc(%esp)
4000063e:	89 f0                	mov    %esi,%eax
40000640:	e8 3b fd ff ff       	call   40000380 <printnum>
            break;
40000645:	e9 79 fe ff ff       	jmp    400004c3 <vprintfmt+0x13>
            altflag = 1;
4000064a:	b8 01 00 00 00       	mov    $0x1,%eax
        switch (ch = *(unsigned char *) fmt++) {
4000064f:	89 eb                	mov    %ebp,%ebx
            altflag = 1;
40000651:	89 44 24 18          	mov    %eax,0x18(%esp)
            goto reswitch;
40000655:	e9 c5 fe ff ff       	jmp    4000051f <vprintfmt+0x6f>
            putch(ch, putdat);
4000065a:	89 7c 24 04          	mov    %edi,0x4(%esp)
4000065e:	c7 04 24 25 00 00 00 	movl   $0x25,(%esp)
40000665:	ff d6                	call   *%esi
            break;
40000667:	e9 57 fe ff ff       	jmp    400004c3 <vprintfmt+0x13>
            precision = va_arg(ap, int);
4000066c:	8b 44 24 50          	mov    0x50(%esp),%eax
        switch (ch = *(unsigned char *) fmt++) {
40000670:	89 eb                	mov    %ebp,%ebx
            precision = va_arg(ap, int);
40000672:	8b 08                	mov    (%eax),%ecx
40000674:	83 c0 04             	add    $0x4,%eax
40000677:	89 44 24 50          	mov    %eax,0x50(%esp)
            goto process_precision;
4000067b:	e9 33 ff ff ff       	jmp    400005b3 <vprintfmt+0x103>
            if (width < 0)
40000680:	8b 54 24 14          	mov    0x14(%esp),%edx
40000684:	31 c0                	xor    %eax,%eax
        switch (ch = *(unsigned char *) fmt++) {
40000686:	89 eb                	mov    %ebp,%ebx
            if (width < 0)
40000688:	85 d2                	test   %edx,%edx
4000068a:	0f 49 c2             	cmovns %edx,%eax
4000068d:	89 44 24 14          	mov    %eax,0x14(%esp)
            goto reswitch;
40000691:	e9 89 fe ff ff       	jmp    4000051f <vprintfmt+0x6f>
            if ((p = va_arg(ap, char *)) == NULL)
40000696:	8b 44 24 50          	mov    0x50(%esp),%eax
4000069a:	83 c0 04             	add    $0x4,%eax
4000069d:	89 44 24 28          	mov    %eax,0x28(%esp)
400006a1:	8b 44 24 50          	mov    0x50(%esp),%eax
400006a5:	8b 18                	mov    (%eax),%ebx
            if (width > 0 && padc != '-')
400006a7:	8b 44 24 14          	mov    0x14(%esp),%eax
            if ((p = va_arg(ap, char *)) == NULL)
400006ab:	89 5c 24 20          	mov    %ebx,0x20(%esp)
            if (width > 0 && padc != '-')
400006af:	85 c0                	test   %eax,%eax
400006b1:	0f 9f c2             	setg   %dl
400006b4:	80 7c 24 24 2d       	cmpb   $0x2d,0x24(%esp)
400006b9:	0f 95 c0             	setne  %al
400006bc:	20 c2                	and    %al,%dl
            if ((p = va_arg(ap, char *)) == NULL)
400006be:	85 db                	test   %ebx,%ebx
400006c0:	0f 84 dc 01 00 00    	je     400008a2 <vprintfmt+0x3f2>
            if (width > 0 && padc != '-')
400006c6:	84 d2                	test   %dl,%dl
400006c8:	0f 85 ef 01 00 00    	jne    400008bd <vprintfmt+0x40d>
                 (ch = *p++) != '\0' && (precision < 0
400006ce:	8b 44 24 20          	mov    0x20(%esp),%eax
400006d2:	0f be 10             	movsbl (%eax),%edx
400006d5:	85 d2                	test   %edx,%edx
400006d7:	89 d0                	mov    %edx,%eax
400006d9:	0f 84 3b 01 00 00    	je     4000081a <vprintfmt+0x36a>
400006df:	89 6c 24 4c          	mov    %ebp,0x4c(%esp)
400006e3:	8b 5c 24 20          	mov    0x20(%esp),%ebx
400006e7:	89 cd                	mov    %ecx,%ebp
400006e9:	43                   	inc    %ebx
400006ea:	eb 20                	jmp    4000070c <vprintfmt+0x25c>
400006ec:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
                    putch(ch, putdat);
400006f0:	89 14 24             	mov    %edx,(%esp)
                 (ch = *p++) != '\0' && (precision < 0
400006f3:	43                   	inc    %ebx
                    putch(ch, putdat);
400006f4:	89 7c 24 04          	mov    %edi,0x4(%esp)
400006f8:	ff d6                	call   *%esi
                 (ch = *p++) != '\0' && (precision < 0
400006fa:	0f be 53 ff          	movsbl -0x1(%ebx),%edx
                                         || --precision >= 0); width--)
400006fe:	ff 4c 24 14          	decl   0x14(%esp)
                 (ch = *p++) != '\0' && (precision < 0
40000702:	85 d2                	test   %edx,%edx
40000704:	89 d0                	mov    %edx,%eax
40000706:	0f 84 0a 01 00 00    	je     40000816 <vprintfmt+0x366>
4000070c:	85 ed                	test   %ebp,%ebp
4000070e:	78 09                	js     40000719 <vprintfmt+0x269>
                                         || --precision >= 0); width--)
40000710:	83 ed 01             	sub    $0x1,%ebp
40000713:	0f 82 fd 00 00 00    	jb     40000816 <vprintfmt+0x366>
                if (altflag && (ch < ' ' || ch > '~'))
40000719:	8b 4c 24 18          	mov    0x18(%esp),%ecx
4000071d:	85 c9                	test   %ecx,%ecx
4000071f:	74 cf                	je     400006f0 <vprintfmt+0x240>
40000721:	0f be c8             	movsbl %al,%ecx
40000724:	83 e9 20             	sub    $0x20,%ecx
40000727:	83 f9 5e             	cmp    $0x5e,%ecx
4000072a:	76 c4                	jbe    400006f0 <vprintfmt+0x240>
                    putch('?', putdat);
4000072c:	89 7c 24 04          	mov    %edi,0x4(%esp)
                 (ch = *p++) != '\0' && (precision < 0
40000730:	43                   	inc    %ebx
                    putch('?', putdat);
40000731:	c7 04 24 3f 00 00 00 	movl   $0x3f,(%esp)
40000738:	ff d6                	call   *%esi
                 (ch = *p++) != '\0' && (precision < 0
4000073a:	0f be 4b ff          	movsbl -0x1(%ebx),%ecx
                                         || --precision >= 0); width--)
4000073e:	ff 4c 24 14          	decl   0x14(%esp)
                 (ch = *p++) != '\0' && (precision < 0
40000742:	85 c9                	test   %ecx,%ecx
40000744:	89 c8                	mov    %ecx,%eax
40000746:	89 ca                	mov    %ecx,%edx
40000748:	0f 84 c8 00 00 00    	je     40000816 <vprintfmt+0x366>
4000074e:	85 ed                	test   %ebp,%ebp
40000750:	79 be                	jns    40000710 <vprintfmt+0x260>
40000752:	eb d0                	jmp    40000724 <vprintfmt+0x274>
        return va_arg(*ap, unsigned long long);
40000754:	8b 44 24 50          	mov    0x50(%esp),%eax
    if (lflag >= 2)
40000758:	83 7c 24 20 01       	cmpl   $0x1,0x20(%esp)
        return va_arg(*ap, unsigned long long);
4000075d:	8b 10                	mov    (%eax),%edx
    if (lflag >= 2)
4000075f:	0f 8f 11 01 00 00    	jg     40000876 <vprintfmt+0x3c6>
        return va_arg(*ap, unsigned long);
40000765:	83 c0 04             	add    $0x4,%eax
40000768:	31 c9                	xor    %ecx,%ecx
4000076a:	89 44 24 50          	mov    %eax,0x50(%esp)
4000076e:	bb 0a 00 00 00       	mov    $0xa,%ebx
40000773:	e9 a8 fe ff ff       	jmp    40000620 <vprintfmt+0x170>
            putch(va_arg(ap, int), putdat);
40000778:	89 7c 24 04          	mov    %edi,0x4(%esp)
4000077c:	8b 44 24 50          	mov    0x50(%esp),%eax
40000780:	8b 00                	mov    (%eax),%eax
40000782:	89 04 24             	mov    %eax,(%esp)
40000785:	ff d6                	call   *%esi
40000787:	8b 44 24 50          	mov    0x50(%esp),%eax
4000078b:	83 c0 04             	add    $0x4,%eax
4000078e:	89 44 24 50          	mov    %eax,0x50(%esp)
            break;
40000792:	e9 2c fd ff ff       	jmp    400004c3 <vprintfmt+0x13>
            putch('X', putdat);
40000797:	89 7c 24 04          	mov    %edi,0x4(%esp)
4000079b:	c7 04 24 58 00 00 00 	movl   $0x58,(%esp)
400007a2:	ff d6                	call   *%esi
            putch('X', putdat);
400007a4:	89 7c 24 04          	mov    %edi,0x4(%esp)
400007a8:	c7 04 24 58 00 00 00 	movl   $0x58,(%esp)
400007af:	ff d6                	call   *%esi
            putch('X', putdat);
400007b1:	89 7c 24 04          	mov    %edi,0x4(%esp)
400007b5:	c7 04 24 58 00 00 00 	movl   $0x58,(%esp)
400007bc:	ff d6                	call   *%esi
            break;
400007be:	e9 00 fd ff ff       	jmp    400004c3 <vprintfmt+0x13>
            putch('0', putdat);
400007c3:	89 7c 24 04          	mov    %edi,0x4(%esp)
            goto number;
400007c7:	bb 10 00 00 00       	mov    $0x10,%ebx
            putch('0', putdat);
400007cc:	c7 04 24 30 00 00 00 	movl   $0x30,(%esp)
400007d3:	ff d6                	call   *%esi
            putch('x', putdat);
400007d5:	89 7c 24 04          	mov    %edi,0x4(%esp)
400007d9:	c7 04 24 78 00 00 00 	movl   $0x78,(%esp)
400007e0:	ff d6                	call   *%esi
            num = (unsigned long long)
400007e2:	8b 44 24 50          	mov    0x50(%esp),%eax
400007e6:	31 c9                	xor    %ecx,%ecx
400007e8:	8b 10                	mov    (%eax),%edx
                (uintptr_t) va_arg(ap, void *);
400007ea:	83 c0 04             	add    $0x4,%eax
400007ed:	89 44 24 50          	mov    %eax,0x50(%esp)
            goto number;
400007f1:	e9 2a fe ff ff       	jmp    40000620 <vprintfmt+0x170>
        return va_arg(*ap, unsigned long long);
400007f6:	8b 44 24 50          	mov    0x50(%esp),%eax
    if (lflag >= 2)
400007fa:	83 7c 24 20 01       	cmpl   $0x1,0x20(%esp)
        return va_arg(*ap, unsigned long long);
400007ff:	8b 10                	mov    (%eax),%edx
    if (lflag >= 2)
40000801:	7f 4a                	jg     4000084d <vprintfmt+0x39d>
        return va_arg(*ap, unsigned long);
40000803:	83 c0 04             	add    $0x4,%eax
40000806:	31 c9                	xor    %ecx,%ecx
40000808:	89 44 24 50          	mov    %eax,0x50(%esp)
4000080c:	bb 10 00 00 00       	mov    $0x10,%ebx
40000811:	e9 0a fe ff ff       	jmp    40000620 <vprintfmt+0x170>
40000816:	8b 6c 24 4c          	mov    0x4c(%esp),%ebp
            for (; width > 0; width--)
4000081a:	8b 5c 24 14          	mov    0x14(%esp),%ebx
4000081e:	85 db                	test   %ebx,%ebx
40000820:	7e 1e                	jle    40000840 <vprintfmt+0x390>
40000822:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
40000828:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000082f:	00 
                putch(' ', putdat);
40000830:	89 7c 24 04          	mov    %edi,0x4(%esp)
40000834:	c7 04 24 20 00 00 00 	movl   $0x20,(%esp)
4000083b:	ff d6                	call   *%esi
            for (; width > 0; width--)
4000083d:	4b                   	dec    %ebx
4000083e:	75 f0                	jne    40000830 <vprintfmt+0x380>
            if ((p = va_arg(ap, char *)) == NULL)
40000840:	8b 44 24 28          	mov    0x28(%esp),%eax
40000844:	89 44 24 50          	mov    %eax,0x50(%esp)
40000848:	e9 76 fc ff ff       	jmp    400004c3 <vprintfmt+0x13>
        return va_arg(*ap, unsigned long long);
4000084d:	8b 48 04             	mov    0x4(%eax),%ecx
40000850:	83 c0 08             	add    $0x8,%eax
40000853:	bb 10 00 00 00       	mov    $0x10,%ebx
40000858:	89 44 24 50          	mov    %eax,0x50(%esp)
4000085c:	e9 bf fd ff ff       	jmp    40000620 <vprintfmt+0x170>
        return va_arg(*ap, long long);
40000861:	8b 4c 24 50          	mov    0x50(%esp),%ecx
40000865:	8b 50 04             	mov    0x4(%eax),%edx
40000868:	8b 00                	mov    (%eax),%eax
4000086a:	83 c1 08             	add    $0x8,%ecx
4000086d:	89 4c 24 50          	mov    %ecx,0x50(%esp)
40000871:	e9 74 fd ff ff       	jmp    400005ea <vprintfmt+0x13a>
        return va_arg(*ap, unsigned long long);
40000876:	8b 48 04             	mov    0x4(%eax),%ecx
40000879:	83 c0 08             	add    $0x8,%eax
4000087c:	bb 0a 00 00 00       	mov    $0xa,%ebx
40000881:	89 44 24 50          	mov    %eax,0x50(%esp)
40000885:	e9 96 fd ff ff       	jmp    40000620 <vprintfmt+0x170>
        switch (ch = *(unsigned char *) fmt++) {
4000088a:	c6 44 24 24 30       	movb   $0x30,0x24(%esp)
4000088f:	89 eb                	mov    %ebp,%ebx
40000891:	e9 89 fc ff ff       	jmp    4000051f <vprintfmt+0x6f>
            padc = '-';
40000896:	c6 44 24 24 2d       	movb   $0x2d,0x24(%esp)
        switch (ch = *(unsigned char *) fmt++) {
4000089b:	89 eb                	mov    %ebp,%ebx
4000089d:	e9 7d fc ff ff       	jmp    4000051f <vprintfmt+0x6f>
            if (width > 0 && padc != '-')
400008a2:	84 d2                	test   %dl,%dl
400008a4:	75 76                	jne    4000091c <vprintfmt+0x46c>
400008a6:	89 6c 24 4c          	mov    %ebp,0x4c(%esp)
                 (ch = *p++) != '\0' && (precision < 0
400008aa:	bb fe 12 00 40       	mov    $0x400012fe,%ebx
400008af:	b0 28                	mov    $0x28,%al
400008b1:	ba 28 00 00 00       	mov    $0x28,%edx
400008b6:	89 cd                	mov    %ecx,%ebp
400008b8:	e9 4f fe ff ff       	jmp    4000070c <vprintfmt+0x25c>
                for (width -= strnlen(p, precision); width > 0; width--)
400008bd:	89 4c 24 04          	mov    %ecx,0x4(%esp)
400008c1:	89 1c 24             	mov    %ebx,(%esp)
400008c4:	89 4c 24 2c          	mov    %ecx,0x2c(%esp)
400008c8:	e8 e3 02 00 00       	call   40000bb0 <strnlen>
400008cd:	8b 4c 24 2c          	mov    0x2c(%esp),%ecx
400008d1:	29 44 24 14          	sub    %eax,0x14(%esp)
400008d5:	8b 5c 24 14          	mov    0x14(%esp),%ebx
400008d9:	85 db                	test   %ebx,%ebx
400008db:	7e 29                	jle    40000906 <vprintfmt+0x456>
                    putch(padc, putdat);
400008dd:	89 6c 24 4c          	mov    %ebp,0x4c(%esp)
400008e1:	8b 6c 24 14          	mov    0x14(%esp),%ebp
400008e5:	0f be 5c 24 24       	movsbl 0x24(%esp),%ebx
400008ea:	89 4c 24 24          	mov    %ecx,0x24(%esp)
400008ee:	89 7c 24 04          	mov    %edi,0x4(%esp)
400008f2:	89 1c 24             	mov    %ebx,(%esp)
400008f5:	ff d6                	call   *%esi
                for (width -= strnlen(p, precision); width > 0; width--)
400008f7:	4d                   	dec    %ebp
400008f8:	75 f4                	jne    400008ee <vprintfmt+0x43e>
400008fa:	89 6c 24 14          	mov    %ebp,0x14(%esp)
400008fe:	8b 4c 24 24          	mov    0x24(%esp),%ecx
40000902:	8b 6c 24 4c          	mov    0x4c(%esp),%ebp
                 (ch = *p++) != '\0' && (precision < 0
40000906:	8b 44 24 20          	mov    0x20(%esp),%eax
4000090a:	0f be 10             	movsbl (%eax),%edx
4000090d:	85 d2                	test   %edx,%edx
4000090f:	89 d0                	mov    %edx,%eax
40000911:	0f 85 c8 fd ff ff    	jne    400006df <vprintfmt+0x22f>
40000917:	e9 24 ff ff ff       	jmp    40000840 <vprintfmt+0x390>
                for (width -= strnlen(p, precision); width > 0; width--)
4000091c:	89 4c 24 04          	mov    %ecx,0x4(%esp)
40000920:	c7 04 24 fd 12 00 40 	movl   $0x400012fd,(%esp)
40000927:	89 4c 24 2c          	mov    %ecx,0x2c(%esp)
4000092b:	e8 80 02 00 00       	call   40000bb0 <strnlen>
                p = "(null)";
40000930:	ba fd 12 00 40       	mov    $0x400012fd,%edx
                for (width -= strnlen(p, precision); width > 0; width--)
40000935:	8b 4c 24 2c          	mov    0x2c(%esp),%ecx
                p = "(null)";
40000939:	89 54 24 20          	mov    %edx,0x20(%esp)
                for (width -= strnlen(p, precision); width > 0; width--)
4000093d:	29 44 24 14          	sub    %eax,0x14(%esp)
40000941:	8b 44 24 14          	mov    0x14(%esp),%eax
40000945:	85 c0                	test   %eax,%eax
40000947:	7f 94                	jg     400008dd <vprintfmt+0x42d>
                 (ch = *p++) != '\0' && (precision < 0
40000949:	ba 28 00 00 00       	mov    $0x28,%edx
4000094e:	b0 28                	mov    $0x28,%al
40000950:	e9 8a fd ff ff       	jmp    400006df <vprintfmt+0x22f>
40000955:	8d 76 00             	lea    0x0(%esi),%esi
40000958:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000095f:	00 

40000960 <printfmt>:
{
40000960:	83 ec 10             	sub    $0x10,%esp
    vprintfmt(putch, putdat, fmt, ap);
40000963:	8d 44 24 20          	lea    0x20(%esp),%eax
40000967:	89 44 24 0c          	mov    %eax,0xc(%esp)
4000096b:	8b 44 24 1c          	mov    0x1c(%esp),%eax
4000096f:	89 44 24 08          	mov    %eax,0x8(%esp)
40000973:	8b 44 24 18          	mov    0x18(%esp),%eax
40000977:	89 44 24 04          	mov    %eax,0x4(%esp)
4000097b:	8b 44 24 14          	mov    0x14(%esp),%eax
4000097f:	89 04 24             	mov    %eax,(%esp)
40000982:	e8 29 fb ff ff       	call   400004b0 <vprintfmt>
}
40000987:	83 c4 10             	add    $0x10,%esp
4000098a:	c3                   	ret
4000098b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

40000990 <vsprintf>:

int vsprintf(char *buf, const char *fmt, va_list ap)
{
40000990:	83 ec 1c             	sub    $0x1c,%esp
    struct sprintbuf b = { buf, (char *) (intptr_t) ~ 0, 0 };
40000993:	31 d2                	xor    %edx,%edx

    // print the string to the buffer
    vprintfmt((void *) sprintputch, &b, fmt, ap);
40000995:	c7 04 24 90 04 00 40 	movl   $0x40000490,(%esp)
    struct sprintbuf b = { buf, (char *) (intptr_t) ~ 0, 0 };
4000099c:	8b 44 24 20          	mov    0x20(%esp),%eax
400009a0:	89 54 24 18          	mov    %edx,0x18(%esp)
400009a4:	89 44 24 10          	mov    %eax,0x10(%esp)
400009a8:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
400009ad:	89 44 24 14          	mov    %eax,0x14(%esp)
    vprintfmt((void *) sprintputch, &b, fmt, ap);
400009b1:	8b 44 24 28          	mov    0x28(%esp),%eax
400009b5:	89 44 24 0c          	mov    %eax,0xc(%esp)
400009b9:	8b 44 24 24          	mov    0x24(%esp),%eax
400009bd:	89 44 24 08          	mov    %eax,0x8(%esp)
400009c1:	8d 44 24 10          	lea    0x10(%esp),%eax
400009c5:	89 44 24 04          	mov    %eax,0x4(%esp)
400009c9:	e8 e2 fa ff ff       	call   400004b0 <vprintfmt>

    // null terminate the buffer
    *b.buf = '\0';
400009ce:	8b 44 24 10          	mov    0x10(%esp),%eax
400009d2:	c6 00 00             	movb   $0x0,(%eax)

    return b.cnt;
}
400009d5:	8b 44 24 18          	mov    0x18(%esp),%eax
400009d9:	83 c4 1c             	add    $0x1c,%esp
400009dc:	c3                   	ret
400009dd:	8d 76 00             	lea    0x0(%esi),%esi

400009e0 <sprintf>:

int sprintf(char *buf, const char *fmt, ...)
{
400009e0:	83 ec 1c             	sub    $0x1c,%esp
    struct sprintbuf b = { buf, (char *) (intptr_t) ~ 0, 0 };
400009e3:	31 d2                	xor    %edx,%edx
    vprintfmt((void *) sprintputch, &b, fmt, ap);
400009e5:	c7 04 24 90 04 00 40 	movl   $0x40000490,(%esp)
    struct sprintbuf b = { buf, (char *) (intptr_t) ~ 0, 0 };
400009ec:	8b 44 24 20          	mov    0x20(%esp),%eax
400009f0:	89 54 24 18          	mov    %edx,0x18(%esp)
400009f4:	89 44 24 10          	mov    %eax,0x10(%esp)
400009f8:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
400009fd:	89 44 24 14          	mov    %eax,0x14(%esp)
    vprintfmt((void *) sprintputch, &b, fmt, ap);
40000a01:	8d 44 24 28          	lea    0x28(%esp),%eax
40000a05:	89 44 24 0c          	mov    %eax,0xc(%esp)
40000a09:	8b 44 24 24          	mov    0x24(%esp),%eax
40000a0d:	89 44 24 08          	mov    %eax,0x8(%esp)
40000a11:	8d 44 24 10          	lea    0x10(%esp),%eax
40000a15:	89 44 24 04          	mov    %eax,0x4(%esp)
40000a19:	e8 92 fa ff ff       	call   400004b0 <vprintfmt>
    *b.buf = '\0';
40000a1e:	8b 44 24 10          	mov    0x10(%esp),%eax
40000a22:	c6 00 00             	movb   $0x0,(%eax)
    va_start(ap, fmt);
    rc = vsprintf(buf, fmt, ap);
    va_end(ap);

    return rc;
}
40000a25:	8b 44 24 18          	mov    0x18(%esp),%eax
40000a29:	83 c4 1c             	add    $0x1c,%esp
40000a2c:	c3                   	ret
40000a2d:	8d 76 00             	lea    0x0(%esi),%esi

40000a30 <vsnprintf>:

int vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
40000a30:	83 ec 1c             	sub    $0x1c,%esp
    struct sprintbuf b = { buf, buf + n - 1, 0 };

    // print the string to the buffer
    vprintfmt((void *) sprintputch, &b, fmt, ap);
40000a33:	c7 04 24 90 04 00 40 	movl   $0x40000490,(%esp)
{
40000a3a:	8b 44 24 20          	mov    0x20(%esp),%eax
    struct sprintbuf b = { buf, buf + n - 1, 0 };
40000a3e:	8b 54 24 24          	mov    0x24(%esp),%edx
40000a42:	89 44 24 10          	mov    %eax,0x10(%esp)
40000a46:	8d 44 10 ff          	lea    -0x1(%eax,%edx,1),%eax
40000a4a:	89 44 24 14          	mov    %eax,0x14(%esp)
40000a4e:	31 c0                	xor    %eax,%eax
40000a50:	89 44 24 18          	mov    %eax,0x18(%esp)
    vprintfmt((void *) sprintputch, &b, fmt, ap);
40000a54:	8b 44 24 2c          	mov    0x2c(%esp),%eax
40000a58:	89 44 24 0c          	mov    %eax,0xc(%esp)
40000a5c:	8b 44 24 28          	mov    0x28(%esp),%eax
40000a60:	89 44 24 08          	mov    %eax,0x8(%esp)
40000a64:	8d 44 24 10          	lea    0x10(%esp),%eax
40000a68:	89 44 24 04          	mov    %eax,0x4(%esp)
40000a6c:	e8 3f fa ff ff       	call   400004b0 <vprintfmt>

    // null terminate the buffer
    *b.buf = '\0';
40000a71:	8b 44 24 10          	mov    0x10(%esp),%eax
40000a75:	c6 00 00             	movb   $0x0,(%eax)

    return b.cnt;
}
40000a78:	8b 44 24 18          	mov    0x18(%esp),%eax
40000a7c:	83 c4 1c             	add    $0x1c,%esp
40000a7f:	c3                   	ret

40000a80 <snprintf>:

int snprintf(char *buf, int n, const char *fmt, ...)
{
40000a80:	83 ec 1c             	sub    $0x1c,%esp
    vprintfmt((void *) sprintputch, &b, fmt, ap);
40000a83:	c7 04 24 90 04 00 40 	movl   $0x40000490,(%esp)
{
40000a8a:	8b 44 24 20          	mov    0x20(%esp),%eax
    struct sprintbuf b = { buf, buf + n - 1, 0 };
40000a8e:	8b 54 24 24          	mov    0x24(%esp),%edx
40000a92:	89 44 24 10          	mov    %eax,0x10(%esp)
40000a96:	8d 44 10 ff          	lea    -0x1(%eax,%edx,1),%eax
40000a9a:	89 44 24 14          	mov    %eax,0x14(%esp)
40000a9e:	31 c0                	xor    %eax,%eax
40000aa0:	89 44 24 18          	mov    %eax,0x18(%esp)
    vprintfmt((void *) sprintputch, &b, fmt, ap);
40000aa4:	8d 44 24 2c          	lea    0x2c(%esp),%eax
40000aa8:	89 44 24 0c          	mov    %eax,0xc(%esp)
40000aac:	8b 44 24 28          	mov    0x28(%esp),%eax
40000ab0:	89 44 24 08          	mov    %eax,0x8(%esp)
40000ab4:	8d 44 24 10          	lea    0x10(%esp),%eax
40000ab8:	89 44 24 04          	mov    %eax,0x4(%esp)
40000abc:	e8 ef f9 ff ff       	call   400004b0 <vprintfmt>
    *b.buf = '\0';
40000ac1:	8b 44 24 10          	mov    0x10(%esp),%eax
40000ac5:	c6 00 00             	movb   $0x0,(%eax)
    va_start(ap, fmt);
    rc = vsnprintf(buf, n, fmt, ap);
    va_end(ap);

    return rc;
}
40000ac8:	8b 44 24 18          	mov    0x18(%esp),%eax
40000acc:	83 c4 1c             	add    $0x1c,%esp
40000acf:	c3                   	ret

40000ad0 <spawn>:
#include <proc.h>
#include <syscall.h>
#include <types.h>

pid_t spawn(uintptr_t exec, unsigned int quota)
{
40000ad0:	53                   	push   %ebx
static gcc_inline pid_t sys_spawn(unsigned int elf_id, unsigned int quota)
{
    int errno;
    pid_t pid;

    asm volatile ("int %2"
40000ad1:	b8 01 00 00 00       	mov    $0x1,%eax
40000ad6:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
40000ada:	8b 5c 24 08          	mov    0x8(%esp),%ebx
40000ade:	cd 30                	int    $0x30
                    "a" (SYS_spawn),
                    "b" (elf_id),
                    "c" (quota)
                  : "cc", "memory");

    return errno ? -1 : pid;
40000ae0:	85 c0                	test   %eax,%eax
40000ae2:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
40000ae7:	0f 44 c3             	cmove  %ebx,%eax
    return sys_spawn(exec, quota);
}
40000aea:	5b                   	pop    %ebx
40000aeb:	c3                   	ret
40000aec:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

40000af0 <yield>:
}

static gcc_inline void sys_yield(void)
{
    asm volatile ("int %0"
40000af0:	b8 02 00 00 00       	mov    $0x2,%eax
40000af5:	cd 30                	int    $0x30

void yield(void)
{
    sys_yield();
}
40000af7:	c3                   	ret
40000af8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000aff:	00 

40000b00 <produce>:
    return errno ? -1 : pid;
}

static gcc_inline void sys_produce(void)
{
    asm volatile ("int %0"
40000b00:	b8 0d 00 00 00       	mov    $0xd,%eax
40000b05:	cd 30                	int    $0x30

void produce(void)
{
    sys_produce();
}
40000b07:	c3                   	ret
40000b08:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000b0f:	00 

40000b10 <consume>:
                  : "cc", "memory");
}

static gcc_inline void sys_consume(void)
{
    asm volatile ("int %0"
40000b10:	b8 0e 00 00 00       	mov    $0xe,%eax
40000b15:	cd 30                	int    $0x30

void consume(void)
{
    sys_consume();
}
40000b17:	c3                   	ret
40000b18:	66 90                	xchg   %ax,%ax
40000b1a:	66 90                	xchg   %ax,%ax
40000b1c:	66 90                	xchg   %ax,%ax
40000b1e:	66 90                	xchg   %ax,%ax

40000b20 <spinlock_init>:
    return result;
}

void spinlock_init(spinlock_t *lk)
{
    *lk = 0;
40000b20:	8b 44 24 04          	mov    0x4(%esp),%eax
40000b24:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
}
40000b2a:	c3                   	ret
40000b2b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

40000b30 <spinlock_acquire>:

void spinlock_acquire(spinlock_t *lk)
{
40000b30:	8b 54 24 04          	mov    0x4(%esp),%edx
    asm volatile ("lock; xchgl %0, %1"
40000b34:	b8 01 00 00 00       	mov    $0x1,%eax
40000b39:	f0 87 02             	lock xchg %eax,(%edx)
    while (xchg(lk, 1) != 0)
40000b3c:	85 c0                	test   %eax,%eax
40000b3e:	74 0e                	je     40000b4e <spinlock_acquire+0x1e>
        asm volatile ("pause");
40000b40:	f3 90                	pause
    asm volatile ("lock; xchgl %0, %1"
40000b42:	b8 01 00 00 00       	mov    $0x1,%eax
40000b47:	f0 87 02             	lock xchg %eax,(%edx)
    while (xchg(lk, 1) != 0)
40000b4a:	85 c0                	test   %eax,%eax
40000b4c:	75 f2                	jne    40000b40 <spinlock_acquire+0x10>
}
40000b4e:	c3                   	ret
40000b4f:	90                   	nop

40000b50 <spinlock_release>:

// Release the lock.
void spinlock_release(spinlock_t *lk)
{
40000b50:	8b 54 24 04          	mov    0x4(%esp),%edx
}

// Check whether this cpu is holding the lock.
bool spinlock_holding(spinlock_t *lk)
{
    return *lk;
40000b54:	8b 02                	mov    (%edx),%eax
    if (spinlock_holding(lk) == FALSE)
40000b56:	84 c0                	test   %al,%al
40000b58:	74 05                	je     40000b5f <spinlock_release+0xf>
    asm volatile ("lock; xchgl %0, %1"
40000b5a:	31 c0                	xor    %eax,%eax
40000b5c:	f0 87 02             	lock xchg %eax,(%edx)
}
40000b5f:	c3                   	ret

40000b60 <spinlock_holding>:
    return *lk;
40000b60:	8b 44 24 04          	mov    0x4(%esp),%eax
40000b64:	8b 00                	mov    (%eax),%eax
}
40000b66:	c3                   	ret
40000b67:	66 90                	xchg   %ax,%ax
40000b69:	66 90                	xchg   %ax,%ax
40000b6b:	66 90                	xchg   %ax,%ax
40000b6d:	66 90                	xchg   %ax,%ax
40000b6f:	66 90                	xchg   %ax,%ax
40000b71:	66 90                	xchg   %ax,%ax
40000b73:	66 90                	xchg   %ax,%ax
40000b75:	66 90                	xchg   %ax,%ax
40000b77:	66 90                	xchg   %ax,%ax
40000b79:	66 90                	xchg   %ax,%ax
40000b7b:	66 90                	xchg   %ax,%ax
40000b7d:	66 90                	xchg   %ax,%ax
40000b7f:	90                   	nop

40000b80 <strlen>:
#include <string.h>
#include <types.h>

int strlen(const char *s)
{
40000b80:	8b 54 24 04          	mov    0x4(%esp),%edx
    int n;

    for (n = 0; *s != '\0'; s++)
40000b84:	31 c0                	xor    %eax,%eax
40000b86:	80 3a 00             	cmpb   $0x0,(%edx)
40000b89:	74 15                	je     40000ba0 <strlen+0x20>
40000b8b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        n++;
40000b90:	40                   	inc    %eax
    for (n = 0; *s != '\0'; s++)
40000b91:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
40000b95:	75 f9                	jne    40000b90 <strlen+0x10>
40000b97:	c3                   	ret
40000b98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000b9f:	00 
    return n;
}
40000ba0:	c3                   	ret
40000ba1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40000ba8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000baf:	00 

40000bb0 <strnlen>:

int strnlen(const char *s, size_t size)
{
40000bb0:	8b 54 24 08          	mov    0x8(%esp),%edx
    int n;

    for (n = 0; size > 0 && *s != '\0'; s++, size--)
40000bb4:	31 c0                	xor    %eax,%eax
{
40000bb6:	8b 4c 24 04          	mov    0x4(%esp),%ecx
    for (n = 0; size > 0 && *s != '\0'; s++, size--)
40000bba:	85 d2                	test   %edx,%edx
40000bbc:	75 07                	jne    40000bc5 <strnlen+0x15>
40000bbe:	c3                   	ret
40000bbf:	90                   	nop
        n++;
40000bc0:	40                   	inc    %eax
    for (n = 0; size > 0 && *s != '\0'; s++, size--)
40000bc1:	39 c2                	cmp    %eax,%edx
40000bc3:	74 0b                	je     40000bd0 <strnlen+0x20>
40000bc5:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
40000bc9:	75 f5                	jne    40000bc0 <strnlen+0x10>
40000bcb:	c3                   	ret
40000bcc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    return n;
}
40000bd0:	c3                   	ret
40000bd1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40000bd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000bdf:	00 

40000be0 <strcpy>:

char *strcpy(char *dst, const char *src)
{
40000be0:	53                   	push   %ebx
    char *ret;

    ret = dst;
    while ((*dst++ = *src++) != '\0')
40000be1:	31 c0                	xor    %eax,%eax
{
40000be3:	8b 4c 24 08          	mov    0x8(%esp),%ecx
40000be7:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
40000beb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    while ((*dst++ = *src++) != '\0')
40000bf0:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
40000bf4:	88 14 01             	mov    %dl,(%ecx,%eax,1)
40000bf7:	40                   	inc    %eax
40000bf8:	84 d2                	test   %dl,%dl
40000bfa:	75 f4                	jne    40000bf0 <strcpy+0x10>
        /* do nothing */ ;
    return ret;
}
40000bfc:	5b                   	pop    %ebx
40000bfd:	89 c8                	mov    %ecx,%eax
40000bff:	c3                   	ret

40000c00 <strncpy>:

char *strncpy(char *dst, const char *src, size_t size)
{
40000c00:	56                   	push   %esi
40000c01:	53                   	push   %ebx
40000c02:	8b 5c 24 14          	mov    0x14(%esp),%ebx
40000c06:	8b 74 24 0c          	mov    0xc(%esp),%esi
40000c0a:	8b 54 24 10          	mov    0x10(%esp),%edx
    size_t i;
    char *ret;

    ret = dst;
    for (i = 0; i < size; i++) {
40000c0e:	85 db                	test   %ebx,%ebx
40000c10:	74 1f                	je     40000c31 <strncpy+0x31>
40000c12:	01 f3                	add    %esi,%ebx
40000c14:	89 f0                	mov    %esi,%eax
40000c16:	66 90                	xchg   %ax,%ax
40000c18:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000c1f:	00 
        *dst++ = *src;
40000c20:	0f b6 0a             	movzbl (%edx),%ecx
40000c23:	40                   	inc    %eax
40000c24:	88 48 ff             	mov    %cl,-0x1(%eax)
        // If strlen(src) < size, null-pad 'dst' out to 'size' chars
        if (*src != '\0')
            src++;
40000c27:	80 f9 01             	cmp    $0x1,%cl
40000c2a:	83 da ff             	sbb    $0xffffffff,%edx
    for (i = 0; i < size; i++) {
40000c2d:	39 c3                	cmp    %eax,%ebx
40000c2f:	75 ef                	jne    40000c20 <strncpy+0x20>
    }
    return ret;
}
40000c31:	5b                   	pop    %ebx
40000c32:	89 f0                	mov    %esi,%eax
40000c34:	5e                   	pop    %esi
40000c35:	c3                   	ret
40000c36:	66 90                	xchg   %ax,%ax
40000c38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000c3f:	00 

40000c40 <strlcpy>:

size_t strlcpy(char *dst, const char *src, size_t size)
{
40000c40:	53                   	push   %ebx
40000c41:	8b 44 24 10          	mov    0x10(%esp),%eax
40000c45:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
    char *dst_in;

    dst_in = dst;
    if (size > 0) {
40000c49:	85 c0                	test   %eax,%eax
40000c4b:	74 2d                	je     40000c7a <strlcpy+0x3a>
        while (--size > 0 && *src != '\0')
40000c4d:	48                   	dec    %eax
40000c4e:	8b 54 24 08          	mov    0x8(%esp),%edx
40000c52:	74 23                	je     40000c77 <strlcpy+0x37>
40000c54:	8d 1c 10             	lea    (%eax,%edx,1),%ebx
40000c57:	eb 0f                	jmp    40000c68 <strlcpy+0x28>
40000c59:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
            *dst++ = *src++;
40000c60:	88 02                	mov    %al,(%edx)
40000c62:	42                   	inc    %edx
40000c63:	41                   	inc    %ecx
        while (--size > 0 && *src != '\0')
40000c64:	39 da                	cmp    %ebx,%edx
40000c66:	74 07                	je     40000c6f <strlcpy+0x2f>
40000c68:	0f b6 01             	movzbl (%ecx),%eax
40000c6b:	84 c0                	test   %al,%al
40000c6d:	75 f1                	jne    40000c60 <strlcpy+0x20>
        *dst = '\0';
    }
    return dst - dst_in;
40000c6f:	8b 4c 24 08          	mov    0x8(%esp),%ecx
40000c73:	89 d0                	mov    %edx,%eax
40000c75:	29 c8                	sub    %ecx,%eax
        *dst = '\0';
40000c77:	c6 02 00             	movb   $0x0,(%edx)
}
40000c7a:	5b                   	pop    %ebx
40000c7b:	c3                   	ret
40000c7c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

40000c80 <strcmp>:

int strcmp(const char *p, const char *q)
{
40000c80:	53                   	push   %ebx
40000c81:	8b 54 24 08          	mov    0x8(%esp),%edx
40000c85:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
    while (*p && *p == *q)
40000c89:	0f b6 02             	movzbl (%edx),%eax
40000c8c:	84 c0                	test   %al,%al
40000c8e:	75 1a                	jne    40000caa <strcmp+0x2a>
40000c90:	eb 26                	jmp    40000cb8 <strcmp+0x38>
40000c92:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
40000c98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000c9f:	00 
40000ca0:	0f b6 42 01          	movzbl 0x1(%edx),%eax
        p++, q++;
40000ca4:	42                   	inc    %edx
40000ca5:	43                   	inc    %ebx
    while (*p && *p == *q)
40000ca6:	84 c0                	test   %al,%al
40000ca8:	74 0e                	je     40000cb8 <strcmp+0x38>
40000caa:	0f b6 0b             	movzbl (%ebx),%ecx
40000cad:	38 c1                	cmp    %al,%cl
40000caf:	74 ef                	je     40000ca0 <strcmp+0x20>
    return (int) ((unsigned char) *p - (unsigned char) *q);
}
40000cb1:	5b                   	pop    %ebx
    return (int) ((unsigned char) *p - (unsigned char) *q);
40000cb2:	29 c8                	sub    %ecx,%eax
}
40000cb4:	c3                   	ret
40000cb5:	8d 76 00             	lea    0x0(%esi),%esi
    return (int) ((unsigned char) *p - (unsigned char) *q);
40000cb8:	0f b6 0b             	movzbl (%ebx),%ecx
40000cbb:	31 c0                	xor    %eax,%eax
}
40000cbd:	5b                   	pop    %ebx
    return (int) ((unsigned char) *p - (unsigned char) *q);
40000cbe:	29 c8                	sub    %ecx,%eax
}
40000cc0:	c3                   	ret
40000cc1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40000cc8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000ccf:	00 

40000cd0 <strncmp>:

int strncmp(const char *p, const char *q, size_t n)
{
40000cd0:	53                   	push   %ebx
40000cd1:	8b 54 24 10          	mov    0x10(%esp),%edx
40000cd5:	8b 44 24 08          	mov    0x8(%esp),%eax
40000cd9:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
    while (n > 0 && *p && *p == *q)
40000cdd:	85 d2                	test   %edx,%edx
40000cdf:	75 11                	jne    40000cf2 <strncmp+0x22>
40000ce1:	eb 25                	jmp    40000d08 <strncmp+0x38>
40000ce3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
40000ce8:	3a 19                	cmp    (%ecx),%bl
40000cea:	75 0d                	jne    40000cf9 <strncmp+0x29>
        n--, p++, q++;
40000cec:	40                   	inc    %eax
40000ced:	41                   	inc    %ecx
    while (n > 0 && *p && *p == *q)
40000cee:	4a                   	dec    %edx
40000cef:	90                   	nop
40000cf0:	74 16                	je     40000d08 <strncmp+0x38>
40000cf2:	0f b6 18             	movzbl (%eax),%ebx
40000cf5:	84 db                	test   %bl,%bl
40000cf7:	75 ef                	jne    40000ce8 <strncmp+0x18>
    if (n == 0)
        return 0;
    else
        return (int) ((unsigned char) *p - (unsigned char) *q);
40000cf9:	0f b6 00             	movzbl (%eax),%eax
40000cfc:	0f b6 11             	movzbl (%ecx),%edx
}
40000cff:	5b                   	pop    %ebx
        return (int) ((unsigned char) *p - (unsigned char) *q);
40000d00:	29 d0                	sub    %edx,%eax
}
40000d02:	c3                   	ret
40000d03:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
40000d08:	5b                   	pop    %ebx
        return 0;
40000d09:	31 c0                	xor    %eax,%eax
}
40000d0b:	c3                   	ret
40000d0c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

40000d10 <strchr>:

char *strchr(const char *s, char c)
{
40000d10:	8b 44 24 04          	mov    0x4(%esp),%eax
40000d14:	0f b6 4c 24 08       	movzbl 0x8(%esp),%ecx
    for (; *s; s++)
40000d19:	0f b6 10             	movzbl (%eax),%edx
40000d1c:	84 d2                	test   %dl,%dl
40000d1e:	75 19                	jne    40000d39 <strchr+0x29>
40000d20:	eb 1e                	jmp    40000d40 <strchr+0x30>
40000d22:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
40000d28:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000d2f:	00 
40000d30:	0f b6 50 01          	movzbl 0x1(%eax),%edx
40000d34:	40                   	inc    %eax
40000d35:	84 d2                	test   %dl,%dl
40000d37:	74 07                	je     40000d40 <strchr+0x30>
        if (*s == c)
40000d39:	38 d1                	cmp    %dl,%cl
40000d3b:	75 f3                	jne    40000d30 <strchr+0x20>
            return (char *) s;
    return 0;
}
40000d3d:	c3                   	ret
40000d3e:	66 90                	xchg   %ax,%ax
    return 0;
40000d40:	31 c0                	xor    %eax,%eax
40000d42:	c3                   	ret
40000d43:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
40000d48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000d4f:	00 

40000d50 <strfind>:

char *strfind(const char *s, char c)
{
40000d50:	8b 44 24 04          	mov    0x4(%esp),%eax
40000d54:	0f b6 4c 24 08       	movzbl 0x8(%esp),%ecx
    for (; *s; s++)
40000d59:	0f b6 10             	movzbl (%eax),%edx
40000d5c:	84 d2                	test   %dl,%dl
40000d5e:	75 19                	jne    40000d79 <strfind+0x29>
40000d60:	c3                   	ret
40000d61:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40000d68:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000d6f:	00 
40000d70:	0f b6 50 01          	movzbl 0x1(%eax),%edx
40000d74:	40                   	inc    %eax
40000d75:	84 d2                	test   %dl,%dl
40000d77:	74 04                	je     40000d7d <strfind+0x2d>
        if (*s == c)
40000d79:	38 d1                	cmp    %dl,%cl
40000d7b:	75 f3                	jne    40000d70 <strfind+0x20>
            break;
    return (char *) s;
}
40000d7d:	c3                   	ret
40000d7e:	66 90                	xchg   %ax,%ax

40000d80 <strtol>:

long strtol(const char *s, char **endptr, int base)
{
40000d80:	57                   	push   %edi
40000d81:	56                   	push   %esi
40000d82:	53                   	push   %ebx
40000d83:	8b 4c 24 10          	mov    0x10(%esp),%ecx
40000d87:	8b 74 24 18          	mov    0x18(%esp),%esi
    int neg = 0;
    long val = 0;

    // gobble initial whitespace
    while (*s == ' ' || *s == '\t')
40000d8b:	0f b6 01             	movzbl (%ecx),%eax
40000d8e:	3c 09                	cmp    $0x9,%al
40000d90:	74 0e                	je     40000da0 <strtol+0x20>
40000d92:	3c 20                	cmp    $0x20,%al
40000d94:	75 17                	jne    40000dad <strtol+0x2d>
40000d96:	66 90                	xchg   %ax,%ax
40000d98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000d9f:	00 
40000da0:	0f b6 41 01          	movzbl 0x1(%ecx),%eax
        s++;
40000da4:	41                   	inc    %ecx
    while (*s == ' ' || *s == '\t')
40000da5:	3c 20                	cmp    $0x20,%al
40000da7:	74 f7                	je     40000da0 <strtol+0x20>
40000da9:	3c 09                	cmp    $0x9,%al
40000dab:	74 f3                	je     40000da0 <strtol+0x20>

    // plus/minus sign
    if (*s == '+')
40000dad:	3c 2b                	cmp    $0x2b,%al
40000daf:	0f 84 ab 00 00 00    	je     40000e60 <strtol+0xe0>
        s++;
    else if (*s == '-')
        s++, neg = 1;
40000db5:	8d 51 01             	lea    0x1(%ecx),%edx
    int neg = 0;
40000db8:	31 ff                	xor    %edi,%edi
        s++, neg = 1;
40000dba:	3c 2d                	cmp    $0x2d,%al
40000dbc:	b8 01 00 00 00       	mov    $0x1,%eax
40000dc1:	0f 44 ca             	cmove  %edx,%ecx
40000dc4:	0f 44 f8             	cmove  %eax,%edi

    // hex or octal base prefix
    if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
40000dc7:	f7 c6 ef ff ff ff    	test   $0xffffffef,%esi
40000dcd:	75 14                	jne    40000de3 <strtol+0x63>
40000dcf:	80 39 30             	cmpb   $0x30,(%ecx)
40000dd2:	0f 84 98 00 00 00    	je     40000e70 <strtol+0xf0>
        s += 2, base = 16;
    else if (base == 0 && s[0] == '0')
40000dd8:	83 fe 01             	cmp    $0x1,%esi
40000ddb:	19 f6                	sbb    %esi,%esi
40000ddd:	83 e6 fa             	and    $0xfffffffa,%esi
40000de0:	83 c6 10             	add    $0x10,%esi
40000de3:	31 c0                	xor    %eax,%eax
40000de5:	eb 26                	jmp    40000e0d <strtol+0x8d>
40000de7:	eb 17                	jmp    40000e00 <strtol+0x80>
40000de9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40000df0:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000df7:	00 
40000df8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000dff:	00 
    // digits
    while (1) {
        int dig;

        if (*s >= '0' && *s <= '9')
            dig = *s - '0';
40000e00:	0f be d2             	movsbl %dl,%edx
            dig = *s - 'a' + 10;
        else if (*s >= 'A' && *s <= 'Z')
            dig = *s - 'A' + 10;
        else
            break;
        if (dig >= base)
40000e03:	39 f2                	cmp    %esi,%edx
40000e05:	7d 27                	jge    40000e2e <strtol+0xae>
            break;
        s++, val = (val * base) + dig;
40000e07:	0f af c6             	imul   %esi,%eax
40000e0a:	41                   	inc    %ecx
40000e0b:	01 d0                	add    %edx,%eax
        if (*s >= '0' && *s <= '9')
40000e0d:	0f be 19             	movsbl (%ecx),%ebx
40000e10:	88 da                	mov    %bl,%dl
40000e12:	80 ea 30             	sub    $0x30,%dl
40000e15:	80 fa 09             	cmp    $0x9,%dl
40000e18:	76 e6                	jbe    40000e00 <strtol+0x80>
        else if (*s >= 'a' && *s <= 'z')
40000e1a:	88 da                	mov    %bl,%dl
40000e1c:	80 ea 61             	sub    $0x61,%dl
40000e1f:	80 fa 19             	cmp    $0x19,%dl
40000e22:	77 2c                	ja     40000e50 <strtol+0xd0>
            dig = *s - 'a' + 10;
40000e24:	0f be d3             	movsbl %bl,%edx
40000e27:	83 ea 57             	sub    $0x57,%edx
        if (dig >= base)
40000e2a:	39 f2                	cmp    %esi,%edx
40000e2c:	7c d9                	jl     40000e07 <strtol+0x87>
        // we don't properly detect overflow!
    }

    if (endptr)
40000e2e:	8b 54 24 14          	mov    0x14(%esp),%edx
40000e32:	85 d2                	test   %edx,%edx
40000e34:	74 06                	je     40000e3c <strtol+0xbc>
        *endptr = (char *) s;
40000e36:	8b 74 24 14          	mov    0x14(%esp),%esi
40000e3a:	89 0e                	mov    %ecx,(%esi)
    return (neg ? -val : val);
}
40000e3c:	5b                   	pop    %ebx
    return (neg ? -val : val);
40000e3d:	89 c2                	mov    %eax,%edx
40000e3f:	f7 da                	neg    %edx
40000e41:	85 ff                	test   %edi,%edi
40000e43:	0f 45 c2             	cmovne %edx,%eax
}
40000e46:	5e                   	pop    %esi
40000e47:	5f                   	pop    %edi
40000e48:	c3                   	ret
40000e49:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        else if (*s >= 'A' && *s <= 'Z')
40000e50:	88 da                	mov    %bl,%dl
40000e52:	80 ea 41             	sub    $0x41,%dl
40000e55:	80 fa 19             	cmp    $0x19,%dl
40000e58:	77 d4                	ja     40000e2e <strtol+0xae>
            dig = *s - 'A' + 10;
40000e5a:	8d 53 c9             	lea    -0x37(%ebx),%edx
40000e5d:	eb a4                	jmp    40000e03 <strtol+0x83>
40000e5f:	90                   	nop
        s++;
40000e60:	41                   	inc    %ecx
    int neg = 0;
40000e61:	31 ff                	xor    %edi,%edi
40000e63:	e9 5f ff ff ff       	jmp    40000dc7 <strtol+0x47>
40000e68:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000e6f:	00 
    if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
40000e70:	80 79 01 78          	cmpb   $0x78,0x1(%ecx)
40000e74:	74 19                	je     40000e8f <strtol+0x10f>
    else if (base == 0 && s[0] == '0')
40000e76:	85 f6                	test   %esi,%esi
40000e78:	74 0a                	je     40000e84 <strtol+0x104>
40000e7a:	be 10 00 00 00       	mov    $0x10,%esi
40000e7f:	e9 5f ff ff ff       	jmp    40000de3 <strtol+0x63>
        s++, base = 8;
40000e84:	41                   	inc    %ecx
40000e85:	be 08 00 00 00       	mov    $0x8,%esi
40000e8a:	e9 54 ff ff ff       	jmp    40000de3 <strtol+0x63>
        s += 2, base = 16;
40000e8f:	83 c1 02             	add    $0x2,%ecx
40000e92:	be 10 00 00 00       	mov    $0x10,%esi
40000e97:	e9 47 ff ff ff       	jmp    40000de3 <strtol+0x63>
40000e9c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

40000ea0 <memset>:

void *memset(void *v, int c, size_t n)
{
40000ea0:	57                   	push   %edi
40000ea1:	8b 4c 24 10          	mov    0x10(%esp),%ecx
40000ea5:	8b 54 24 08          	mov    0x8(%esp),%edx
    if (n == 0)
40000ea9:	85 c9                	test   %ecx,%ecx
40000eab:	74 1b                	je     40000ec8 <memset+0x28>
        return v;
    if ((int) v % 4 == 0 && n % 4 == 0) {
40000ead:	89 d0                	mov    %edx,%eax
40000eaf:	09 c8                	or     %ecx,%eax
40000eb1:	a8 03                	test   $0x3,%al
40000eb3:	75 1b                	jne    40000ed0 <memset+0x30>
        c &= 0xFF;
40000eb5:	0f b6 44 24 0c       	movzbl 0xc(%esp),%eax
        c = (c << 24) | (c << 16) | (c << 8) | c;
        asm volatile ("cld; rep stosl\n"
                      :: "D" (v), "a" (c), "c" (n / 4)
40000eba:	c1 e9 02             	shr    $0x2,%ecx
        asm volatile ("cld; rep stosl\n"
40000ebd:	89 d7                	mov    %edx,%edi
40000ebf:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
40000ec5:	fc                   	cld
40000ec6:	f3 ab                	rep stos %eax,%es:(%edi)
    } else
        asm volatile ("cld; rep stosb\n"
                      :: "D" (v), "a" (c), "c" (n)
                      : "cc", "memory");
    return v;
}
40000ec8:	5f                   	pop    %edi
40000ec9:	89 d0                	mov    %edx,%eax
40000ecb:	c3                   	ret
40000ecc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        asm volatile ("cld; rep stosb\n"
40000ed0:	8b 44 24 0c          	mov    0xc(%esp),%eax
40000ed4:	89 d7                	mov    %edx,%edi
40000ed6:	fc                   	cld
40000ed7:	f3 aa                	rep stos %al,%es:(%edi)
}
40000ed9:	5f                   	pop    %edi
40000eda:	89 d0                	mov    %edx,%eax
40000edc:	c3                   	ret
40000edd:	8d 76 00             	lea    0x0(%esi),%esi

40000ee0 <memmove>:

void *memmove(void *dst, const void *src, size_t n)
{
40000ee0:	83 ec 0c             	sub    $0xc,%esp
40000ee3:	8b 44 24 10          	mov    0x10(%esp),%eax
40000ee7:	89 1c 24             	mov    %ebx,(%esp)
40000eea:	8b 54 24 14          	mov    0x14(%esp),%edx
40000eee:	89 74 24 04          	mov    %esi,0x4(%esp)
40000ef2:	8b 4c 24 18          	mov    0x18(%esp),%ecx
40000ef6:	89 7c 24 08          	mov    %edi,0x8(%esp)
    const char *s;
    char *d;

    s = src;
    d = dst;
    if (s < d && s + n > d) {
40000efa:	39 c2                	cmp    %eax,%edx
40000efc:	73 32                	jae    40000f30 <memmove+0x50>
40000efe:	8d 1c 0a             	lea    (%edx,%ecx,1),%ebx
40000f01:	39 d8                	cmp    %ebx,%eax
40000f03:	73 2b                	jae    40000f30 <memmove+0x50>
        s += n;
        d += n;
        if ((int) s % 4 == 0 && (int) d % 4 == 0 && n % 4 == 0)
40000f05:	8d 34 08             	lea    (%eax,%ecx,1),%esi
40000f08:	09 ce                	or     %ecx,%esi
40000f0a:	09 de                	or     %ebx,%esi
40000f0c:	83 e6 03             	and    $0x3,%esi
40000f0f:	74 57                	je     40000f68 <memmove+0x88>
            asm volatile ("std; rep movsl\n"
                          :: "D" (d - 4), "S" (s - 4), "c" (n / 4)
                          : "cc", "memory");
        else
            asm volatile ("std; rep movsb\n"
40000f11:	8d 7c 08 ff          	lea    -0x1(%eax,%ecx,1),%edi
40000f15:	8d 73 ff             	lea    -0x1(%ebx),%esi
40000f18:	fd                   	std
40000f19:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
                          :: "D" (d - 1), "S" (s - 1), "c" (n)
                          : "cc", "memory");
        // Some versions of GCC rely on DF being clear
        asm volatile ("cld" ::: "cc");
40000f1b:	fc                   	cld
            asm volatile ("cld; rep movsb\n"
                          :: "D" (d), "S" (s), "c" (n)
                          : "cc", "memory");
    }
    return dst;
}
40000f1c:	8b 1c 24             	mov    (%esp),%ebx
40000f1f:	8b 74 24 04          	mov    0x4(%esp),%esi
40000f23:	8b 7c 24 08          	mov    0x8(%esp),%edi
40000f27:	83 c4 0c             	add    $0xc,%esp
40000f2a:	c3                   	ret
40000f2b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        if ((int) s % 4 == 0 && (int) d % 4 == 0 && n % 4 == 0)
40000f30:	89 c3                	mov    %eax,%ebx
40000f32:	09 cb                	or     %ecx,%ebx
40000f34:	09 d3                	or     %edx,%ebx
40000f36:	f6 c3 03             	test   $0x3,%bl
40000f39:	74 1d                	je     40000f58 <memmove+0x78>
            asm volatile ("cld; rep movsb\n"
40000f3b:	89 c7                	mov    %eax,%edi
40000f3d:	89 d6                	mov    %edx,%esi
40000f3f:	fc                   	cld
40000f40:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
}
40000f42:	8b 1c 24             	mov    (%esp),%ebx
40000f45:	8b 74 24 04          	mov    0x4(%esp),%esi
40000f49:	8b 7c 24 08          	mov    0x8(%esp),%edi
40000f4d:	83 c4 0c             	add    $0xc,%esp
40000f50:	c3                   	ret
40000f51:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
                          :: "D" (d), "S" (s), "c" (n / 4)
40000f58:	c1 e9 02             	shr    $0x2,%ecx
            asm volatile ("cld; rep movsl\n"
40000f5b:	89 c7                	mov    %eax,%edi
40000f5d:	89 d6                	mov    %edx,%esi
40000f5f:	fc                   	cld
40000f60:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
40000f62:	eb de                	jmp    40000f42 <memmove+0x62>
40000f64:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
            asm volatile ("std; rep movsl\n"
40000f68:	8d 7c 08 fc          	lea    -0x4(%eax,%ecx,1),%edi
40000f6c:	8d 73 fc             	lea    -0x4(%ebx),%esi
                          :: "D" (d - 4), "S" (s - 4), "c" (n / 4)
40000f6f:	c1 e9 02             	shr    $0x2,%ecx
            asm volatile ("std; rep movsl\n"
40000f72:	fd                   	std
40000f73:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
40000f75:	eb a4                	jmp    40000f1b <memmove+0x3b>
40000f77:	90                   	nop
40000f78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000f7f:	00 

40000f80 <memcpy>:

void *memcpy(void *dst, const void *src, size_t n)
{
    return memmove(dst, src, n);
40000f80:	e9 5b ff ff ff       	jmp    40000ee0 <memmove>
40000f85:	8d 76 00             	lea    0x0(%esi),%esi
40000f88:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000f8f:	00 

40000f90 <memcmp>:
}

int memcmp(const void *v1, const void *v2, size_t n)
{
40000f90:	83 ec 08             	sub    $0x8,%esp
40000f93:	89 74 24 04          	mov    %esi,0x4(%esp)
40000f97:	8b 4c 24 14          	mov    0x14(%esp),%ecx
40000f9b:	8b 44 24 0c          	mov    0xc(%esp),%eax
40000f9f:	8b 54 24 10          	mov    0x10(%esp),%edx
    const uint8_t *s1 = (const uint8_t *) v1;
    const uint8_t *s2 = (const uint8_t *) v2;

    while (n-- > 0) {
40000fa3:	85 c9                	test   %ecx,%ecx
40000fa5:	8d 34 08             	lea    (%eax,%ecx,1),%esi
40000fa8:	74 29                	je     40000fd3 <memcmp+0x43>
40000faa:	89 1c 24             	mov    %ebx,(%esp)
40000fad:	eb 07                	jmp    40000fb6 <memcmp+0x26>
40000faf:	90                   	nop
        if (*s1 != *s2)
            return (int) *s1 - (int) *s2;
        s1++, s2++;
40000fb0:	40                   	inc    %eax
40000fb1:	42                   	inc    %edx
    while (n-- > 0) {
40000fb2:	39 f0                	cmp    %esi,%eax
40000fb4:	74 1a                	je     40000fd0 <memcmp+0x40>
        if (*s1 != *s2)
40000fb6:	0f b6 08             	movzbl (%eax),%ecx
40000fb9:	0f b6 1a             	movzbl (%edx),%ebx
40000fbc:	38 d9                	cmp    %bl,%cl
40000fbe:	74 f0                	je     40000fb0 <memcmp+0x20>
            return (int) *s1 - (int) *s2;
40000fc0:	0f b6 c1             	movzbl %cl,%eax
    }

    return 0;
}
40000fc3:	8b 74 24 04          	mov    0x4(%esp),%esi
            return (int) *s1 - (int) *s2;
40000fc7:	29 d8                	sub    %ebx,%eax
40000fc9:	8b 1c 24             	mov    (%esp),%ebx
}
40000fcc:	83 c4 08             	add    $0x8,%esp
40000fcf:	c3                   	ret
40000fd0:	8b 1c 24             	mov    (%esp),%ebx
40000fd3:	8b 74 24 04          	mov    0x4(%esp),%esi
    return 0;
40000fd7:	31 c0                	xor    %eax,%eax
}
40000fd9:	83 c4 08             	add    $0x8,%esp
40000fdc:	c3                   	ret
40000fdd:	8d 76 00             	lea    0x0(%esi),%esi

40000fe0 <memchr>:

void *memchr(const void *s, int c, size_t n)
{
40000fe0:	8b 44 24 04          	mov    0x4(%esp),%eax
    const void *ends = (const char *) s + n;
40000fe4:	8b 54 24 0c          	mov    0xc(%esp),%edx
    for (; s < ends; s++)
        if (*(const unsigned char *) s == (unsigned char) c)
40000fe8:	0f b6 4c 24 08       	movzbl 0x8(%esp),%ecx
    const void *ends = (const char *) s + n;
40000fed:	01 c2                	add    %eax,%edx
    for (; s < ends; s++)
40000fef:	39 d0                	cmp    %edx,%eax
40000ff1:	72 12                	jb     40001005 <memchr+0x25>
40000ff3:	eb 1b                	jmp    40001010 <memchr+0x30>
40000ff5:	8d 76 00             	lea    0x0(%esi),%esi
40000ff8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000fff:	00 
40001000:	40                   	inc    %eax
40001001:	39 c2                	cmp    %eax,%edx
40001003:	74 0b                	je     40001010 <memchr+0x30>
        if (*(const unsigned char *) s == (unsigned char) c)
40001005:	38 08                	cmp    %cl,(%eax)
40001007:	75 f7                	jne    40001000 <memchr+0x20>
            return (void *) s;
    return NULL;
}
40001009:	c3                   	ret
4000100a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    return NULL;
40001010:	31 c0                	xor    %eax,%eax
40001012:	c3                   	ret
40001013:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
40001018:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000101f:	00 

40001020 <memzero>:

void *memzero(void *v, size_t n)
{
40001020:	57                   	push   %edi
40001021:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
40001025:	8b 54 24 08          	mov    0x8(%esp),%edx
    if (n == 0)
40001029:	85 c9                	test   %ecx,%ecx
4000102b:	74 11                	je     4000103e <memzero+0x1e>
    if ((int) v % 4 == 0 && n % 4 == 0) {
4000102d:	89 d0                	mov    %edx,%eax
4000102f:	09 c8                	or     %ecx,%eax
40001031:	83 e0 03             	and    $0x3,%eax
40001034:	75 12                	jne    40001048 <memzero+0x28>
                      :: "D" (v), "a" (c), "c" (n / 4)
40001036:	c1 e9 02             	shr    $0x2,%ecx
        asm volatile ("cld; rep stosl\n"
40001039:	89 d7                	mov    %edx,%edi
4000103b:	fc                   	cld
4000103c:	f3 ab                	rep stos %eax,%es:(%edi)
    return memset(v, 0, n);
}
4000103e:	5f                   	pop    %edi
4000103f:	89 d0                	mov    %edx,%eax
40001041:	c3                   	ret
40001042:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        asm volatile ("cld; rep stosb\n"
40001048:	89 d7                	mov    %edx,%edi
4000104a:	31 c0                	xor    %eax,%eax
4000104c:	fc                   	cld
4000104d:	f3 aa                	rep stos %al,%es:(%edi)
}
4000104f:	5f                   	pop    %edi
40001050:	89 d0                	mov    %edx,%eax
40001052:	c3                   	ret
40001053:	66 90                	xchg   %ax,%ax
40001055:	66 90                	xchg   %ax,%ax
40001057:	66 90                	xchg   %ax,%ax
40001059:	66 90                	xchg   %ax,%ax
4000105b:	66 90                	xchg   %ax,%ax
4000105d:	66 90                	xchg   %ax,%ax
4000105f:	90                   	nop

40001060 <__udivdi3>:
40001060:	f3 0f 1e fb          	endbr32
40001064:	55                   	push   %ebp
40001065:	89 e5                	mov    %esp,%ebp
40001067:	57                   	push   %edi
40001068:	56                   	push   %esi
40001069:	53                   	push   %ebx
4000106a:	83 ec 1c             	sub    $0x1c,%esp
4000106d:	8b 75 08             	mov    0x8(%ebp),%esi
40001070:	8b 45 14             	mov    0x14(%ebp),%eax
40001073:	8b 5d 0c             	mov    0xc(%ebp),%ebx
40001076:	8b 7d 10             	mov    0x10(%ebp),%edi
40001079:	89 75 e4             	mov    %esi,-0x1c(%ebp)
4000107c:	85 c0                	test   %eax,%eax
4000107e:	75 20                	jne    400010a0 <__udivdi3+0x40>
40001080:	39 fb                	cmp    %edi,%ebx
40001082:	73 54                	jae    400010d8 <__udivdi3+0x78>
40001084:	89 f0                	mov    %esi,%eax
40001086:	31 f6                	xor    %esi,%esi
40001088:	89 da                	mov    %ebx,%edx
4000108a:	f7 f7                	div    %edi
4000108c:	89 f2                	mov    %esi,%edx
4000108e:	83 c4 1c             	add    $0x1c,%esp
40001091:	5b                   	pop    %ebx
40001092:	5e                   	pop    %esi
40001093:	5f                   	pop    %edi
40001094:	5d                   	pop    %ebp
40001095:	c3                   	ret
40001096:	66 90                	xchg   %ax,%ax
40001098:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000109f:	00 
400010a0:	39 c3                	cmp    %eax,%ebx
400010a2:	73 14                	jae    400010b8 <__udivdi3+0x58>
400010a4:	31 f6                	xor    %esi,%esi
400010a6:	31 c0                	xor    %eax,%eax
400010a8:	89 f2                	mov    %esi,%edx
400010aa:	83 c4 1c             	add    $0x1c,%esp
400010ad:	5b                   	pop    %ebx
400010ae:	5e                   	pop    %esi
400010af:	5f                   	pop    %edi
400010b0:	5d                   	pop    %ebp
400010b1:	c3                   	ret
400010b2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
400010b8:	0f bd f0             	bsr    %eax,%esi
400010bb:	83 f6 1f             	xor    $0x1f,%esi
400010be:	75 40                	jne    40001100 <__udivdi3+0xa0>
400010c0:	39 d8                	cmp    %ebx,%eax
400010c2:	72 07                	jb     400010cb <__udivdi3+0x6b>
400010c4:	31 c0                	xor    %eax,%eax
400010c6:	39 7d e4             	cmp    %edi,-0x1c(%ebp)
400010c9:	72 dd                	jb     400010a8 <__udivdi3+0x48>
400010cb:	b8 01 00 00 00       	mov    $0x1,%eax
400010d0:	eb d6                	jmp    400010a8 <__udivdi3+0x48>
400010d2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
400010d8:	89 f9                	mov    %edi,%ecx
400010da:	85 ff                	test   %edi,%edi
400010dc:	75 0b                	jne    400010e9 <__udivdi3+0x89>
400010de:	b8 01 00 00 00       	mov    $0x1,%eax
400010e3:	31 d2                	xor    %edx,%edx
400010e5:	f7 f7                	div    %edi
400010e7:	89 c1                	mov    %eax,%ecx
400010e9:	31 d2                	xor    %edx,%edx
400010eb:	89 d8                	mov    %ebx,%eax
400010ed:	f7 f1                	div    %ecx
400010ef:	89 c6                	mov    %eax,%esi
400010f1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
400010f4:	f7 f1                	div    %ecx
400010f6:	89 f2                	mov    %esi,%edx
400010f8:	83 c4 1c             	add    $0x1c,%esp
400010fb:	5b                   	pop    %ebx
400010fc:	5e                   	pop    %esi
400010fd:	5f                   	pop    %edi
400010fe:	5d                   	pop    %ebp
400010ff:	c3                   	ret
40001100:	89 f1                	mov    %esi,%ecx
40001102:	ba 20 00 00 00       	mov    $0x20,%edx
40001107:	29 f2                	sub    %esi,%edx
40001109:	d3 e0                	shl    %cl,%eax
4000110b:	89 45 e0             	mov    %eax,-0x20(%ebp)
4000110e:	89 d1                	mov    %edx,%ecx
40001110:	89 f8                	mov    %edi,%eax
40001112:	d3 e8                	shr    %cl,%eax
40001114:	8b 4d e0             	mov    -0x20(%ebp),%ecx
40001117:	09 c1                	or     %eax,%ecx
40001119:	89 d8                	mov    %ebx,%eax
4000111b:	89 4d e0             	mov    %ecx,-0x20(%ebp)
4000111e:	89 f1                	mov    %esi,%ecx
40001120:	d3 e7                	shl    %cl,%edi
40001122:	89 d1                	mov    %edx,%ecx
40001124:	d3 e8                	shr    %cl,%eax
40001126:	89 f1                	mov    %esi,%ecx
40001128:	89 7d dc             	mov    %edi,-0x24(%ebp)
4000112b:	89 45 d8             	mov    %eax,-0x28(%ebp)
4000112e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
40001131:	d3 e3                	shl    %cl,%ebx
40001133:	89 d1                	mov    %edx,%ecx
40001135:	8b 55 d8             	mov    -0x28(%ebp),%edx
40001138:	d3 e8                	shr    %cl,%eax
4000113a:	09 d8                	or     %ebx,%eax
4000113c:	f7 75 e0             	divl   -0x20(%ebp)
4000113f:	89 d3                	mov    %edx,%ebx
40001141:	89 c7                	mov    %eax,%edi
40001143:	f7 65 dc             	mull   -0x24(%ebp)
40001146:	89 45 e0             	mov    %eax,-0x20(%ebp)
40001149:	39 d3                	cmp    %edx,%ebx
4000114b:	72 23                	jb     40001170 <__udivdi3+0x110>
4000114d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
40001150:	89 f1                	mov    %esi,%ecx
40001152:	d3 e0                	shl    %cl,%eax
40001154:	3b 45 e0             	cmp    -0x20(%ebp),%eax
40001157:	73 04                	jae    4000115d <__udivdi3+0xfd>
40001159:	39 d3                	cmp    %edx,%ebx
4000115b:	74 13                	je     40001170 <__udivdi3+0x110>
4000115d:	89 f8                	mov    %edi,%eax
4000115f:	31 f6                	xor    %esi,%esi
40001161:	e9 42 ff ff ff       	jmp    400010a8 <__udivdi3+0x48>
40001166:	66 90                	xchg   %ax,%ax
40001168:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000116f:	00 
40001170:	8d 47 ff             	lea    -0x1(%edi),%eax
40001173:	31 f6                	xor    %esi,%esi
40001175:	e9 2e ff ff ff       	jmp    400010a8 <__udivdi3+0x48>
4000117a:	66 90                	xchg   %ax,%ax
4000117c:	66 90                	xchg   %ax,%ax
4000117e:	66 90                	xchg   %ax,%ax

40001180 <__umoddi3>:
40001180:	f3 0f 1e fb          	endbr32
40001184:	55                   	push   %ebp
40001185:	89 e5                	mov    %esp,%ebp
40001187:	57                   	push   %edi
40001188:	56                   	push   %esi
40001189:	53                   	push   %ebx
4000118a:	83 ec 2c             	sub    $0x2c,%esp
4000118d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
40001190:	8b 45 14             	mov    0x14(%ebp),%eax
40001193:	8b 75 08             	mov    0x8(%ebp),%esi
40001196:	8b 7d 10             	mov    0x10(%ebp),%edi
40001199:	89 da                	mov    %ebx,%edx
4000119b:	85 c0                	test   %eax,%eax
4000119d:	75 19                	jne    400011b8 <__umoddi3+0x38>
4000119f:	39 fb                	cmp    %edi,%ebx
400011a1:	73 5d                	jae    40001200 <__umoddi3+0x80>
400011a3:	89 f0                	mov    %esi,%eax
400011a5:	f7 f7                	div    %edi
400011a7:	89 d0                	mov    %edx,%eax
400011a9:	31 d2                	xor    %edx,%edx
400011ab:	83 c4 2c             	add    $0x2c,%esp
400011ae:	5b                   	pop    %ebx
400011af:	5e                   	pop    %esi
400011b0:	5f                   	pop    %edi
400011b1:	5d                   	pop    %ebp
400011b2:	c3                   	ret
400011b3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
400011b8:	89 75 e0             	mov    %esi,-0x20(%ebp)
400011bb:	39 c3                	cmp    %eax,%ebx
400011bd:	73 11                	jae    400011d0 <__umoddi3+0x50>
400011bf:	89 f0                	mov    %esi,%eax
400011c1:	83 c4 2c             	add    $0x2c,%esp
400011c4:	5b                   	pop    %ebx
400011c5:	5e                   	pop    %esi
400011c6:	5f                   	pop    %edi
400011c7:	5d                   	pop    %ebp
400011c8:	c3                   	ret
400011c9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
400011d0:	0f bd c8             	bsr    %eax,%ecx
400011d3:	83 f1 1f             	xor    $0x1f,%ecx
400011d6:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
400011d9:	75 45                	jne    40001220 <__umoddi3+0xa0>
400011db:	39 d8                	cmp    %ebx,%eax
400011dd:	0f 82 d5 00 00 00    	jb     400012b8 <__umoddi3+0x138>
400011e3:	39 fe                	cmp    %edi,%esi
400011e5:	0f 83 cd 00 00 00    	jae    400012b8 <__umoddi3+0x138>
400011eb:	8b 45 e0             	mov    -0x20(%ebp),%eax
400011ee:	83 c4 2c             	add    $0x2c,%esp
400011f1:	5b                   	pop    %ebx
400011f2:	5e                   	pop    %esi
400011f3:	5f                   	pop    %edi
400011f4:	5d                   	pop    %ebp
400011f5:	c3                   	ret
400011f6:	66 90                	xchg   %ax,%ax
400011f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
400011ff:	00 
40001200:	89 f9                	mov    %edi,%ecx
40001202:	85 ff                	test   %edi,%edi
40001204:	75 0b                	jne    40001211 <__umoddi3+0x91>
40001206:	b8 01 00 00 00       	mov    $0x1,%eax
4000120b:	31 d2                	xor    %edx,%edx
4000120d:	f7 f7                	div    %edi
4000120f:	89 c1                	mov    %eax,%ecx
40001211:	89 d8                	mov    %ebx,%eax
40001213:	31 d2                	xor    %edx,%edx
40001215:	f7 f1                	div    %ecx
40001217:	89 f0                	mov    %esi,%eax
40001219:	f7 f1                	div    %ecx
4000121b:	eb 8a                	jmp    400011a7 <__umoddi3+0x27>
4000121d:	8d 76 00             	lea    0x0(%esi),%esi
40001220:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
40001224:	ba 20 00 00 00       	mov    $0x20,%edx
40001229:	2b 55 e4             	sub    -0x1c(%ebp),%edx
4000122c:	89 55 e0             	mov    %edx,-0x20(%ebp)
4000122f:	d3 e0                	shl    %cl,%eax
40001231:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
40001235:	89 45 dc             	mov    %eax,-0x24(%ebp)
40001238:	89 f8                	mov    %edi,%eax
4000123a:	8b 55 dc             	mov    -0x24(%ebp),%edx
4000123d:	d3 e8                	shr    %cl,%eax
4000123f:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
40001243:	09 c2                	or     %eax,%edx
40001245:	d3 e7                	shl    %cl,%edi
40001247:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
4000124b:	89 55 dc             	mov    %edx,-0x24(%ebp)
4000124e:	89 da                	mov    %ebx,%edx
40001250:	89 7d d8             	mov    %edi,-0x28(%ebp)
40001253:	89 f7                	mov    %esi,%edi
40001255:	d3 ea                	shr    %cl,%edx
40001257:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
4000125b:	d3 e3                	shl    %cl,%ebx
4000125d:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
40001261:	d3 ef                	shr    %cl,%edi
40001263:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
40001267:	89 f8                	mov    %edi,%eax
40001269:	d3 e6                	shl    %cl,%esi
4000126b:	09 d8                	or     %ebx,%eax
4000126d:	f7 75 dc             	divl   -0x24(%ebp)
40001270:	89 d3                	mov    %edx,%ebx
40001272:	89 75 d4             	mov    %esi,-0x2c(%ebp)
40001275:	89 f7                	mov    %esi,%edi
40001277:	f7 65 d8             	mull   -0x28(%ebp)
4000127a:	89 c6                	mov    %eax,%esi
4000127c:	89 d1                	mov    %edx,%ecx
4000127e:	39 d3                	cmp    %edx,%ebx
40001280:	72 06                	jb     40001288 <__umoddi3+0x108>
40001282:	75 0e                	jne    40001292 <__umoddi3+0x112>
40001284:	39 c7                	cmp    %eax,%edi
40001286:	73 0a                	jae    40001292 <__umoddi3+0x112>
40001288:	2b 45 d8             	sub    -0x28(%ebp),%eax
4000128b:	1b 55 dc             	sbb    -0x24(%ebp),%edx
4000128e:	89 d1                	mov    %edx,%ecx
40001290:	89 c6                	mov    %eax,%esi
40001292:	8b 45 d4             	mov    -0x2c(%ebp),%eax
40001295:	29 f0                	sub    %esi,%eax
40001297:	19 cb                	sbb    %ecx,%ebx
40001299:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
4000129d:	89 da                	mov    %ebx,%edx
4000129f:	d3 e2                	shl    %cl,%edx
400012a1:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
400012a5:	d3 e8                	shr    %cl,%eax
400012a7:	d3 eb                	shr    %cl,%ebx
400012a9:	09 d0                	or     %edx,%eax
400012ab:	89 da                	mov    %ebx,%edx
400012ad:	83 c4 2c             	add    $0x2c,%esp
400012b0:	5b                   	pop    %ebx
400012b1:	5e                   	pop    %esi
400012b2:	5f                   	pop    %edi
400012b3:	5d                   	pop    %ebp
400012b4:	c3                   	ret
400012b5:	8d 76 00             	lea    0x0(%esi),%esi
400012b8:	89 da                	mov    %ebx,%edx
400012ba:	29 fe                	sub    %edi,%esi
400012bc:	19 c2                	sbb    %eax,%edx
400012be:	89 75 e0             	mov    %esi,-0x20(%ebp)
400012c1:	e9 25 ff ff ff       	jmp    400011eb <__umoddi3+0x6b>
