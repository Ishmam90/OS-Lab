
obj/user/fstest/fstest:     file format elf32-i386


Disassembly of section .text:

40000000 <main>:

    printf("=====bigdir ok=====\n\n");
}

int main(int argc, char *argv[])
{
40000000:	53                   	push   %ebx
static gcc_inline int sys_open(char *path, int omode)
{
    int errno;
    int fd;

    asm volatile ("int %2"
40000001:	bb 73 37 00 40       	mov    $0x40003773,%ebx
40000006:	83 ec 04             	sub    $0x4,%esp
    printf("*******usertests starting*******\n\n");
40000009:	c7 04 24 80 3d 00 40 	movl   $0x40003d80,(%esp)
40000010:	e8 3b 03 00 00       	call   40000350 <printf>

    printf("=====test file usertests.ran does not exists=====\n");
40000015:	c7 04 24 a4 3d 00 40 	movl   $0x40003da4,(%esp)
4000001c:	e8 2f 03 00 00       	call   40000350 <printf>
40000021:	b8 03 00 00 00       	mov    $0x3,%eax
40000026:	31 c9                	xor    %ecx,%ecx
40000028:	cd 30                	int    $0x30
4000002a:	89 da                	mov    %ebx,%edx

    if (open("usertests.ran", O_RDONLY) >= 0) {
4000002c:	f7 d2                	not    %edx
4000002e:	c1 ea 1f             	shr    $0x1f,%edx
40000031:	84 d2                	test   %dl,%dl
40000033:	74 08                	je     4000003d <main+0x3d>
40000035:	85 c0                	test   %eax,%eax
40000037:	0f 84 83 00 00 00    	je     400000c0 <main+0xc0>
        printf("already ran user tests (file usertests.ran exists) "
               "-- recreate certikos_disk.img\n");
        exit(1);
    }
    printf("=====test file usertests.ran does not exists: ok\n\n");
4000003d:	c7 04 24 2c 3e 00 40 	movl   $0x40003e2c,(%esp)
40000044:	bb 73 37 00 40       	mov    $0x40003773,%ebx
40000049:	e8 02 03 00 00       	call   40000350 <printf>
4000004e:	b8 03 00 00 00       	mov    $0x3,%eax
40000053:	b9 00 02 00 00       	mov    $0x200,%ecx
40000058:	cd 30                	int    $0x30
                    "a" (SYS_open),
                    "b" (path),
                    "c" (omode)
                  : "cc", "memory");

    return errno ? -1 : fd;
4000005a:	85 c0                	test   %eax,%eax
    asm volatile ("int %2"
4000005c:	89 da                	mov    %ebx,%edx
    return errno ? -1 : fd;
4000005e:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
40000063:	0f 45 d0             	cmovne %eax,%edx
    asm volatile ("int %2"
40000066:	b8 04 00 00 00       	mov    $0x4,%eax
4000006b:	89 d3                	mov    %edx,%ebx
4000006d:	cd 30                	int    $0x30
    close(open("usertests.ran", O_CREATE));

    smallfile();
4000006f:	e8 ec 0f 00 00       	call   40001060 <smallfile>
    bigfile1();
40000074:	e8 e7 11 00 00       	call   40001260 <bigfile1>
    createtest();
40000079:	e8 22 14 00 00       	call   400014a0 <createtest>

    rmdot();
4000007e:	66 90                	xchg   %ax,%ax
40000080:	e8 bb 14 00 00       	call   40001540 <rmdot>
    fourteen();
40000085:	e8 e6 15 00 00       	call   40001670 <fourteen>
    bigfile2();
4000008a:	e8 71 17 00 00       	call   40001800 <bigfile2>
    subdir();
4000008f:	90                   	nop
40000090:	e8 bb 19 00 00       	call   40001a50 <subdir>
    linktest();
40000095:	e8 16 21 00 00       	call   400021b0 <linktest>
    unlinkread();
4000009a:	e8 81 23 00 00       	call   40002420 <unlinkread>
    dirfile();
4000009f:	90                   	nop
400000a0:	e8 7b 25 00 00       	call   40002620 <dirfile>
    iref();
400000a5:	e8 66 27 00 00       	call   40002810 <iref>
    bigdir();  // slow
400000aa:	e8 91 28 00 00       	call   40002940 <bigdir>
    printf("*******end of tests*******\n");
400000af:	c7 04 24 81 37 00 40 	movl   $0x40003781,(%esp)
400000b6:	e8 95 02 00 00       	call   40000350 <printf>
    return 0;
400000bb:	31 c0                	xor    %eax,%eax
}
400000bd:	5a                   	pop    %edx
400000be:	5b                   	pop    %ebx
400000bf:	c3                   	ret
        printf("already ran user tests (file usertests.ran exists) "
400000c0:	c7 04 24 d8 3d 00 40 	movl   $0x40003dd8,(%esp)
400000c7:	e8 84 02 00 00       	call   40000350 <printf>
        exit(1);
400000cc:	b8 01 00 00 00       	mov    $0x1,%eax
400000d1:	eb ea                	jmp    400000bd <main+0xbd>

400000d3 <_start>:
_start:
	/*
	 * If there are arguments on the stack, then the current stack will not
	 * be aligned to a nice big power-of-two boundary.
	 */
	testl	$0x0fffffff, %esp
400000d3:	f7 c4 ff ff ff 0f    	test   $0xfffffff,%esp
	jnz	args_exist
400000d9:	75 04                	jne    400000df <args_exist>

400000db <noargs>:

noargs:
	/* If no arguments are on the stack, push two dummy zero. */
	pushl	$0
400000db:	6a 00                	push   $0x0
	pushl	$0
400000dd:	6a 00                	push   $0x0

400000df <args_exist>:

args_exist:
	/* Jump to the C part. */
	call	main
400000df:	e8 1c ff ff ff       	call   40000000 <main>

	/* When returning, push the return value on the stack. */
	pushl	%eax
400000e4:	50                   	push   %eax
	/* Give the CPU to another process once main returns. */
	call	yield
400000e5:	e8 06 0a 00 00       	call   40000af0 <yield>

400000ea <spin>:
spin:
	jmp	spin
400000ea:	eb fe                	jmp    400000ea <spin>
400000ec:	66 90                	xchg   %ax,%ax
400000ee:	66 90                	xchg   %ax,%ax

400000f0 <debug>:
#include <proc.h>
#include <stdarg.h>
#include <stdio.h>

void debug(const char *file, int line, const char *fmt, ...)
{
400000f0:	83 ec 0c             	sub    $0xc,%esp
    va_list ap;
    va_start(ap, fmt);
    printf("[D] %s:%d: ", file, line);
400000f3:	c7 04 24 18 2d 00 40 	movl   $0x40002d18,(%esp)
400000fa:	8b 44 24 14          	mov    0x14(%esp),%eax
400000fe:	89 44 24 08          	mov    %eax,0x8(%esp)
40000102:	8b 44 24 10          	mov    0x10(%esp),%eax
40000106:	89 44 24 04          	mov    %eax,0x4(%esp)
4000010a:	e8 41 02 00 00       	call   40000350 <printf>
    vcprintf(fmt, ap);
4000010f:	8d 44 24 1c          	lea    0x1c(%esp),%eax
40000113:	89 44 24 04          	mov    %eax,0x4(%esp)
40000117:	8b 44 24 18          	mov    0x18(%esp),%eax
4000011b:	89 04 24             	mov    %eax,(%esp)
4000011e:	e8 bd 01 00 00       	call   400002e0 <vcprintf>
    va_end(ap);
}
40000123:	83 c4 0c             	add    $0xc,%esp
40000126:	c3                   	ret
40000127:	90                   	nop
40000128:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000012f:	00 

40000130 <warn>:

void warn(const char *file, int line, const char *fmt, ...)
{
40000130:	83 ec 0c             	sub    $0xc,%esp
    va_list ap;
    va_start(ap, fmt);
    printf("[W] %s:%d: ", file, line);
40000133:	c7 04 24 24 2d 00 40 	movl   $0x40002d24,(%esp)
4000013a:	8b 44 24 14          	mov    0x14(%esp),%eax
4000013e:	89 44 24 08          	mov    %eax,0x8(%esp)
40000142:	8b 44 24 10          	mov    0x10(%esp),%eax
40000146:	89 44 24 04          	mov    %eax,0x4(%esp)
4000014a:	e8 01 02 00 00       	call   40000350 <printf>
    vcprintf(fmt, ap);
4000014f:	8d 44 24 1c          	lea    0x1c(%esp),%eax
40000153:	89 44 24 04          	mov    %eax,0x4(%esp)
40000157:	8b 44 24 18          	mov    0x18(%esp),%eax
4000015b:	89 04 24             	mov    %eax,(%esp)
4000015e:	e8 7d 01 00 00       	call   400002e0 <vcprintf>
    va_end(ap);
}
40000163:	83 c4 0c             	add    $0xc,%esp
40000166:	c3                   	ret
40000167:	90                   	nop
40000168:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000016f:	00 

40000170 <panic>:

void panic(const char *file, int line, const char *fmt, ...)
{
40000170:	83 ec 0c             	sub    $0xc,%esp
    va_list ap;
    va_start(ap, fmt);
    printf("[P] %s:%d: ", file, line);
40000173:	c7 04 24 30 2d 00 40 	movl   $0x40002d30,(%esp)
4000017a:	8b 44 24 14          	mov    0x14(%esp),%eax
4000017e:	89 44 24 08          	mov    %eax,0x8(%esp)
40000182:	8b 44 24 10          	mov    0x10(%esp),%eax
40000186:	89 44 24 04          	mov    %eax,0x4(%esp)
4000018a:	e8 c1 01 00 00       	call   40000350 <printf>
    vcprintf(fmt, ap);
4000018f:	8d 44 24 1c          	lea    0x1c(%esp),%eax
40000193:	89 44 24 04          	mov    %eax,0x4(%esp)
40000197:	8b 44 24 18          	mov    0x18(%esp),%eax
4000019b:	89 04 24             	mov    %eax,(%esp)
4000019e:	e8 3d 01 00 00       	call   400002e0 <vcprintf>
400001a3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
400001a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
400001af:	00 
    va_end(ap);

    while (1)
        yield();
400001b0:	e8 3b 09 00 00       	call   40000af0 <yield>
    while (1)
400001b5:	eb f9                	jmp    400001b0 <panic+0x40>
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
400003ff:	e8 cc 27 00 00       	call   40002bd0 <__umoddi3>
40000404:	0f be 80 3c 2d 00 40 	movsbl 0x40002d3c(%eax),%eax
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
4000045f:	e8 4c 26 00 00       	call   40002ab0 <__udivdi3>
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
40000530:	ff 24 85 b4 37 00 40 	jmp    *0x400037b4(,%eax,4)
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
400008aa:	bb 4e 2d 00 40       	mov    $0x40002d4e,%ebx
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
40000920:	c7 04 24 4d 2d 00 40 	movl   $0x40002d4d,(%esp)
40000927:	89 4c 24 2c          	mov    %ecx,0x2c(%esp)
4000092b:	e8 80 02 00 00       	call   40000bb0 <strnlen>
                p = "(null)";
40000930:	ba 4d 2d 00 40       	mov    $0x40002d4d,%edx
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
    asm volatile ("int %2"
40000ad1:	b8 01 00 00 00       	mov    $0x1,%eax
40000ad6:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
40000ada:	8b 5c 24 08          	mov    0x8(%esp),%ebx
40000ade:	cd 30                	int    $0x30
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

40001060 <smallfile>:
{
40001060:	83 ec 20             	sub    $0x20,%esp
    printf("=====small file test=====\n");
40001063:	c7 04 24 54 2d 00 40 	movl   $0x40002d54,(%esp)
{
4000106a:	89 5c 24 10          	mov    %ebx,0x10(%esp)
    asm volatile ("int %2"
4000106e:	bb 6f 2d 00 40       	mov    $0x40002d6f,%ebx
    printf("=====small file test=====\n");
40001073:	e8 d8 f2 ff ff       	call   40000350 <printf>
40001078:	b8 03 00 00 00       	mov    $0x3,%eax
4000107d:	b9 02 02 00 00       	mov    $0x202,%ecx
40001082:	cd 30                	int    $0x30
    if (fd >= 0) {
40001084:	85 c0                	test   %eax,%eax
40001086:	0f 85 28 01 00 00    	jne    400011b4 <smallfile+0x154>
4000108c:	89 74 24 14          	mov    %esi,0x14(%esp)
40001090:	89 d8                	mov    %ebx,%eax
40001092:	89 de                	mov    %ebx,%esi
40001094:	f7 d0                	not    %eax
40001096:	c1 e8 1f             	shr    $0x1f,%eax
40001099:	84 c0                	test   %al,%al
4000109b:	0f 84 0f 01 00 00    	je     400011b0 <smallfile+0x150>
        printf("create small succeeded; ok, fd: %d\n", fd);
400010a1:	89 5c 24 04          	mov    %ebx,0x4(%esp)
400010a5:	c7 04 24 0c 39 00 40 	movl   $0x4000390c,(%esp)
400010ac:	89 6c 24 1c          	mov    %ebp,0x1c(%esp)
    for (i = 0; i < 100; i++) {
400010b0:	31 ed                	xor    %ebp,%ebp
        printf("create small succeeded; ok, fd: %d\n", fd);
400010b2:	e8 99 f2 ff ff       	call   40000350 <printf>
    asm volatile ("int %2"
400010b7:	b8 06 00 00 00       	mov    $0x6,%eax
400010bc:	89 f3                	mov    %esi,%ebx
400010be:	b9 92 2d 00 40       	mov    $0x40002d92,%ecx
400010c3:	ba 0a 00 00 00       	mov    $0xa,%edx
400010c8:	cd 30                	int    $0x30
    return errno ? -1 : ret;
400010ca:	85 c0                	test   %eax,%eax
    asm volatile ("int %2"
400010cc:	89 da                	mov    %ebx,%edx
    return errno ? -1 : ret;
400010ce:	0f 85 bc 00 00 00    	jne    40001190 <smallfile+0x130>
        if (write(fd, "aaaaaaaaaa", 10) != 10) {
400010d4:	83 fb 0a             	cmp    $0xa,%ebx
400010d7:	0f 85 b3 00 00 00    	jne    40001190 <smallfile+0x130>
    asm volatile ("int %2"
400010dd:	b8 06 00 00 00       	mov    $0x6,%eax
400010e2:	89 f3                	mov    %esi,%ebx
400010e4:	b9 9d 2d 00 40       	mov    $0x40002d9d,%ecx
400010e9:	cd 30                	int    $0x30
400010eb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
    return errno ? -1 : ret;
400010ef:	85 c0                	test   %eax,%eax
400010f1:	0f 85 d9 00 00 00    	jne    400011d0 <smallfile+0x170>
        if (write(fd, "bbbbbbbbbb", 10) != 10) {
400010f7:	83 7c 24 08 0a       	cmpl   $0xa,0x8(%esp)
400010fc:	0f 85 ce 00 00 00    	jne    400011d0 <smallfile+0x170>
    for (i = 0; i < 100; i++) {
40001102:	45                   	inc    %ebp
40001103:	83 fd 64             	cmp    $0x64,%ebp
40001106:	75 af                	jne    400010b7 <smallfile+0x57>
    printf("writes ok\n");
40001108:	c7 04 24 a8 2d 00 40 	movl   $0x40002da8,(%esp)
    asm volatile ("int %2"
4000110f:	89 f3                	mov    %esi,%ebx
40001111:	89 44 24 0c          	mov    %eax,0xc(%esp)
40001115:	e8 36 f2 ff ff       	call   40000350 <printf>
4000111a:	b8 04 00 00 00       	mov    $0x4,%eax
4000111f:	cd 30                	int    $0x30
    asm volatile ("int %2"
40001121:	b8 03 00 00 00       	mov    $0x3,%eax
40001126:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
4000112a:	bb 6f 2d 00 40       	mov    $0x40002d6f,%ebx
4000112f:	cd 30                	int    $0x30
    if (fd >= 0) {
40001131:	89 da                	mov    %ebx,%edx
40001133:	89 de                	mov    %ebx,%esi
40001135:	f7 d2                	not    %edx
40001137:	c1 ea 1f             	shr    $0x1f,%edx
4000113a:	84 d2                	test   %dl,%dl
4000113c:	0f 84 ae 00 00 00    	je     400011f0 <smallfile+0x190>
40001142:	85 c0                	test   %eax,%eax
40001144:	0f 85 a6 00 00 00    	jne    400011f0 <smallfile+0x190>
        printf("open small succeeded ok\n");
4000114a:	c7 04 24 b3 2d 00 40 	movl   $0x40002db3,(%esp)
40001151:	e8 fa f1 ff ff       	call   40000350 <printf>
    asm volatile ("int %2"
40001156:	b8 05 00 00 00       	mov    $0x5,%eax
4000115b:	b9 40 50 00 40       	mov    $0x40005040,%ecx
40001160:	ba d0 07 00 00       	mov    $0x7d0,%edx
40001165:	cd 30                	int    $0x30
    if (i == 2000) {
40001167:	81 fb d0 07 00 00    	cmp    $0x7d0,%ebx
4000116d:	75 08                	jne    40001177 <smallfile+0x117>
4000116f:	85 c0                	test   %eax,%eax
40001171:	0f 84 8f 00 00 00    	je     40001206 <smallfile+0x1a6>
        printf("read failed\n");
40001177:	c7 04 24 15 35 00 40 	movl   $0x40003515,(%esp)
4000117e:	e8 cd f1 ff ff       	call   40000350 <printf>
40001183:	8b 74 24 14          	mov    0x14(%esp),%esi
40001187:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
        exit();
4000118b:	eb 1b                	jmp    400011a8 <smallfile+0x148>
4000118d:	8d 76 00             	lea    0x0(%esi),%esi
            printf("error: write aa %d new file failed\n", i);
40001190:	89 6c 24 04          	mov    %ebp,0x4(%esp)
40001194:	c7 04 24 30 39 00 40 	movl   $0x40003930,(%esp)
4000119b:	e8 b0 f1 ff ff       	call   40000350 <printf>
            exit();
400011a0:	8b 74 24 14          	mov    0x14(%esp),%esi
400011a4:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
}
400011a8:	8b 5c 24 10          	mov    0x10(%esp),%ebx
400011ac:	83 c4 20             	add    $0x20,%esp
400011af:	c3                   	ret
400011b0:	8b 74 24 14          	mov    0x14(%esp),%esi
        printf("error: create small failed!\n");
400011b4:	c7 04 24 75 2d 00 40 	movl   $0x40002d75,(%esp)
400011bb:	e8 90 f1 ff ff       	call   40000350 <printf>
}
400011c0:	8b 5c 24 10          	mov    0x10(%esp),%ebx
400011c4:	83 c4 20             	add    $0x20,%esp
400011c7:	c3                   	ret
400011c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
400011cf:	00 
            printf("error: write bb %d new file failed\n", i);
400011d0:	89 6c 24 04          	mov    %ebp,0x4(%esp)
400011d4:	c7 04 24 54 39 00 40 	movl   $0x40003954,(%esp)
400011db:	e8 70 f1 ff ff       	call   40000350 <printf>
            exit();
400011e0:	8b 74 24 14          	mov    0x14(%esp),%esi
400011e4:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
}
400011e8:	8b 5c 24 10          	mov    0x10(%esp),%ebx
400011ec:	83 c4 20             	add    $0x20,%esp
400011ef:	c3                   	ret
        printf("error: open small failed!\n");
400011f0:	c7 04 24 cc 2d 00 40 	movl   $0x40002dcc,(%esp)
400011f7:	e8 54 f1 ff ff       	call   40000350 <printf>
        exit();
400011fc:	8b 74 24 14          	mov    0x14(%esp),%esi
40001200:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
40001204:	eb a2                	jmp    400011a8 <smallfile+0x148>
        printf("read succeeded ok\n");
40001206:	c7 04 24 e7 2d 00 40 	movl   $0x40002de7,(%esp)
    asm volatile ("int %2"
4000120d:	89 f3                	mov    %esi,%ebx
4000120f:	e8 3c f1 ff ff       	call   40000350 <printf>
40001214:	b8 04 00 00 00       	mov    $0x4,%eax
40001219:	cd 30                	int    $0x30
    asm volatile ("int %2"
4000121b:	bb 6f 2d 00 40       	mov    $0x40002d6f,%ebx
40001220:	8b 44 24 08          	mov    0x8(%esp),%eax
40001224:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40001226:	85 c0                	test   %eax,%eax
40001228:	75 19                	jne    40001243 <smallfile+0x1e3>
    printf("=====small file test ok=====\n\n");
4000122a:	c7 04 24 78 39 00 40 	movl   $0x40003978,(%esp)
40001231:	e8 1a f1 ff ff       	call   40000350 <printf>
40001236:	8b 74 24 14          	mov    0x14(%esp),%esi
4000123a:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
4000123e:	e9 65 ff ff ff       	jmp    400011a8 <smallfile+0x148>
        printf("unlink small failed\n");
40001243:	c7 04 24 fa 2d 00 40 	movl   $0x40002dfa,(%esp)
4000124a:	e8 01 f1 ff ff       	call   40000350 <printf>
        exit();
4000124f:	8b 74 24 14          	mov    0x14(%esp),%esi
40001253:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
40001257:	e9 4c ff ff ff       	jmp    400011a8 <smallfile+0x148>
4000125c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

40001260 <bigfile1>:
{
40001260:	83 ec 20             	sub    $0x20,%esp
    printf("=====big files test=====\n");
40001263:	c7 04 24 0f 2e 00 40 	movl   $0x40002e0f,(%esp)
{
4000126a:	89 5c 24 10          	mov    %ebx,0x10(%esp)
    asm volatile ("int %2"
4000126e:	bb 94 2e 00 40       	mov    $0x40002e94,%ebx
    printf("=====big files test=====\n");
40001273:	e8 d8 f0 ff ff       	call   40000350 <printf>
40001278:	b8 03 00 00 00       	mov    $0x3,%eax
4000127d:	b9 02 02 00 00       	mov    $0x202,%ecx
40001282:	cd 30                	int    $0x30
    if (fd < 0) {
40001284:	85 c0                	test   %eax,%eax
40001286:	0f 85 08 01 00 00    	jne    40001394 <bigfile1+0x134>
4000128c:	89 7c 24 18          	mov    %edi,0x18(%esp)
40001290:	89 d8                	mov    %ebx,%eax
40001292:	89 df                	mov    %ebx,%edi
40001294:	c1 e8 1f             	shr    $0x1f,%eax
40001297:	84 c0                	test   %al,%al
40001299:	0f 85 f1 00 00 00    	jne    40001390 <bigfile1+0x130>
4000129f:	89 74 24 14          	mov    %esi,0x14(%esp)
    asm volatile ("int %2"
400012a3:	ba 00 02 00 00       	mov    $0x200,%edx
    for (i = 0; i < MAXFILE; i++) {
400012a8:	31 f6                	xor    %esi,%esi
400012aa:	89 6c 24 1c          	mov    %ebp,0x1c(%esp)
400012ae:	bd 06 00 00 00       	mov    $0x6,%ebp
        ((int *) buf)[0] = i;
400012b3:	89 35 40 50 00 40    	mov    %esi,0x40005040
400012b9:	89 e8                	mov    %ebp,%eax
400012bb:	89 fb                	mov    %edi,%ebx
400012bd:	b9 40 50 00 40       	mov    $0x40005040,%ecx
400012c2:	cd 30                	int    $0x30
400012c4:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
    return errno ? -1 : ret;
400012c8:	85 c0                	test   %eax,%eax
    asm volatile ("int %2"
400012ca:	89 c1                	mov    %eax,%ecx
    return errno ? -1 : ret;
400012cc:	74 2a                	je     400012f8 <bigfile1+0x98>
            printf("error: write big file failed\n", i);
400012ce:	89 74 24 04          	mov    %esi,0x4(%esp)
400012d2:	c7 04 24 44 2e 00 40 	movl   $0x40002e44,(%esp)
400012d9:	e8 72 f0 ff ff       	call   40000350 <printf>
            exit();
400012de:	8b 74 24 14          	mov    0x14(%esp),%esi
400012e2:	8b 7c 24 18          	mov    0x18(%esp),%edi
400012e6:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
}
400012ea:	8b 5c 24 10          	mov    0x10(%esp),%ebx
400012ee:	83 c4 20             	add    $0x20,%esp
400012f1:	c3                   	ret
400012f2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        if (write(fd, buf, 512) != 512) {
400012f8:	81 7c 24 0c 00 02 00 	cmpl   $0x200,0xc(%esp)
400012ff:	00 
40001300:	75 cc                	jne    400012ce <bigfile1+0x6e>
    for (i = 0; i < MAXFILE; i++) {
40001302:	46                   	inc    %esi
40001303:	81 fe 8c 00 00 00    	cmp    $0x8c,%esi
40001309:	75 a8                	jne    400012b3 <bigfile1+0x53>
    asm volatile ("int %2"
4000130b:	b8 04 00 00 00       	mov    $0x4,%eax
40001310:	89 fb                	mov    %edi,%ebx
40001312:	cd 30                	int    $0x30
    asm volatile ("int %2"
40001314:	b8 03 00 00 00       	mov    $0x3,%eax
40001319:	bb 94 2e 00 40       	mov    $0x40002e94,%ebx
4000131e:	cd 30                	int    $0x30
    if (fd < 0) {
40001320:	85 c0                	test   %eax,%eax
40001322:	89 df                	mov    %ebx,%edi
40001324:	0f 85 d4 00 00 00    	jne    400013fe <bigfile1+0x19e>
4000132a:	89 d8                	mov    %ebx,%eax
4000132c:	c1 e8 1f             	shr    $0x1f,%eax
4000132f:	84 c0                	test   %al,%al
40001331:	0f 85 c7 00 00 00    	jne    400013fe <bigfile1+0x19e>
    asm volatile ("int %2"
40001337:	8b 54 24 0c          	mov    0xc(%esp),%edx
4000133b:	b8 05 00 00 00       	mov    $0x5,%eax
40001340:	b9 40 50 00 40       	mov    $0x40005040,%ecx
40001345:	cd 30                	int    $0x30
    return errno ? -1 : ret;
40001347:	85 c0                	test   %eax,%eax
    asm volatile ("int %2"
40001349:	89 da                	mov    %ebx,%edx
4000134b:	89 c6                	mov    %eax,%esi
4000134d:	bd 05 00 00 00       	mov    $0x5,%ebp
    return errno ? -1 : ret;
40001352:	74 6e                	je     400013c2 <bigfile1+0x162>
40001354:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
40001358:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000135f:	00 
40001360:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
            printf("read failed %d\n", i);
40001365:	89 44 24 04          	mov    %eax,0x4(%esp)
40001369:	c7 04 24 98 2e 00 40 	movl   $0x40002e98,(%esp)
40001370:	e8 db ef ff ff       	call   40000350 <printf>
            exit();
40001375:	8b 74 24 14          	mov    0x14(%esp),%esi
40001379:	8b 7c 24 18          	mov    0x18(%esp),%edi
4000137d:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
40001381:	e9 64 ff ff ff       	jmp    400012ea <bigfile1+0x8a>
40001386:	66 90                	xchg   %ax,%ax
40001388:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000138f:	00 
40001390:	8b 7c 24 18          	mov    0x18(%esp),%edi
        printf("error: create big failed!\n");
40001394:	c7 04 24 29 2e 00 40 	movl   $0x40002e29,(%esp)
4000139b:	e8 b0 ef ff ff       	call   40000350 <printf>
}
400013a0:	8b 5c 24 10          	mov    0x10(%esp),%ebx
400013a4:	83 c4 20             	add    $0x20,%esp
400013a7:	c3                   	ret
400013a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
400013af:	00 
        n++;
400013b0:	46                   	inc    %esi
    asm volatile ("int %2"
400013b1:	89 e8                	mov    %ebp,%eax
400013b3:	89 fb                	mov    %edi,%ebx
400013b5:	b9 40 50 00 40       	mov    $0x40005040,%ecx
400013ba:	cd 30                	int    $0x30
    return errno ? -1 : ret;
400013bc:	85 c0                	test   %eax,%eax
    asm volatile ("int %2"
400013be:	89 da                	mov    %ebx,%edx
    return errno ? -1 : ret;
400013c0:	75 9e                	jne    40001360 <bigfile1+0x100>
        if (i == 0) {
400013c2:	85 d2                	test   %edx,%edx
400013c4:	89 d0                	mov    %edx,%eax
400013c6:	74 53                	je     4000141b <bigfile1+0x1bb>
        } else if (i != 512) {
400013c8:	81 fa 00 02 00 00    	cmp    $0x200,%edx
400013ce:	75 95                	jne    40001365 <bigfile1+0x105>
        if (((int *) buf)[0] != n) {
400013d0:	a1 40 50 00 40       	mov    0x40005040,%eax
400013d5:	39 f0                	cmp    %esi,%eax
400013d7:	74 d7                	je     400013b0 <bigfile1+0x150>
            printf("read content of block %d is %d\n", n, ((int *) buf)[0]);
400013d9:	89 74 24 04          	mov    %esi,0x4(%esp)
400013dd:	89 44 24 08          	mov    %eax,0x8(%esp)
400013e1:	c7 04 24 98 39 00 40 	movl   $0x40003998,(%esp)
400013e8:	e8 63 ef ff ff       	call   40000350 <printf>
            exit();
400013ed:	8b 74 24 14          	mov    0x14(%esp),%esi
400013f1:	8b 7c 24 18          	mov    0x18(%esp),%edi
400013f5:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
400013f9:	e9 ec fe ff ff       	jmp    400012ea <bigfile1+0x8a>
        printf("error: open big failed!\n");
400013fe:	c7 04 24 62 2e 00 40 	movl   $0x40002e62,(%esp)
40001405:	e8 46 ef ff ff       	call   40000350 <printf>
        exit();
4000140a:	8b 74 24 14          	mov    0x14(%esp),%esi
4000140e:	8b 7c 24 18          	mov    0x18(%esp),%edi
40001412:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
40001416:	e9 cf fe ff ff       	jmp    400012ea <bigfile1+0x8a>
            if (n == MAXFILE - 1) {
4000141b:	81 fe 8b 00 00 00    	cmp    $0x8b,%esi
40001421:	74 36                	je     40001459 <bigfile1+0x1f9>
    asm volatile ("int %2"
40001423:	b8 04 00 00 00       	mov    $0x4,%eax
40001428:	89 fb                	mov    %edi,%ebx
4000142a:	cd 30                	int    $0x30
    asm volatile ("int %2"
4000142c:	b8 0a 00 00 00       	mov    $0xa,%eax
40001431:	bb 94 2e 00 40       	mov    $0x40002e94,%ebx
40001436:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40001438:	85 c0                	test   %eax,%eax
4000143a:	75 42                	jne    4000147e <bigfile1+0x21e>
    printf("=====big files ok=====\n\n");
4000143c:	c7 04 24 a8 2e 00 40 	movl   $0x40002ea8,(%esp)
40001443:	e8 08 ef ff ff       	call   40000350 <printf>
40001448:	8b 74 24 14          	mov    0x14(%esp),%esi
4000144c:	8b 7c 24 18          	mov    0x18(%esp),%edi
40001450:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
40001454:	e9 91 fe ff ff       	jmp    400012ea <bigfile1+0x8a>
                printf("read only %d blocks from big", n);
40001459:	c7 44 24 04 8b 00 00 	movl   $0x8b,0x4(%esp)
40001460:	00 
40001461:	c7 04 24 7b 2e 00 40 	movl   $0x40002e7b,(%esp)
40001468:	e8 e3 ee ff ff       	call   40000350 <printf>
                exit();
4000146d:	8b 74 24 14          	mov    0x14(%esp),%esi
40001471:	8b 7c 24 18          	mov    0x18(%esp),%edi
40001475:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
40001479:	e9 6c fe ff ff       	jmp    400012ea <bigfile1+0x8a>
        printf("unlink big failed\n");
4000147e:	c7 04 24 c1 2e 00 40 	movl   $0x40002ec1,(%esp)
40001485:	e8 c6 ee ff ff       	call   40000350 <printf>
4000148a:	8b 74 24 14          	mov    0x14(%esp),%esi
4000148e:	8b 7c 24 18          	mov    0x18(%esp),%edi
40001492:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
        exit();
40001496:	e9 4f fe ff ff       	jmp    400012ea <bigfile1+0x8a>
4000149b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

400014a0 <createtest>:
{
400014a0:	83 ec 0c             	sub    $0xc,%esp
    printf("=====many creates, followed by unlink test=====\n");
400014a3:	c7 04 24 b8 39 00 40 	movl   $0x400039b8,(%esp)
{
400014aa:	89 5c 24 04          	mov    %ebx,0x4(%esp)
    name[2] = '\0';
400014ae:	31 db                	xor    %ebx,%ebx
    printf("=====many creates, followed by unlink test=====\n");
400014b0:	e8 9b ee ff ff       	call   40000350 <printf>
    name[0] = 'a';
400014b5:	b1 61                	mov    $0x61,%cl
    name[2] = '\0';
400014b7:	b2 30                	mov    $0x30,%dl
    name[0] = 'a';
400014b9:	88 0d 2a 50 00 40    	mov    %cl,0x4000502a
    asm volatile ("int %2"
400014bf:	b9 02 02 00 00       	mov    $0x202,%ecx
    name[2] = '\0';
400014c4:	88 1d 2c 50 00 40    	mov    %bl,0x4000502c
    for (i = 0; i < 52; i++) {
400014ca:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        name[1] = '0' + i;
400014d0:	88 15 2b 50 00 40    	mov    %dl,0x4000502b
400014d6:	b8 03 00 00 00       	mov    $0x3,%eax
400014db:	bb 2a 50 00 40       	mov    $0x4000502a,%ebx
400014e0:	cd 30                	int    $0x30
    return errno ? -1 : fd;
400014e2:	85 c0                	test   %eax,%eax
400014e4:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
400014e9:	0f 45 d8             	cmovne %eax,%ebx
    asm volatile ("int %2"
400014ec:	b8 04 00 00 00       	mov    $0x4,%eax
400014f1:	cd 30                	int    $0x30
    for (i = 0; i < 52; i++) {
400014f3:	fe c2                	inc    %dl
400014f5:	80 fa 64             	cmp    $0x64,%dl
400014f8:	75 d6                	jne    400014d0 <createtest+0x30>
    name[2] = '\0';
400014fa:	31 d2                	xor    %edx,%edx
    name[0] = 'a';
400014fc:	b0 61                	mov    $0x61,%al
    name[2] = '\0';
400014fe:	88 15 2c 50 00 40    	mov    %dl,0x4000502c
40001504:	b2 30                	mov    $0x30,%dl
    name[0] = 'a';
40001506:	a2 2a 50 00 40       	mov    %al,0x4000502a
    for (i = 0; i < 52; i++) {
4000150b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        name[1] = '0' + i;
40001510:	88 15 2b 50 00 40    	mov    %dl,0x4000502b
    asm volatile ("int %2"
40001516:	b8 0a 00 00 00       	mov    $0xa,%eax
4000151b:	bb 2a 50 00 40       	mov    $0x4000502a,%ebx
40001520:	cd 30                	int    $0x30
    for (i = 0; i < 52; i++) {
40001522:	fe c2                	inc    %dl
40001524:	80 fa 64             	cmp    $0x64,%dl
40001527:	75 e7                	jne    40001510 <createtest+0x70>
    printf("=====many creates, followed by unlink; ok=====\n\n");
40001529:	c7 04 24 ec 39 00 40 	movl   $0x400039ec,(%esp)
40001530:	e8 1b ee ff ff       	call   40000350 <printf>
}
40001535:	8b 5c 24 04          	mov    0x4(%esp),%ebx
40001539:	83 c4 0c             	add    $0xc,%esp
4000153c:	c3                   	ret
4000153d:	8d 76 00             	lea    0x0(%esi),%esi

40001540 <rmdot>:
{
40001540:	83 ec 08             	sub    $0x8,%esp
    printf("=====rmdot test=====\n");
40001543:	c7 04 24 d4 2e 00 40 	movl   $0x40002ed4,(%esp)
{
4000154a:	89 5c 24 04          	mov    %ebx,0x4(%esp)
    asm volatile ("int %2"
4000154e:	bb ea 2e 00 40       	mov    $0x40002eea,%ebx
    printf("=====rmdot test=====\n");
40001553:	e8 f8 ed ff ff       	call   40000350 <printf>
40001558:	b8 07 00 00 00       	mov    $0x7,%eax
4000155d:	cd 30                	int    $0x30
    return errno ? -1 : 0;
4000155f:	85 c0                	test   %eax,%eax
40001561:	75 3d                	jne    400015a0 <rmdot+0x60>
    asm volatile ("int %2"
40001563:	b8 08 00 00 00       	mov    $0x8,%eax
40001568:	bb ea 2e 00 40       	mov    $0x40002eea,%ebx
4000156d:	cd 30                	int    $0x30
    return errno ? -1 : 0;
4000156f:	85 c0                	test   %eax,%eax
40001571:	75 3d                	jne    400015b0 <rmdot+0x70>
    asm volatile ("int %2"
40001573:	b9 0a 00 00 00       	mov    $0xa,%ecx
40001578:	bb 20 32 00 40       	mov    $0x40003220,%ebx
4000157d:	89 c8                	mov    %ecx,%eax
4000157f:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40001581:	85 c0                	test   %eax,%eax
40001583:	75 3b                	jne    400015c0 <rmdot+0x80>
        printf("rm . worked!\n");
40001585:	c7 04 24 15 2f 00 40 	movl   $0x40002f15,(%esp)
4000158c:	e8 bf ed ff ff       	call   40000350 <printf>
}
40001591:	8b 5c 24 04          	mov    0x4(%esp),%ebx
40001595:	83 c4 08             	add    $0x8,%esp
40001598:	c3                   	ret
40001599:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        printf("mkdir dots failed\n");
400015a0:	c7 04 24 ef 2e 00 40 	movl   $0x40002eef,(%esp)
400015a7:	e8 a4 ed ff ff       	call   40000350 <printf>
        exit();
400015ac:	eb e3                	jmp    40001591 <rmdot+0x51>
400015ae:	66 90                	xchg   %ax,%ax
        printf("chdir dots failed\n");
400015b0:	c7 04 24 02 2f 00 40 	movl   $0x40002f02,(%esp)
400015b7:	e8 94 ed ff ff       	call   40000350 <printf>
        exit();
400015bc:	eb d3                	jmp    40001591 <rmdot+0x51>
400015be:	66 90                	xchg   %ax,%ax
    asm volatile ("int %2"
400015c0:	bb 1f 32 00 40       	mov    $0x4000321f,%ebx
400015c5:	89 c8                	mov    %ecx,%eax
400015c7:	cd 30                	int    $0x30
    return errno ? -1 : 0;
400015c9:	85 c0                	test   %eax,%eax
400015cb:	75 0e                	jne    400015db <rmdot+0x9b>
        printf("rm .. worked!\n");
400015cd:	c7 04 24 23 2f 00 40 	movl   $0x40002f23,(%esp)
400015d4:	e8 77 ed ff ff       	call   40000350 <printf>
        exit();
400015d9:	eb b6                	jmp    40001591 <rmdot+0x51>
    asm volatile ("int %2"
400015db:	bb 32 2f 00 40       	mov    $0x40002f32,%ebx
400015e0:	b8 08 00 00 00       	mov    $0x8,%eax
400015e5:	cd 30                	int    $0x30
    return errno ? -1 : 0;
400015e7:	85 c0                	test   %eax,%eax
400015e9:	75 1b                	jne    40001606 <rmdot+0xc6>
    asm volatile ("int %2"
400015eb:	bb 34 2f 00 40       	mov    $0x40002f34,%ebx
400015f0:	89 c8                	mov    %ecx,%eax
400015f2:	cd 30                	int    $0x30
    return errno ? -1 : 0;
400015f4:	85 c0                	test   %eax,%eax
400015f6:	75 1f                	jne    40001617 <rmdot+0xd7>
        printf("unlink dots/. worked!\n");
400015f8:	c7 04 24 4d 2f 00 40 	movl   $0x40002f4d,(%esp)
400015ff:	e8 4c ed ff ff       	call   40000350 <printf>
        exit();
40001604:	eb 8b                	jmp    40001591 <rmdot+0x51>
        printf("chdir '/' failed\n");
40001606:	c7 04 24 3b 2f 00 40 	movl   $0x40002f3b,(%esp)
4000160d:	e8 3e ed ff ff       	call   40000350 <printf>
        exit();
40001612:	e9 7a ff ff ff       	jmp    40001591 <rmdot+0x51>
    asm volatile ("int %2"
40001617:	bb 64 2f 00 40       	mov    $0x40002f64,%ebx
4000161c:	89 c8                	mov    %ecx,%eax
4000161e:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40001620:	85 c0                	test   %eax,%eax
40001622:	75 11                	jne    40001635 <rmdot+0xf5>
        printf("unlink dots/.. worked!\n");
40001624:	c7 04 24 6c 2f 00 40 	movl   $0x40002f6c,(%esp)
4000162b:	e8 20 ed ff ff       	call   40000350 <printf>
        exit();
40001630:	e9 5c ff ff ff       	jmp    40001591 <rmdot+0x51>
    asm volatile ("int %2"
40001635:	89 c8                	mov    %ecx,%eax
40001637:	bb ea 2e 00 40       	mov    $0x40002eea,%ebx
4000163c:	cd 30                	int    $0x30
    return errno ? -1 : 0;
4000163e:	85 c0                	test   %eax,%eax
40001640:	75 11                	jne    40001653 <rmdot+0x113>
    printf("=====rmdot ok=====\n\n");
40001642:	c7 04 24 84 2f 00 40 	movl   $0x40002f84,(%esp)
40001649:	e8 02 ed ff ff       	call   40000350 <printf>
4000164e:	e9 3e ff ff ff       	jmp    40001591 <rmdot+0x51>
        printf("unlink dots failed!\n");
40001653:	c7 04 24 99 2f 00 40 	movl   $0x40002f99,(%esp)
4000165a:	e8 f1 ec ff ff       	call   40000350 <printf>
        exit();
4000165f:	e9 2d ff ff ff       	jmp    40001591 <rmdot+0x51>
40001664:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
40001668:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000166f:	00 

40001670 <fourteen>:
{
40001670:	83 ec 14             	sub    $0x14,%esp
    printf("=====fourteen test=====\n");
40001673:	c7 04 24 ae 2f 00 40 	movl   $0x40002fae,(%esp)
{
4000167a:	89 5c 24 04          	mov    %ebx,0x4(%esp)
    asm volatile ("int %2"
4000167e:	bb f3 2f 00 40       	mov    $0x40002ff3,%ebx
    printf("=====fourteen test=====\n");
40001683:	e8 c8 ec ff ff       	call   40000350 <printf>
40001688:	b8 07 00 00 00       	mov    $0x7,%eax
4000168d:	cd 30                	int    $0x30
    return errno ? -1 : 0;
4000168f:	85 c0                	test   %eax,%eax
40001691:	0f 85 19 01 00 00    	jne    400017b0 <fourteen+0x140>
40001697:	89 6c 24 10          	mov    %ebp,0x10(%esp)
    asm volatile ("int %2"
4000169b:	b8 07 00 00 00       	mov    $0x7,%eax
400016a0:	bb 20 3a 00 40       	mov    $0x40003a20,%ebx
400016a5:	cd 30                	int    $0x30
    return errno ? -1 : 0;
400016a7:	85 c0                	test   %eax,%eax
    asm volatile ("int %2"
400016a9:	89 c5                	mov    %eax,%ebp
    return errno ? -1 : 0;
400016ab:	0f 85 17 01 00 00    	jne    400017c8 <fourteen+0x158>
400016b1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
    asm volatile ("int %2"
400016b5:	bb 40 3a 00 40       	mov    $0x40003a40,%ebx
400016ba:	b9 00 02 00 00       	mov    $0x200,%ecx
400016bf:	b8 03 00 00 00       	mov    $0x3,%eax
400016c4:	cd 30                	int    $0x30
    if (fd < 0) {
400016c6:	89 df                	mov    %ebx,%edi
400016c8:	c1 ef 1f             	shr    $0x1f,%edi
400016cb:	89 f9                	mov    %edi,%ecx
400016cd:	84 c9                	test   %cl,%cl
400016cf:	75 67                	jne    40001738 <fourteen+0xc8>
400016d1:	85 c0                	test   %eax,%eax
400016d3:	75 63                	jne    40001738 <fourteen+0xc8>
400016d5:	89 74 24 08          	mov    %esi,0x8(%esp)
    asm volatile ("int %2"
400016d9:	b8 04 00 00 00       	mov    $0x4,%eax
400016de:	cd 30                	int    $0x30
    asm volatile ("int %2"
400016e0:	b8 03 00 00 00       	mov    $0x3,%eax
400016e5:	bb e0 3a 00 40       	mov    $0x40003ae0,%ebx
400016ea:	89 e9                	mov    %ebp,%ecx
400016ec:	cd 30                	int    $0x30
    if (fd < 0) {
400016ee:	89 de                	mov    %ebx,%esi
400016f0:	c1 ee 1f             	shr    $0x1f,%esi
400016f3:	89 f1                	mov    %esi,%ecx
400016f5:	84 c9                	test   %cl,%cl
400016f7:	75 5f                	jne    40001758 <fourteen+0xe8>
400016f9:	85 c0                	test   %eax,%eax
400016fb:	75 5b                	jne    40001758 <fourteen+0xe8>
    asm volatile ("int %2"
400016fd:	b8 04 00 00 00       	mov    $0x4,%eax
40001702:	cd 30                	int    $0x30
    asm volatile ("int %2"
40001704:	bb e4 2f 00 40       	mov    $0x40002fe4,%ebx
40001709:	b8 07 00 00 00       	mov    $0x7,%eax
4000170e:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40001710:	85 c0                	test   %eax,%eax
40001712:	75 6c                	jne    40001780 <fourteen+0x110>
        printf("mkdir 12345678901234/12345678901234 succeeded!\n");
40001714:	c7 04 24 4c 3b 00 40 	movl   $0x40003b4c,(%esp)
4000171b:	e8 30 ec ff ff       	call   40000350 <printf>
        exit();
40001720:	8b 74 24 08          	mov    0x8(%esp),%esi
40001724:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001728:	8b 6c 24 10          	mov    0x10(%esp),%ebp
}
4000172c:	8b 5c 24 04          	mov    0x4(%esp),%ebx
40001730:	83 c4 14             	add    $0x14,%esp
40001733:	c3                   	ret
40001734:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        printf
40001738:	c7 04 24 a0 3a 00 40 	movl   $0x40003aa0,(%esp)
4000173f:	e8 0c ec ff ff       	call   40000350 <printf>
        exit();
40001744:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001748:	8b 6c 24 10          	mov    0x10(%esp),%ebp
}
4000174c:	8b 5c 24 04          	mov    0x4(%esp),%ebx
40001750:	83 c4 14             	add    $0x14,%esp
40001753:	c3                   	ret
40001754:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        printf
40001758:	c7 04 24 10 3b 00 40 	movl   $0x40003b10,(%esp)
4000175f:	e8 ec eb ff ff       	call   40000350 <printf>
        exit();
40001764:	8b 74 24 08          	mov    0x8(%esp),%esi
40001768:	8b 7c 24 0c          	mov    0xc(%esp),%edi
4000176c:	8b 6c 24 10          	mov    0x10(%esp),%ebp
}
40001770:	8b 5c 24 04          	mov    0x4(%esp),%ebx
40001774:	83 c4 14             	add    $0x14,%esp
40001777:	c3                   	ret
40001778:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000177f:	00 
    asm volatile ("int %2"
40001780:	b8 07 00 00 00       	mov    $0x7,%eax
40001785:	bb 20 3a 00 40       	mov    $0x40003a20,%ebx
4000178a:	cd 30                	int    $0x30
    return errno ? -1 : 0;
4000178c:	85 c0                	test   %eax,%eax
4000178e:	75 4d                	jne    400017dd <fourteen+0x16d>
        printf("mkdir 12345678901234/123456789012345 succeeded!\n");
40001790:	c7 04 24 7c 3b 00 40 	movl   $0x40003b7c,(%esp)
40001797:	e8 b4 eb ff ff       	call   40000350 <printf>
        exit();
4000179c:	8b 74 24 08          	mov    0x8(%esp),%esi
400017a0:	8b 7c 24 0c          	mov    0xc(%esp),%edi
400017a4:	8b 6c 24 10          	mov    0x10(%esp),%ebp
400017a8:	eb 82                	jmp    4000172c <fourteen+0xbc>
400017aa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        printf("mkdir 12345678901234 failed\n");
400017b0:	c7 04 24 c7 2f 00 40 	movl   $0x40002fc7,(%esp)
400017b7:	e8 94 eb ff ff       	call   40000350 <printf>
        exit();
400017bc:	e9 6b ff ff ff       	jmp    4000172c <fourteen+0xbc>
400017c1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        printf("mkdir 12345678901234/123456789012345 failed\n");
400017c8:	c7 04 24 70 3a 00 40 	movl   $0x40003a70,(%esp)
400017cf:	e8 7c eb ff ff       	call   40000350 <printf>
        exit();
400017d4:	8b 6c 24 10          	mov    0x10(%esp),%ebp
400017d8:	e9 4f ff ff ff       	jmp    4000172c <fourteen+0xbc>
    printf("=====fourteen ok=====\n\n");
400017dd:	c7 04 24 02 30 00 40 	movl   $0x40003002,(%esp)
400017e4:	e8 67 eb ff ff       	call   40000350 <printf>
400017e9:	8b 74 24 08          	mov    0x8(%esp),%esi
400017ed:	8b 7c 24 0c          	mov    0xc(%esp),%edi
400017f1:	8b 6c 24 10          	mov    0x10(%esp),%ebp
400017f5:	e9 32 ff ff ff       	jmp    4000172c <fourteen+0xbc>
400017fa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

40001800 <bigfile2>:
{
40001800:	83 ec 1c             	sub    $0x1c,%esp
    printf("=====bigfile test=====\n");
40001803:	c7 04 24 1a 30 00 40 	movl   $0x4000301a,(%esp)
{
4000180a:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
    asm volatile ("int %2"
4000180e:	bb 40 30 00 40       	mov    $0x40003040,%ebx
    printf("=====bigfile test=====\n");
40001813:	e8 38 eb ff ff       	call   40000350 <printf>
40001818:	b8 0a 00 00 00       	mov    $0xa,%eax
4000181d:	cd 30                	int    $0x30
    asm volatile ("int %2"
4000181f:	b8 03 00 00 00       	mov    $0x3,%eax
40001824:	b9 02 02 00 00       	mov    $0x202,%ecx
40001829:	bb 40 30 00 40       	mov    $0x40003040,%ebx
4000182e:	cd 30                	int    $0x30
    if (fd < 0) {
40001830:	85 c0                	test   %eax,%eax
40001832:	0f 85 4c 01 00 00    	jne    40001984 <bigfile2+0x184>
40001838:	89 74 24 10          	mov    %esi,0x10(%esp)
4000183c:	89 d8                	mov    %ebx,%eax
4000183e:	89 de                	mov    %ebx,%esi
40001840:	c1 e8 1f             	shr    $0x1f,%eax
40001843:	84 c0                	test   %al,%al
40001845:	0f 85 35 01 00 00    	jne    40001980 <bigfile2+0x180>
4000184b:	89 7c 24 14          	mov    %edi,0x14(%esp)
    for (i = 0; i < 20; i++) {
4000184f:	31 ff                	xor    %edi,%edi
40001851:	89 6c 24 18          	mov    %ebp,0x18(%esp)
    asm volatile ("int %2"
40001855:	bd 06 00 00 00       	mov    $0x6,%ebp
        memset(buf, i, 600);
4000185a:	89 7c 24 04          	mov    %edi,0x4(%esp)
4000185e:	b8 58 02 00 00       	mov    $0x258,%eax
40001863:	89 f3                	mov    %esi,%ebx
40001865:	89 44 24 08          	mov    %eax,0x8(%esp)
40001869:	c7 04 24 40 50 00 40 	movl   $0x40005040,(%esp)
40001870:	e8 2b f6 ff ff       	call   40000ea0 <memset>
40001875:	ba 58 02 00 00       	mov    $0x258,%edx
4000187a:	89 e8                	mov    %ebp,%eax
4000187c:	b9 40 50 00 40       	mov    $0x40005040,%ecx
40001881:	cd 30                	int    $0x30
    return errno ? -1 : ret;
40001883:	85 c0                	test   %eax,%eax
40001885:	0f 85 cd 00 00 00    	jne    40001958 <bigfile2+0x158>
        if (write(fd, buf, 600) != 600) {
4000188b:	81 fb 58 02 00 00    	cmp    $0x258,%ebx
40001891:	0f 85 c1 00 00 00    	jne    40001958 <bigfile2+0x158>
    for (i = 0; i < 20; i++) {
40001897:	47                   	inc    %edi
40001898:	83 ff 14             	cmp    $0x14,%edi
4000189b:	75 bd                	jne    4000185a <bigfile2+0x5a>
    asm volatile ("int %2"
4000189d:	89 c1                	mov    %eax,%ecx
4000189f:	89 f3                	mov    %esi,%ebx
400018a1:	b8 04 00 00 00       	mov    $0x4,%eax
400018a6:	cd 30                	int    $0x30
    asm volatile ("int %2"
400018a8:	b8 03 00 00 00       	mov    $0x3,%eax
400018ad:	bb 40 30 00 40       	mov    $0x40003040,%ebx
400018b2:	cd 30                	int    $0x30
    if (fd < 0) {
400018b4:	89 df                	mov    %ebx,%edi
400018b6:	89 de                	mov    %ebx,%esi
400018b8:	c1 ef 1f             	shr    $0x1f,%edi
400018bb:	89 fa                	mov    %edi,%edx
400018bd:	84 d2                	test   %dl,%dl
400018bf:	0f 85 db 00 00 00    	jne    400019a0 <bigfile2+0x1a0>
400018c5:	85 c0                	test   %eax,%eax
400018c7:	0f 85 d3 00 00 00    	jne    400019a0 <bigfile2+0x1a0>
    asm volatile ("int %2"
400018cd:	b8 05 00 00 00       	mov    $0x5,%eax
400018d2:	ba 2c 01 00 00       	mov    $0x12c,%edx
400018d7:	b9 40 50 00 40       	mov    $0x40005040,%ecx
400018dc:	cd 30                	int    $0x30
    return errno ? -1 : ret;
400018de:	85 c0                	test   %eax,%eax
    asm volatile ("int %2"
400018e0:	89 da                	mov    %ebx,%edx
400018e2:	89 c5                	mov    %eax,%ebp
    return errno ? -1 : ret;
400018e4:	75 55                	jne    4000193b <bigfile2+0x13b>
    for (i = 0;; i++) {
400018e6:	31 ff                	xor    %edi,%edi
        if (cc < 0) {
400018e8:	85 d2                	test   %edx,%edx
400018ea:	78 4f                	js     4000193b <bigfile2+0x13b>
        if (cc == 0)
400018ec:	0f 84 fc 00 00 00    	je     400019ee <bigfile2+0x1ee>
        if (cc != 300) {
400018f2:	81 fa 2c 01 00 00    	cmp    $0x12c,%edx
400018f8:	0f 85 d6 00 00 00    	jne    400019d4 <bigfile2+0x1d4>
        if (buf[0] != i / 2 || buf[299] != i / 2) {
400018fe:	0f be 05 40 50 00 40 	movsbl 0x40005040,%eax
40001905:	89 f9                	mov    %edi,%ecx
40001907:	d1 f9                	sar    $1,%ecx
40001909:	39 c8                	cmp    %ecx,%eax
4000190b:	0f 85 a9 00 00 00    	jne    400019ba <bigfile2+0x1ba>
40001911:	0f be 0d 6b 51 00 40 	movsbl 0x4000516b,%ecx
40001918:	39 c8                	cmp    %ecx,%eax
4000191a:	0f 85 9a 00 00 00    	jne    400019ba <bigfile2+0x1ba>
        total += cc;
40001920:	81 c5 2c 01 00 00    	add    $0x12c,%ebp
    for (i = 0;; i++) {
40001926:	47                   	inc    %edi
    asm volatile ("int %2"
40001927:	b8 05 00 00 00       	mov    $0x5,%eax
4000192c:	89 f3                	mov    %esi,%ebx
4000192e:	b9 40 50 00 40       	mov    $0x40005040,%ecx
40001933:	cd 30                	int    $0x30
    return errno ? -1 : ret;
40001935:	85 c0                	test   %eax,%eax
    asm volatile ("int %2"
40001937:	89 da                	mov    %ebx,%edx
    return errno ? -1 : ret;
40001939:	74 ad                	je     400018e8 <bigfile2+0xe8>
            printf("read bigfile failed\n");
4000193b:	c7 04 24 73 30 00 40 	movl   $0x40003073,(%esp)
40001942:	e8 09 ea ff ff       	call   40000350 <printf>
            exit();
40001947:	8b 74 24 10          	mov    0x10(%esp),%esi
4000194b:	8b 7c 24 14          	mov    0x14(%esp),%edi
4000194f:	8b 6c 24 18          	mov    0x18(%esp),%ebp
40001953:	eb 1b                	jmp    40001970 <bigfile2+0x170>
40001955:	8d 76 00             	lea    0x0(%esi),%esi
            printf("write bigfile failed\n");
40001958:	c7 04 24 48 30 00 40 	movl   $0x40003048,(%esp)
4000195f:	e8 ec e9 ff ff       	call   40000350 <printf>
            exit();
40001964:	8b 74 24 10          	mov    0x10(%esp),%esi
40001968:	8b 7c 24 14          	mov    0x14(%esp),%edi
4000196c:	8b 6c 24 18          	mov    0x18(%esp),%ebp
}
40001970:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
40001974:	83 c4 1c             	add    $0x1c,%esp
40001977:	c3                   	ret
40001978:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000197f:	00 
40001980:	8b 74 24 10          	mov    0x10(%esp),%esi
        printf("cannot create bigfile");
40001984:	c7 04 24 32 30 00 40 	movl   $0x40003032,(%esp)
4000198b:	e8 c0 e9 ff ff       	call   40000350 <printf>
}
40001990:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
40001994:	83 c4 1c             	add    $0x1c,%esp
40001997:	c3                   	ret
40001998:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000199f:	00 
        printf("cannot open bigfile\n");
400019a0:	c7 04 24 5e 30 00 40 	movl   $0x4000305e,(%esp)
400019a7:	e8 a4 e9 ff ff       	call   40000350 <printf>
        exit();
400019ac:	8b 74 24 10          	mov    0x10(%esp),%esi
400019b0:	8b 7c 24 14          	mov    0x14(%esp),%edi
400019b4:	8b 6c 24 18          	mov    0x18(%esp),%ebp
400019b8:	eb b6                	jmp    40001970 <bigfile2+0x170>
            printf("read bigfile wrong data\n");
400019ba:	c7 04 24 9c 30 00 40 	movl   $0x4000309c,(%esp)
400019c1:	e8 8a e9 ff ff       	call   40000350 <printf>
            exit();
400019c6:	8b 74 24 10          	mov    0x10(%esp),%esi
400019ca:	8b 7c 24 14          	mov    0x14(%esp),%edi
400019ce:	8b 6c 24 18          	mov    0x18(%esp),%ebp
400019d2:	eb 9c                	jmp    40001970 <bigfile2+0x170>
            printf("short read bigfile\n");
400019d4:	c7 04 24 88 30 00 40 	movl   $0x40003088,(%esp)
400019db:	e8 70 e9 ff ff       	call   40000350 <printf>
            exit();
400019e0:	8b 74 24 10          	mov    0x10(%esp),%esi
400019e4:	8b 7c 24 14          	mov    0x14(%esp),%edi
400019e8:	8b 6c 24 18          	mov    0x18(%esp),%ebp
400019ec:	eb 82                	jmp    40001970 <bigfile2+0x170>
    asm volatile ("int %2"
400019ee:	b8 04 00 00 00       	mov    $0x4,%eax
400019f3:	89 f3                	mov    %esi,%ebx
400019f5:	cd 30                	int    $0x30
    if (total != 20 * 600) {
400019f7:	81 fd e0 2e 00 00    	cmp    $0x2ee0,%ebp
400019fd:	74 1d                	je     40001a1c <bigfile2+0x21c>
        printf("read bigfile wrong total\n");
400019ff:	c7 04 24 b5 30 00 40 	movl   $0x400030b5,(%esp)
40001a06:	e8 45 e9 ff ff       	call   40000350 <printf>
        exit();
40001a0b:	8b 74 24 10          	mov    0x10(%esp),%esi
40001a0f:	8b 7c 24 14          	mov    0x14(%esp),%edi
40001a13:	8b 6c 24 18          	mov    0x18(%esp),%ebp
40001a17:	e9 54 ff ff ff       	jmp    40001970 <bigfile2+0x170>
    asm volatile ("int %2"
40001a1c:	b8 0a 00 00 00       	mov    $0xa,%eax
40001a21:	bb 40 30 00 40       	mov    $0x40003040,%ebx
40001a26:	cd 30                	int    $0x30
    printf("=====bigfile test ok=====\n\n");
40001a28:	c7 04 24 cf 30 00 40 	movl   $0x400030cf,(%esp)
40001a2f:	e8 1c e9 ff ff       	call   40000350 <printf>
40001a34:	8b 74 24 10          	mov    0x10(%esp),%esi
40001a38:	8b 7c 24 14          	mov    0x14(%esp),%edi
40001a3c:	8b 6c 24 18          	mov    0x18(%esp),%ebp
40001a40:	e9 2b ff ff ff       	jmp    40001970 <bigfile2+0x170>
40001a45:	8d 76 00             	lea    0x0(%esi),%esi
40001a48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40001a4f:	00 

40001a50 <subdir>:
{
40001a50:	83 ec 14             	sub    $0x14,%esp
    printf("=====subdir test=====\n");
40001a53:	c7 04 24 eb 30 00 40 	movl   $0x400030eb,(%esp)
{
40001a5a:	89 5c 24 04          	mov    %ebx,0x4(%esp)
40001a5e:	bb 7d 31 00 40       	mov    $0x4000317d,%ebx
40001a63:	89 6c 24 10          	mov    %ebp,0x10(%esp)
    printf("=====subdir test=====\n");
40001a67:	e8 e4 e8 ff ff       	call   40000350 <printf>
40001a6c:	b8 0a 00 00 00       	mov    $0xa,%eax
40001a71:	cd 30                	int    $0x30
    asm volatile ("int %2"
40001a73:	bd 07 00 00 00       	mov    $0x7,%ebp
40001a78:	bb 00 32 00 40       	mov    $0x40003200,%ebx
40001a7d:	89 e8                	mov    %ebp,%eax
40001a7f:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40001a81:	85 c0                	test   %eax,%eax
40001a83:	0f 85 8f 00 00 00    	jne    40001b18 <subdir+0xc8>
40001a89:	89 7c 24 0c          	mov    %edi,0xc(%esp)
    asm volatile ("int %2"
40001a8d:	b8 03 00 00 00       	mov    $0x3,%eax
40001a92:	bb 38 31 00 40       	mov    $0x40003138,%ebx
40001a97:	b9 02 02 00 00       	mov    $0x202,%ecx
40001a9c:	cd 30                	int    $0x30
    if (fd < 0) {
40001a9e:	85 c0                	test   %eax,%eax
40001aa0:	89 df                	mov    %ebx,%edi
40001aa2:	75 54                	jne    40001af8 <subdir+0xa8>
40001aa4:	89 d8                	mov    %ebx,%eax
40001aa6:	c1 e8 1f             	shr    $0x1f,%eax
40001aa9:	84 c0                	test   %al,%al
40001aab:	75 4b                	jne    40001af8 <subdir+0xa8>
    asm volatile ("int %2"
40001aad:	b8 06 00 00 00       	mov    $0x6,%eax
40001ab2:	b9 7d 31 00 40       	mov    $0x4000317d,%ecx
40001ab7:	ba 02 00 00 00       	mov    $0x2,%edx
40001abc:	cd 30                	int    $0x30
    asm volatile ("int %2"
40001abe:	b8 04 00 00 00       	mov    $0x4,%eax
40001ac3:	89 fb                	mov    %edi,%ebx
40001ac5:	cd 30                	int    $0x30
    asm volatile ("int %2"
40001ac7:	b8 0a 00 00 00       	mov    $0xa,%eax
40001acc:	bb 00 32 00 40       	mov    $0x40003200,%ebx
40001ad1:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40001ad3:	85 c0                	test   %eax,%eax
40001ad5:	75 59                	jne    40001b30 <subdir+0xe0>
        printf("unlink dd (non-empty dir) succeeded!\n");
40001ad7:	c7 04 24 b0 3b 00 40 	movl   $0x40003bb0,(%esp)
40001ade:	e8 6d e8 ff ff       	call   40000350 <printf>
        exit();
40001ae3:	8b 7c 24 0c          	mov    0xc(%esp),%edi
}
40001ae7:	8b 5c 24 04          	mov    0x4(%esp),%ebx
40001aeb:	8b 6c 24 10          	mov    0x10(%esp),%ebp
40001aef:	83 c4 14             	add    $0x14,%esp
40001af2:	c3                   	ret
40001af3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        printf("create dd/ff failed\n");
40001af8:	c7 04 24 1a 31 00 40 	movl   $0x4000311a,(%esp)
40001aff:	e8 4c e8 ff ff       	call   40000350 <printf>
        exit();
40001b04:	8b 7c 24 0c          	mov    0xc(%esp),%edi
}
40001b08:	8b 5c 24 04          	mov    0x4(%esp),%ebx
40001b0c:	8b 6c 24 10          	mov    0x10(%esp),%ebp
40001b10:	83 c4 14             	add    $0x14,%esp
40001b13:	c3                   	ret
40001b14:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        printf("subdir mkdir dd failed\n");
40001b18:	c7 04 24 02 31 00 40 	movl   $0x40003102,(%esp)
40001b1f:	e8 2c e8 ff ff       	call   40000350 <printf>
        exit();
40001b24:	eb c1                	jmp    40001ae7 <subdir+0x97>
40001b26:	66 90                	xchg   %ax,%ax
40001b28:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40001b2f:	00 
    asm volatile ("int %2"
40001b30:	89 e8                	mov    %ebp,%eax
40001b32:	bb 2f 31 00 40       	mov    $0x4000312f,%ebx
40001b37:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40001b39:	85 c0                	test   %eax,%eax
    asm volatile ("int %2"
40001b3b:	89 c5                	mov    %eax,%ebp
    return errno ? -1 : 0;
40001b3d:	0f 85 c2 01 00 00    	jne    40001d05 <subdir+0x2b5>
40001b43:	89 74 24 08          	mov    %esi,0x8(%esp)
    asm volatile ("int %2"
40001b47:	b8 03 00 00 00       	mov    $0x3,%eax
40001b4c:	bb 35 31 00 40       	mov    $0x40003135,%ebx
40001b51:	b9 02 02 00 00       	mov    $0x202,%ecx
40001b56:	cd 30                	int    $0x30
    if (fd < 0) {
40001b58:	89 da                	mov    %ebx,%edx
40001b5a:	89 de                	mov    %ebx,%esi
40001b5c:	c1 ea 1f             	shr    $0x1f,%edx
40001b5f:	84 d2                	test   %dl,%dl
40001b61:	75 6e                	jne    40001bd1 <subdir+0x181>
40001b63:	85 c0                	test   %eax,%eax
40001b65:	75 6a                	jne    40001bd1 <subdir+0x181>
    asm volatile ("int %2"
40001b67:	b9 71 31 00 40       	mov    $0x40003171,%ecx
40001b6c:	b8 06 00 00 00       	mov    $0x6,%eax
40001b71:	ba 02 00 00 00       	mov    $0x2,%edx
40001b76:	cd 30                	int    $0x30
    asm volatile ("int %2"
40001b78:	b8 04 00 00 00       	mov    $0x4,%eax
40001b7d:	89 f3                	mov    %esi,%ebx
40001b7f:	cd 30                	int    $0x30
    asm volatile ("int %2"
40001b81:	b8 03 00 00 00       	mov    $0x3,%eax
40001b86:	bb 74 31 00 40       	mov    $0x40003174,%ebx
40001b8b:	89 e9                	mov    %ebp,%ecx
40001b8d:	cd 30                	int    $0x30
    if (fd < 0) {
40001b8f:	89 da                	mov    %ebx,%edx
40001b91:	89 de                	mov    %ebx,%esi
40001b93:	c1 ea 1f             	shr    $0x1f,%edx
40001b96:	84 d2                	test   %dl,%dl
40001b98:	75 50                	jne    40001bea <subdir+0x19a>
40001b9a:	85 c0                	test   %eax,%eax
40001b9c:	75 4c                	jne    40001bea <subdir+0x19a>
    asm volatile ("int %2"
40001b9e:	b8 05 00 00 00       	mov    $0x5,%eax
40001ba3:	ba 00 20 00 00       	mov    $0x2000,%edx
40001ba8:	b9 40 50 00 40       	mov    $0x40005040,%ecx
40001bad:	cd 30                	int    $0x30
    if (cc != 2 || buf[0] != 'f') {
40001baf:	83 fb 02             	cmp    $0x2,%ebx
40001bb2:	75 04                	jne    40001bb8 <subdir+0x168>
40001bb4:	85 c0                	test   %eax,%eax
40001bb6:	74 4b                	je     40001c03 <subdir+0x1b3>
        printf("dd/dd/../ff wrong content\n");
40001bb8:	c7 04 24 99 31 00 40 	movl   $0x40003199,(%esp)
40001bbf:	e8 8c e7 ff ff       	call   40000350 <printf>
        exit();
40001bc4:	8b 74 24 08          	mov    0x8(%esp),%esi
40001bc8:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001bcc:	e9 16 ff ff ff       	jmp    40001ae7 <subdir+0x97>
        printf("create dd/dd/ff failed\n");
40001bd1:	c7 04 24 59 31 00 40 	movl   $0x40003159,(%esp)
40001bd8:	e8 73 e7 ff ff       	call   40000350 <printf>
        exit();
40001bdd:	8b 74 24 08          	mov    0x8(%esp),%esi
40001be1:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001be5:	e9 fd fe ff ff       	jmp    40001ae7 <subdir+0x97>
        printf("open dd/dd/../ff failed\n");
40001bea:	c7 04 24 80 31 00 40 	movl   $0x40003180,(%esp)
40001bf1:	e8 5a e7 ff ff       	call   40000350 <printf>
        exit();
40001bf6:	8b 74 24 08          	mov    0x8(%esp),%esi
40001bfa:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001bfe:	e9 e4 fe ff ff       	jmp    40001ae7 <subdir+0x97>
    if (cc != 2 || buf[0] != 'f') {
40001c03:	80 3d 40 50 00 40 66 	cmpb   $0x66,0x40005040
40001c0a:	75 ac                	jne    40001bb8 <subdir+0x168>
    asm volatile ("int %2"
40001c0c:	b8 04 00 00 00       	mov    $0x4,%eax
40001c11:	89 f3                	mov    %esi,%ebx
40001c13:	cd 30                	int    $0x30
    asm volatile ("int %2"
40001c15:	b8 09 00 00 00       	mov    $0x9,%eax
40001c1a:	bb 35 31 00 40       	mov    $0x40003135,%ebx
40001c1f:	b9 b4 31 00 40       	mov    $0x400031b4,%ecx
40001c24:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40001c26:	85 c0                	test   %eax,%eax
40001c28:	0f 85 77 03 00 00    	jne    40001fa5 <subdir+0x555>
    asm volatile ("int %2"
40001c2e:	b8 0a 00 00 00       	mov    $0xa,%eax
40001c33:	bb 35 31 00 40       	mov    $0x40003135,%ebx
40001c38:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40001c3a:	85 c0                	test   %eax,%eax
    asm volatile ("int %2"
40001c3c:	89 c1                	mov    %eax,%ecx
    return errno ? -1 : 0;
40001c3e:	0f 85 b2 02 00 00    	jne    40001ef6 <subdir+0x4a6>
    asm volatile ("int %2"
40001c44:	b8 03 00 00 00       	mov    $0x3,%eax
40001c49:	bb 35 31 00 40       	mov    $0x40003135,%ebx
40001c4e:	cd 30                	int    $0x30
40001c50:	89 da                	mov    %ebx,%edx
    if (open("dd/dd/ff", O_RDONLY) >= 0) {
40001c52:	f7 d2                	not    %edx
40001c54:	c1 ea 1f             	shr    $0x1f,%edx
40001c57:	84 d2                	test   %dl,%dl
40001c59:	74 08                	je     40001c63 <subdir+0x213>
40001c5b:	85 c0                	test   %eax,%eax
40001c5d:	0f 84 d0 00 00 00    	je     40001d33 <subdir+0x2e3>
    asm volatile ("int %2"
40001c63:	b8 08 00 00 00       	mov    $0x8,%eax
40001c68:	bb 00 32 00 40       	mov    $0x40003200,%ebx
40001c6d:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40001c6f:	85 c0                	test   %eax,%eax
40001c71:	0f 85 98 02 00 00    	jne    40001f0f <subdir+0x4bf>
    asm volatile ("int %2"
40001c77:	b8 08 00 00 00       	mov    $0x8,%eax
40001c7c:	bb d7 31 00 40       	mov    $0x400031d7,%ebx
40001c81:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40001c83:	85 c0                	test   %eax,%eax
40001c85:	0f 85 01 03 00 00    	jne    40001f8c <subdir+0x53c>
    asm volatile ("int %2"
40001c8b:	b8 08 00 00 00       	mov    $0x8,%eax
40001c90:	bb f4 31 00 40       	mov    $0x400031f4,%ebx
40001c95:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40001c97:	85 c0                	test   %eax,%eax
40001c99:	0f 85 ed 02 00 00    	jne    40001f8c <subdir+0x53c>
    asm volatile ("int %2"
40001c9f:	b8 08 00 00 00       	mov    $0x8,%eax
40001ca4:	bb 1d 32 00 40       	mov    $0x4000321d,%ebx
40001ca9:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40001cab:	85 c0                	test   %eax,%eax
    asm volatile ("int %2"
40001cad:	89 c6                	mov    %eax,%esi
    return errno ? -1 : 0;
40001caf:	0f 85 be 02 00 00    	jne    40001f73 <subdir+0x523>
    asm volatile ("int %2"
40001cb5:	b8 03 00 00 00       	mov    $0x3,%eax
40001cba:	bb b4 31 00 40       	mov    $0x400031b4,%ebx
40001cbf:	89 f1                	mov    %esi,%ecx
40001cc1:	cd 30                	int    $0x30
    if (fd < 0) {
40001cc3:	89 da                	mov    %ebx,%edx
40001cc5:	89 dd                	mov    %ebx,%ebp
40001cc7:	c1 ea 1f             	shr    $0x1f,%edx
40001cca:	84 d2                	test   %dl,%dl
40001ccc:	75 4c                	jne    40001d1a <subdir+0x2ca>
40001cce:	85 c0                	test   %eax,%eax
40001cd0:	75 48                	jne    40001d1a <subdir+0x2ca>
    asm volatile ("int %2"
40001cd2:	b8 05 00 00 00       	mov    $0x5,%eax
40001cd7:	ba 00 20 00 00       	mov    $0x2000,%edx
40001cdc:	b9 40 50 00 40       	mov    $0x40005040,%ecx
40001ce1:	cd 30                	int    $0x30
    if (read(fd, buf, sizeof(buf)) != 2) {
40001ce3:	83 fb 02             	cmp    $0x2,%ebx
40001ce6:	75 04                	jne    40001cec <subdir+0x29c>
40001ce8:	85 c0                	test   %eax,%eax
40001cea:	74 60                	je     40001d4c <subdir+0x2fc>
        printf("read dd/dd/ffff wrong len\n");
40001cec:	c7 04 24 4d 32 00 40 	movl   $0x4000324d,(%esp)
40001cf3:	e8 58 e6 ff ff       	call   40000350 <printf>
        exit();
40001cf8:	8b 74 24 08          	mov    0x8(%esp),%esi
40001cfc:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001d00:	e9 e2 fd ff ff       	jmp    40001ae7 <subdir+0x97>
        printf("subdir mkdir dd/dd failed\n");
40001d05:	c7 04 24 3e 31 00 40 	movl   $0x4000313e,(%esp)
40001d0c:	e8 3f e6 ff ff       	call   40000350 <printf>
        exit();
40001d11:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001d15:	e9 cd fd ff ff       	jmp    40001ae7 <subdir+0x97>
        printf("open dd/dd/ffff failed\n");
40001d1a:	c7 04 24 35 32 00 40 	movl   $0x40003235,(%esp)
40001d21:	e8 2a e6 ff ff       	call   40000350 <printf>
        exit();
40001d26:	8b 74 24 08          	mov    0x8(%esp),%esi
40001d2a:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001d2e:	e9 b4 fd ff ff       	jmp    40001ae7 <subdir+0x97>
        printf("open (unlinked) dd/dd/ff succeeded\n");
40001d33:	c7 04 24 fc 3b 00 40 	movl   $0x40003bfc,(%esp)
40001d3a:	e8 11 e6 ff ff       	call   40000350 <printf>
        exit();
40001d3f:	8b 74 24 08          	mov    0x8(%esp),%esi
40001d43:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001d47:	e9 9b fd ff ff       	jmp    40001ae7 <subdir+0x97>
    asm volatile ("int %2"
40001d4c:	b8 04 00 00 00       	mov    $0x4,%eax
40001d51:	89 eb                	mov    %ebp,%ebx
40001d53:	cd 30                	int    $0x30
    asm volatile ("int %2"
40001d55:	b8 03 00 00 00       	mov    $0x3,%eax
40001d5a:	bb 35 31 00 40       	mov    $0x40003135,%ebx
40001d5f:	89 f1                	mov    %esi,%ecx
40001d61:	cd 30                	int    $0x30
40001d63:	89 da                	mov    %ebx,%edx
    if (open("dd/dd/ff", O_RDONLY) >= 0) {
40001d65:	f7 d2                	not    %edx
40001d67:	c1 ea 1f             	shr    $0x1f,%edx
40001d6a:	84 d2                	test   %dl,%dl
40001d6c:	74 08                	je     40001d76 <subdir+0x326>
40001d6e:	85 c0                	test   %eax,%eax
40001d70:	0f 84 b2 01 00 00    	je     40001f28 <subdir+0x4d8>
40001d76:	b8 03 00 00 00       	mov    $0x3,%eax
40001d7b:	b9 02 02 00 00       	mov    $0x202,%ecx
40001d80:	bb 68 32 00 40       	mov    $0x40003268,%ebx
40001d85:	cd 30                	int    $0x30
40001d87:	89 da                	mov    %ebx,%edx
    if (open("dd/ff/ff", O_CREATE | O_RDWR) >= 0) {
40001d89:	f7 d2                	not    %edx
40001d8b:	c1 ea 1f             	shr    $0x1f,%edx
40001d8e:	84 d2                	test   %dl,%dl
40001d90:	74 08                	je     40001d9a <subdir+0x34a>
40001d92:	85 c0                	test   %eax,%eax
40001d94:	0f 84 a7 01 00 00    	je     40001f41 <subdir+0x4f1>
40001d9a:	b8 03 00 00 00       	mov    $0x3,%eax
40001d9f:	b9 02 02 00 00       	mov    $0x202,%ecx
40001da4:	bb 8d 32 00 40       	mov    $0x4000328d,%ebx
40001da9:	cd 30                	int    $0x30
40001dab:	89 da                	mov    %ebx,%edx
    if (open("dd/xx/ff", O_CREATE | O_RDWR) >= 0) {
40001dad:	f7 d2                	not    %edx
40001daf:	c1 ea 1f             	shr    $0x1f,%edx
40001db2:	84 d2                	test   %dl,%dl
40001db4:	74 08                	je     40001dbe <subdir+0x36e>
40001db6:	85 c0                	test   %eax,%eax
40001db8:	0f 84 9c 01 00 00    	je     40001f5a <subdir+0x50a>
40001dbe:	b8 03 00 00 00       	mov    $0x3,%eax
40001dc3:	b9 00 02 00 00       	mov    $0x200,%ecx
40001dc8:	bb 00 32 00 40       	mov    $0x40003200,%ebx
40001dcd:	cd 30                	int    $0x30
40001dcf:	89 da                	mov    %ebx,%edx
    if (open("dd", O_CREATE) >= 0) {
40001dd1:	f7 d2                	not    %edx
40001dd3:	c1 ea 1f             	shr    $0x1f,%edx
40001dd6:	84 d2                	test   %dl,%dl
40001dd8:	74 08                	je     40001de2 <subdir+0x392>
40001dda:	85 c0                	test   %eax,%eax
40001ddc:	0f 84 b3 00 00 00    	je     40001e95 <subdir+0x445>
40001de2:	b8 03 00 00 00       	mov    $0x3,%eax
40001de7:	b9 02 00 00 00       	mov    $0x2,%ecx
40001dec:	bb 00 32 00 40       	mov    $0x40003200,%ebx
40001df1:	cd 30                	int    $0x30
40001df3:	89 da                	mov    %ebx,%edx
    if (open("dd", O_RDWR) >= 0) {
40001df5:	f7 d2                	not    %edx
40001df7:	c1 ea 1f             	shr    $0x1f,%edx
40001dfa:	84 d2                	test   %dl,%dl
40001dfc:	74 08                	je     40001e06 <subdir+0x3b6>
40001dfe:	85 c0                	test   %eax,%eax
40001e00:	0f 84 a8 00 00 00    	je     40001eae <subdir+0x45e>
40001e06:	b8 03 00 00 00       	mov    $0x3,%eax
40001e0b:	b9 01 00 00 00       	mov    $0x1,%ecx
40001e10:	bb 00 32 00 40       	mov    $0x40003200,%ebx
40001e15:	cd 30                	int    $0x30
40001e17:	89 da                	mov    %ebx,%edx
    if (open("dd", O_WRONLY) >= 0) {
40001e19:	f7 d2                	not    %edx
40001e1b:	c1 ea 1f             	shr    $0x1f,%edx
40001e1e:	84 d2                	test   %dl,%dl
40001e20:	74 04                	je     40001e26 <subdir+0x3d6>
40001e22:	85 c0                	test   %eax,%eax
40001e24:	74 30                	je     40001e56 <subdir+0x406>
    asm volatile ("int %2"
40001e26:	ba 09 00 00 00       	mov    $0x9,%edx
40001e2b:	b9 fc 32 00 40       	mov    $0x400032fc,%ecx
40001e30:	89 d0                	mov    %edx,%eax
40001e32:	bb 68 32 00 40       	mov    $0x40003268,%ebx
40001e37:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40001e39:	85 c0                	test   %eax,%eax
40001e3b:	75 32                	jne    40001e6f <subdir+0x41f>
        printf("link dd/ff/ff dd/dd/xx succeeded!\n");
40001e3d:	c7 04 24 48 3c 00 40 	movl   $0x40003c48,(%esp)
40001e44:	e8 07 e5 ff ff       	call   40000350 <printf>
        exit();
40001e49:	8b 74 24 08          	mov    0x8(%esp),%esi
40001e4d:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001e51:	e9 91 fc ff ff       	jmp    40001ae7 <subdir+0x97>
        printf("open dd wronly succeeded!\n");
40001e56:	c7 04 24 e1 32 00 40 	movl   $0x400032e1,(%esp)
40001e5d:	e8 ee e4 ff ff       	call   40000350 <printf>
        exit();
40001e62:	8b 74 24 08          	mov    0x8(%esp),%esi
40001e66:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001e6a:	e9 78 fc ff ff       	jmp    40001ae7 <subdir+0x97>
    asm volatile ("int %2"
40001e6f:	89 d0                	mov    %edx,%eax
40001e71:	bb 8d 32 00 40       	mov    $0x4000328d,%ebx
40001e76:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40001e78:	85 c0                	test   %eax,%eax
40001e7a:	75 4b                	jne    40001ec7 <subdir+0x477>
        printf("link dd/xx/ff dd/dd/xx succeeded!\n");
40001e7c:	c7 04 24 6c 3c 00 40 	movl   $0x40003c6c,(%esp)
40001e83:	e8 c8 e4 ff ff       	call   40000350 <printf>
        exit();
40001e88:	8b 74 24 08          	mov    0x8(%esp),%esi
40001e8c:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001e90:	e9 52 fc ff ff       	jmp    40001ae7 <subdir+0x97>
        printf("create dd succeeded!\n");
40001e95:	c7 04 24 b2 32 00 40 	movl   $0x400032b2,(%esp)
40001e9c:	e8 af e4 ff ff       	call   40000350 <printf>
        exit();
40001ea1:	8b 74 24 08          	mov    0x8(%esp),%esi
40001ea5:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001ea9:	e9 39 fc ff ff       	jmp    40001ae7 <subdir+0x97>
        printf("open dd rdwr succeeded!\n");
40001eae:	c7 04 24 c8 32 00 40 	movl   $0x400032c8,(%esp)
40001eb5:	e8 96 e4 ff ff       	call   40000350 <printf>
        exit();
40001eba:	8b 74 24 08          	mov    0x8(%esp),%esi
40001ebe:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001ec2:	e9 20 fc ff ff       	jmp    40001ae7 <subdir+0x97>
    asm volatile ("int %2"
40001ec7:	89 d0                	mov    %edx,%eax
40001ec9:	bb 38 31 00 40       	mov    $0x40003138,%ebx
40001ece:	b9 b4 31 00 40       	mov    $0x400031b4,%ecx
40001ed3:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40001ed5:	85 c0                	test   %eax,%eax
40001ed7:	0f 85 e1 00 00 00    	jne    40001fbe <subdir+0x56e>
        printf("link dd/ff dd/dd/ffff succeeded!\n");
40001edd:	c7 04 24 90 3c 00 40 	movl   $0x40003c90,(%esp)
40001ee4:	e8 67 e4 ff ff       	call   40000350 <printf>
        exit();
40001ee9:	8b 74 24 08          	mov    0x8(%esp),%esi
40001eed:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001ef1:	e9 f1 fb ff ff       	jmp    40001ae7 <subdir+0x97>
        printf("unlink dd/dd/ff failed\n");
40001ef6:	c7 04 24 bf 31 00 40 	movl   $0x400031bf,(%esp)
40001efd:	e8 4e e4 ff ff       	call   40000350 <printf>
        exit();
40001f02:	8b 74 24 08          	mov    0x8(%esp),%esi
40001f06:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001f0a:	e9 d8 fb ff ff       	jmp    40001ae7 <subdir+0x97>
        printf("chdir dd failed\n");
40001f0f:	c7 04 24 e3 31 00 40 	movl   $0x400031e3,(%esp)
40001f16:	e8 35 e4 ff ff       	call   40000350 <printf>
        exit();
40001f1b:	8b 74 24 08          	mov    0x8(%esp),%esi
40001f1f:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001f23:	e9 bf fb ff ff       	jmp    40001ae7 <subdir+0x97>
        printf("open (unlinked) dd/dd/ff succeeded!\n");
40001f28:	c7 04 24 20 3c 00 40 	movl   $0x40003c20,(%esp)
40001f2f:	e8 1c e4 ff ff       	call   40000350 <printf>
        exit();
40001f34:	8b 74 24 08          	mov    0x8(%esp),%esi
40001f38:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001f3c:	e9 a6 fb ff ff       	jmp    40001ae7 <subdir+0x97>
        printf("create dd/ff/ff succeeded!\n");
40001f41:	c7 04 24 71 32 00 40 	movl   $0x40003271,(%esp)
40001f48:	e8 03 e4 ff ff       	call   40000350 <printf>
        exit();
40001f4d:	8b 74 24 08          	mov    0x8(%esp),%esi
40001f51:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001f55:	e9 8d fb ff ff       	jmp    40001ae7 <subdir+0x97>
        printf("create dd/xx/ff succeeded!\n");
40001f5a:	c7 04 24 96 32 00 40 	movl   $0x40003296,(%esp)
40001f61:	e8 ea e3 ff ff       	call   40000350 <printf>
        exit();
40001f66:	8b 74 24 08          	mov    0x8(%esp),%esi
40001f6a:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001f6e:	e9 74 fb ff ff       	jmp    40001ae7 <subdir+0x97>
        printf("chdir ./.. failed\n");
40001f73:	c7 04 24 22 32 00 40 	movl   $0x40003222,(%esp)
40001f7a:	e8 d1 e3 ff ff       	call   40000350 <printf>
        exit();
40001f7f:	8b 74 24 08          	mov    0x8(%esp),%esi
40001f83:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001f87:	e9 5b fb ff ff       	jmp    40001ae7 <subdir+0x97>
        printf("chdir dd/../../dd failed\n");
40001f8c:	c7 04 24 03 32 00 40 	movl   $0x40003203,(%esp)
40001f93:	e8 b8 e3 ff ff       	call   40000350 <printf>
        exit();
40001f98:	8b 74 24 08          	mov    0x8(%esp),%esi
40001f9c:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001fa0:	e9 42 fb ff ff       	jmp    40001ae7 <subdir+0x97>
        printf("link dd/dd/ff dd/dd/ffff failed\n");
40001fa5:	c7 04 24 d8 3b 00 40 	movl   $0x40003bd8,(%esp)
40001fac:	e8 9f e3 ff ff       	call   40000350 <printf>
        exit();
40001fb1:	8b 74 24 08          	mov    0x8(%esp),%esi
40001fb5:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001fb9:	e9 29 fb ff ff       	jmp    40001ae7 <subdir+0x97>
    asm volatile ("int %2"
40001fbe:	ba 07 00 00 00       	mov    $0x7,%edx
40001fc3:	bb 68 32 00 40       	mov    $0x40003268,%ebx
40001fc8:	89 d0                	mov    %edx,%eax
40001fca:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40001fcc:	85 c0                	test   %eax,%eax
40001fce:	75 19                	jne    40001fe9 <subdir+0x599>
        printf("mkdir dd/ff/ff succeeded!\n");
40001fd0:	c7 04 24 05 33 00 40 	movl   $0x40003305,(%esp)
40001fd7:	e8 74 e3 ff ff       	call   40000350 <printf>
        exit();
40001fdc:	8b 74 24 08          	mov    0x8(%esp),%esi
40001fe0:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40001fe4:	e9 fe fa ff ff       	jmp    40001ae7 <subdir+0x97>
    asm volatile ("int %2"
40001fe9:	89 d0                	mov    %edx,%eax
40001feb:	bb 8d 32 00 40       	mov    $0x4000328d,%ebx
40001ff0:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40001ff2:	85 c0                	test   %eax,%eax
40001ff4:	75 19                	jne    4000200f <subdir+0x5bf>
        printf("mkdir dd/xx/ff succeeded!\n");
40001ff6:	c7 04 24 20 33 00 40 	movl   $0x40003320,(%esp)
40001ffd:	e8 4e e3 ff ff       	call   40000350 <printf>
        exit();
40002002:	8b 74 24 08          	mov    0x8(%esp),%esi
40002006:	8b 7c 24 0c          	mov    0xc(%esp),%edi
4000200a:	e9 d8 fa ff ff       	jmp    40001ae7 <subdir+0x97>
    asm volatile ("int %2"
4000200f:	89 d0                	mov    %edx,%eax
40002011:	bb b4 31 00 40       	mov    $0x400031b4,%ebx
40002016:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40002018:	85 c0                	test   %eax,%eax
4000201a:	75 19                	jne    40002035 <subdir+0x5e5>
        printf("mkdir dd/dd/ffff succeeded!\n");
4000201c:	c7 04 24 3b 33 00 40 	movl   $0x4000333b,(%esp)
40002023:	e8 28 e3 ff ff       	call   40000350 <printf>
        exit();
40002028:	8b 74 24 08          	mov    0x8(%esp),%esi
4000202c:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40002030:	e9 b2 fa ff ff       	jmp    40001ae7 <subdir+0x97>
    asm volatile ("int %2"
40002035:	b8 0a 00 00 00       	mov    $0xa,%eax
4000203a:	bb 8d 32 00 40       	mov    $0x4000328d,%ebx
4000203f:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40002041:	85 c0                	test   %eax,%eax
40002043:	75 19                	jne    4000205e <subdir+0x60e>
        printf("unlink dd/xx/ff succeeded!\n");
40002045:	c7 04 24 58 33 00 40 	movl   $0x40003358,(%esp)
4000204c:	e8 ff e2 ff ff       	call   40000350 <printf>
        exit();
40002051:	8b 74 24 08          	mov    0x8(%esp),%esi
40002055:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40002059:	e9 89 fa ff ff       	jmp    40001ae7 <subdir+0x97>
    asm volatile ("int %2"
4000205e:	b8 0a 00 00 00       	mov    $0xa,%eax
40002063:	bb 68 32 00 40       	mov    $0x40003268,%ebx
40002068:	cd 30                	int    $0x30
    return errno ? -1 : 0;
4000206a:	85 c0                	test   %eax,%eax
4000206c:	75 19                	jne    40002087 <subdir+0x637>
        printf("unlink dd/ff/ff succeeded!\n");
4000206e:	c7 04 24 74 33 00 40 	movl   $0x40003374,(%esp)
40002075:	e8 d6 e2 ff ff       	call   40000350 <printf>
        exit();
4000207a:	8b 74 24 08          	mov    0x8(%esp),%esi
4000207e:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40002082:	e9 60 fa ff ff       	jmp    40001ae7 <subdir+0x97>
    asm volatile ("int %2"
40002087:	b8 08 00 00 00       	mov    $0x8,%eax
4000208c:	bb 38 31 00 40       	mov    $0x40003138,%ebx
40002091:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40002093:	85 c0                	test   %eax,%eax
40002095:	75 19                	jne    400020b0 <subdir+0x660>
        printf("chdir dd/ff succeeded!\n");
40002097:	c7 04 24 90 33 00 40 	movl   $0x40003390,(%esp)
4000209e:	e8 ad e2 ff ff       	call   40000350 <printf>
        exit();
400020a3:	8b 74 24 08          	mov    0x8(%esp),%esi
400020a7:	8b 7c 24 0c          	mov    0xc(%esp),%edi
400020ab:	e9 37 fa ff ff       	jmp    40001ae7 <subdir+0x97>
    asm volatile ("int %2"
400020b0:	b8 08 00 00 00       	mov    $0x8,%eax
400020b5:	bb ff 32 00 40       	mov    $0x400032ff,%ebx
400020ba:	cd 30                	int    $0x30
    return errno ? -1 : 0;
400020bc:	85 c0                	test   %eax,%eax
400020be:	75 19                	jne    400020d9 <subdir+0x689>
        printf("chdir dd/xx succeeded!\n");
400020c0:	c7 04 24 a8 33 00 40 	movl   $0x400033a8,(%esp)
400020c7:	e8 84 e2 ff ff       	call   40000350 <printf>
        exit();
400020cc:	8b 74 24 08          	mov    0x8(%esp),%esi
400020d0:	8b 7c 24 0c          	mov    0xc(%esp),%edi
400020d4:	e9 0e fa ff ff       	jmp    40001ae7 <subdir+0x97>
    asm volatile ("int %2"
400020d9:	b8 0a 00 00 00       	mov    $0xa,%eax
400020de:	bb b4 31 00 40       	mov    $0x400031b4,%ebx
400020e3:	cd 30                	int    $0x30
    return errno ? -1 : 0;
400020e5:	85 c0                	test   %eax,%eax
400020e7:	0f 85 09 fe ff ff    	jne    40001ef6 <subdir+0x4a6>
    asm volatile ("int %2"
400020ed:	b8 0a 00 00 00       	mov    $0xa,%eax
400020f2:	bb 38 31 00 40       	mov    $0x40003138,%ebx
400020f7:	cd 30                	int    $0x30
    return errno ? -1 : 0;
400020f9:	85 c0                	test   %eax,%eax
400020fb:	75 29                	jne    40002126 <subdir+0x6d6>
    asm volatile ("int %2"
400020fd:	b8 0a 00 00 00       	mov    $0xa,%eax
40002102:	bb 00 32 00 40       	mov    $0x40003200,%ebx
40002107:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40002109:	85 c0                	test   %eax,%eax
4000210b:	75 32                	jne    4000213f <subdir+0x6ef>
        printf("unlink non-empty dd succeeded!\n");
4000210d:	c7 04 24 b4 3c 00 40 	movl   $0x40003cb4,(%esp)
40002114:	e8 37 e2 ff ff       	call   40000350 <printf>
        exit();
40002119:	8b 74 24 08          	mov    0x8(%esp),%esi
4000211d:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40002121:	e9 c1 f9 ff ff       	jmp    40001ae7 <subdir+0x97>
        printf("unlink dd/ff failed\n");
40002126:	c7 04 24 c0 33 00 40 	movl   $0x400033c0,(%esp)
4000212d:	e8 1e e2 ff ff       	call   40000350 <printf>
        exit();
40002132:	8b 74 24 08          	mov    0x8(%esp),%esi
40002136:	8b 7c 24 0c          	mov    0xc(%esp),%edi
4000213a:	e9 a8 f9 ff ff       	jmp    40001ae7 <subdir+0x97>
    asm volatile ("int %2"
4000213f:	b8 0a 00 00 00       	mov    $0xa,%eax
40002144:	bb 2f 31 00 40       	mov    $0x4000312f,%ebx
40002149:	cd 30                	int    $0x30
    return errno ? -1 : 0;
4000214b:	85 c0                	test   %eax,%eax
4000214d:	75 29                	jne    40002178 <subdir+0x728>
    asm volatile ("int %2"
4000214f:	b8 0a 00 00 00       	mov    $0xa,%eax
40002154:	bb 00 32 00 40       	mov    $0x40003200,%ebx
40002159:	cd 30                	int    $0x30
    return errno ? -1 : 0;
4000215b:	85 c0                	test   %eax,%eax
4000215d:	75 32                	jne    40002191 <subdir+0x741>
    printf("=====subdir ok=====\n\n");
4000215f:	c7 04 24 ea 33 00 40 	movl   $0x400033ea,(%esp)
40002166:	e8 e5 e1 ff ff       	call   40000350 <printf>
4000216b:	8b 74 24 08          	mov    0x8(%esp),%esi
4000216f:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40002173:	e9 6f f9 ff ff       	jmp    40001ae7 <subdir+0x97>
        printf("unlink dd/dd failed\n");
40002178:	c7 04 24 d5 33 00 40 	movl   $0x400033d5,(%esp)
4000217f:	e8 cc e1 ff ff       	call   40000350 <printf>
        exit();
40002184:	8b 74 24 08          	mov    0x8(%esp),%esi
40002188:	8b 7c 24 0c          	mov    0xc(%esp),%edi
4000218c:	e9 56 f9 ff ff       	jmp    40001ae7 <subdir+0x97>
        printf("unlink dd failed\n");
40002191:	c7 04 24 00 34 00 40 	movl   $0x40003400,(%esp)
40002198:	e8 b3 e1 ff ff       	call   40000350 <printf>
4000219d:	8b 74 24 08          	mov    0x8(%esp),%esi
400021a1:	8b 7c 24 0c          	mov    0xc(%esp),%edi
        exit();
400021a5:	e9 3d f9 ff ff       	jmp    40001ae7 <subdir+0x97>
400021aa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

400021b0 <linktest>:
{
400021b0:	83 ec 14             	sub    $0x14,%esp
    printf("=====linktest=====\n");
400021b3:	c7 04 24 12 34 00 40 	movl   $0x40003412,(%esp)
{
400021ba:	89 5c 24 04          	mov    %ebx,0x4(%esp)
    asm volatile ("int %2"
400021be:	bb 26 34 00 40       	mov    $0x40003426,%ebx
    printf("=====linktest=====\n");
400021c3:	e8 88 e1 ff ff       	call   40000350 <printf>
400021c8:	b8 0a 00 00 00       	mov    $0xa,%eax
400021cd:	cd 30                	int    $0x30
400021cf:	b8 0a 00 00 00       	mov    $0xa,%eax
400021d4:	bb 2a 34 00 40       	mov    $0x4000342a,%ebx
400021d9:	cd 30                	int    $0x30
    asm volatile ("int %2"
400021db:	b9 02 02 00 00       	mov    $0x202,%ecx
400021e0:	b8 03 00 00 00       	mov    $0x3,%eax
400021e5:	bb 26 34 00 40       	mov    $0x40003426,%ebx
400021ea:	cd 30                	int    $0x30
    if (fd < 0) {
400021ec:	89 d9                	mov    %ebx,%ecx
400021ee:	c1 e9 1f             	shr    $0x1f,%ecx
400021f1:	84 c9                	test   %cl,%cl
400021f3:	75 43                	jne    40002238 <linktest+0x88>
400021f5:	85 c0                	test   %eax,%eax
400021f7:	75 3f                	jne    40002238 <linktest+0x88>
400021f9:	89 6c 24 10          	mov    %ebp,0x10(%esp)
    asm volatile ("int %2"
400021fd:	b8 06 00 00 00       	mov    $0x6,%eax
40002202:	89 dd                	mov    %ebx,%ebp
40002204:	b9 41 34 00 40       	mov    $0x40003441,%ecx
40002209:	ba 05 00 00 00       	mov    $0x5,%edx
4000220e:	cd 30                	int    $0x30
    if (write(fd, "hello", 5) != 5) {
40002210:	83 fb 05             	cmp    $0x5,%ebx
40002213:	75 04                	jne    40002219 <linktest+0x69>
40002215:	85 c0                	test   %eax,%eax
40002217:	74 37                	je     40002250 <linktest+0xa0>
        printf("write lf1 failed\n");
40002219:	c7 04 24 47 34 00 40 	movl   $0x40003447,(%esp)
40002220:	e8 2b e1 ff ff       	call   40000350 <printf>
        exit();
40002225:	8b 6c 24 10          	mov    0x10(%esp),%ebp
}
40002229:	8b 5c 24 04          	mov    0x4(%esp),%ebx
4000222d:	83 c4 14             	add    $0x14,%esp
40002230:	c3                   	ret
40002231:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        printf("create lf1 failed\n");
40002238:	c7 04 24 2e 34 00 40 	movl   $0x4000342e,(%esp)
4000223f:	e8 0c e1 ff ff       	call   40000350 <printf>
}
40002244:	8b 5c 24 04          	mov    0x4(%esp),%ebx
40002248:	83 c4 14             	add    $0x14,%esp
4000224b:	c3                   	ret
4000224c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    asm volatile ("int %2"
40002250:	b8 04 00 00 00       	mov    $0x4,%eax
40002255:	89 eb                	mov    %ebp,%ebx
40002257:	cd 30                	int    $0x30
    asm volatile ("int %2"
40002259:	b8 09 00 00 00       	mov    $0x9,%eax
4000225e:	bb 26 34 00 40       	mov    $0x40003426,%ebx
40002263:	b9 2a 34 00 40       	mov    $0x4000342a,%ecx
40002268:	cd 30                	int    $0x30
    return errno ? -1 : 0;
4000226a:	85 c0                	test   %eax,%eax
    asm volatile ("int %2"
4000226c:	89 c1                	mov    %eax,%ecx
    return errno ? -1 : 0;
4000226e:	0f 85 09 01 00 00    	jne    4000237d <linktest+0x1cd>
    asm volatile ("int %2"
40002274:	b8 0a 00 00 00       	mov    $0xa,%eax
40002279:	bb 26 34 00 40       	mov    $0x40003426,%ebx
4000227e:	cd 30                	int    $0x30
    asm volatile ("int %2"
40002280:	b8 03 00 00 00       	mov    $0x3,%eax
40002285:	bb 26 34 00 40       	mov    $0x40003426,%ebx
4000228a:	cd 30                	int    $0x30
4000228c:	89 da                	mov    %ebx,%edx
    if (open("lf1", 0) >= 0) {
4000228e:	f7 d2                	not    %edx
40002290:	c1 ea 1f             	shr    $0x1f,%edx
40002293:	84 d2                	test   %dl,%dl
40002295:	74 08                	je     4000229f <linktest+0xef>
40002297:	85 c0                	test   %eax,%eax
40002299:	0f 84 a9 00 00 00    	je     40002348 <linktest+0x198>
4000229f:	89 74 24 08          	mov    %esi,0x8(%esp)
400022a3:	b8 03 00 00 00       	mov    $0x3,%eax
400022a8:	31 c9                	xor    %ecx,%ecx
400022aa:	89 7c 24 0c          	mov    %edi,0xc(%esp)
400022ae:	bb 2a 34 00 40       	mov    $0x4000342a,%ebx
400022b3:	cd 30                	int    $0x30
    if (fd < 0) {
400022b5:	89 df                	mov    %ebx,%edi
400022b7:	89 de                	mov    %ebx,%esi
400022b9:	c1 ef 1f             	shr    $0x1f,%edi
400022bc:	89 fa                	mov    %edi,%edx
400022be:	84 d2                	test   %dl,%dl
400022c0:	0f 85 9a 00 00 00    	jne    40002360 <linktest+0x1b0>
400022c6:	85 c0                	test   %eax,%eax
400022c8:	0f 85 92 00 00 00    	jne    40002360 <linktest+0x1b0>
    asm volatile ("int %2"
400022ce:	b8 05 00 00 00       	mov    $0x5,%eax
400022d3:	b9 40 50 00 40       	mov    $0x40005040,%ecx
400022d8:	ba 00 20 00 00       	mov    $0x2000,%edx
400022dd:	cd 30                	int    $0x30
    if (read(fd, buf, sizeof(buf)) != 5) {
400022df:	83 fb 05             	cmp    $0x5,%ebx
400022e2:	75 04                	jne    400022e8 <linktest+0x138>
400022e4:	85 c0                	test   %eax,%eax
400022e6:	74 20                	je     40002308 <linktest+0x158>
        printf("read lf2 failed\n");
400022e8:	c7 04 24 7f 34 00 40 	movl   $0x4000347f,(%esp)
400022ef:	e8 5c e0 ff ff       	call   40000350 <printf>
        exit();
400022f4:	8b 74 24 08          	mov    0x8(%esp),%esi
400022f8:	8b 7c 24 0c          	mov    0xc(%esp),%edi
400022fc:	8b 6c 24 10          	mov    0x10(%esp),%ebp
40002300:	e9 24 ff ff ff       	jmp    40002229 <linktest+0x79>
40002305:	8d 76 00             	lea    0x0(%esi),%esi
    asm volatile ("int %2"
40002308:	b8 04 00 00 00       	mov    $0x4,%eax
4000230d:	89 f3                	mov    %esi,%ebx
4000230f:	cd 30                	int    $0x30
    asm volatile ("int %2"
40002311:	ba 09 00 00 00       	mov    $0x9,%edx
40002316:	bb 2a 34 00 40       	mov    $0x4000342a,%ebx
4000231b:	89 d0                	mov    %edx,%eax
4000231d:	89 d9                	mov    %ebx,%ecx
4000231f:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40002321:	85 c0                	test   %eax,%eax
40002323:	75 6d                	jne    40002392 <linktest+0x1e2>
        printf("link lf2 lf2 succeeded! oops\n");
40002325:	c7 04 24 90 34 00 40 	movl   $0x40003490,(%esp)
4000232c:	e8 1f e0 ff ff       	call   40000350 <printf>
        exit();
40002331:	8b 74 24 08          	mov    0x8(%esp),%esi
40002335:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40002339:	8b 6c 24 10          	mov    0x10(%esp),%ebp
4000233d:	e9 e7 fe ff ff       	jmp    40002229 <linktest+0x79>
40002342:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        printf("unlinked lf1 but it is still there!\n");
40002348:	c7 04 24 d4 3c 00 40 	movl   $0x40003cd4,(%esp)
4000234f:	e8 fc df ff ff       	call   40000350 <printf>
        exit();
40002354:	8b 6c 24 10          	mov    0x10(%esp),%ebp
40002358:	e9 cc fe ff ff       	jmp    40002229 <linktest+0x79>
4000235d:	8d 76 00             	lea    0x0(%esi),%esi
        printf("open lf2 failed\n");
40002360:	c7 04 24 6e 34 00 40 	movl   $0x4000346e,(%esp)
40002367:	e8 e4 df ff ff       	call   40000350 <printf>
        exit();
4000236c:	8b 74 24 08          	mov    0x8(%esp),%esi
40002370:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40002374:	8b 6c 24 10          	mov    0x10(%esp),%ebp
40002378:	e9 ac fe ff ff       	jmp    40002229 <linktest+0x79>
        printf("link lf1 lf2 failed\n");
4000237d:	c7 04 24 59 34 00 40 	movl   $0x40003459,(%esp)
40002384:	e8 c7 df ff ff       	call   40000350 <printf>
        exit();
40002389:	8b 6c 24 10          	mov    0x10(%esp),%ebp
4000238d:	e9 97 fe ff ff       	jmp    40002229 <linktest+0x79>
    asm volatile ("int %2"
40002392:	b8 0a 00 00 00       	mov    $0xa,%eax
40002397:	bb 2a 34 00 40       	mov    $0x4000342a,%ebx
4000239c:	cd 30                	int    $0x30
    asm volatile ("int %2"
4000239e:	bb 2a 34 00 40       	mov    $0x4000342a,%ebx
400023a3:	89 d0                	mov    %edx,%eax
400023a5:	b9 26 34 00 40       	mov    $0x40003426,%ecx
400023aa:	cd 30                	int    $0x30
    return errno ? -1 : 0;
400023ac:	85 c0                	test   %eax,%eax
400023ae:	75 1d                	jne    400023cd <linktest+0x21d>
        printf("link non-existant succeeded! oops\n");
400023b0:	c7 04 24 fc 3c 00 40 	movl   $0x40003cfc,(%esp)
400023b7:	e8 94 df ff ff       	call   40000350 <printf>
        exit();
400023bc:	8b 74 24 08          	mov    0x8(%esp),%esi
400023c0:	8b 7c 24 0c          	mov    0xc(%esp),%edi
400023c4:	8b 6c 24 10          	mov    0x10(%esp),%ebp
400023c8:	e9 5c fe ff ff       	jmp    40002229 <linktest+0x79>
    asm volatile ("int %2"
400023cd:	89 d0                	mov    %edx,%eax
400023cf:	bb 20 32 00 40       	mov    $0x40003220,%ebx
400023d4:	b9 26 34 00 40       	mov    $0x40003426,%ecx
400023d9:	cd 30                	int    $0x30
    return errno ? -1 : 0;
400023db:	85 c0                	test   %eax,%eax
400023dd:	75 1d                	jne    400023fc <linktest+0x24c>
        printf("link . lf1 succeeded! oops\n");
400023df:	c7 04 24 ae 34 00 40 	movl   $0x400034ae,(%esp)
400023e6:	e8 65 df ff ff       	call   40000350 <printf>
        exit();
400023eb:	8b 74 24 08          	mov    0x8(%esp),%esi
400023ef:	8b 7c 24 0c          	mov    0xc(%esp),%edi
400023f3:	8b 6c 24 10          	mov    0x10(%esp),%ebp
400023f7:	e9 2d fe ff ff       	jmp    40002229 <linktest+0x79>
    printf("=====linktest ok=====\n\n");
400023fc:	c7 04 24 ca 34 00 40 	movl   $0x400034ca,(%esp)
40002403:	e8 48 df ff ff       	call   40000350 <printf>
40002408:	8b 74 24 08          	mov    0x8(%esp),%esi
4000240c:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40002410:	8b 6c 24 10          	mov    0x10(%esp),%ebp
40002414:	e9 10 fe ff ff       	jmp    40002229 <linktest+0x79>
40002419:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

40002420 <unlinkread>:
{
40002420:	83 ec 18             	sub    $0x18,%esp
    printf("=====unlinkread test=====\n");
40002423:	c7 04 24 e2 34 00 40 	movl   $0x400034e2,(%esp)
{
4000242a:	89 5c 24 08          	mov    %ebx,0x8(%esp)
    asm volatile ("int %2"
4000242e:	bb fd 34 00 40       	mov    $0x400034fd,%ebx
    printf("=====unlinkread test=====\n");
40002433:	e8 18 df ff ff       	call   40000350 <printf>
40002438:	b8 03 00 00 00       	mov    $0x3,%eax
4000243d:	b9 02 02 00 00       	mov    $0x202,%ecx
40002442:	cd 30                	int    $0x30
    if (fd < 0) {
40002444:	89 d9                	mov    %ebx,%ecx
40002446:	c1 e9 1f             	shr    $0x1f,%ecx
40002449:	84 c9                	test   %cl,%cl
4000244b:	0f 85 df 00 00 00    	jne    40002530 <unlinkread+0x110>
40002451:	85 c0                	test   %eax,%eax
40002453:	0f 85 d7 00 00 00    	jne    40002530 <unlinkread+0x110>
40002459:	89 6c 24 14          	mov    %ebp,0x14(%esp)
    asm volatile ("int %2"
4000245d:	bd 06 00 00 00       	mov    $0x6,%ebp
40002462:	b9 41 34 00 40       	mov    $0x40003441,%ecx
40002467:	89 7c 24 10          	mov    %edi,0x10(%esp)
4000246b:	89 e8                	mov    %ebp,%eax
4000246d:	89 df                	mov    %ebx,%edi
4000246f:	ba 05 00 00 00       	mov    $0x5,%edx
40002474:	cd 30                	int    $0x30
    asm volatile ("int %2"
40002476:	b8 04 00 00 00       	mov    $0x4,%eax
4000247b:	89 fb                	mov    %edi,%ebx
4000247d:	cd 30                	int    $0x30
    asm volatile ("int %2"
4000247f:	b9 02 00 00 00       	mov    $0x2,%ecx
40002484:	b8 03 00 00 00       	mov    $0x3,%eax
40002489:	bb fd 34 00 40       	mov    $0x400034fd,%ebx
4000248e:	cd 30                	int    $0x30
    if (fd < 0) {
40002490:	89 da                	mov    %ebx,%edx
40002492:	89 df                	mov    %ebx,%edi
40002494:	c1 ea 1f             	shr    $0x1f,%edx
40002497:	84 d2                	test   %dl,%dl
40002499:	0f 85 a9 00 00 00    	jne    40002548 <unlinkread+0x128>
4000249f:	85 c0                	test   %eax,%eax
400024a1:	0f 85 a1 00 00 00    	jne    40002548 <unlinkread+0x128>
    asm volatile ("int %2"
400024a7:	b8 0a 00 00 00       	mov    $0xa,%eax
400024ac:	bb fd 34 00 40       	mov    $0x400034fd,%ebx
400024b1:	cd 30                	int    $0x30
    return errno ? -1 : 0;
400024b3:	85 c0                	test   %eax,%eax
400024b5:	0f 85 45 01 00 00    	jne    40002600 <unlinkread+0x1e0>
    asm volatile ("int %2"
400024bb:	b8 03 00 00 00       	mov    $0x3,%eax
400024c0:	bb fd 34 00 40       	mov    $0x400034fd,%ebx
400024c5:	b9 02 02 00 00       	mov    $0x202,%ecx
400024ca:	cd 30                	int    $0x30
    return errno ? -1 : fd;
400024cc:	85 c0                	test   %eax,%eax
400024ce:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
400024d3:	0f 45 d8             	cmovne %eax,%ebx
    asm volatile ("int %2"
400024d6:	b9 54 35 00 40       	mov    $0x40003554,%ecx
400024db:	89 5c 24 04          	mov    %ebx,0x4(%esp)
400024df:	89 e8                	mov    %ebp,%eax
400024e1:	ba 03 00 00 00       	mov    $0x3,%edx
400024e6:	cd 30                	int    $0x30
    asm volatile ("int %2"
400024e8:	b8 04 00 00 00       	mov    $0x4,%eax
400024ed:	8b 5c 24 04          	mov    0x4(%esp),%ebx
400024f1:	cd 30                	int    $0x30
    asm volatile ("int %2"
400024f3:	b8 05 00 00 00       	mov    $0x5,%eax
400024f8:	89 fb                	mov    %edi,%ebx
400024fa:	b9 40 50 00 40       	mov    $0x40005040,%ecx
400024ff:	ba 00 20 00 00       	mov    $0x2000,%edx
40002504:	cd 30                	int    $0x30
    if (read(fd, buf, sizeof(buf)) != 5) {
40002506:	83 fb 05             	cmp    $0x5,%ebx
40002509:	75 04                	jne    4000250f <unlinkread+0xef>
4000250b:	85 c0                	test   %eax,%eax
4000250d:	74 59                	je     40002568 <unlinkread+0x148>
        printf("unlinkread read failed");
4000250f:	c7 04 24 58 35 00 40 	movl   $0x40003558,(%esp)
40002516:	e8 35 de ff ff       	call   40000350 <printf>
        exit();
4000251b:	8b 7c 24 10          	mov    0x10(%esp),%edi
4000251f:	8b 6c 24 14          	mov    0x14(%esp),%ebp
}
40002523:	8b 5c 24 08          	mov    0x8(%esp),%ebx
40002527:	83 c4 18             	add    $0x18,%esp
4000252a:	c3                   	ret
4000252b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        printf("create unlinkread failed\n");
40002530:	c7 04 24 08 35 00 40 	movl   $0x40003508,(%esp)
40002537:	e8 14 de ff ff       	call   40000350 <printf>
}
4000253c:	8b 5c 24 08          	mov    0x8(%esp),%ebx
40002540:	83 c4 18             	add    $0x18,%esp
40002543:	c3                   	ret
40002544:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        printf("open unlinkread failed\n");
40002548:	c7 04 24 22 35 00 40 	movl   $0x40003522,(%esp)
4000254f:	e8 fc dd ff ff       	call   40000350 <printf>
        exit();
40002554:	8b 7c 24 10          	mov    0x10(%esp),%edi
40002558:	8b 6c 24 14          	mov    0x14(%esp),%ebp
}
4000255c:	8b 5c 24 08          	mov    0x8(%esp),%ebx
40002560:	83 c4 18             	add    $0x18,%esp
40002563:	c3                   	ret
40002564:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    if (buf[0] != 'h') {
40002568:	80 3d 40 50 00 40 68 	cmpb   $0x68,0x40005040
4000256f:	75 6f                	jne    400025e0 <unlinkread+0x1c0>
    asm volatile ("int %2"
40002571:	89 e8                	mov    %ebp,%eax
40002573:	89 fb                	mov    %edi,%ebx
40002575:	b9 40 50 00 40       	mov    $0x40005040,%ecx
4000257a:	ba 0a 00 00 00       	mov    $0xa,%edx
4000257f:	cd 30                	int    $0x30
    if (write(fd, buf, 10) != 10) {
40002581:	83 fb 0a             	cmp    $0xa,%ebx
40002584:	75 3a                	jne    400025c0 <unlinkread+0x1a0>
40002586:	85 c0                	test   %eax,%eax
40002588:	75 36                	jne    400025c0 <unlinkread+0x1a0>
    asm volatile ("int %2"
4000258a:	b8 04 00 00 00       	mov    $0x4,%eax
4000258f:	89 fb                	mov    %edi,%ebx
40002591:	cd 30                	int    $0x30
    asm volatile ("int %2"
40002593:	b8 0a 00 00 00       	mov    $0xa,%eax
40002598:	bb fd 34 00 40       	mov    $0x400034fd,%ebx
4000259d:	cd 30                	int    $0x30
    printf("=====unlinkread ok=====\n\n");
4000259f:	c7 04 24 9f 35 00 40 	movl   $0x4000359f,(%esp)
400025a6:	e8 a5 dd ff ff       	call   40000350 <printf>
400025ab:	8b 7c 24 10          	mov    0x10(%esp),%edi
400025af:	8b 6c 24 14          	mov    0x14(%esp),%ebp
400025b3:	e9 6b ff ff ff       	jmp    40002523 <unlinkread+0x103>
400025b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
400025bf:	00 
        printf("unlinkread write failed\n");
400025c0:	c7 04 24 86 35 00 40 	movl   $0x40003586,(%esp)
400025c7:	e8 84 dd ff ff       	call   40000350 <printf>
        exit();
400025cc:	8b 7c 24 10          	mov    0x10(%esp),%edi
400025d0:	8b 6c 24 14          	mov    0x14(%esp),%ebp
400025d4:	e9 4a ff ff ff       	jmp    40002523 <unlinkread+0x103>
400025d9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        printf("unlinkread wrong data\n");
400025e0:	c7 04 24 6f 35 00 40 	movl   $0x4000356f,(%esp)
400025e7:	e8 64 dd ff ff       	call   40000350 <printf>
        exit();
400025ec:	8b 7c 24 10          	mov    0x10(%esp),%edi
400025f0:	8b 6c 24 14          	mov    0x14(%esp),%ebp
400025f4:	e9 2a ff ff ff       	jmp    40002523 <unlinkread+0x103>
400025f9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        printf("unlink unlinkread failed\n");
40002600:	c7 04 24 3a 35 00 40 	movl   $0x4000353a,(%esp)
40002607:	e8 44 dd ff ff       	call   40000350 <printf>
        exit();
4000260c:	8b 7c 24 10          	mov    0x10(%esp),%edi
40002610:	8b 6c 24 14          	mov    0x14(%esp),%ebp
40002614:	e9 0a ff ff ff       	jmp    40002523 <unlinkread+0x103>
40002619:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

40002620 <dirfile>:
{
40002620:	83 ec 0c             	sub    $0xc,%esp
    printf("=====dir vs file=====\n");
40002623:	c7 04 24 b9 35 00 40 	movl   $0x400035b9,(%esp)
{
4000262a:	89 5c 24 04          	mov    %ebx,0x4(%esp)
    asm volatile ("int %2"
4000262e:	bb d0 35 00 40       	mov    $0x400035d0,%ebx
    printf("=====dir vs file=====\n");
40002633:	e8 18 dd ff ff       	call   40000350 <printf>
40002638:	b9 00 02 00 00       	mov    $0x200,%ecx
4000263d:	b8 03 00 00 00       	mov    $0x3,%eax
40002642:	cd 30                	int    $0x30
    if (fd < 0) {
40002644:	85 c0                	test   %eax,%eax
40002646:	75 38                	jne    40002680 <dirfile+0x60>
40002648:	89 d8                	mov    %ebx,%eax
4000264a:	c1 e8 1f             	shr    $0x1f,%eax
4000264d:	84 c0                	test   %al,%al
4000264f:	75 2f                	jne    40002680 <dirfile+0x60>
    asm volatile ("int %2"
40002651:	b8 04 00 00 00       	mov    $0x4,%eax
40002656:	cd 30                	int    $0x30
    asm volatile ("int %2"
40002658:	b8 08 00 00 00       	mov    $0x8,%eax
4000265d:	bb d0 35 00 40       	mov    $0x400035d0,%ebx
40002662:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40002664:	85 c0                	test   %eax,%eax
40002666:	75 30                	jne    40002698 <dirfile+0x78>
        printf("chdir dirfile succeeded!\n");
40002668:	c7 04 24 ef 35 00 40 	movl   $0x400035ef,(%esp)
4000266f:	e8 dc dc ff ff       	call   40000350 <printf>
}
40002674:	8b 5c 24 04          	mov    0x4(%esp),%ebx
40002678:	83 c4 0c             	add    $0xc,%esp
4000267b:	c3                   	ret
4000267c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        printf("create dirfile failed\n");
40002680:	c7 04 24 d8 35 00 40 	movl   $0x400035d8,(%esp)
40002687:	e8 c4 dc ff ff       	call   40000350 <printf>
}
4000268c:	8b 5c 24 04          	mov    0x4(%esp),%ebx
40002690:	83 c4 0c             	add    $0xc,%esp
40002693:	c3                   	ret
40002694:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    asm volatile ("int %2"
40002698:	31 c9                	xor    %ecx,%ecx
4000269a:	b8 03 00 00 00       	mov    $0x3,%eax
4000269f:	bb 09 36 00 40       	mov    $0x40003609,%ebx
400026a4:	cd 30                	int    $0x30
    if (fd >= 0) {
400026a6:	f7 d3                	not    %ebx
400026a8:	c1 eb 1f             	shr    $0x1f,%ebx
400026ab:	84 db                	test   %bl,%bl
400026ad:	74 04                	je     400026b3 <dirfile+0x93>
400026af:	85 c0                	test   %eax,%eax
400026b1:	74 3c                	je     400026ef <dirfile+0xcf>
400026b3:	b8 03 00 00 00       	mov    $0x3,%eax
400026b8:	b9 00 02 00 00       	mov    $0x200,%ecx
400026bd:	bb 09 36 00 40       	mov    $0x40003609,%ebx
400026c2:	cd 30                	int    $0x30
    if (fd >= 0) {
400026c4:	f7 d3                	not    %ebx
400026c6:	c1 eb 1f             	shr    $0x1f,%ebx
400026c9:	84 db                	test   %bl,%bl
400026cb:	74 04                	je     400026d1 <dirfile+0xb1>
400026cd:	85 c0                	test   %eax,%eax
400026cf:	74 1e                	je     400026ef <dirfile+0xcf>
    asm volatile ("int %2"
400026d1:	b8 07 00 00 00       	mov    $0x7,%eax
400026d6:	bb 09 36 00 40       	mov    $0x40003609,%ebx
400026db:	cd 30                	int    $0x30
    return errno ? -1 : 0;
400026dd:	85 c0                	test   %eax,%eax
400026df:	75 1f                	jne    40002700 <dirfile+0xe0>
        printf("mkdir dirfile/xx succeeded!\n");
400026e1:	c7 04 24 32 36 00 40 	movl   $0x40003632,(%esp)
400026e8:	e8 63 dc ff ff       	call   40000350 <printf>
        exit();
400026ed:	eb 85                	jmp    40002674 <dirfile+0x54>
        printf("create dirfile/xx succeeded!\n");
400026ef:	c7 04 24 14 36 00 40 	movl   $0x40003614,(%esp)
400026f6:	e8 55 dc ff ff       	call   40000350 <printf>
        exit();
400026fb:	e9 74 ff ff ff       	jmp    40002674 <dirfile+0x54>
    asm volatile ("int %2"
40002700:	b8 0a 00 00 00       	mov    $0xa,%eax
40002705:	bb 09 36 00 40       	mov    $0x40003609,%ebx
4000270a:	cd 30                	int    $0x30
    return errno ? -1 : 0;
4000270c:	85 c0                	test   %eax,%eax
4000270e:	75 11                	jne    40002721 <dirfile+0x101>
        printf("unlink dirfile/xx succeeded!\n");
40002710:	c7 04 24 4f 36 00 40 	movl   $0x4000364f,(%esp)
40002717:	e8 34 dc ff ff       	call   40000350 <printf>
        exit();
4000271c:	e9 53 ff ff ff       	jmp    40002674 <dirfile+0x54>
    asm volatile ("int %2"
40002721:	b8 09 00 00 00       	mov    $0x9,%eax
40002726:	bb 6d 36 00 40       	mov    $0x4000366d,%ebx
4000272b:	b9 09 36 00 40       	mov    $0x40003609,%ecx
40002730:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40002732:	85 c0                	test   %eax,%eax
40002734:	75 11                	jne    40002747 <dirfile+0x127>
        printf("link to dirfile/xx succeeded!\n");
40002736:	c7 04 24 20 3d 00 40 	movl   $0x40003d20,(%esp)
4000273d:	e8 0e dc ff ff       	call   40000350 <printf>
        exit();
40002742:	e9 2d ff ff ff       	jmp    40002674 <dirfile+0x54>
    asm volatile ("int %2"
40002747:	b8 0a 00 00 00       	mov    $0xa,%eax
4000274c:	bb d0 35 00 40       	mov    $0x400035d0,%ebx
40002751:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40002753:	85 c0                	test   %eax,%eax
40002755:	0f 85 8a 00 00 00    	jne    400027e5 <dirfile+0x1c5>
    asm volatile ("int %2"
4000275b:	b8 03 00 00 00       	mov    $0x3,%eax
40002760:	b9 02 00 00 00       	mov    $0x2,%ecx
40002765:	bb 20 32 00 40       	mov    $0x40003220,%ebx
4000276a:	cd 30                	int    $0x30
4000276c:	89 da                	mov    %ebx,%edx
    if (fd >= 0) {
4000276e:	f7 d2                	not    %edx
40002770:	c1 ea 1f             	shr    $0x1f,%edx
40002773:	84 d2                	test   %dl,%dl
40002775:	74 04                	je     4000277b <dirfile+0x15b>
40002777:	85 c0                	test   %eax,%eax
40002779:	74 7b                	je     400027f6 <dirfile+0x1d6>
4000277b:	89 74 24 08          	mov    %esi,0x8(%esp)
4000277f:	b8 03 00 00 00       	mov    $0x3,%eax
40002784:	31 c9                	xor    %ecx,%ecx
40002786:	bb 20 32 00 40       	mov    $0x40003220,%ebx
4000278b:	cd 30                	int    $0x30
    return errno ? -1 : fd;
4000278d:	85 c0                	test   %eax,%eax
4000278f:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
40002794:	0f 45 d8             	cmovne %eax,%ebx
    asm volatile ("int %2"
40002797:	b9 03 33 00 40       	mov    $0x40003303,%ecx
    return errno ? -1 : fd;
4000279c:	89 de                	mov    %ebx,%esi
    asm volatile ("int %2"
4000279e:	b8 06 00 00 00       	mov    $0x6,%eax
400027a3:	ba 01 00 00 00       	mov    $0x1,%edx
400027a8:	cd 30                	int    $0x30
    if (write(fd, "x", 1) > 0) {
400027aa:	85 db                	test   %ebx,%ebx
400027ac:	7e 04                	jle    400027b2 <dirfile+0x192>
400027ae:	85 c0                	test   %eax,%eax
400027b0:	74 1e                	je     400027d0 <dirfile+0x1b0>
    asm volatile ("int %2"
400027b2:	b8 04 00 00 00       	mov    $0x4,%eax
400027b7:	89 f3                	mov    %esi,%ebx
400027b9:	cd 30                	int    $0x30
    printf("=====dir vs file OK=====\n\n");
400027bb:	c7 04 24 a0 36 00 40 	movl   $0x400036a0,(%esp)
400027c2:	e8 89 db ff ff       	call   40000350 <printf>
400027c7:	8b 74 24 08          	mov    0x8(%esp),%esi
400027cb:	e9 a4 fe ff ff       	jmp    40002674 <dirfile+0x54>
        printf("write . succeeded!\n");
400027d0:	c7 04 24 8c 36 00 40 	movl   $0x4000368c,(%esp)
400027d7:	e8 74 db ff ff       	call   40000350 <printf>
        exit();
400027dc:	8b 74 24 08          	mov    0x8(%esp),%esi
400027e0:	e9 8f fe ff ff       	jmp    40002674 <dirfile+0x54>
        printf("unlink dirfile failed!\n");
400027e5:	c7 04 24 74 36 00 40 	movl   $0x40003674,(%esp)
400027ec:	e8 5f db ff ff       	call   40000350 <printf>
        exit();
400027f1:	e9 7e fe ff ff       	jmp    40002674 <dirfile+0x54>
        printf("open . for writing succeeded!\n");
400027f6:	c7 04 24 40 3d 00 40 	movl   $0x40003d40,(%esp)
400027fd:	e8 4e db ff ff       	call   40000350 <printf>
        exit();
40002802:	e9 6d fe ff ff       	jmp    40002674 <dirfile+0x54>
40002807:	90                   	nop
40002808:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000280f:	00 

40002810 <iref>:
{
40002810:	83 ec 10             	sub    $0x10,%esp
    printf("=====empty file name=====\n");
40002813:	c7 04 24 bb 36 00 40 	movl   $0x400036bb,(%esp)
{
4000281a:	89 74 24 08          	mov    %esi,0x8(%esp)
    printf("=====empty file name=====\n");
4000281e:	be 33 00 00 00       	mov    $0x33,%esi
{
40002823:	89 5c 24 04          	mov    %ebx,0x4(%esp)
    printf("=====empty file name=====\n");
40002827:	e8 24 db ff ff       	call   40000350 <printf>
    for (i = 0; i < 50 + 1; i++) {
4000282c:	e9 95 00 00 00       	jmp    400028c6 <iref+0xb6>
40002831:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    asm volatile ("int %2"
40002838:	b8 08 00 00 00       	mov    $0x8,%eax
4000283d:	bb d6 36 00 40       	mov    $0x400036d6,%ebx
40002842:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40002844:	85 c0                	test   %eax,%eax
40002846:	0f 85 d4 00 00 00    	jne    40002920 <iref+0x110>
    asm volatile ("int %2"
4000284c:	b8 07 00 00 00       	mov    $0x7,%eax
40002851:	bb ba 36 00 40       	mov    $0x400036ba,%ebx
40002856:	cd 30                	int    $0x30
    asm volatile ("int %2"
40002858:	b8 09 00 00 00       	mov    $0x9,%eax
4000285d:	bb 6d 36 00 40       	mov    $0x4000366d,%ebx
40002862:	b9 ba 36 00 40       	mov    $0x400036ba,%ecx
40002867:	cd 30                	int    $0x30
    asm volatile ("int %2"
40002869:	b8 03 00 00 00       	mov    $0x3,%eax
4000286e:	b9 00 02 00 00       	mov    $0x200,%ecx
40002873:	bb ba 36 00 40       	mov    $0x400036ba,%ebx
40002878:	cd 30                	int    $0x30
        if (fd >= 0)
4000287a:	89 d9                	mov    %ebx,%ecx
4000287c:	f7 d1                	not    %ecx
4000287e:	c1 e9 1f             	shr    $0x1f,%ecx
40002881:	84 c9                	test   %cl,%cl
40002883:	74 0b                	je     40002890 <iref+0x80>
40002885:	85 c0                	test   %eax,%eax
40002887:	75 07                	jne    40002890 <iref+0x80>
    asm volatile ("int %2"
40002889:	b8 04 00 00 00       	mov    $0x4,%eax
4000288e:	cd 30                	int    $0x30
    asm volatile ("int %2"
40002890:	b8 03 00 00 00       	mov    $0x3,%eax
40002895:	b9 00 02 00 00       	mov    $0x200,%ecx
4000289a:	bb 02 33 00 40       	mov    $0x40003302,%ebx
4000289f:	cd 30                	int    $0x30
        if (fd >= 0)
400028a1:	89 d9                	mov    %ebx,%ecx
400028a3:	f7 d1                	not    %ecx
400028a5:	c1 e9 1f             	shr    $0x1f,%ecx
400028a8:	84 c9                	test   %cl,%cl
400028aa:	74 0b                	je     400028b7 <iref+0xa7>
400028ac:	85 c0                	test   %eax,%eax
400028ae:	75 07                	jne    400028b7 <iref+0xa7>
    asm volatile ("int %2"
400028b0:	b8 04 00 00 00       	mov    $0x4,%eax
400028b5:	cd 30                	int    $0x30
    asm volatile ("int %2"
400028b7:	b8 0a 00 00 00       	mov    $0xa,%eax
400028bc:	bb 02 33 00 40       	mov    $0x40003302,%ebx
400028c1:	cd 30                	int    $0x30
    for (i = 0; i < 50 + 1; i++) {
400028c3:	4e                   	dec    %esi
400028c4:	74 32                	je     400028f8 <iref+0xe8>
    asm volatile ("int %2"
400028c6:	b8 07 00 00 00       	mov    $0x7,%eax
400028cb:	bb d6 36 00 40       	mov    $0x400036d6,%ebx
400028d0:	cd 30                	int    $0x30
    return errno ? -1 : 0;
400028d2:	85 c0                	test   %eax,%eax
400028d4:	0f 84 5e ff ff ff    	je     40002838 <iref+0x28>
            printf("mkdir irefd failed\n");
400028da:	c7 04 24 dc 36 00 40 	movl   $0x400036dc,(%esp)
400028e1:	e8 6a da ff ff       	call   40000350 <printf>
}
400028e6:	8b 5c 24 04          	mov    0x4(%esp),%ebx
400028ea:	8b 74 24 08          	mov    0x8(%esp),%esi
400028ee:	83 c4 10             	add    $0x10,%esp
400028f1:	c3                   	ret
400028f2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    asm volatile ("int %2"
400028f8:	b8 08 00 00 00       	mov    $0x8,%eax
400028fd:	bb 32 2f 00 40       	mov    $0x40002f32,%ebx
40002902:	cd 30                	int    $0x30
    printf("=====empty file name OK=====\n\n");
40002904:	c7 04 24 60 3d 00 40 	movl   $0x40003d60,(%esp)
4000290b:	e8 40 da ff ff       	call   40000350 <printf>
}
40002910:	8b 5c 24 04          	mov    0x4(%esp),%ebx
40002914:	8b 74 24 08          	mov    0x8(%esp),%esi
40002918:	83 c4 10             	add    $0x10,%esp
4000291b:	c3                   	ret
4000291c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
            printf("chdir irefd failed\n");
40002920:	c7 04 24 f0 36 00 40 	movl   $0x400036f0,(%esp)
40002927:	e8 24 da ff ff       	call   40000350 <printf>
}
4000292c:	8b 5c 24 04          	mov    0x4(%esp),%ebx
40002930:	8b 74 24 08          	mov    0x8(%esp),%esi
40002934:	83 c4 10             	add    $0x10,%esp
40002937:	c3                   	ret
40002938:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000293f:	00 

40002940 <bigdir>:
{
40002940:	83 ec 10             	sub    $0x10,%esp
    printf("=====bigdir test=====\n");
40002943:	c7 04 24 04 37 00 40 	movl   $0x40003704,(%esp)
{
4000294a:	89 5c 24 04          	mov    %ebx,0x4(%esp)
    asm volatile ("int %2"
4000294e:	bb 1b 37 00 40       	mov    $0x4000371b,%ebx
40002953:	89 7c 24 0c          	mov    %edi,0xc(%esp)
    printf("=====bigdir test=====\n");
40002957:	e8 f4 d9 ff ff       	call   40000350 <printf>
4000295c:	b8 0a 00 00 00       	mov    $0xa,%eax
40002961:	cd 30                	int    $0x30
    asm volatile ("int %2"
40002963:	b8 03 00 00 00       	mov    $0x3,%eax
40002968:	b9 00 02 00 00       	mov    $0x200,%ecx
4000296d:	bb 1b 37 00 40       	mov    $0x4000371b,%ebx
40002972:	cd 30                	int    $0x30
    if (fd < 0) {
40002974:	89 df                	mov    %ebx,%edi
40002976:	c1 ef 1f             	shr    $0x1f,%edi
40002979:	89 fa                	mov    %edi,%edx
4000297b:	84 d2                	test   %dl,%dl
4000297d:	0f 85 85 00 00 00    	jne    40002a08 <bigdir+0xc8>
40002983:	85 c0                	test   %eax,%eax
40002985:	0f 85 7d 00 00 00    	jne    40002a08 <bigdir+0xc8>
4000298b:	89 74 24 08          	mov    %esi,0x8(%esp)
    asm volatile ("int %2"
4000298f:	b8 04 00 00 00       	mov    $0x4,%eax
40002994:	cd 30                	int    $0x30
    for (i = 0; i < 500; i++) {
40002996:	31 f6                	xor    %esi,%esi
40002998:	eb 0f                	jmp    400029a9 <bigdir+0x69>
4000299a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
400029a0:	46                   	inc    %esi
400029a1:	81 fe f4 01 00 00    	cmp    $0x1f4,%esi
400029a7:	74 77                	je     40002a20 <bigdir+0xe0>
        namel[1] = '0' + (i / 64);
400029a9:	89 f0                	mov    %esi,%eax
        namel[0] = 'x';
400029ab:	b3 78                	mov    $0x78,%bl
400029ad:	88 1d 20 50 00 40    	mov    %bl,0x40005020
        namel[1] = '0' + (i / 64);
400029b3:	c1 f8 06             	sar    $0x6,%eax
    asm volatile ("int %2"
400029b6:	bb 1b 37 00 40       	mov    $0x4000371b,%ebx
400029bb:	04 30                	add    $0x30,%al
400029bd:	b9 20 50 00 40       	mov    $0x40005020,%ecx
400029c2:	a2 21 50 00 40       	mov    %al,0x40005021
        namel[2] = '0' + (i % 64);
400029c7:	89 f0                	mov    %esi,%eax
400029c9:	83 e0 3f             	and    $0x3f,%eax
400029cc:	04 30                	add    $0x30,%al
400029ce:	a2 22 50 00 40       	mov    %al,0x40005022
        namel[3] = '\0';
400029d3:	31 c0                	xor    %eax,%eax
400029d5:	a2 23 50 00 40       	mov    %al,0x40005023
400029da:	b8 09 00 00 00       	mov    $0x9,%eax
400029df:	cd 30                	int    $0x30
    return errno ? -1 : 0;
400029e1:	85 c0                	test   %eax,%eax
    asm volatile ("int %2"
400029e3:	89 c2                	mov    %eax,%edx
    return errno ? -1 : 0;
400029e5:	74 b9                	je     400029a0 <bigdir+0x60>
            printf("bigdir link failed\n");
400029e7:	c7 04 24 34 37 00 40 	movl   $0x40003734,(%esp)
400029ee:	e8 5d d9 ff ff       	call   40000350 <printf>
            exit();
400029f3:	8b 74 24 08          	mov    0x8(%esp),%esi
}
400029f7:	8b 5c 24 04          	mov    0x4(%esp),%ebx
400029fb:	8b 7c 24 0c          	mov    0xc(%esp),%edi
400029ff:	83 c4 10             	add    $0x10,%esp
40002a02:	c3                   	ret
40002a03:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        printf("bigdir create failed\n");
40002a08:	c7 04 24 1e 37 00 40 	movl   $0x4000371e,(%esp)
40002a0f:	e8 3c d9 ff ff       	call   40000350 <printf>
}
40002a14:	8b 5c 24 04          	mov    0x4(%esp),%ebx
40002a18:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40002a1c:	83 c4 10             	add    $0x10,%esp
40002a1f:	c3                   	ret
    asm volatile ("int %2"
40002a20:	b8 0a 00 00 00       	mov    $0xa,%eax
40002a25:	bb 1b 37 00 40       	mov    $0x4000371b,%ebx
40002a2a:	cd 30                	int    $0x30
    for (i = 0; i < 500; i++) {
40002a2c:	eb 0b                	jmp    40002a39 <bigdir+0xf9>
40002a2e:	66 90                	xchg   %ax,%ax
40002a30:	42                   	inc    %edx
40002a31:	81 fa f4 01 00 00    	cmp    $0x1f4,%edx
40002a37:	74 53                	je     40002a8c <bigdir+0x14c>
        namel[0] = 'x';
40002a39:	b0 78                	mov    $0x78,%al
        namel[3] = '\0';
40002a3b:	31 c9                	xor    %ecx,%ecx
        namel[0] = 'x';
40002a3d:	a2 20 50 00 40       	mov    %al,0x40005020
        namel[1] = '0' + (i / 64);
40002a42:	89 d0                	mov    %edx,%eax
40002a44:	bb 20 50 00 40       	mov    $0x40005020,%ebx
        namel[3] = '\0';
40002a49:	88 0d 23 50 00 40    	mov    %cl,0x40005023
        namel[1] = '0' + (i / 64);
40002a4f:	c1 f8 06             	sar    $0x6,%eax
40002a52:	04 30                	add    $0x30,%al
40002a54:	a2 21 50 00 40       	mov    %al,0x40005021
        namel[2] = '0' + (i % 64);
40002a59:	89 d0                	mov    %edx,%eax
40002a5b:	83 e0 3f             	and    $0x3f,%eax
40002a5e:	04 30                	add    $0x30,%al
40002a60:	a2 22 50 00 40       	mov    %al,0x40005022
40002a65:	b8 0a 00 00 00       	mov    $0xa,%eax
40002a6a:	cd 30                	int    $0x30
    return errno ? -1 : 0;
40002a6c:	85 c0                	test   %eax,%eax
40002a6e:	74 c0                	je     40002a30 <bigdir+0xf0>
            printf("bigdir unlink failed");
40002a70:	c7 04 24 48 37 00 40 	movl   $0x40003748,(%esp)
40002a77:	e8 d4 d8 ff ff       	call   40000350 <printf>
            exit();
40002a7c:	8b 74 24 08          	mov    0x8(%esp),%esi
}
40002a80:	8b 5c 24 04          	mov    0x4(%esp),%ebx
40002a84:	8b 7c 24 0c          	mov    0xc(%esp),%edi
40002a88:	83 c4 10             	add    $0x10,%esp
40002a8b:	c3                   	ret
    printf("=====bigdir ok=====\n\n");
40002a8c:	c7 04 24 5d 37 00 40 	movl   $0x4000375d,(%esp)
40002a93:	e8 b8 d8 ff ff       	call   40000350 <printf>
40002a98:	8b 74 24 08          	mov    0x8(%esp),%esi
40002a9c:	e9 56 ff ff ff       	jmp    400029f7 <bigdir+0xb7>
40002aa1:	66 90                	xchg   %ax,%ax
40002aa3:	66 90                	xchg   %ax,%ax
40002aa5:	66 90                	xchg   %ax,%ax
40002aa7:	66 90                	xchg   %ax,%ax
40002aa9:	66 90                	xchg   %ax,%ax
40002aab:	66 90                	xchg   %ax,%ax
40002aad:	66 90                	xchg   %ax,%ax
40002aaf:	90                   	nop

40002ab0 <__udivdi3>:
40002ab0:	f3 0f 1e fb          	endbr32
40002ab4:	55                   	push   %ebp
40002ab5:	89 e5                	mov    %esp,%ebp
40002ab7:	57                   	push   %edi
40002ab8:	56                   	push   %esi
40002ab9:	53                   	push   %ebx
40002aba:	83 ec 1c             	sub    $0x1c,%esp
40002abd:	8b 75 08             	mov    0x8(%ebp),%esi
40002ac0:	8b 45 14             	mov    0x14(%ebp),%eax
40002ac3:	8b 5d 0c             	mov    0xc(%ebp),%ebx
40002ac6:	8b 7d 10             	mov    0x10(%ebp),%edi
40002ac9:	89 75 e4             	mov    %esi,-0x1c(%ebp)
40002acc:	85 c0                	test   %eax,%eax
40002ace:	75 20                	jne    40002af0 <__udivdi3+0x40>
40002ad0:	39 fb                	cmp    %edi,%ebx
40002ad2:	73 54                	jae    40002b28 <__udivdi3+0x78>
40002ad4:	89 f0                	mov    %esi,%eax
40002ad6:	31 f6                	xor    %esi,%esi
40002ad8:	89 da                	mov    %ebx,%edx
40002ada:	f7 f7                	div    %edi
40002adc:	89 f2                	mov    %esi,%edx
40002ade:	83 c4 1c             	add    $0x1c,%esp
40002ae1:	5b                   	pop    %ebx
40002ae2:	5e                   	pop    %esi
40002ae3:	5f                   	pop    %edi
40002ae4:	5d                   	pop    %ebp
40002ae5:	c3                   	ret
40002ae6:	66 90                	xchg   %ax,%ax
40002ae8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40002aef:	00 
40002af0:	39 c3                	cmp    %eax,%ebx
40002af2:	73 14                	jae    40002b08 <__udivdi3+0x58>
40002af4:	31 f6                	xor    %esi,%esi
40002af6:	31 c0                	xor    %eax,%eax
40002af8:	89 f2                	mov    %esi,%edx
40002afa:	83 c4 1c             	add    $0x1c,%esp
40002afd:	5b                   	pop    %ebx
40002afe:	5e                   	pop    %esi
40002aff:	5f                   	pop    %edi
40002b00:	5d                   	pop    %ebp
40002b01:	c3                   	ret
40002b02:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
40002b08:	0f bd f0             	bsr    %eax,%esi
40002b0b:	83 f6 1f             	xor    $0x1f,%esi
40002b0e:	75 40                	jne    40002b50 <__udivdi3+0xa0>
40002b10:	39 d8                	cmp    %ebx,%eax
40002b12:	72 07                	jb     40002b1b <__udivdi3+0x6b>
40002b14:	31 c0                	xor    %eax,%eax
40002b16:	39 7d e4             	cmp    %edi,-0x1c(%ebp)
40002b19:	72 dd                	jb     40002af8 <__udivdi3+0x48>
40002b1b:	b8 01 00 00 00       	mov    $0x1,%eax
40002b20:	eb d6                	jmp    40002af8 <__udivdi3+0x48>
40002b22:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
40002b28:	89 f9                	mov    %edi,%ecx
40002b2a:	85 ff                	test   %edi,%edi
40002b2c:	75 0b                	jne    40002b39 <__udivdi3+0x89>
40002b2e:	b8 01 00 00 00       	mov    $0x1,%eax
40002b33:	31 d2                	xor    %edx,%edx
40002b35:	f7 f7                	div    %edi
40002b37:	89 c1                	mov    %eax,%ecx
40002b39:	31 d2                	xor    %edx,%edx
40002b3b:	89 d8                	mov    %ebx,%eax
40002b3d:	f7 f1                	div    %ecx
40002b3f:	89 c6                	mov    %eax,%esi
40002b41:	8b 45 e4             	mov    -0x1c(%ebp),%eax
40002b44:	f7 f1                	div    %ecx
40002b46:	89 f2                	mov    %esi,%edx
40002b48:	83 c4 1c             	add    $0x1c,%esp
40002b4b:	5b                   	pop    %ebx
40002b4c:	5e                   	pop    %esi
40002b4d:	5f                   	pop    %edi
40002b4e:	5d                   	pop    %ebp
40002b4f:	c3                   	ret
40002b50:	89 f1                	mov    %esi,%ecx
40002b52:	ba 20 00 00 00       	mov    $0x20,%edx
40002b57:	29 f2                	sub    %esi,%edx
40002b59:	d3 e0                	shl    %cl,%eax
40002b5b:	89 45 e0             	mov    %eax,-0x20(%ebp)
40002b5e:	89 d1                	mov    %edx,%ecx
40002b60:	89 f8                	mov    %edi,%eax
40002b62:	d3 e8                	shr    %cl,%eax
40002b64:	8b 4d e0             	mov    -0x20(%ebp),%ecx
40002b67:	09 c1                	or     %eax,%ecx
40002b69:	89 d8                	mov    %ebx,%eax
40002b6b:	89 4d e0             	mov    %ecx,-0x20(%ebp)
40002b6e:	89 f1                	mov    %esi,%ecx
40002b70:	d3 e7                	shl    %cl,%edi
40002b72:	89 d1                	mov    %edx,%ecx
40002b74:	d3 e8                	shr    %cl,%eax
40002b76:	89 f1                	mov    %esi,%ecx
40002b78:	89 7d dc             	mov    %edi,-0x24(%ebp)
40002b7b:	89 45 d8             	mov    %eax,-0x28(%ebp)
40002b7e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
40002b81:	d3 e3                	shl    %cl,%ebx
40002b83:	89 d1                	mov    %edx,%ecx
40002b85:	8b 55 d8             	mov    -0x28(%ebp),%edx
40002b88:	d3 e8                	shr    %cl,%eax
40002b8a:	09 d8                	or     %ebx,%eax
40002b8c:	f7 75 e0             	divl   -0x20(%ebp)
40002b8f:	89 d3                	mov    %edx,%ebx
40002b91:	89 c7                	mov    %eax,%edi
40002b93:	f7 65 dc             	mull   -0x24(%ebp)
40002b96:	89 45 e0             	mov    %eax,-0x20(%ebp)
40002b99:	39 d3                	cmp    %edx,%ebx
40002b9b:	72 23                	jb     40002bc0 <__udivdi3+0x110>
40002b9d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
40002ba0:	89 f1                	mov    %esi,%ecx
40002ba2:	d3 e0                	shl    %cl,%eax
40002ba4:	3b 45 e0             	cmp    -0x20(%ebp),%eax
40002ba7:	73 04                	jae    40002bad <__udivdi3+0xfd>
40002ba9:	39 d3                	cmp    %edx,%ebx
40002bab:	74 13                	je     40002bc0 <__udivdi3+0x110>
40002bad:	89 f8                	mov    %edi,%eax
40002baf:	31 f6                	xor    %esi,%esi
40002bb1:	e9 42 ff ff ff       	jmp    40002af8 <__udivdi3+0x48>
40002bb6:	66 90                	xchg   %ax,%ax
40002bb8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40002bbf:	00 
40002bc0:	8d 47 ff             	lea    -0x1(%edi),%eax
40002bc3:	31 f6                	xor    %esi,%esi
40002bc5:	e9 2e ff ff ff       	jmp    40002af8 <__udivdi3+0x48>
40002bca:	66 90                	xchg   %ax,%ax
40002bcc:	66 90                	xchg   %ax,%ax
40002bce:	66 90                	xchg   %ax,%ax

40002bd0 <__umoddi3>:
40002bd0:	f3 0f 1e fb          	endbr32
40002bd4:	55                   	push   %ebp
40002bd5:	89 e5                	mov    %esp,%ebp
40002bd7:	57                   	push   %edi
40002bd8:	56                   	push   %esi
40002bd9:	53                   	push   %ebx
40002bda:	83 ec 2c             	sub    $0x2c,%esp
40002bdd:	8b 5d 0c             	mov    0xc(%ebp),%ebx
40002be0:	8b 45 14             	mov    0x14(%ebp),%eax
40002be3:	8b 75 08             	mov    0x8(%ebp),%esi
40002be6:	8b 7d 10             	mov    0x10(%ebp),%edi
40002be9:	89 da                	mov    %ebx,%edx
40002beb:	85 c0                	test   %eax,%eax
40002bed:	75 19                	jne    40002c08 <__umoddi3+0x38>
40002bef:	39 fb                	cmp    %edi,%ebx
40002bf1:	73 5d                	jae    40002c50 <__umoddi3+0x80>
40002bf3:	89 f0                	mov    %esi,%eax
40002bf5:	f7 f7                	div    %edi
40002bf7:	89 d0                	mov    %edx,%eax
40002bf9:	31 d2                	xor    %edx,%edx
40002bfb:	83 c4 2c             	add    $0x2c,%esp
40002bfe:	5b                   	pop    %ebx
40002bff:	5e                   	pop    %esi
40002c00:	5f                   	pop    %edi
40002c01:	5d                   	pop    %ebp
40002c02:	c3                   	ret
40002c03:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
40002c08:	89 75 e0             	mov    %esi,-0x20(%ebp)
40002c0b:	39 c3                	cmp    %eax,%ebx
40002c0d:	73 11                	jae    40002c20 <__umoddi3+0x50>
40002c0f:	89 f0                	mov    %esi,%eax
40002c11:	83 c4 2c             	add    $0x2c,%esp
40002c14:	5b                   	pop    %ebx
40002c15:	5e                   	pop    %esi
40002c16:	5f                   	pop    %edi
40002c17:	5d                   	pop    %ebp
40002c18:	c3                   	ret
40002c19:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40002c20:	0f bd c8             	bsr    %eax,%ecx
40002c23:	83 f1 1f             	xor    $0x1f,%ecx
40002c26:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
40002c29:	75 45                	jne    40002c70 <__umoddi3+0xa0>
40002c2b:	39 d8                	cmp    %ebx,%eax
40002c2d:	0f 82 d5 00 00 00    	jb     40002d08 <__umoddi3+0x138>
40002c33:	39 fe                	cmp    %edi,%esi
40002c35:	0f 83 cd 00 00 00    	jae    40002d08 <__umoddi3+0x138>
40002c3b:	8b 45 e0             	mov    -0x20(%ebp),%eax
40002c3e:	83 c4 2c             	add    $0x2c,%esp
40002c41:	5b                   	pop    %ebx
40002c42:	5e                   	pop    %esi
40002c43:	5f                   	pop    %edi
40002c44:	5d                   	pop    %ebp
40002c45:	c3                   	ret
40002c46:	66 90                	xchg   %ax,%ax
40002c48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40002c4f:	00 
40002c50:	89 f9                	mov    %edi,%ecx
40002c52:	85 ff                	test   %edi,%edi
40002c54:	75 0b                	jne    40002c61 <__umoddi3+0x91>
40002c56:	b8 01 00 00 00       	mov    $0x1,%eax
40002c5b:	31 d2                	xor    %edx,%edx
40002c5d:	f7 f7                	div    %edi
40002c5f:	89 c1                	mov    %eax,%ecx
40002c61:	89 d8                	mov    %ebx,%eax
40002c63:	31 d2                	xor    %edx,%edx
40002c65:	f7 f1                	div    %ecx
40002c67:	89 f0                	mov    %esi,%eax
40002c69:	f7 f1                	div    %ecx
40002c6b:	eb 8a                	jmp    40002bf7 <__umoddi3+0x27>
40002c6d:	8d 76 00             	lea    0x0(%esi),%esi
40002c70:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
40002c74:	ba 20 00 00 00       	mov    $0x20,%edx
40002c79:	2b 55 e4             	sub    -0x1c(%ebp),%edx
40002c7c:	89 55 e0             	mov    %edx,-0x20(%ebp)
40002c7f:	d3 e0                	shl    %cl,%eax
40002c81:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
40002c85:	89 45 dc             	mov    %eax,-0x24(%ebp)
40002c88:	89 f8                	mov    %edi,%eax
40002c8a:	8b 55 dc             	mov    -0x24(%ebp),%edx
40002c8d:	d3 e8                	shr    %cl,%eax
40002c8f:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
40002c93:	09 c2                	or     %eax,%edx
40002c95:	d3 e7                	shl    %cl,%edi
40002c97:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
40002c9b:	89 55 dc             	mov    %edx,-0x24(%ebp)
40002c9e:	89 da                	mov    %ebx,%edx
40002ca0:	89 7d d8             	mov    %edi,-0x28(%ebp)
40002ca3:	89 f7                	mov    %esi,%edi
40002ca5:	d3 ea                	shr    %cl,%edx
40002ca7:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
40002cab:	d3 e3                	shl    %cl,%ebx
40002cad:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
40002cb1:	d3 ef                	shr    %cl,%edi
40002cb3:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
40002cb7:	89 f8                	mov    %edi,%eax
40002cb9:	d3 e6                	shl    %cl,%esi
40002cbb:	09 d8                	or     %ebx,%eax
40002cbd:	f7 75 dc             	divl   -0x24(%ebp)
40002cc0:	89 d3                	mov    %edx,%ebx
40002cc2:	89 75 d4             	mov    %esi,-0x2c(%ebp)
40002cc5:	89 f7                	mov    %esi,%edi
40002cc7:	f7 65 d8             	mull   -0x28(%ebp)
40002cca:	89 c6                	mov    %eax,%esi
40002ccc:	89 d1                	mov    %edx,%ecx
40002cce:	39 d3                	cmp    %edx,%ebx
40002cd0:	72 06                	jb     40002cd8 <__umoddi3+0x108>
40002cd2:	75 0e                	jne    40002ce2 <__umoddi3+0x112>
40002cd4:	39 c7                	cmp    %eax,%edi
40002cd6:	73 0a                	jae    40002ce2 <__umoddi3+0x112>
40002cd8:	2b 45 d8             	sub    -0x28(%ebp),%eax
40002cdb:	1b 55 dc             	sbb    -0x24(%ebp),%edx
40002cde:	89 d1                	mov    %edx,%ecx
40002ce0:	89 c6                	mov    %eax,%esi
40002ce2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
40002ce5:	29 f0                	sub    %esi,%eax
40002ce7:	19 cb                	sbb    %ecx,%ebx
40002ce9:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
40002ced:	89 da                	mov    %ebx,%edx
40002cef:	d3 e2                	shl    %cl,%edx
40002cf1:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
40002cf5:	d3 e8                	shr    %cl,%eax
40002cf7:	d3 eb                	shr    %cl,%ebx
40002cf9:	09 d0                	or     %edx,%eax
40002cfb:	89 da                	mov    %ebx,%edx
40002cfd:	83 c4 2c             	add    $0x2c,%esp
40002d00:	5b                   	pop    %ebx
40002d01:	5e                   	pop    %esi
40002d02:	5f                   	pop    %edi
40002d03:	5d                   	pop    %ebp
40002d04:	c3                   	ret
40002d05:	8d 76 00             	lea    0x0(%esi),%esi
40002d08:	89 da                	mov    %ebx,%edx
40002d0a:	29 fe                	sub    %edi,%esi
40002d0c:	19 c2                	sbb    %eax,%edx
40002d0e:	89 75 e0             	mov    %esi,-0x20(%ebp)
40002d11:	e9 25 ff ff ff       	jmp    40002c3b <__umoddi3+0x6b>
