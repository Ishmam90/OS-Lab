
obj/user/pingpong/ding:     file format elf32-i386


Disassembly of section .text:

40000000 <main>:
#include <proc.h>
#include <stdio.h>
#include <syscall.h>

int main(int argc, char **argv)
{
40000000:	83 ec 0c             	sub    $0xc,%esp
#if LAB <= 5
    /* Lab 5: each process has its own address space. */
    unsigned int val = 300;
    unsigned int *addr = (unsigned int *) 0xe0000000;

    printf("ding started.\n");
40000003:	c7 04 24 c4 12 00 40 	movl   $0x400012c4,(%esp)
4000000a:	e8 01 03 00 00       	call   40000310 <printf>
    printf("ding: the value at address %x: %d\n", addr, *addr);
4000000f:	a1 00 00 00 e0       	mov    0xe0000000,%eax
40000014:	c7 04 24 2c 14 00 40 	movl   $0x4000142c,(%esp)
4000001b:	89 44 24 08          	mov    %eax,0x8(%esp)
4000001f:	b8 00 00 00 e0       	mov    $0xe0000000,%eax
40000024:	89 44 24 04          	mov    %eax,0x4(%esp)
40000028:	e8 e3 02 00 00       	call   40000310 <printf>
    printf("ding: writing the value %d to the address %x\n", val, addr);
4000002d:	ba 00 00 00 e0       	mov    $0xe0000000,%edx
40000032:	b9 2c 01 00 00       	mov    $0x12c,%ecx
40000037:	89 54 24 08          	mov    %edx,0x8(%esp)
4000003b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
4000003f:	c7 04 24 50 14 00 40 	movl   $0x40001450,(%esp)
40000046:	e8 c5 02 00 00       	call   40000310 <printf>
    *addr = val;
4000004b:	b8 2c 01 00 00       	mov    $0x12c,%eax
40000050:	a3 00 00 00 e0       	mov    %eax,0xe0000000
    yield();
40000055:	e8 56 0a 00 00       	call   40000ab0 <yield>
    printf("ding: the new value at address %x: %d\n", addr, *addr);
4000005a:	a1 00 00 00 e0       	mov    0xe0000000,%eax
4000005f:	c7 04 24 80 14 00 40 	movl   $0x40001480,(%esp)
40000066:	89 44 24 08          	mov    %eax,0x8(%esp)
4000006a:	b8 00 00 00 e0       	mov    $0xe0000000,%eax
4000006f:	89 44 24 04          	mov    %eax,0x4(%esp)
40000073:	e8 98 02 00 00       	call   40000310 <printf>
#else
    printf("ding started.\n");
#endif

    return 0;
}
40000078:	31 c0                	xor    %eax,%eax
4000007a:	83 c4 0c             	add    $0xc,%esp
4000007d:	c3                   	ret

4000007e <_start>:
_start:
	/*
	 * If there are arguments on the stack, then the current stack will not
	 * be aligned to a nice big power-of-two boundary.
	 */
	testl	$0x0fffffff, %esp
4000007e:	f7 c4 ff ff ff 0f    	test   $0xfffffff,%esp
	jnz	args_exist
40000084:	75 04                	jne    4000008a <args_exist>

40000086 <noargs>:

noargs:
	/* If no arguments are on the stack, push two dummy zero. */
	pushl	$0
40000086:	6a 00                	push   $0x0
	pushl	$0
40000088:	6a 00                	push   $0x0

4000008a <args_exist>:

args_exist:
	/* Jump to the C part. */
	call	main
4000008a:	e8 71 ff ff ff       	call   40000000 <main>

	/* When returning, push the return value on the stack. */
	pushl	%eax
4000008f:	50                   	push   %eax
	/* Give the CPU to another process once main returns. */
	call	yield
40000090:	e8 1b 0a 00 00       	call   40000ab0 <yield>

40000095 <spin>:
spin:
	jmp	spin
40000095:	eb fe                	jmp    40000095 <spin>
40000097:	66 90                	xchg   %ax,%ax
40000099:	66 90                	xchg   %ax,%ax
4000009b:	66 90                	xchg   %ax,%ax
4000009d:	66 90                	xchg   %ax,%ax
4000009f:	90                   	nop

400000a0 <debug>:
#include <proc.h>
#include <stdarg.h>
#include <stdio.h>

void debug(const char *file, int line, const char *fmt, ...)
{
400000a0:	83 ec 0c             	sub    $0xc,%esp
    va_list ap;
    va_start(ap, fmt);
    printf("[D] %s:%d: ", file, line);
400000a3:	c7 04 24 88 12 00 40 	movl   $0x40001288,(%esp)
400000aa:	8b 44 24 14          	mov    0x14(%esp),%eax
400000ae:	89 44 24 08          	mov    %eax,0x8(%esp)
400000b2:	8b 44 24 10          	mov    0x10(%esp),%eax
400000b6:	89 44 24 04          	mov    %eax,0x4(%esp)
400000ba:	e8 51 02 00 00       	call   40000310 <printf>
    vcprintf(fmt, ap);
400000bf:	8d 44 24 1c          	lea    0x1c(%esp),%eax
400000c3:	89 44 24 04          	mov    %eax,0x4(%esp)
400000c7:	8b 44 24 18          	mov    0x18(%esp),%eax
400000cb:	89 04 24             	mov    %eax,(%esp)
400000ce:	e8 cd 01 00 00       	call   400002a0 <vcprintf>
    va_end(ap);
}
400000d3:	83 c4 0c             	add    $0xc,%esp
400000d6:	c3                   	ret
400000d7:	90                   	nop
400000d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
400000df:	00 

400000e0 <warn>:

void warn(const char *file, int line, const char *fmt, ...)
{
400000e0:	83 ec 0c             	sub    $0xc,%esp
    va_list ap;
    va_start(ap, fmt);
    printf("[W] %s:%d: ", file, line);
400000e3:	c7 04 24 94 12 00 40 	movl   $0x40001294,(%esp)
400000ea:	8b 44 24 14          	mov    0x14(%esp),%eax
400000ee:	89 44 24 08          	mov    %eax,0x8(%esp)
400000f2:	8b 44 24 10          	mov    0x10(%esp),%eax
400000f6:	89 44 24 04          	mov    %eax,0x4(%esp)
400000fa:	e8 11 02 00 00       	call   40000310 <printf>
    vcprintf(fmt, ap);
400000ff:	8d 44 24 1c          	lea    0x1c(%esp),%eax
40000103:	89 44 24 04          	mov    %eax,0x4(%esp)
40000107:	8b 44 24 18          	mov    0x18(%esp),%eax
4000010b:	89 04 24             	mov    %eax,(%esp)
4000010e:	e8 8d 01 00 00       	call   400002a0 <vcprintf>
    va_end(ap);
}
40000113:	83 c4 0c             	add    $0xc,%esp
40000116:	c3                   	ret
40000117:	90                   	nop
40000118:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000011f:	00 

40000120 <panic>:

void panic(const char *file, int line, const char *fmt, ...)
{
40000120:	83 ec 0c             	sub    $0xc,%esp
    va_list ap;
    va_start(ap, fmt);
    printf("[P] %s:%d: ", file, line);
40000123:	c7 04 24 a0 12 00 40 	movl   $0x400012a0,(%esp)
4000012a:	8b 44 24 14          	mov    0x14(%esp),%eax
4000012e:	89 44 24 08          	mov    %eax,0x8(%esp)
40000132:	8b 44 24 10          	mov    0x10(%esp),%eax
40000136:	89 44 24 04          	mov    %eax,0x4(%esp)
4000013a:	e8 d1 01 00 00       	call   40000310 <printf>
    vcprintf(fmt, ap);
4000013f:	8d 44 24 1c          	lea    0x1c(%esp),%eax
40000143:	89 44 24 04          	mov    %eax,0x4(%esp)
40000147:	8b 44 24 18          	mov    0x18(%esp),%eax
4000014b:	89 04 24             	mov    %eax,(%esp)
4000014e:	e8 4d 01 00 00       	call   400002a0 <vcprintf>
40000153:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
40000158:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000015f:	00 
    va_end(ap);

    while (1)
        yield();
40000160:	e8 4b 09 00 00       	call   40000ab0 <yield>
    while (1)
40000165:	eb f9                	jmp    40000160 <panic+0x40>
40000167:	66 90                	xchg   %ax,%ax
40000169:	66 90                	xchg   %ax,%ax
4000016b:	66 90                	xchg   %ax,%ax
4000016d:	66 90                	xchg   %ax,%ax
4000016f:	66 90                	xchg   %ax,%ax
40000171:	66 90                	xchg   %ax,%ax
40000173:	66 90                	xchg   %ax,%ax
40000175:	66 90                	xchg   %ax,%ax
40000177:	66 90                	xchg   %ax,%ax
40000179:	66 90                	xchg   %ax,%ax
4000017b:	66 90                	xchg   %ax,%ax
4000017d:	66 90                	xchg   %ax,%ax
4000017f:	90                   	nop

40000180 <atoi>:
#include <stdlib.h>

int atoi(const char *buf, int *i)
{
40000180:	83 ec 10             	sub    $0x10,%esp
40000183:	89 1c 24             	mov    %ebx,(%esp)
40000186:	8b 4c 24 14          	mov    0x14(%esp),%ecx
4000018a:	89 74 24 04          	mov    %esi,0x4(%esp)
4000018e:	89 7c 24 08          	mov    %edi,0x8(%esp)
    int loc = 0;
    int numstart = 0;
    int acc = 0;
    int negative = 0;
    if (buf[loc] == '+')
40000192:	0f b6 01             	movzbl (%ecx),%eax
40000195:	3c 2b                	cmp    $0x2b,%al
40000197:	0f 84 a3 00 00 00    	je     40000240 <atoi+0xc0>
        loc++;
    else if (buf[loc] == '-') {
4000019d:	3c 2d                	cmp    $0x2d,%al
4000019f:	74 67                	je     40000208 <atoi+0x88>
        negative = 1;
        loc++;
    }
    numstart = loc;
    // no grab the numbers
    while ('0' <= buf[loc] && buf[loc] <= '9') {
400001a1:	88 c2                	mov    %al,%dl
    int negative = 0;
400001a3:	31 f6                	xor    %esi,%esi
    while ('0' <= buf[loc] && buf[loc] <= '9') {
400001a5:	80 ea 30             	sub    $0x30,%dl
    int loc = 0;
400001a8:	31 db                	xor    %ebx,%ebx
    while ('0' <= buf[loc] && buf[loc] <= '9') {
400001aa:	80 fa 09             	cmp    $0x9,%dl
400001ad:	0f 87 81 00 00 00    	ja     40000234 <atoi+0xb4>
400001b3:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
    int loc = 0;
400001b7:	89 df                	mov    %ebx,%edi
    int acc = 0;
400001b9:	31 ed                	xor    %ebp,%ebp
400001bb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        acc = acc * 10 + (buf[loc] - '0');
400001c0:	2c 30                	sub    $0x30,%al
        loc++;
400001c2:	47                   	inc    %edi
        acc = acc * 10 + (buf[loc] - '0');
400001c3:	8d 54 ad 00          	lea    0x0(%ebp,%ebp,4),%edx
400001c7:	0f be c0             	movsbl %al,%eax
400001ca:	8d 2c 50             	lea    (%eax,%edx,2),%ebp
    while ('0' <= buf[loc] && buf[loc] <= '9') {
400001cd:	0f b6 04 39          	movzbl (%ecx,%edi,1),%eax
400001d1:	88 c2                	mov    %al,%dl
400001d3:	80 ea 30             	sub    $0x30,%dl
400001d6:	80 fa 09             	cmp    $0x9,%dl
400001d9:	76 e5                	jbe    400001c0 <atoi+0x40>
    }
    if (numstart == loc) {
400001db:	39 df                	cmp    %ebx,%edi
400001dd:	74 51                	je     40000230 <atoi+0xb0>
        // no numbers have actually been scanned
        return 0;
    }
    if (negative)
        acc = -acc;
400001df:	89 e8                	mov    %ebp,%eax
400001e1:	f7 d8                	neg    %eax
400001e3:	85 f6                	test   %esi,%esi
400001e5:	0f 45 e8             	cmovne %eax,%ebp
    *i = acc;
400001e8:	8b 44 24 18          	mov    0x18(%esp),%eax
400001ec:	89 28                	mov    %ebp,(%eax)
400001ee:	8b 6c 24 0c          	mov    0xc(%esp),%ebp
    return loc;
}
400001f2:	89 f8                	mov    %edi,%eax
400001f4:	8b 1c 24             	mov    (%esp),%ebx
400001f7:	8b 74 24 04          	mov    0x4(%esp),%esi
400001fb:	8b 7c 24 08          	mov    0x8(%esp),%edi
400001ff:	83 c4 10             	add    $0x10,%esp
40000202:	c3                   	ret
40000203:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    while ('0' <= buf[loc] && buf[loc] <= '9') {
40000208:	0f b6 41 01          	movzbl 0x1(%ecx),%eax
4000020c:	88 c2                	mov    %al,%dl
4000020e:	80 ea 30             	sub    $0x30,%dl
40000211:	80 fa 09             	cmp    $0x9,%dl
40000214:	77 1e                	ja     40000234 <atoi+0xb4>
40000216:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
        negative = 1;
4000021a:	be 01 00 00 00       	mov    $0x1,%esi
        loc++;
4000021f:	bb 01 00 00 00       	mov    $0x1,%ebx
40000224:	eb 91                	jmp    400001b7 <atoi+0x37>
40000226:	66 90                	xchg   %ax,%ax
40000228:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000022f:	00 
40000230:	8b 6c 24 0c          	mov    0xc(%esp),%ebp
        return 0;
40000234:	31 ff                	xor    %edi,%edi
40000236:	eb ba                	jmp    400001f2 <atoi+0x72>
40000238:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000023f:	00 
    while ('0' <= buf[loc] && buf[loc] <= '9') {
40000240:	0f b6 41 01          	movzbl 0x1(%ecx),%eax
    int negative = 0;
40000244:	31 f6                	xor    %esi,%esi
        loc++;
40000246:	bb 01 00 00 00       	mov    $0x1,%ebx
    while ('0' <= buf[loc] && buf[loc] <= '9') {
4000024b:	88 c2                	mov    %al,%dl
4000024d:	80 ea 30             	sub    $0x30,%dl
40000250:	80 fa 09             	cmp    $0x9,%dl
40000253:	0f 86 5a ff ff ff    	jbe    400001b3 <atoi+0x33>
        return 0;
40000259:	31 ff                	xor    %edi,%edi
4000025b:	eb 95                	jmp    400001f2 <atoi+0x72>
4000025d:	66 90                	xchg   %ax,%ax
4000025f:	90                   	nop

40000260 <putch>:
    int cnt;            // total bytes printed so far
    char buf[MAX_BUF];
};

static void putch(int ch, struct printbuf *b)
{
40000260:	53                   	push   %ebx
40000261:	8b 54 24 0c          	mov    0xc(%esp),%edx
    b->buf[b->idx++] = ch;
40000265:	0f b6 5c 24 08       	movzbl 0x8(%esp),%ebx
4000026a:	8b 02                	mov    (%edx),%eax
4000026c:	8d 48 01             	lea    0x1(%eax),%ecx
4000026f:	89 0a                	mov    %ecx,(%edx)
    if (b->idx == MAX_BUF - 1) {
40000271:	81 f9 ff 01 00 00    	cmp    $0x1ff,%ecx
    b->buf[b->idx++] = ch;
40000277:	88 5c 02 08          	mov    %bl,0x8(%edx,%eax,1)
    if (b->idx == MAX_BUF - 1) {
4000027b:	75 14                	jne    40000291 <putch+0x31>
        b->buf[b->idx] = 0;
4000027d:	c6 82 07 02 00 00 00 	movb   $0x0,0x207(%edx)
        puts(b->buf, b->idx);
40000284:	8d 5a 08             	lea    0x8(%edx),%ebx
#include <x86.h>
#include <file.h>

static gcc_inline void sys_puts(const char *s, size_t len)
{
    asm volatile ("int %0"
40000287:	31 c0                	xor    %eax,%eax
40000289:	cd 30                	int    $0x30
        b->idx = 0;
4000028b:	c7 02 00 00 00 00    	movl   $0x0,(%edx)
    }
    b->cnt++;
40000291:	ff 42 04             	incl   0x4(%edx)
}
40000294:	5b                   	pop    %ebx
40000295:	c3                   	ret
40000296:	66 90                	xchg   %ax,%ax
40000298:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000029f:	00 

400002a0 <vcprintf>:

int vcprintf(const char *fmt, va_list ap)
{
400002a0:	81 ec 1c 02 00 00    	sub    $0x21c,%esp
    struct printbuf b;

    b.idx = 0;
400002a6:	31 c0                	xor    %eax,%eax
400002a8:	89 44 24 10          	mov    %eax,0x10(%esp)
    b.cnt = 0;
    vprintfmt((void *) putch, &b, fmt, ap);
400002ac:	8b 84 24 24 02 00 00 	mov    0x224(%esp),%eax
    b.cnt = 0;
400002b3:	31 d2                	xor    %edx,%edx
    vprintfmt((void *) putch, &b, fmt, ap);
400002b5:	c7 04 24 60 02 00 40 	movl   $0x40000260,(%esp)
{
400002bc:	89 9c 24 18 02 00 00 	mov    %ebx,0x218(%esp)
400002c3:	8d 5c 24 18          	lea    0x18(%esp),%ebx
    b.cnt = 0;
400002c7:	89 54 24 14          	mov    %edx,0x14(%esp)
    vprintfmt((void *) putch, &b, fmt, ap);
400002cb:	89 44 24 0c          	mov    %eax,0xc(%esp)
400002cf:	8b 84 24 20 02 00 00 	mov    0x220(%esp),%eax
400002d6:	89 44 24 08          	mov    %eax,0x8(%esp)
400002da:	8d 44 24 10          	lea    0x10(%esp),%eax
400002de:	89 44 24 04          	mov    %eax,0x4(%esp)
400002e2:	e8 89 01 00 00       	call   40000470 <vprintfmt>

    b.buf[b.idx] = 0;
400002e7:	8b 4c 24 10          	mov    0x10(%esp),%ecx
400002eb:	31 c0                	xor    %eax,%eax
400002ed:	c6 44 0c 18 00       	movb   $0x0,0x18(%esp,%ecx,1)
400002f2:	cd 30                	int    $0x30
    puts(b.buf, b.idx);

    return b.cnt;
}
400002f4:	8b 44 24 14          	mov    0x14(%esp),%eax
400002f8:	8b 9c 24 18 02 00 00 	mov    0x218(%esp),%ebx
400002ff:	81 c4 1c 02 00 00    	add    $0x21c,%esp
40000305:	c3                   	ret
40000306:	66 90                	xchg   %ax,%ax
40000308:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000030f:	00 

40000310 <printf>:

int printf(const char *fmt, ...)
{
40000310:	83 ec 08             	sub    $0x8,%esp
    va_list ap;
    int cnt;

    va_start(ap, fmt);
    cnt = vcprintf(fmt, ap);
40000313:	8d 44 24 10          	lea    0x10(%esp),%eax
40000317:	89 44 24 04          	mov    %eax,0x4(%esp)
4000031b:	8b 44 24 0c          	mov    0xc(%esp),%eax
4000031f:	89 04 24             	mov    %eax,(%esp)
40000322:	e8 79 ff ff ff       	call   400002a0 <vcprintf>
    va_end(ap);

    return cnt;
}
40000327:	83 c4 08             	add    $0x8,%esp
4000032a:	c3                   	ret
4000032b:	66 90                	xchg   %ax,%ax
4000032d:	66 90                	xchg   %ax,%ax
4000032f:	66 90                	xchg   %ax,%ax
40000331:	66 90                	xchg   %ax,%ax
40000333:	66 90                	xchg   %ax,%ax
40000335:	66 90                	xchg   %ax,%ax
40000337:	66 90                	xchg   %ax,%ax
40000339:	66 90                	xchg   %ax,%ax
4000033b:	66 90                	xchg   %ax,%ax
4000033d:	66 90                	xchg   %ax,%ax
4000033f:	90                   	nop

40000340 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void *), void *putdat,
         unsigned long long num, unsigned base, int width, int padc)
{
40000340:	55                   	push   %ebp
40000341:	57                   	push   %edi
40000342:	89 d7                	mov    %edx,%edi
40000344:	56                   	push   %esi
40000345:	89 c6                	mov    %eax,%esi
40000347:	53                   	push   %ebx
40000348:	83 ec 2c             	sub    $0x2c,%esp
4000034b:	8b 6c 24 50          	mov    0x50(%esp),%ebp
4000034f:	8b 44 24 40          	mov    0x40(%esp),%eax
40000353:	8b 5c 24 48          	mov    0x48(%esp),%ebx
40000357:	8b 4c 24 44          	mov    0x44(%esp),%ecx
4000035b:	89 6c 24 20          	mov    %ebp,0x20(%esp)
    // first recursively print all preceding (more significant) digits
    if (num >= base) {
4000035f:	31 ed                	xor    %ebp,%ebp
{
40000361:	8b 54 24 4c          	mov    0x4c(%esp),%edx
    if (num >= base) {
40000365:	89 6c 24 18          	mov    %ebp,0x18(%esp)
{
40000369:	89 44 24 1c          	mov    %eax,0x1c(%esp)
    if (num >= base) {
4000036d:	39 d8                	cmp    %ebx,%eax
4000036f:	89 5c 24 14          	mov    %ebx,0x14(%esp)
40000373:	89 c8                	mov    %ecx,%eax
40000375:	1b 44 24 18          	sbb    0x18(%esp),%eax
        printnum(putch, putdat, num / base, base, width - 1, padc);
    } else {
        // print any needed pad characters before first digit
        while (--width > 0)
40000379:	8d 6a ff             	lea    -0x1(%edx),%ebp
    if (num >= base) {
4000037c:	73 62                	jae    400003e0 <printnum+0xa0>
        while (--width > 0)
4000037e:	4a                   	dec    %edx
4000037f:	7e 1f                	jle    400003a0 <printnum+0x60>
40000381:	89 eb                	mov    %ebp,%ebx
40000383:	8b 6c 24 20          	mov    0x20(%esp),%ebp
40000387:	89 4c 24 20          	mov    %ecx,0x20(%esp)
4000038b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
            putch(padc, putdat);
40000390:	89 7c 24 04          	mov    %edi,0x4(%esp)
40000394:	89 2c 24             	mov    %ebp,(%esp)
40000397:	ff d6                	call   *%esi
        while (--width > 0)
40000399:	4b                   	dec    %ebx
4000039a:	75 f4                	jne    40000390 <printnum+0x50>
4000039c:	8b 4c 24 20          	mov    0x20(%esp),%ecx
    }

    // then print this (the least significant) digit
    putch("0123456789abcdef"[num % base], putdat);
400003a0:	89 4c 24 04          	mov    %ecx,0x4(%esp)
400003a4:	8b 44 24 14          	mov    0x14(%esp),%eax
400003a8:	89 7c 24 44          	mov    %edi,0x44(%esp)
400003ac:	8b 54 24 18          	mov    0x18(%esp),%edx
400003b0:	89 44 24 08          	mov    %eax,0x8(%esp)
400003b4:	8b 44 24 1c          	mov    0x1c(%esp),%eax
400003b8:	89 54 24 0c          	mov    %edx,0xc(%esp)
400003bc:	89 04 24             	mov    %eax,(%esp)
400003bf:	e8 7c 0d 00 00       	call   40001140 <__umoddi3>
400003c4:	0f be 80 ac 12 00 40 	movsbl 0x400012ac(%eax),%eax
400003cb:	89 44 24 40          	mov    %eax,0x40(%esp)
}
400003cf:	83 c4 2c             	add    $0x2c,%esp
    putch("0123456789abcdef"[num % base], putdat);
400003d2:	89 f0                	mov    %esi,%eax
}
400003d4:	5b                   	pop    %ebx
400003d5:	5e                   	pop    %esi
400003d6:	5f                   	pop    %edi
400003d7:	5d                   	pop    %ebp
    putch("0123456789abcdef"[num % base], putdat);
400003d8:	ff e0                	jmp    *%eax
400003da:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        printnum(putch, putdat, num / base, base, width - 1, padc);
400003e0:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
400003e4:	8b 44 24 20          	mov    0x20(%esp),%eax
400003e8:	89 5c 24 08          	mov    %ebx,0x8(%esp)
400003ec:	8b 54 24 0c          	mov    0xc(%esp),%edx
400003f0:	89 4c 24 04          	mov    %ecx,0x4(%esp)
400003f4:	89 4c 24 28          	mov    %ecx,0x28(%esp)
400003f8:	89 44 24 10          	mov    %eax,0x10(%esp)
400003fc:	8b 44 24 08          	mov    0x8(%esp),%eax
40000400:	89 54 24 24          	mov    %edx,0x24(%esp)
40000404:	8b 54 24 18          	mov    0x18(%esp),%edx
40000408:	89 44 24 20          	mov    %eax,0x20(%esp)
4000040c:	8b 44 24 14          	mov    0x14(%esp),%eax
40000410:	89 54 24 0c          	mov    %edx,0xc(%esp)
40000414:	8b 54 24 1c          	mov    0x1c(%esp),%edx
40000418:	89 44 24 08          	mov    %eax,0x8(%esp)
4000041c:	89 14 24             	mov    %edx,(%esp)
4000041f:	e8 fc 0b 00 00       	call   40001020 <__udivdi3>
40000424:	8b 4c 24 20          	mov    0x20(%esp),%ecx
40000428:	8b 5c 24 24          	mov    0x24(%esp),%ebx
4000042c:	89 4c 24 08          	mov    %ecx,0x8(%esp)
40000430:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
40000434:	89 04 24             	mov    %eax,(%esp)
40000437:	89 f0                	mov    %esi,%eax
40000439:	89 54 24 04          	mov    %edx,0x4(%esp)
4000043d:	89 fa                	mov    %edi,%edx
4000043f:	e8 fc fe ff ff       	call   40000340 <printnum>
40000444:	8b 4c 24 28          	mov    0x28(%esp),%ecx
40000448:	e9 53 ff ff ff       	jmp    400003a0 <printnum+0x60>
4000044d:	8d 76 00             	lea    0x0(%esi),%esi

40000450 <sprintputch>:
    char *ebuf;
    int cnt;
};

static void sprintputch(int ch, struct sprintbuf *b)
{
40000450:	8b 44 24 08          	mov    0x8(%esp),%eax
    b->cnt++;
    if (b->buf < b->ebuf)
40000454:	8b 10                	mov    (%eax),%edx
    b->cnt++;
40000456:	ff 40 08             	incl   0x8(%eax)
    if (b->buf < b->ebuf)
40000459:	3b 50 04             	cmp    0x4(%eax),%edx
4000045c:	73 0c                	jae    4000046a <sprintputch+0x1a>
        *b->buf++ = ch;
4000045e:	8d 4a 01             	lea    0x1(%edx),%ecx
40000461:	89 08                	mov    %ecx,(%eax)
40000463:	0f b6 44 24 04       	movzbl 0x4(%esp),%eax
40000468:	88 02                	mov    %al,(%edx)
}
4000046a:	c3                   	ret
4000046b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

40000470 <vprintfmt>:
{
40000470:	55                   	push   %ebp
40000471:	57                   	push   %edi
40000472:	56                   	push   %esi
40000473:	53                   	push   %ebx
40000474:	83 ec 30             	sub    $0x30,%esp
40000477:	8b 74 24 44          	mov    0x44(%esp),%esi
4000047b:	8b 7c 24 48          	mov    0x48(%esp),%edi
4000047f:	8b 6c 24 4c          	mov    0x4c(%esp),%ebp
        while ((ch = *(unsigned char *) fmt++) != '%') {
40000483:	0f b6 45 00          	movzbl 0x0(%ebp),%eax
40000487:	8d 5d 01             	lea    0x1(%ebp),%ebx
4000048a:	83 f8 25             	cmp    $0x25,%eax
4000048d:	75 1c                	jne    400004ab <vprintfmt+0x3b>
4000048f:	eb 2f                	jmp    400004c0 <vprintfmt+0x50>
40000491:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
            putch(ch, putdat);
40000498:	89 04 24             	mov    %eax,(%esp)
        while ((ch = *(unsigned char *) fmt++) != '%') {
4000049b:	43                   	inc    %ebx
            putch(ch, putdat);
4000049c:	89 7c 24 04          	mov    %edi,0x4(%esp)
400004a0:	ff d6                	call   *%esi
        while ((ch = *(unsigned char *) fmt++) != '%') {
400004a2:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
400004a6:	83 f8 25             	cmp    $0x25,%eax
400004a9:	74 15                	je     400004c0 <vprintfmt+0x50>
            if (ch == '\0')
400004ab:	85 c0                	test   %eax,%eax
400004ad:	75 e9                	jne    40000498 <vprintfmt+0x28>
}
400004af:	83 c4 30             	add    $0x30,%esp
400004b2:	5b                   	pop    %ebx
400004b3:	5e                   	pop    %esi
400004b4:	5f                   	pop    %edi
400004b5:	5d                   	pop    %ebp
400004b6:	c3                   	ret
400004b7:	90                   	nop
400004b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
400004bf:	00 
        padc = ' ';
400004c0:	c6 44 24 24 20       	movb   $0x20,0x24(%esp)
        altflag = 0;
400004c5:	31 c0                	xor    %eax,%eax
        precision = -1;
400004c7:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
        altflag = 0;
400004cc:	89 44 24 18          	mov    %eax,0x18(%esp)
        width = -1;
400004d0:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
400004d5:	89 44 24 14          	mov    %eax,0x14(%esp)
        lflag = 0;
400004d9:	31 c0                	xor    %eax,%eax
400004db:	89 44 24 20          	mov    %eax,0x20(%esp)
        switch (ch = *(unsigned char *) fmt++) {
400004df:	0f b6 13             	movzbl (%ebx),%edx
400004e2:	8d 6b 01             	lea    0x1(%ebx),%ebp
400004e5:	88 d0                	mov    %dl,%al
400004e7:	2c 23                	sub    $0x23,%al
400004e9:	3c 55                	cmp    $0x55,%al
400004eb:	77 23                	ja     40000510 <vprintfmt+0xa0>
400004ed:	0f b6 c0             	movzbl %al,%eax
400004f0:	ff 24 85 d4 12 00 40 	jmp    *0x400012d4(,%eax,4)
            lflag++;
400004f7:	ff 44 24 20          	incl   0x20(%esp)
        switch (ch = *(unsigned char *) fmt++) {
400004fb:	89 eb                	mov    %ebp,%ebx
400004fd:	0f b6 13             	movzbl (%ebx),%edx
40000500:	8d 6b 01             	lea    0x1(%ebx),%ebp
40000503:	88 d0                	mov    %dl,%al
40000505:	2c 23                	sub    $0x23,%al
40000507:	3c 55                	cmp    $0x55,%al
40000509:	76 e2                	jbe    400004ed <vprintfmt+0x7d>
4000050b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
            putch('%', putdat);
40000510:	89 7c 24 04          	mov    %edi,0x4(%esp)
            for (fmt--; fmt[-1] != '%'; fmt--)
40000514:	89 dd                	mov    %ebx,%ebp
            putch('%', putdat);
40000516:	c7 04 24 25 00 00 00 	movl   $0x25,(%esp)
4000051d:	ff d6                	call   *%esi
            for (fmt--; fmt[-1] != '%'; fmt--)
4000051f:	80 7b ff 25          	cmpb   $0x25,-0x1(%ebx)
40000523:	0f 84 5a ff ff ff    	je     40000483 <vprintfmt+0x13>
40000529:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40000530:	4d                   	dec    %ebp
40000531:	80 7d ff 25          	cmpb   $0x25,-0x1(%ebp)
40000535:	75 f9                	jne    40000530 <vprintfmt+0xc0>
40000537:	e9 47 ff ff ff       	jmp    40000483 <vprintfmt+0x13>
4000053c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
                if (ch < '0' || ch > '9')
40000540:	0f be 43 01          	movsbl 0x1(%ebx),%eax
                precision = precision * 10 + ch - '0';
40000544:	8d 4a d0             	lea    -0x30(%edx),%ecx
        switch (ch = *(unsigned char *) fmt++) {
40000547:	89 eb                	mov    %ebp,%ebx
                if (ch < '0' || ch > '9')
40000549:	8d 50 d0             	lea    -0x30(%eax),%edx
4000054c:	83 fa 09             	cmp    $0x9,%edx
4000054f:	77 22                	ja     40000573 <vprintfmt+0x103>
40000551:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40000558:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000055f:	00 
                precision = precision * 10 + ch - '0';
40000560:	8d 14 89             	lea    (%ecx,%ecx,4),%edx
            for (precision = 0;; ++fmt) {
40000563:	43                   	inc    %ebx
                precision = precision * 10 + ch - '0';
40000564:	8d 4c 50 d0          	lea    -0x30(%eax,%edx,2),%ecx
                ch = *fmt;
40000568:	0f be 03             	movsbl (%ebx),%eax
                if (ch < '0' || ch > '9')
4000056b:	8d 50 d0             	lea    -0x30(%eax),%edx
4000056e:	83 fa 09             	cmp    $0x9,%edx
40000571:	76 ed                	jbe    40000560 <vprintfmt+0xf0>
            if (width < 0)
40000573:	8b 44 24 14          	mov    0x14(%esp),%eax
40000577:	85 c0                	test   %eax,%eax
                width = precision, precision = -1;
40000579:	0f 48 c1             	cmovs  %ecx,%eax
4000057c:	89 44 24 14          	mov    %eax,0x14(%esp)
40000580:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
40000585:	0f 48 c8             	cmovs  %eax,%ecx
40000588:	e9 52 ff ff ff       	jmp    400004df <vprintfmt+0x6f>
    if (lflag >= 2)
4000058d:	83 7c 24 20 01       	cmpl   $0x1,0x20(%esp)
        return va_arg(*ap, long long);
40000592:	8b 44 24 50          	mov    0x50(%esp),%eax
    if (lflag >= 2)
40000596:	0f 8f 85 02 00 00    	jg     40000821 <vprintfmt+0x3b1>
        return va_arg(*ap, long);
4000059c:	8b 4c 24 50          	mov    0x50(%esp),%ecx
400005a0:	8b 00                	mov    (%eax),%eax
400005a2:	83 c1 04             	add    $0x4,%ecx
400005a5:	89 4c 24 50          	mov    %ecx,0x50(%esp)
400005a9:	99                   	cltd
            num = getint(&ap, lflag);
400005aa:	89 d1                	mov    %edx,%ecx
            if ((long long) num < 0) {
400005ac:	bb 0a 00 00 00       	mov    $0xa,%ebx
400005b1:	85 c9                	test   %ecx,%ecx
            num = getint(&ap, lflag);
400005b3:	89 c2                	mov    %eax,%edx
            if ((long long) num < 0) {
400005b5:	79 29                	jns    400005e0 <vprintfmt+0x170>
                putch('-', putdat);
400005b7:	89 7c 24 04          	mov    %edi,0x4(%esp)
400005bb:	c7 04 24 2d 00 00 00 	movl   $0x2d,(%esp)
400005c2:	89 4c 24 1c          	mov    %ecx,0x1c(%esp)
400005c6:	89 44 24 18          	mov    %eax,0x18(%esp)
400005ca:	ff d6                	call   *%esi
                num = -(long long) num;
400005cc:	8b 54 24 18          	mov    0x18(%esp),%edx
400005d0:	31 c9                	xor    %ecx,%ecx
400005d2:	f7 da                	neg    %edx
400005d4:	1b 4c 24 1c          	sbb    0x1c(%esp),%ecx
400005d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
400005df:	00 
            printnum(putch, putdat, num, base, width, padc);
400005e0:	89 14 24             	mov    %edx,(%esp)
400005e3:	0f be 44 24 24       	movsbl 0x24(%esp),%eax
400005e8:	89 fa                	mov    %edi,%edx
400005ea:	89 5c 24 08          	mov    %ebx,0x8(%esp)
400005ee:	89 4c 24 04          	mov    %ecx,0x4(%esp)
400005f2:	89 44 24 10          	mov    %eax,0x10(%esp)
400005f6:	8b 44 24 14          	mov    0x14(%esp),%eax
400005fa:	89 44 24 0c          	mov    %eax,0xc(%esp)
400005fe:	89 f0                	mov    %esi,%eax
40000600:	e8 3b fd ff ff       	call   40000340 <printnum>
            break;
40000605:	e9 79 fe ff ff       	jmp    40000483 <vprintfmt+0x13>
            altflag = 1;
4000060a:	b8 01 00 00 00       	mov    $0x1,%eax
        switch (ch = *(unsigned char *) fmt++) {
4000060f:	89 eb                	mov    %ebp,%ebx
            altflag = 1;
40000611:	89 44 24 18          	mov    %eax,0x18(%esp)
            goto reswitch;
40000615:	e9 c5 fe ff ff       	jmp    400004df <vprintfmt+0x6f>
            putch(ch, putdat);
4000061a:	89 7c 24 04          	mov    %edi,0x4(%esp)
4000061e:	c7 04 24 25 00 00 00 	movl   $0x25,(%esp)
40000625:	ff d6                	call   *%esi
            break;
40000627:	e9 57 fe ff ff       	jmp    40000483 <vprintfmt+0x13>
            precision = va_arg(ap, int);
4000062c:	8b 44 24 50          	mov    0x50(%esp),%eax
        switch (ch = *(unsigned char *) fmt++) {
40000630:	89 eb                	mov    %ebp,%ebx
            precision = va_arg(ap, int);
40000632:	8b 08                	mov    (%eax),%ecx
40000634:	83 c0 04             	add    $0x4,%eax
40000637:	89 44 24 50          	mov    %eax,0x50(%esp)
            goto process_precision;
4000063b:	e9 33 ff ff ff       	jmp    40000573 <vprintfmt+0x103>
            if (width < 0)
40000640:	8b 54 24 14          	mov    0x14(%esp),%edx
40000644:	31 c0                	xor    %eax,%eax
        switch (ch = *(unsigned char *) fmt++) {
40000646:	89 eb                	mov    %ebp,%ebx
            if (width < 0)
40000648:	85 d2                	test   %edx,%edx
4000064a:	0f 49 c2             	cmovns %edx,%eax
4000064d:	89 44 24 14          	mov    %eax,0x14(%esp)
            goto reswitch;
40000651:	e9 89 fe ff ff       	jmp    400004df <vprintfmt+0x6f>
            if ((p = va_arg(ap, char *)) == NULL)
40000656:	8b 44 24 50          	mov    0x50(%esp),%eax
4000065a:	83 c0 04             	add    $0x4,%eax
4000065d:	89 44 24 28          	mov    %eax,0x28(%esp)
40000661:	8b 44 24 50          	mov    0x50(%esp),%eax
40000665:	8b 18                	mov    (%eax),%ebx
            if (width > 0 && padc != '-')
40000667:	8b 44 24 14          	mov    0x14(%esp),%eax
            if ((p = va_arg(ap, char *)) == NULL)
4000066b:	89 5c 24 20          	mov    %ebx,0x20(%esp)
            if (width > 0 && padc != '-')
4000066f:	85 c0                	test   %eax,%eax
40000671:	0f 9f c2             	setg   %dl
40000674:	80 7c 24 24 2d       	cmpb   $0x2d,0x24(%esp)
40000679:	0f 95 c0             	setne  %al
4000067c:	20 c2                	and    %al,%dl
            if ((p = va_arg(ap, char *)) == NULL)
4000067e:	85 db                	test   %ebx,%ebx
40000680:	0f 84 dc 01 00 00    	je     40000862 <vprintfmt+0x3f2>
            if (width > 0 && padc != '-')
40000686:	84 d2                	test   %dl,%dl
40000688:	0f 85 ef 01 00 00    	jne    4000087d <vprintfmt+0x40d>
                 (ch = *p++) != '\0' && (precision < 0
4000068e:	8b 44 24 20          	mov    0x20(%esp),%eax
40000692:	0f be 10             	movsbl (%eax),%edx
40000695:	85 d2                	test   %edx,%edx
40000697:	89 d0                	mov    %edx,%eax
40000699:	0f 84 3b 01 00 00    	je     400007da <vprintfmt+0x36a>
4000069f:	89 6c 24 4c          	mov    %ebp,0x4c(%esp)
400006a3:	8b 5c 24 20          	mov    0x20(%esp),%ebx
400006a7:	89 cd                	mov    %ecx,%ebp
400006a9:	43                   	inc    %ebx
400006aa:	eb 20                	jmp    400006cc <vprintfmt+0x25c>
400006ac:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
                    putch(ch, putdat);
400006b0:	89 14 24             	mov    %edx,(%esp)
                 (ch = *p++) != '\0' && (precision < 0
400006b3:	43                   	inc    %ebx
                    putch(ch, putdat);
400006b4:	89 7c 24 04          	mov    %edi,0x4(%esp)
400006b8:	ff d6                	call   *%esi
                 (ch = *p++) != '\0' && (precision < 0
400006ba:	0f be 53 ff          	movsbl -0x1(%ebx),%edx
                                         || --precision >= 0); width--)
400006be:	ff 4c 24 14          	decl   0x14(%esp)
                 (ch = *p++) != '\0' && (precision < 0
400006c2:	85 d2                	test   %edx,%edx
400006c4:	89 d0                	mov    %edx,%eax
400006c6:	0f 84 0a 01 00 00    	je     400007d6 <vprintfmt+0x366>
400006cc:	85 ed                	test   %ebp,%ebp
400006ce:	78 09                	js     400006d9 <vprintfmt+0x269>
                                         || --precision >= 0); width--)
400006d0:	83 ed 01             	sub    $0x1,%ebp
400006d3:	0f 82 fd 00 00 00    	jb     400007d6 <vprintfmt+0x366>
                if (altflag && (ch < ' ' || ch > '~'))
400006d9:	8b 4c 24 18          	mov    0x18(%esp),%ecx
400006dd:	85 c9                	test   %ecx,%ecx
400006df:	74 cf                	je     400006b0 <vprintfmt+0x240>
400006e1:	0f be c8             	movsbl %al,%ecx
400006e4:	83 e9 20             	sub    $0x20,%ecx
400006e7:	83 f9 5e             	cmp    $0x5e,%ecx
400006ea:	76 c4                	jbe    400006b0 <vprintfmt+0x240>
                    putch('?', putdat);
400006ec:	89 7c 24 04          	mov    %edi,0x4(%esp)
                 (ch = *p++) != '\0' && (precision < 0
400006f0:	43                   	inc    %ebx
                    putch('?', putdat);
400006f1:	c7 04 24 3f 00 00 00 	movl   $0x3f,(%esp)
400006f8:	ff d6                	call   *%esi
                 (ch = *p++) != '\0' && (precision < 0
400006fa:	0f be 4b ff          	movsbl -0x1(%ebx),%ecx
                                         || --precision >= 0); width--)
400006fe:	ff 4c 24 14          	decl   0x14(%esp)
                 (ch = *p++) != '\0' && (precision < 0
40000702:	85 c9                	test   %ecx,%ecx
40000704:	89 c8                	mov    %ecx,%eax
40000706:	89 ca                	mov    %ecx,%edx
40000708:	0f 84 c8 00 00 00    	je     400007d6 <vprintfmt+0x366>
4000070e:	85 ed                	test   %ebp,%ebp
40000710:	79 be                	jns    400006d0 <vprintfmt+0x260>
40000712:	eb d0                	jmp    400006e4 <vprintfmt+0x274>
        return va_arg(*ap, unsigned long long);
40000714:	8b 44 24 50          	mov    0x50(%esp),%eax
    if (lflag >= 2)
40000718:	83 7c 24 20 01       	cmpl   $0x1,0x20(%esp)
        return va_arg(*ap, unsigned long long);
4000071d:	8b 10                	mov    (%eax),%edx
    if (lflag >= 2)
4000071f:	0f 8f 11 01 00 00    	jg     40000836 <vprintfmt+0x3c6>
        return va_arg(*ap, unsigned long);
40000725:	83 c0 04             	add    $0x4,%eax
40000728:	31 c9                	xor    %ecx,%ecx
4000072a:	89 44 24 50          	mov    %eax,0x50(%esp)
4000072e:	bb 0a 00 00 00       	mov    $0xa,%ebx
40000733:	e9 a8 fe ff ff       	jmp    400005e0 <vprintfmt+0x170>
            putch(va_arg(ap, int), putdat);
40000738:	89 7c 24 04          	mov    %edi,0x4(%esp)
4000073c:	8b 44 24 50          	mov    0x50(%esp),%eax
40000740:	8b 00                	mov    (%eax),%eax
40000742:	89 04 24             	mov    %eax,(%esp)
40000745:	ff d6                	call   *%esi
40000747:	8b 44 24 50          	mov    0x50(%esp),%eax
4000074b:	83 c0 04             	add    $0x4,%eax
4000074e:	89 44 24 50          	mov    %eax,0x50(%esp)
            break;
40000752:	e9 2c fd ff ff       	jmp    40000483 <vprintfmt+0x13>
            putch('X', putdat);
40000757:	89 7c 24 04          	mov    %edi,0x4(%esp)
4000075b:	c7 04 24 58 00 00 00 	movl   $0x58,(%esp)
40000762:	ff d6                	call   *%esi
            putch('X', putdat);
40000764:	89 7c 24 04          	mov    %edi,0x4(%esp)
40000768:	c7 04 24 58 00 00 00 	movl   $0x58,(%esp)
4000076f:	ff d6                	call   *%esi
            putch('X', putdat);
40000771:	89 7c 24 04          	mov    %edi,0x4(%esp)
40000775:	c7 04 24 58 00 00 00 	movl   $0x58,(%esp)
4000077c:	ff d6                	call   *%esi
            break;
4000077e:	e9 00 fd ff ff       	jmp    40000483 <vprintfmt+0x13>
            putch('0', putdat);
40000783:	89 7c 24 04          	mov    %edi,0x4(%esp)
            goto number;
40000787:	bb 10 00 00 00       	mov    $0x10,%ebx
            putch('0', putdat);
4000078c:	c7 04 24 30 00 00 00 	movl   $0x30,(%esp)
40000793:	ff d6                	call   *%esi
            putch('x', putdat);
40000795:	89 7c 24 04          	mov    %edi,0x4(%esp)
40000799:	c7 04 24 78 00 00 00 	movl   $0x78,(%esp)
400007a0:	ff d6                	call   *%esi
            num = (unsigned long long)
400007a2:	8b 44 24 50          	mov    0x50(%esp),%eax
400007a6:	31 c9                	xor    %ecx,%ecx
400007a8:	8b 10                	mov    (%eax),%edx
                (uintptr_t) va_arg(ap, void *);
400007aa:	83 c0 04             	add    $0x4,%eax
400007ad:	89 44 24 50          	mov    %eax,0x50(%esp)
            goto number;
400007b1:	e9 2a fe ff ff       	jmp    400005e0 <vprintfmt+0x170>
        return va_arg(*ap, unsigned long long);
400007b6:	8b 44 24 50          	mov    0x50(%esp),%eax
    if (lflag >= 2)
400007ba:	83 7c 24 20 01       	cmpl   $0x1,0x20(%esp)
        return va_arg(*ap, unsigned long long);
400007bf:	8b 10                	mov    (%eax),%edx
    if (lflag >= 2)
400007c1:	7f 4a                	jg     4000080d <vprintfmt+0x39d>
        return va_arg(*ap, unsigned long);
400007c3:	83 c0 04             	add    $0x4,%eax
400007c6:	31 c9                	xor    %ecx,%ecx
400007c8:	89 44 24 50          	mov    %eax,0x50(%esp)
400007cc:	bb 10 00 00 00       	mov    $0x10,%ebx
400007d1:	e9 0a fe ff ff       	jmp    400005e0 <vprintfmt+0x170>
400007d6:	8b 6c 24 4c          	mov    0x4c(%esp),%ebp
            for (; width > 0; width--)
400007da:	8b 5c 24 14          	mov    0x14(%esp),%ebx
400007de:	85 db                	test   %ebx,%ebx
400007e0:	7e 1e                	jle    40000800 <vprintfmt+0x390>
400007e2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
400007e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
400007ef:	00 
                putch(' ', putdat);
400007f0:	89 7c 24 04          	mov    %edi,0x4(%esp)
400007f4:	c7 04 24 20 00 00 00 	movl   $0x20,(%esp)
400007fb:	ff d6                	call   *%esi
            for (; width > 0; width--)
400007fd:	4b                   	dec    %ebx
400007fe:	75 f0                	jne    400007f0 <vprintfmt+0x380>
            if ((p = va_arg(ap, char *)) == NULL)
40000800:	8b 44 24 28          	mov    0x28(%esp),%eax
40000804:	89 44 24 50          	mov    %eax,0x50(%esp)
40000808:	e9 76 fc ff ff       	jmp    40000483 <vprintfmt+0x13>
        return va_arg(*ap, unsigned long long);
4000080d:	8b 48 04             	mov    0x4(%eax),%ecx
40000810:	83 c0 08             	add    $0x8,%eax
40000813:	bb 10 00 00 00       	mov    $0x10,%ebx
40000818:	89 44 24 50          	mov    %eax,0x50(%esp)
4000081c:	e9 bf fd ff ff       	jmp    400005e0 <vprintfmt+0x170>
        return va_arg(*ap, long long);
40000821:	8b 4c 24 50          	mov    0x50(%esp),%ecx
40000825:	8b 50 04             	mov    0x4(%eax),%edx
40000828:	8b 00                	mov    (%eax),%eax
4000082a:	83 c1 08             	add    $0x8,%ecx
4000082d:	89 4c 24 50          	mov    %ecx,0x50(%esp)
40000831:	e9 74 fd ff ff       	jmp    400005aa <vprintfmt+0x13a>
        return va_arg(*ap, unsigned long long);
40000836:	8b 48 04             	mov    0x4(%eax),%ecx
40000839:	83 c0 08             	add    $0x8,%eax
4000083c:	bb 0a 00 00 00       	mov    $0xa,%ebx
40000841:	89 44 24 50          	mov    %eax,0x50(%esp)
40000845:	e9 96 fd ff ff       	jmp    400005e0 <vprintfmt+0x170>
        switch (ch = *(unsigned char *) fmt++) {
4000084a:	c6 44 24 24 30       	movb   $0x30,0x24(%esp)
4000084f:	89 eb                	mov    %ebp,%ebx
40000851:	e9 89 fc ff ff       	jmp    400004df <vprintfmt+0x6f>
            padc = '-';
40000856:	c6 44 24 24 2d       	movb   $0x2d,0x24(%esp)
        switch (ch = *(unsigned char *) fmt++) {
4000085b:	89 eb                	mov    %ebp,%ebx
4000085d:	e9 7d fc ff ff       	jmp    400004df <vprintfmt+0x6f>
            if (width > 0 && padc != '-')
40000862:	84 d2                	test   %dl,%dl
40000864:	75 76                	jne    400008dc <vprintfmt+0x46c>
40000866:	89 6c 24 4c          	mov    %ebp,0x4c(%esp)
                 (ch = *p++) != '\0' && (precision < 0
4000086a:	bb be 12 00 40       	mov    $0x400012be,%ebx
4000086f:	b0 28                	mov    $0x28,%al
40000871:	ba 28 00 00 00       	mov    $0x28,%edx
40000876:	89 cd                	mov    %ecx,%ebp
40000878:	e9 4f fe ff ff       	jmp    400006cc <vprintfmt+0x25c>
                for (width -= strnlen(p, precision); width > 0; width--)
4000087d:	89 4c 24 04          	mov    %ecx,0x4(%esp)
40000881:	89 1c 24             	mov    %ebx,(%esp)
40000884:	89 4c 24 2c          	mov    %ecx,0x2c(%esp)
40000888:	e8 e3 02 00 00       	call   40000b70 <strnlen>
4000088d:	8b 4c 24 2c          	mov    0x2c(%esp),%ecx
40000891:	29 44 24 14          	sub    %eax,0x14(%esp)
40000895:	8b 5c 24 14          	mov    0x14(%esp),%ebx
40000899:	85 db                	test   %ebx,%ebx
4000089b:	7e 29                	jle    400008c6 <vprintfmt+0x456>
                    putch(padc, putdat);
4000089d:	89 6c 24 4c          	mov    %ebp,0x4c(%esp)
400008a1:	8b 6c 24 14          	mov    0x14(%esp),%ebp
400008a5:	0f be 5c 24 24       	movsbl 0x24(%esp),%ebx
400008aa:	89 4c 24 24          	mov    %ecx,0x24(%esp)
400008ae:	89 7c 24 04          	mov    %edi,0x4(%esp)
400008b2:	89 1c 24             	mov    %ebx,(%esp)
400008b5:	ff d6                	call   *%esi
                for (width -= strnlen(p, precision); width > 0; width--)
400008b7:	4d                   	dec    %ebp
400008b8:	75 f4                	jne    400008ae <vprintfmt+0x43e>
400008ba:	89 6c 24 14          	mov    %ebp,0x14(%esp)
400008be:	8b 4c 24 24          	mov    0x24(%esp),%ecx
400008c2:	8b 6c 24 4c          	mov    0x4c(%esp),%ebp
                 (ch = *p++) != '\0' && (precision < 0
400008c6:	8b 44 24 20          	mov    0x20(%esp),%eax
400008ca:	0f be 10             	movsbl (%eax),%edx
400008cd:	85 d2                	test   %edx,%edx
400008cf:	89 d0                	mov    %edx,%eax
400008d1:	0f 85 c8 fd ff ff    	jne    4000069f <vprintfmt+0x22f>
400008d7:	e9 24 ff ff ff       	jmp    40000800 <vprintfmt+0x390>
                for (width -= strnlen(p, precision); width > 0; width--)
400008dc:	89 4c 24 04          	mov    %ecx,0x4(%esp)
400008e0:	c7 04 24 bd 12 00 40 	movl   $0x400012bd,(%esp)
400008e7:	89 4c 24 2c          	mov    %ecx,0x2c(%esp)
400008eb:	e8 80 02 00 00       	call   40000b70 <strnlen>
                p = "(null)";
400008f0:	ba bd 12 00 40       	mov    $0x400012bd,%edx
                for (width -= strnlen(p, precision); width > 0; width--)
400008f5:	8b 4c 24 2c          	mov    0x2c(%esp),%ecx
                p = "(null)";
400008f9:	89 54 24 20          	mov    %edx,0x20(%esp)
                for (width -= strnlen(p, precision); width > 0; width--)
400008fd:	29 44 24 14          	sub    %eax,0x14(%esp)
40000901:	8b 44 24 14          	mov    0x14(%esp),%eax
40000905:	85 c0                	test   %eax,%eax
40000907:	7f 94                	jg     4000089d <vprintfmt+0x42d>
                 (ch = *p++) != '\0' && (precision < 0
40000909:	ba 28 00 00 00       	mov    $0x28,%edx
4000090e:	b0 28                	mov    $0x28,%al
40000910:	e9 8a fd ff ff       	jmp    4000069f <vprintfmt+0x22f>
40000915:	8d 76 00             	lea    0x0(%esi),%esi
40000918:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000091f:	00 

40000920 <printfmt>:
{
40000920:	83 ec 10             	sub    $0x10,%esp
    vprintfmt(putch, putdat, fmt, ap);
40000923:	8d 44 24 20          	lea    0x20(%esp),%eax
40000927:	89 44 24 0c          	mov    %eax,0xc(%esp)
4000092b:	8b 44 24 1c          	mov    0x1c(%esp),%eax
4000092f:	89 44 24 08          	mov    %eax,0x8(%esp)
40000933:	8b 44 24 18          	mov    0x18(%esp),%eax
40000937:	89 44 24 04          	mov    %eax,0x4(%esp)
4000093b:	8b 44 24 14          	mov    0x14(%esp),%eax
4000093f:	89 04 24             	mov    %eax,(%esp)
40000942:	e8 29 fb ff ff       	call   40000470 <vprintfmt>
}
40000947:	83 c4 10             	add    $0x10,%esp
4000094a:	c3                   	ret
4000094b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

40000950 <vsprintf>:

int vsprintf(char *buf, const char *fmt, va_list ap)
{
40000950:	83 ec 1c             	sub    $0x1c,%esp
    struct sprintbuf b = { buf, (char *) (intptr_t) ~ 0, 0 };
40000953:	31 d2                	xor    %edx,%edx

    // print the string to the buffer
    vprintfmt((void *) sprintputch, &b, fmt, ap);
40000955:	c7 04 24 50 04 00 40 	movl   $0x40000450,(%esp)
    struct sprintbuf b = { buf, (char *) (intptr_t) ~ 0, 0 };
4000095c:	8b 44 24 20          	mov    0x20(%esp),%eax
40000960:	89 54 24 18          	mov    %edx,0x18(%esp)
40000964:	89 44 24 10          	mov    %eax,0x10(%esp)
40000968:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
4000096d:	89 44 24 14          	mov    %eax,0x14(%esp)
    vprintfmt((void *) sprintputch, &b, fmt, ap);
40000971:	8b 44 24 28          	mov    0x28(%esp),%eax
40000975:	89 44 24 0c          	mov    %eax,0xc(%esp)
40000979:	8b 44 24 24          	mov    0x24(%esp),%eax
4000097d:	89 44 24 08          	mov    %eax,0x8(%esp)
40000981:	8d 44 24 10          	lea    0x10(%esp),%eax
40000985:	89 44 24 04          	mov    %eax,0x4(%esp)
40000989:	e8 e2 fa ff ff       	call   40000470 <vprintfmt>

    // null terminate the buffer
    *b.buf = '\0';
4000098e:	8b 44 24 10          	mov    0x10(%esp),%eax
40000992:	c6 00 00             	movb   $0x0,(%eax)

    return b.cnt;
}
40000995:	8b 44 24 18          	mov    0x18(%esp),%eax
40000999:	83 c4 1c             	add    $0x1c,%esp
4000099c:	c3                   	ret
4000099d:	8d 76 00             	lea    0x0(%esi),%esi

400009a0 <sprintf>:

int sprintf(char *buf, const char *fmt, ...)
{
400009a0:	83 ec 1c             	sub    $0x1c,%esp
    struct sprintbuf b = { buf, (char *) (intptr_t) ~ 0, 0 };
400009a3:	31 d2                	xor    %edx,%edx
    vprintfmt((void *) sprintputch, &b, fmt, ap);
400009a5:	c7 04 24 50 04 00 40 	movl   $0x40000450,(%esp)
    struct sprintbuf b = { buf, (char *) (intptr_t) ~ 0, 0 };
400009ac:	8b 44 24 20          	mov    0x20(%esp),%eax
400009b0:	89 54 24 18          	mov    %edx,0x18(%esp)
400009b4:	89 44 24 10          	mov    %eax,0x10(%esp)
400009b8:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
400009bd:	89 44 24 14          	mov    %eax,0x14(%esp)
    vprintfmt((void *) sprintputch, &b, fmt, ap);
400009c1:	8d 44 24 28          	lea    0x28(%esp),%eax
400009c5:	89 44 24 0c          	mov    %eax,0xc(%esp)
400009c9:	8b 44 24 24          	mov    0x24(%esp),%eax
400009cd:	89 44 24 08          	mov    %eax,0x8(%esp)
400009d1:	8d 44 24 10          	lea    0x10(%esp),%eax
400009d5:	89 44 24 04          	mov    %eax,0x4(%esp)
400009d9:	e8 92 fa ff ff       	call   40000470 <vprintfmt>
    *b.buf = '\0';
400009de:	8b 44 24 10          	mov    0x10(%esp),%eax
400009e2:	c6 00 00             	movb   $0x0,(%eax)
    va_start(ap, fmt);
    rc = vsprintf(buf, fmt, ap);
    va_end(ap);

    return rc;
}
400009e5:	8b 44 24 18          	mov    0x18(%esp),%eax
400009e9:	83 c4 1c             	add    $0x1c,%esp
400009ec:	c3                   	ret
400009ed:	8d 76 00             	lea    0x0(%esi),%esi

400009f0 <vsnprintf>:

int vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
400009f0:	83 ec 1c             	sub    $0x1c,%esp
    struct sprintbuf b = { buf, buf + n - 1, 0 };

    // print the string to the buffer
    vprintfmt((void *) sprintputch, &b, fmt, ap);
400009f3:	c7 04 24 50 04 00 40 	movl   $0x40000450,(%esp)
{
400009fa:	8b 44 24 20          	mov    0x20(%esp),%eax
    struct sprintbuf b = { buf, buf + n - 1, 0 };
400009fe:	8b 54 24 24          	mov    0x24(%esp),%edx
40000a02:	89 44 24 10          	mov    %eax,0x10(%esp)
40000a06:	8d 44 10 ff          	lea    -0x1(%eax,%edx,1),%eax
40000a0a:	89 44 24 14          	mov    %eax,0x14(%esp)
40000a0e:	31 c0                	xor    %eax,%eax
40000a10:	89 44 24 18          	mov    %eax,0x18(%esp)
    vprintfmt((void *) sprintputch, &b, fmt, ap);
40000a14:	8b 44 24 2c          	mov    0x2c(%esp),%eax
40000a18:	89 44 24 0c          	mov    %eax,0xc(%esp)
40000a1c:	8b 44 24 28          	mov    0x28(%esp),%eax
40000a20:	89 44 24 08          	mov    %eax,0x8(%esp)
40000a24:	8d 44 24 10          	lea    0x10(%esp),%eax
40000a28:	89 44 24 04          	mov    %eax,0x4(%esp)
40000a2c:	e8 3f fa ff ff       	call   40000470 <vprintfmt>

    // null terminate the buffer
    *b.buf = '\0';
40000a31:	8b 44 24 10          	mov    0x10(%esp),%eax
40000a35:	c6 00 00             	movb   $0x0,(%eax)

    return b.cnt;
}
40000a38:	8b 44 24 18          	mov    0x18(%esp),%eax
40000a3c:	83 c4 1c             	add    $0x1c,%esp
40000a3f:	c3                   	ret

40000a40 <snprintf>:

int snprintf(char *buf, int n, const char *fmt, ...)
{
40000a40:	83 ec 1c             	sub    $0x1c,%esp
    vprintfmt((void *) sprintputch, &b, fmt, ap);
40000a43:	c7 04 24 50 04 00 40 	movl   $0x40000450,(%esp)
{
40000a4a:	8b 44 24 20          	mov    0x20(%esp),%eax
    struct sprintbuf b = { buf, buf + n - 1, 0 };
40000a4e:	8b 54 24 24          	mov    0x24(%esp),%edx
40000a52:	89 44 24 10          	mov    %eax,0x10(%esp)
40000a56:	8d 44 10 ff          	lea    -0x1(%eax,%edx,1),%eax
40000a5a:	89 44 24 14          	mov    %eax,0x14(%esp)
40000a5e:	31 c0                	xor    %eax,%eax
40000a60:	89 44 24 18          	mov    %eax,0x18(%esp)
    vprintfmt((void *) sprintputch, &b, fmt, ap);
40000a64:	8d 44 24 2c          	lea    0x2c(%esp),%eax
40000a68:	89 44 24 0c          	mov    %eax,0xc(%esp)
40000a6c:	8b 44 24 28          	mov    0x28(%esp),%eax
40000a70:	89 44 24 08          	mov    %eax,0x8(%esp)
40000a74:	8d 44 24 10          	lea    0x10(%esp),%eax
40000a78:	89 44 24 04          	mov    %eax,0x4(%esp)
40000a7c:	e8 ef f9 ff ff       	call   40000470 <vprintfmt>
    *b.buf = '\0';
40000a81:	8b 44 24 10          	mov    0x10(%esp),%eax
40000a85:	c6 00 00             	movb   $0x0,(%eax)
    va_start(ap, fmt);
    rc = vsnprintf(buf, n, fmt, ap);
    va_end(ap);

    return rc;
}
40000a88:	8b 44 24 18          	mov    0x18(%esp),%eax
40000a8c:	83 c4 1c             	add    $0x1c,%esp
40000a8f:	c3                   	ret

40000a90 <spawn>:
#include <proc.h>
#include <syscall.h>
#include <types.h>

pid_t spawn(uintptr_t exec, unsigned int quota)
{
40000a90:	53                   	push   %ebx
static gcc_inline pid_t sys_spawn(unsigned int elf_id, unsigned int quota)
{
    int errno;
    pid_t pid;

    asm volatile ("int %2"
40000a91:	b8 01 00 00 00       	mov    $0x1,%eax
40000a96:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
40000a9a:	8b 5c 24 08          	mov    0x8(%esp),%ebx
40000a9e:	cd 30                	int    $0x30
                    "a" (SYS_spawn),
                    "b" (elf_id),
                    "c" (quota)
                  : "cc", "memory");

    return errno ? -1 : pid;
40000aa0:	85 c0                	test   %eax,%eax
40000aa2:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
40000aa7:	0f 44 c3             	cmove  %ebx,%eax
    return sys_spawn(exec, quota);
}
40000aaa:	5b                   	pop    %ebx
40000aab:	c3                   	ret
40000aac:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

40000ab0 <yield>:
}

static gcc_inline void sys_yield(void)
{
    asm volatile ("int %0"
40000ab0:	b8 02 00 00 00       	mov    $0x2,%eax
40000ab5:	cd 30                	int    $0x30

void yield(void)
{
    sys_yield();
}
40000ab7:	c3                   	ret
40000ab8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000abf:	00 

40000ac0 <produce>:
    return errno ? -1 : pid;
}

static gcc_inline void sys_produce(void)
{
    asm volatile ("int %0"
40000ac0:	b8 0d 00 00 00       	mov    $0xd,%eax
40000ac5:	cd 30                	int    $0x30

void produce(void)
{
    sys_produce();
}
40000ac7:	c3                   	ret
40000ac8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000acf:	00 

40000ad0 <consume>:
                  : "cc", "memory");
}

static gcc_inline void sys_consume(void)
{
    asm volatile ("int %0"
40000ad0:	b8 0e 00 00 00       	mov    $0xe,%eax
40000ad5:	cd 30                	int    $0x30

void consume(void)
{
    sys_consume();
}
40000ad7:	c3                   	ret
40000ad8:	66 90                	xchg   %ax,%ax
40000ada:	66 90                	xchg   %ax,%ax
40000adc:	66 90                	xchg   %ax,%ax
40000ade:	66 90                	xchg   %ax,%ax

40000ae0 <spinlock_init>:
    return result;
}

void spinlock_init(spinlock_t *lk)
{
    *lk = 0;
40000ae0:	8b 44 24 04          	mov    0x4(%esp),%eax
40000ae4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
}
40000aea:	c3                   	ret
40000aeb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

40000af0 <spinlock_acquire>:

void spinlock_acquire(spinlock_t *lk)
{
40000af0:	8b 54 24 04          	mov    0x4(%esp),%edx
    asm volatile ("lock; xchgl %0, %1"
40000af4:	b8 01 00 00 00       	mov    $0x1,%eax
40000af9:	f0 87 02             	lock xchg %eax,(%edx)
    while (xchg(lk, 1) != 0)
40000afc:	85 c0                	test   %eax,%eax
40000afe:	74 0e                	je     40000b0e <spinlock_acquire+0x1e>
        asm volatile ("pause");
40000b00:	f3 90                	pause
    asm volatile ("lock; xchgl %0, %1"
40000b02:	b8 01 00 00 00       	mov    $0x1,%eax
40000b07:	f0 87 02             	lock xchg %eax,(%edx)
    while (xchg(lk, 1) != 0)
40000b0a:	85 c0                	test   %eax,%eax
40000b0c:	75 f2                	jne    40000b00 <spinlock_acquire+0x10>
}
40000b0e:	c3                   	ret
40000b0f:	90                   	nop

40000b10 <spinlock_release>:

// Release the lock.
void spinlock_release(spinlock_t *lk)
{
40000b10:	8b 54 24 04          	mov    0x4(%esp),%edx
}

// Check whether this cpu is holding the lock.
bool spinlock_holding(spinlock_t *lk)
{
    return *lk;
40000b14:	8b 02                	mov    (%edx),%eax
    if (spinlock_holding(lk) == FALSE)
40000b16:	84 c0                	test   %al,%al
40000b18:	74 05                	je     40000b1f <spinlock_release+0xf>
    asm volatile ("lock; xchgl %0, %1"
40000b1a:	31 c0                	xor    %eax,%eax
40000b1c:	f0 87 02             	lock xchg %eax,(%edx)
}
40000b1f:	c3                   	ret

40000b20 <spinlock_holding>:
    return *lk;
40000b20:	8b 44 24 04          	mov    0x4(%esp),%eax
40000b24:	8b 00                	mov    (%eax),%eax
}
40000b26:	c3                   	ret
40000b27:	66 90                	xchg   %ax,%ax
40000b29:	66 90                	xchg   %ax,%ax
40000b2b:	66 90                	xchg   %ax,%ax
40000b2d:	66 90                	xchg   %ax,%ax
40000b2f:	66 90                	xchg   %ax,%ax
40000b31:	66 90                	xchg   %ax,%ax
40000b33:	66 90                	xchg   %ax,%ax
40000b35:	66 90                	xchg   %ax,%ax
40000b37:	66 90                	xchg   %ax,%ax
40000b39:	66 90                	xchg   %ax,%ax
40000b3b:	66 90                	xchg   %ax,%ax
40000b3d:	66 90                	xchg   %ax,%ax
40000b3f:	90                   	nop

40000b40 <strlen>:
#include <string.h>
#include <types.h>

int strlen(const char *s)
{
40000b40:	8b 54 24 04          	mov    0x4(%esp),%edx
    int n;

    for (n = 0; *s != '\0'; s++)
40000b44:	31 c0                	xor    %eax,%eax
40000b46:	80 3a 00             	cmpb   $0x0,(%edx)
40000b49:	74 15                	je     40000b60 <strlen+0x20>
40000b4b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        n++;
40000b50:	40                   	inc    %eax
    for (n = 0; *s != '\0'; s++)
40000b51:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
40000b55:	75 f9                	jne    40000b50 <strlen+0x10>
40000b57:	c3                   	ret
40000b58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000b5f:	00 
    return n;
}
40000b60:	c3                   	ret
40000b61:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40000b68:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000b6f:	00 

40000b70 <strnlen>:

int strnlen(const char *s, size_t size)
{
40000b70:	8b 54 24 08          	mov    0x8(%esp),%edx
    int n;

    for (n = 0; size > 0 && *s != '\0'; s++, size--)
40000b74:	31 c0                	xor    %eax,%eax
{
40000b76:	8b 4c 24 04          	mov    0x4(%esp),%ecx
    for (n = 0; size > 0 && *s != '\0'; s++, size--)
40000b7a:	85 d2                	test   %edx,%edx
40000b7c:	75 07                	jne    40000b85 <strnlen+0x15>
40000b7e:	c3                   	ret
40000b7f:	90                   	nop
        n++;
40000b80:	40                   	inc    %eax
    for (n = 0; size > 0 && *s != '\0'; s++, size--)
40000b81:	39 c2                	cmp    %eax,%edx
40000b83:	74 0b                	je     40000b90 <strnlen+0x20>
40000b85:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
40000b89:	75 f5                	jne    40000b80 <strnlen+0x10>
40000b8b:	c3                   	ret
40000b8c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    return n;
}
40000b90:	c3                   	ret
40000b91:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40000b98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000b9f:	00 

40000ba0 <strcpy>:

char *strcpy(char *dst, const char *src)
{
40000ba0:	53                   	push   %ebx
    char *ret;

    ret = dst;
    while ((*dst++ = *src++) != '\0')
40000ba1:	31 c0                	xor    %eax,%eax
{
40000ba3:	8b 4c 24 08          	mov    0x8(%esp),%ecx
40000ba7:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
40000bab:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    while ((*dst++ = *src++) != '\0')
40000bb0:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
40000bb4:	88 14 01             	mov    %dl,(%ecx,%eax,1)
40000bb7:	40                   	inc    %eax
40000bb8:	84 d2                	test   %dl,%dl
40000bba:	75 f4                	jne    40000bb0 <strcpy+0x10>
        /* do nothing */ ;
    return ret;
}
40000bbc:	5b                   	pop    %ebx
40000bbd:	89 c8                	mov    %ecx,%eax
40000bbf:	c3                   	ret

40000bc0 <strncpy>:

char *strncpy(char *dst, const char *src, size_t size)
{
40000bc0:	56                   	push   %esi
40000bc1:	53                   	push   %ebx
40000bc2:	8b 5c 24 14          	mov    0x14(%esp),%ebx
40000bc6:	8b 74 24 0c          	mov    0xc(%esp),%esi
40000bca:	8b 54 24 10          	mov    0x10(%esp),%edx
    size_t i;
    char *ret;

    ret = dst;
    for (i = 0; i < size; i++) {
40000bce:	85 db                	test   %ebx,%ebx
40000bd0:	74 1f                	je     40000bf1 <strncpy+0x31>
40000bd2:	01 f3                	add    %esi,%ebx
40000bd4:	89 f0                	mov    %esi,%eax
40000bd6:	66 90                	xchg   %ax,%ax
40000bd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000bdf:	00 
        *dst++ = *src;
40000be0:	0f b6 0a             	movzbl (%edx),%ecx
40000be3:	40                   	inc    %eax
40000be4:	88 48 ff             	mov    %cl,-0x1(%eax)
        // If strlen(src) < size, null-pad 'dst' out to 'size' chars
        if (*src != '\0')
            src++;
40000be7:	80 f9 01             	cmp    $0x1,%cl
40000bea:	83 da ff             	sbb    $0xffffffff,%edx
    for (i = 0; i < size; i++) {
40000bed:	39 c3                	cmp    %eax,%ebx
40000bef:	75 ef                	jne    40000be0 <strncpy+0x20>
    }
    return ret;
}
40000bf1:	5b                   	pop    %ebx
40000bf2:	89 f0                	mov    %esi,%eax
40000bf4:	5e                   	pop    %esi
40000bf5:	c3                   	ret
40000bf6:	66 90                	xchg   %ax,%ax
40000bf8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000bff:	00 

40000c00 <strlcpy>:

size_t strlcpy(char *dst, const char *src, size_t size)
{
40000c00:	53                   	push   %ebx
40000c01:	8b 44 24 10          	mov    0x10(%esp),%eax
40000c05:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
    char *dst_in;

    dst_in = dst;
    if (size > 0) {
40000c09:	85 c0                	test   %eax,%eax
40000c0b:	74 2d                	je     40000c3a <strlcpy+0x3a>
        while (--size > 0 && *src != '\0')
40000c0d:	48                   	dec    %eax
40000c0e:	8b 54 24 08          	mov    0x8(%esp),%edx
40000c12:	74 23                	je     40000c37 <strlcpy+0x37>
40000c14:	8d 1c 10             	lea    (%eax,%edx,1),%ebx
40000c17:	eb 0f                	jmp    40000c28 <strlcpy+0x28>
40000c19:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
            *dst++ = *src++;
40000c20:	88 02                	mov    %al,(%edx)
40000c22:	42                   	inc    %edx
40000c23:	41                   	inc    %ecx
        while (--size > 0 && *src != '\0')
40000c24:	39 da                	cmp    %ebx,%edx
40000c26:	74 07                	je     40000c2f <strlcpy+0x2f>
40000c28:	0f b6 01             	movzbl (%ecx),%eax
40000c2b:	84 c0                	test   %al,%al
40000c2d:	75 f1                	jne    40000c20 <strlcpy+0x20>
        *dst = '\0';
    }
    return dst - dst_in;
40000c2f:	8b 4c 24 08          	mov    0x8(%esp),%ecx
40000c33:	89 d0                	mov    %edx,%eax
40000c35:	29 c8                	sub    %ecx,%eax
        *dst = '\0';
40000c37:	c6 02 00             	movb   $0x0,(%edx)
}
40000c3a:	5b                   	pop    %ebx
40000c3b:	c3                   	ret
40000c3c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

40000c40 <strcmp>:

int strcmp(const char *p, const char *q)
{
40000c40:	53                   	push   %ebx
40000c41:	8b 54 24 08          	mov    0x8(%esp),%edx
40000c45:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
    while (*p && *p == *q)
40000c49:	0f b6 02             	movzbl (%edx),%eax
40000c4c:	84 c0                	test   %al,%al
40000c4e:	75 1a                	jne    40000c6a <strcmp+0x2a>
40000c50:	eb 26                	jmp    40000c78 <strcmp+0x38>
40000c52:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
40000c58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000c5f:	00 
40000c60:	0f b6 42 01          	movzbl 0x1(%edx),%eax
        p++, q++;
40000c64:	42                   	inc    %edx
40000c65:	43                   	inc    %ebx
    while (*p && *p == *q)
40000c66:	84 c0                	test   %al,%al
40000c68:	74 0e                	je     40000c78 <strcmp+0x38>
40000c6a:	0f b6 0b             	movzbl (%ebx),%ecx
40000c6d:	38 c1                	cmp    %al,%cl
40000c6f:	74 ef                	je     40000c60 <strcmp+0x20>
    return (int) ((unsigned char) *p - (unsigned char) *q);
}
40000c71:	5b                   	pop    %ebx
    return (int) ((unsigned char) *p - (unsigned char) *q);
40000c72:	29 c8                	sub    %ecx,%eax
}
40000c74:	c3                   	ret
40000c75:	8d 76 00             	lea    0x0(%esi),%esi
    return (int) ((unsigned char) *p - (unsigned char) *q);
40000c78:	0f b6 0b             	movzbl (%ebx),%ecx
40000c7b:	31 c0                	xor    %eax,%eax
}
40000c7d:	5b                   	pop    %ebx
    return (int) ((unsigned char) *p - (unsigned char) *q);
40000c7e:	29 c8                	sub    %ecx,%eax
}
40000c80:	c3                   	ret
40000c81:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40000c88:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000c8f:	00 

40000c90 <strncmp>:

int strncmp(const char *p, const char *q, size_t n)
{
40000c90:	53                   	push   %ebx
40000c91:	8b 54 24 10          	mov    0x10(%esp),%edx
40000c95:	8b 44 24 08          	mov    0x8(%esp),%eax
40000c99:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
    while (n > 0 && *p && *p == *q)
40000c9d:	85 d2                	test   %edx,%edx
40000c9f:	75 11                	jne    40000cb2 <strncmp+0x22>
40000ca1:	eb 25                	jmp    40000cc8 <strncmp+0x38>
40000ca3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
40000ca8:	3a 19                	cmp    (%ecx),%bl
40000caa:	75 0d                	jne    40000cb9 <strncmp+0x29>
        n--, p++, q++;
40000cac:	40                   	inc    %eax
40000cad:	41                   	inc    %ecx
    while (n > 0 && *p && *p == *q)
40000cae:	4a                   	dec    %edx
40000caf:	90                   	nop
40000cb0:	74 16                	je     40000cc8 <strncmp+0x38>
40000cb2:	0f b6 18             	movzbl (%eax),%ebx
40000cb5:	84 db                	test   %bl,%bl
40000cb7:	75 ef                	jne    40000ca8 <strncmp+0x18>
    if (n == 0)
        return 0;
    else
        return (int) ((unsigned char) *p - (unsigned char) *q);
40000cb9:	0f b6 00             	movzbl (%eax),%eax
40000cbc:	0f b6 11             	movzbl (%ecx),%edx
}
40000cbf:	5b                   	pop    %ebx
        return (int) ((unsigned char) *p - (unsigned char) *q);
40000cc0:	29 d0                	sub    %edx,%eax
}
40000cc2:	c3                   	ret
40000cc3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
40000cc8:	5b                   	pop    %ebx
        return 0;
40000cc9:	31 c0                	xor    %eax,%eax
}
40000ccb:	c3                   	ret
40000ccc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

40000cd0 <strchr>:

char *strchr(const char *s, char c)
{
40000cd0:	8b 44 24 04          	mov    0x4(%esp),%eax
40000cd4:	0f b6 4c 24 08       	movzbl 0x8(%esp),%ecx
    for (; *s; s++)
40000cd9:	0f b6 10             	movzbl (%eax),%edx
40000cdc:	84 d2                	test   %dl,%dl
40000cde:	75 19                	jne    40000cf9 <strchr+0x29>
40000ce0:	eb 1e                	jmp    40000d00 <strchr+0x30>
40000ce2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
40000ce8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000cef:	00 
40000cf0:	0f b6 50 01          	movzbl 0x1(%eax),%edx
40000cf4:	40                   	inc    %eax
40000cf5:	84 d2                	test   %dl,%dl
40000cf7:	74 07                	je     40000d00 <strchr+0x30>
        if (*s == c)
40000cf9:	38 d1                	cmp    %dl,%cl
40000cfb:	75 f3                	jne    40000cf0 <strchr+0x20>
            return (char *) s;
    return 0;
}
40000cfd:	c3                   	ret
40000cfe:	66 90                	xchg   %ax,%ax
    return 0;
40000d00:	31 c0                	xor    %eax,%eax
40000d02:	c3                   	ret
40000d03:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
40000d08:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000d0f:	00 

40000d10 <strfind>:

char *strfind(const char *s, char c)
{
40000d10:	8b 44 24 04          	mov    0x4(%esp),%eax
40000d14:	0f b6 4c 24 08       	movzbl 0x8(%esp),%ecx
    for (; *s; s++)
40000d19:	0f b6 10             	movzbl (%eax),%edx
40000d1c:	84 d2                	test   %dl,%dl
40000d1e:	75 19                	jne    40000d39 <strfind+0x29>
40000d20:	c3                   	ret
40000d21:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40000d28:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000d2f:	00 
40000d30:	0f b6 50 01          	movzbl 0x1(%eax),%edx
40000d34:	40                   	inc    %eax
40000d35:	84 d2                	test   %dl,%dl
40000d37:	74 04                	je     40000d3d <strfind+0x2d>
        if (*s == c)
40000d39:	38 d1                	cmp    %dl,%cl
40000d3b:	75 f3                	jne    40000d30 <strfind+0x20>
            break;
    return (char *) s;
}
40000d3d:	c3                   	ret
40000d3e:	66 90                	xchg   %ax,%ax

40000d40 <strtol>:

long strtol(const char *s, char **endptr, int base)
{
40000d40:	57                   	push   %edi
40000d41:	56                   	push   %esi
40000d42:	53                   	push   %ebx
40000d43:	8b 4c 24 10          	mov    0x10(%esp),%ecx
40000d47:	8b 74 24 18          	mov    0x18(%esp),%esi
    int neg = 0;
    long val = 0;

    // gobble initial whitespace
    while (*s == ' ' || *s == '\t')
40000d4b:	0f b6 01             	movzbl (%ecx),%eax
40000d4e:	3c 09                	cmp    $0x9,%al
40000d50:	74 0e                	je     40000d60 <strtol+0x20>
40000d52:	3c 20                	cmp    $0x20,%al
40000d54:	75 17                	jne    40000d6d <strtol+0x2d>
40000d56:	66 90                	xchg   %ax,%ax
40000d58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000d5f:	00 
40000d60:	0f b6 41 01          	movzbl 0x1(%ecx),%eax
        s++;
40000d64:	41                   	inc    %ecx
    while (*s == ' ' || *s == '\t')
40000d65:	3c 20                	cmp    $0x20,%al
40000d67:	74 f7                	je     40000d60 <strtol+0x20>
40000d69:	3c 09                	cmp    $0x9,%al
40000d6b:	74 f3                	je     40000d60 <strtol+0x20>

    // plus/minus sign
    if (*s == '+')
40000d6d:	3c 2b                	cmp    $0x2b,%al
40000d6f:	0f 84 ab 00 00 00    	je     40000e20 <strtol+0xe0>
        s++;
    else if (*s == '-')
        s++, neg = 1;
40000d75:	8d 51 01             	lea    0x1(%ecx),%edx
    int neg = 0;
40000d78:	31 ff                	xor    %edi,%edi
        s++, neg = 1;
40000d7a:	3c 2d                	cmp    $0x2d,%al
40000d7c:	b8 01 00 00 00       	mov    $0x1,%eax
40000d81:	0f 44 ca             	cmove  %edx,%ecx
40000d84:	0f 44 f8             	cmove  %eax,%edi

    // hex or octal base prefix
    if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
40000d87:	f7 c6 ef ff ff ff    	test   $0xffffffef,%esi
40000d8d:	75 14                	jne    40000da3 <strtol+0x63>
40000d8f:	80 39 30             	cmpb   $0x30,(%ecx)
40000d92:	0f 84 98 00 00 00    	je     40000e30 <strtol+0xf0>
        s += 2, base = 16;
    else if (base == 0 && s[0] == '0')
40000d98:	83 fe 01             	cmp    $0x1,%esi
40000d9b:	19 f6                	sbb    %esi,%esi
40000d9d:	83 e6 fa             	and    $0xfffffffa,%esi
40000da0:	83 c6 10             	add    $0x10,%esi
40000da3:	31 c0                	xor    %eax,%eax
40000da5:	eb 26                	jmp    40000dcd <strtol+0x8d>
40000da7:	eb 17                	jmp    40000dc0 <strtol+0x80>
40000da9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40000db0:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000db7:	00 
40000db8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000dbf:	00 
    // digits
    while (1) {
        int dig;

        if (*s >= '0' && *s <= '9')
            dig = *s - '0';
40000dc0:	0f be d2             	movsbl %dl,%edx
            dig = *s - 'a' + 10;
        else if (*s >= 'A' && *s <= 'Z')
            dig = *s - 'A' + 10;
        else
            break;
        if (dig >= base)
40000dc3:	39 f2                	cmp    %esi,%edx
40000dc5:	7d 27                	jge    40000dee <strtol+0xae>
            break;
        s++, val = (val * base) + dig;
40000dc7:	0f af c6             	imul   %esi,%eax
40000dca:	41                   	inc    %ecx
40000dcb:	01 d0                	add    %edx,%eax
        if (*s >= '0' && *s <= '9')
40000dcd:	0f be 19             	movsbl (%ecx),%ebx
40000dd0:	88 da                	mov    %bl,%dl
40000dd2:	80 ea 30             	sub    $0x30,%dl
40000dd5:	80 fa 09             	cmp    $0x9,%dl
40000dd8:	76 e6                	jbe    40000dc0 <strtol+0x80>
        else if (*s >= 'a' && *s <= 'z')
40000dda:	88 da                	mov    %bl,%dl
40000ddc:	80 ea 61             	sub    $0x61,%dl
40000ddf:	80 fa 19             	cmp    $0x19,%dl
40000de2:	77 2c                	ja     40000e10 <strtol+0xd0>
            dig = *s - 'a' + 10;
40000de4:	0f be d3             	movsbl %bl,%edx
40000de7:	83 ea 57             	sub    $0x57,%edx
        if (dig >= base)
40000dea:	39 f2                	cmp    %esi,%edx
40000dec:	7c d9                	jl     40000dc7 <strtol+0x87>
        // we don't properly detect overflow!
    }

    if (endptr)
40000dee:	8b 54 24 14          	mov    0x14(%esp),%edx
40000df2:	85 d2                	test   %edx,%edx
40000df4:	74 06                	je     40000dfc <strtol+0xbc>
        *endptr = (char *) s;
40000df6:	8b 74 24 14          	mov    0x14(%esp),%esi
40000dfa:	89 0e                	mov    %ecx,(%esi)
    return (neg ? -val : val);
}
40000dfc:	5b                   	pop    %ebx
    return (neg ? -val : val);
40000dfd:	89 c2                	mov    %eax,%edx
40000dff:	f7 da                	neg    %edx
40000e01:	85 ff                	test   %edi,%edi
40000e03:	0f 45 c2             	cmovne %edx,%eax
}
40000e06:	5e                   	pop    %esi
40000e07:	5f                   	pop    %edi
40000e08:	c3                   	ret
40000e09:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        else if (*s >= 'A' && *s <= 'Z')
40000e10:	88 da                	mov    %bl,%dl
40000e12:	80 ea 41             	sub    $0x41,%dl
40000e15:	80 fa 19             	cmp    $0x19,%dl
40000e18:	77 d4                	ja     40000dee <strtol+0xae>
            dig = *s - 'A' + 10;
40000e1a:	8d 53 c9             	lea    -0x37(%ebx),%edx
40000e1d:	eb a4                	jmp    40000dc3 <strtol+0x83>
40000e1f:	90                   	nop
        s++;
40000e20:	41                   	inc    %ecx
    int neg = 0;
40000e21:	31 ff                	xor    %edi,%edi
40000e23:	e9 5f ff ff ff       	jmp    40000d87 <strtol+0x47>
40000e28:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000e2f:	00 
    if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
40000e30:	80 79 01 78          	cmpb   $0x78,0x1(%ecx)
40000e34:	74 19                	je     40000e4f <strtol+0x10f>
    else if (base == 0 && s[0] == '0')
40000e36:	85 f6                	test   %esi,%esi
40000e38:	74 0a                	je     40000e44 <strtol+0x104>
40000e3a:	be 10 00 00 00       	mov    $0x10,%esi
40000e3f:	e9 5f ff ff ff       	jmp    40000da3 <strtol+0x63>
        s++, base = 8;
40000e44:	41                   	inc    %ecx
40000e45:	be 08 00 00 00       	mov    $0x8,%esi
40000e4a:	e9 54 ff ff ff       	jmp    40000da3 <strtol+0x63>
        s += 2, base = 16;
40000e4f:	83 c1 02             	add    $0x2,%ecx
40000e52:	be 10 00 00 00       	mov    $0x10,%esi
40000e57:	e9 47 ff ff ff       	jmp    40000da3 <strtol+0x63>
40000e5c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

40000e60 <memset>:

void *memset(void *v, int c, size_t n)
{
40000e60:	57                   	push   %edi
40000e61:	8b 4c 24 10          	mov    0x10(%esp),%ecx
40000e65:	8b 54 24 08          	mov    0x8(%esp),%edx
    if (n == 0)
40000e69:	85 c9                	test   %ecx,%ecx
40000e6b:	74 1b                	je     40000e88 <memset+0x28>
        return v;
    if ((int) v % 4 == 0 && n % 4 == 0) {
40000e6d:	89 d0                	mov    %edx,%eax
40000e6f:	09 c8                	or     %ecx,%eax
40000e71:	a8 03                	test   $0x3,%al
40000e73:	75 1b                	jne    40000e90 <memset+0x30>
        c &= 0xFF;
40000e75:	0f b6 44 24 0c       	movzbl 0xc(%esp),%eax
        c = (c << 24) | (c << 16) | (c << 8) | c;
        asm volatile ("cld; rep stosl\n"
                      :: "D" (v), "a" (c), "c" (n / 4)
40000e7a:	c1 e9 02             	shr    $0x2,%ecx
        asm volatile ("cld; rep stosl\n"
40000e7d:	89 d7                	mov    %edx,%edi
40000e7f:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
40000e85:	fc                   	cld
40000e86:	f3 ab                	rep stos %eax,%es:(%edi)
    } else
        asm volatile ("cld; rep stosb\n"
                      :: "D" (v), "a" (c), "c" (n)
                      : "cc", "memory");
    return v;
}
40000e88:	5f                   	pop    %edi
40000e89:	89 d0                	mov    %edx,%eax
40000e8b:	c3                   	ret
40000e8c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        asm volatile ("cld; rep stosb\n"
40000e90:	8b 44 24 0c          	mov    0xc(%esp),%eax
40000e94:	89 d7                	mov    %edx,%edi
40000e96:	fc                   	cld
40000e97:	f3 aa                	rep stos %al,%es:(%edi)
}
40000e99:	5f                   	pop    %edi
40000e9a:	89 d0                	mov    %edx,%eax
40000e9c:	c3                   	ret
40000e9d:	8d 76 00             	lea    0x0(%esi),%esi

40000ea0 <memmove>:

void *memmove(void *dst, const void *src, size_t n)
{
40000ea0:	83 ec 0c             	sub    $0xc,%esp
40000ea3:	8b 44 24 10          	mov    0x10(%esp),%eax
40000ea7:	89 1c 24             	mov    %ebx,(%esp)
40000eaa:	8b 54 24 14          	mov    0x14(%esp),%edx
40000eae:	89 74 24 04          	mov    %esi,0x4(%esp)
40000eb2:	8b 4c 24 18          	mov    0x18(%esp),%ecx
40000eb6:	89 7c 24 08          	mov    %edi,0x8(%esp)
    const char *s;
    char *d;

    s = src;
    d = dst;
    if (s < d && s + n > d) {
40000eba:	39 c2                	cmp    %eax,%edx
40000ebc:	73 32                	jae    40000ef0 <memmove+0x50>
40000ebe:	8d 1c 0a             	lea    (%edx,%ecx,1),%ebx
40000ec1:	39 d8                	cmp    %ebx,%eax
40000ec3:	73 2b                	jae    40000ef0 <memmove+0x50>
        s += n;
        d += n;
        if ((int) s % 4 == 0 && (int) d % 4 == 0 && n % 4 == 0)
40000ec5:	8d 34 08             	lea    (%eax,%ecx,1),%esi
40000ec8:	09 ce                	or     %ecx,%esi
40000eca:	09 de                	or     %ebx,%esi
40000ecc:	83 e6 03             	and    $0x3,%esi
40000ecf:	74 57                	je     40000f28 <memmove+0x88>
            asm volatile ("std; rep movsl\n"
                          :: "D" (d - 4), "S" (s - 4), "c" (n / 4)
                          : "cc", "memory");
        else
            asm volatile ("std; rep movsb\n"
40000ed1:	8d 7c 08 ff          	lea    -0x1(%eax,%ecx,1),%edi
40000ed5:	8d 73 ff             	lea    -0x1(%ebx),%esi
40000ed8:	fd                   	std
40000ed9:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
                          :: "D" (d - 1), "S" (s - 1), "c" (n)
                          : "cc", "memory");
        // Some versions of GCC rely on DF being clear
        asm volatile ("cld" ::: "cc");
40000edb:	fc                   	cld
            asm volatile ("cld; rep movsb\n"
                          :: "D" (d), "S" (s), "c" (n)
                          : "cc", "memory");
    }
    return dst;
}
40000edc:	8b 1c 24             	mov    (%esp),%ebx
40000edf:	8b 74 24 04          	mov    0x4(%esp),%esi
40000ee3:	8b 7c 24 08          	mov    0x8(%esp),%edi
40000ee7:	83 c4 0c             	add    $0xc,%esp
40000eea:	c3                   	ret
40000eeb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        if ((int) s % 4 == 0 && (int) d % 4 == 0 && n % 4 == 0)
40000ef0:	89 c3                	mov    %eax,%ebx
40000ef2:	09 cb                	or     %ecx,%ebx
40000ef4:	09 d3                	or     %edx,%ebx
40000ef6:	f6 c3 03             	test   $0x3,%bl
40000ef9:	74 1d                	je     40000f18 <memmove+0x78>
            asm volatile ("cld; rep movsb\n"
40000efb:	89 c7                	mov    %eax,%edi
40000efd:	89 d6                	mov    %edx,%esi
40000eff:	fc                   	cld
40000f00:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
}
40000f02:	8b 1c 24             	mov    (%esp),%ebx
40000f05:	8b 74 24 04          	mov    0x4(%esp),%esi
40000f09:	8b 7c 24 08          	mov    0x8(%esp),%edi
40000f0d:	83 c4 0c             	add    $0xc,%esp
40000f10:	c3                   	ret
40000f11:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
                          :: "D" (d), "S" (s), "c" (n / 4)
40000f18:	c1 e9 02             	shr    $0x2,%ecx
            asm volatile ("cld; rep movsl\n"
40000f1b:	89 c7                	mov    %eax,%edi
40000f1d:	89 d6                	mov    %edx,%esi
40000f1f:	fc                   	cld
40000f20:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
40000f22:	eb de                	jmp    40000f02 <memmove+0x62>
40000f24:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
            asm volatile ("std; rep movsl\n"
40000f28:	8d 7c 08 fc          	lea    -0x4(%eax,%ecx,1),%edi
40000f2c:	8d 73 fc             	lea    -0x4(%ebx),%esi
                          :: "D" (d - 4), "S" (s - 4), "c" (n / 4)
40000f2f:	c1 e9 02             	shr    $0x2,%ecx
            asm volatile ("std; rep movsl\n"
40000f32:	fd                   	std
40000f33:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
40000f35:	eb a4                	jmp    40000edb <memmove+0x3b>
40000f37:	90                   	nop
40000f38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000f3f:	00 

40000f40 <memcpy>:

void *memcpy(void *dst, const void *src, size_t n)
{
    return memmove(dst, src, n);
40000f40:	e9 5b ff ff ff       	jmp    40000ea0 <memmove>
40000f45:	8d 76 00             	lea    0x0(%esi),%esi
40000f48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000f4f:	00 

40000f50 <memcmp>:
}

int memcmp(const void *v1, const void *v2, size_t n)
{
40000f50:	83 ec 08             	sub    $0x8,%esp
40000f53:	89 74 24 04          	mov    %esi,0x4(%esp)
40000f57:	8b 4c 24 14          	mov    0x14(%esp),%ecx
40000f5b:	8b 44 24 0c          	mov    0xc(%esp),%eax
40000f5f:	8b 54 24 10          	mov    0x10(%esp),%edx
    const uint8_t *s1 = (const uint8_t *) v1;
    const uint8_t *s2 = (const uint8_t *) v2;

    while (n-- > 0) {
40000f63:	85 c9                	test   %ecx,%ecx
40000f65:	8d 34 08             	lea    (%eax,%ecx,1),%esi
40000f68:	74 29                	je     40000f93 <memcmp+0x43>
40000f6a:	89 1c 24             	mov    %ebx,(%esp)
40000f6d:	eb 07                	jmp    40000f76 <memcmp+0x26>
40000f6f:	90                   	nop
        if (*s1 != *s2)
            return (int) *s1 - (int) *s2;
        s1++, s2++;
40000f70:	40                   	inc    %eax
40000f71:	42                   	inc    %edx
    while (n-- > 0) {
40000f72:	39 f0                	cmp    %esi,%eax
40000f74:	74 1a                	je     40000f90 <memcmp+0x40>
        if (*s1 != *s2)
40000f76:	0f b6 08             	movzbl (%eax),%ecx
40000f79:	0f b6 1a             	movzbl (%edx),%ebx
40000f7c:	38 d9                	cmp    %bl,%cl
40000f7e:	74 f0                	je     40000f70 <memcmp+0x20>
            return (int) *s1 - (int) *s2;
40000f80:	0f b6 c1             	movzbl %cl,%eax
    }

    return 0;
}
40000f83:	8b 74 24 04          	mov    0x4(%esp),%esi
            return (int) *s1 - (int) *s2;
40000f87:	29 d8                	sub    %ebx,%eax
40000f89:	8b 1c 24             	mov    (%esp),%ebx
}
40000f8c:	83 c4 08             	add    $0x8,%esp
40000f8f:	c3                   	ret
40000f90:	8b 1c 24             	mov    (%esp),%ebx
40000f93:	8b 74 24 04          	mov    0x4(%esp),%esi
    return 0;
40000f97:	31 c0                	xor    %eax,%eax
}
40000f99:	83 c4 08             	add    $0x8,%esp
40000f9c:	c3                   	ret
40000f9d:	8d 76 00             	lea    0x0(%esi),%esi

40000fa0 <memchr>:

void *memchr(const void *s, int c, size_t n)
{
40000fa0:	8b 44 24 04          	mov    0x4(%esp),%eax
    const void *ends = (const char *) s + n;
40000fa4:	8b 54 24 0c          	mov    0xc(%esp),%edx
    for (; s < ends; s++)
        if (*(const unsigned char *) s == (unsigned char) c)
40000fa8:	0f b6 4c 24 08       	movzbl 0x8(%esp),%ecx
    const void *ends = (const char *) s + n;
40000fad:	01 c2                	add    %eax,%edx
    for (; s < ends; s++)
40000faf:	39 d0                	cmp    %edx,%eax
40000fb1:	72 12                	jb     40000fc5 <memchr+0x25>
40000fb3:	eb 1b                	jmp    40000fd0 <memchr+0x30>
40000fb5:	8d 76 00             	lea    0x0(%esi),%esi
40000fb8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000fbf:	00 
40000fc0:	40                   	inc    %eax
40000fc1:	39 c2                	cmp    %eax,%edx
40000fc3:	74 0b                	je     40000fd0 <memchr+0x30>
        if (*(const unsigned char *) s == (unsigned char) c)
40000fc5:	38 08                	cmp    %cl,(%eax)
40000fc7:	75 f7                	jne    40000fc0 <memchr+0x20>
            return (void *) s;
    return NULL;
}
40000fc9:	c3                   	ret
40000fca:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    return NULL;
40000fd0:	31 c0                	xor    %eax,%eax
40000fd2:	c3                   	ret
40000fd3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
40000fd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000fdf:	00 

40000fe0 <memzero>:

void *memzero(void *v, size_t n)
{
40000fe0:	57                   	push   %edi
40000fe1:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
40000fe5:	8b 54 24 08          	mov    0x8(%esp),%edx
    if (n == 0)
40000fe9:	85 c9                	test   %ecx,%ecx
40000feb:	74 11                	je     40000ffe <memzero+0x1e>
    if ((int) v % 4 == 0 && n % 4 == 0) {
40000fed:	89 d0                	mov    %edx,%eax
40000fef:	09 c8                	or     %ecx,%eax
40000ff1:	83 e0 03             	and    $0x3,%eax
40000ff4:	75 12                	jne    40001008 <memzero+0x28>
                      :: "D" (v), "a" (c), "c" (n / 4)
40000ff6:	c1 e9 02             	shr    $0x2,%ecx
        asm volatile ("cld; rep stosl\n"
40000ff9:	89 d7                	mov    %edx,%edi
40000ffb:	fc                   	cld
40000ffc:	f3 ab                	rep stos %eax,%es:(%edi)
    return memset(v, 0, n);
}
40000ffe:	5f                   	pop    %edi
40000fff:	89 d0                	mov    %edx,%eax
40001001:	c3                   	ret
40001002:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        asm volatile ("cld; rep stosb\n"
40001008:	89 d7                	mov    %edx,%edi
4000100a:	31 c0                	xor    %eax,%eax
4000100c:	fc                   	cld
4000100d:	f3 aa                	rep stos %al,%es:(%edi)
}
4000100f:	5f                   	pop    %edi
40001010:	89 d0                	mov    %edx,%eax
40001012:	c3                   	ret
40001013:	66 90                	xchg   %ax,%ax
40001015:	66 90                	xchg   %ax,%ax
40001017:	66 90                	xchg   %ax,%ax
40001019:	66 90                	xchg   %ax,%ax
4000101b:	66 90                	xchg   %ax,%ax
4000101d:	66 90                	xchg   %ax,%ax
4000101f:	90                   	nop

40001020 <__udivdi3>:
40001020:	f3 0f 1e fb          	endbr32
40001024:	55                   	push   %ebp
40001025:	89 e5                	mov    %esp,%ebp
40001027:	57                   	push   %edi
40001028:	56                   	push   %esi
40001029:	53                   	push   %ebx
4000102a:	83 ec 1c             	sub    $0x1c,%esp
4000102d:	8b 75 08             	mov    0x8(%ebp),%esi
40001030:	8b 45 14             	mov    0x14(%ebp),%eax
40001033:	8b 5d 0c             	mov    0xc(%ebp),%ebx
40001036:	8b 7d 10             	mov    0x10(%ebp),%edi
40001039:	89 75 e4             	mov    %esi,-0x1c(%ebp)
4000103c:	85 c0                	test   %eax,%eax
4000103e:	75 20                	jne    40001060 <__udivdi3+0x40>
40001040:	39 fb                	cmp    %edi,%ebx
40001042:	73 54                	jae    40001098 <__udivdi3+0x78>
40001044:	89 f0                	mov    %esi,%eax
40001046:	31 f6                	xor    %esi,%esi
40001048:	89 da                	mov    %ebx,%edx
4000104a:	f7 f7                	div    %edi
4000104c:	89 f2                	mov    %esi,%edx
4000104e:	83 c4 1c             	add    $0x1c,%esp
40001051:	5b                   	pop    %ebx
40001052:	5e                   	pop    %esi
40001053:	5f                   	pop    %edi
40001054:	5d                   	pop    %ebp
40001055:	c3                   	ret
40001056:	66 90                	xchg   %ax,%ax
40001058:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000105f:	00 
40001060:	39 c3                	cmp    %eax,%ebx
40001062:	73 14                	jae    40001078 <__udivdi3+0x58>
40001064:	31 f6                	xor    %esi,%esi
40001066:	31 c0                	xor    %eax,%eax
40001068:	89 f2                	mov    %esi,%edx
4000106a:	83 c4 1c             	add    $0x1c,%esp
4000106d:	5b                   	pop    %ebx
4000106e:	5e                   	pop    %esi
4000106f:	5f                   	pop    %edi
40001070:	5d                   	pop    %ebp
40001071:	c3                   	ret
40001072:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
40001078:	0f bd f0             	bsr    %eax,%esi
4000107b:	83 f6 1f             	xor    $0x1f,%esi
4000107e:	75 40                	jne    400010c0 <__udivdi3+0xa0>
40001080:	39 d8                	cmp    %ebx,%eax
40001082:	72 07                	jb     4000108b <__udivdi3+0x6b>
40001084:	31 c0                	xor    %eax,%eax
40001086:	39 7d e4             	cmp    %edi,-0x1c(%ebp)
40001089:	72 dd                	jb     40001068 <__udivdi3+0x48>
4000108b:	b8 01 00 00 00       	mov    $0x1,%eax
40001090:	eb d6                	jmp    40001068 <__udivdi3+0x48>
40001092:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
40001098:	89 f9                	mov    %edi,%ecx
4000109a:	85 ff                	test   %edi,%edi
4000109c:	75 0b                	jne    400010a9 <__udivdi3+0x89>
4000109e:	b8 01 00 00 00       	mov    $0x1,%eax
400010a3:	31 d2                	xor    %edx,%edx
400010a5:	f7 f7                	div    %edi
400010a7:	89 c1                	mov    %eax,%ecx
400010a9:	31 d2                	xor    %edx,%edx
400010ab:	89 d8                	mov    %ebx,%eax
400010ad:	f7 f1                	div    %ecx
400010af:	89 c6                	mov    %eax,%esi
400010b1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
400010b4:	f7 f1                	div    %ecx
400010b6:	89 f2                	mov    %esi,%edx
400010b8:	83 c4 1c             	add    $0x1c,%esp
400010bb:	5b                   	pop    %ebx
400010bc:	5e                   	pop    %esi
400010bd:	5f                   	pop    %edi
400010be:	5d                   	pop    %ebp
400010bf:	c3                   	ret
400010c0:	89 f1                	mov    %esi,%ecx
400010c2:	ba 20 00 00 00       	mov    $0x20,%edx
400010c7:	29 f2                	sub    %esi,%edx
400010c9:	d3 e0                	shl    %cl,%eax
400010cb:	89 45 e0             	mov    %eax,-0x20(%ebp)
400010ce:	89 d1                	mov    %edx,%ecx
400010d0:	89 f8                	mov    %edi,%eax
400010d2:	d3 e8                	shr    %cl,%eax
400010d4:	8b 4d e0             	mov    -0x20(%ebp),%ecx
400010d7:	09 c1                	or     %eax,%ecx
400010d9:	89 d8                	mov    %ebx,%eax
400010db:	89 4d e0             	mov    %ecx,-0x20(%ebp)
400010de:	89 f1                	mov    %esi,%ecx
400010e0:	d3 e7                	shl    %cl,%edi
400010e2:	89 d1                	mov    %edx,%ecx
400010e4:	d3 e8                	shr    %cl,%eax
400010e6:	89 f1                	mov    %esi,%ecx
400010e8:	89 7d dc             	mov    %edi,-0x24(%ebp)
400010eb:	89 45 d8             	mov    %eax,-0x28(%ebp)
400010ee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
400010f1:	d3 e3                	shl    %cl,%ebx
400010f3:	89 d1                	mov    %edx,%ecx
400010f5:	8b 55 d8             	mov    -0x28(%ebp),%edx
400010f8:	d3 e8                	shr    %cl,%eax
400010fa:	09 d8                	or     %ebx,%eax
400010fc:	f7 75 e0             	divl   -0x20(%ebp)
400010ff:	89 d3                	mov    %edx,%ebx
40001101:	89 c7                	mov    %eax,%edi
40001103:	f7 65 dc             	mull   -0x24(%ebp)
40001106:	89 45 e0             	mov    %eax,-0x20(%ebp)
40001109:	39 d3                	cmp    %edx,%ebx
4000110b:	72 23                	jb     40001130 <__udivdi3+0x110>
4000110d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
40001110:	89 f1                	mov    %esi,%ecx
40001112:	d3 e0                	shl    %cl,%eax
40001114:	3b 45 e0             	cmp    -0x20(%ebp),%eax
40001117:	73 04                	jae    4000111d <__udivdi3+0xfd>
40001119:	39 d3                	cmp    %edx,%ebx
4000111b:	74 13                	je     40001130 <__udivdi3+0x110>
4000111d:	89 f8                	mov    %edi,%eax
4000111f:	31 f6                	xor    %esi,%esi
40001121:	e9 42 ff ff ff       	jmp    40001068 <__udivdi3+0x48>
40001126:	66 90                	xchg   %ax,%ax
40001128:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000112f:	00 
40001130:	8d 47 ff             	lea    -0x1(%edi),%eax
40001133:	31 f6                	xor    %esi,%esi
40001135:	e9 2e ff ff ff       	jmp    40001068 <__udivdi3+0x48>
4000113a:	66 90                	xchg   %ax,%ax
4000113c:	66 90                	xchg   %ax,%ax
4000113e:	66 90                	xchg   %ax,%ax

40001140 <__umoddi3>:
40001140:	f3 0f 1e fb          	endbr32
40001144:	55                   	push   %ebp
40001145:	89 e5                	mov    %esp,%ebp
40001147:	57                   	push   %edi
40001148:	56                   	push   %esi
40001149:	53                   	push   %ebx
4000114a:	83 ec 2c             	sub    $0x2c,%esp
4000114d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
40001150:	8b 45 14             	mov    0x14(%ebp),%eax
40001153:	8b 75 08             	mov    0x8(%ebp),%esi
40001156:	8b 7d 10             	mov    0x10(%ebp),%edi
40001159:	89 da                	mov    %ebx,%edx
4000115b:	85 c0                	test   %eax,%eax
4000115d:	75 19                	jne    40001178 <__umoddi3+0x38>
4000115f:	39 fb                	cmp    %edi,%ebx
40001161:	73 5d                	jae    400011c0 <__umoddi3+0x80>
40001163:	89 f0                	mov    %esi,%eax
40001165:	f7 f7                	div    %edi
40001167:	89 d0                	mov    %edx,%eax
40001169:	31 d2                	xor    %edx,%edx
4000116b:	83 c4 2c             	add    $0x2c,%esp
4000116e:	5b                   	pop    %ebx
4000116f:	5e                   	pop    %esi
40001170:	5f                   	pop    %edi
40001171:	5d                   	pop    %ebp
40001172:	c3                   	ret
40001173:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
40001178:	89 75 e0             	mov    %esi,-0x20(%ebp)
4000117b:	39 c3                	cmp    %eax,%ebx
4000117d:	73 11                	jae    40001190 <__umoddi3+0x50>
4000117f:	89 f0                	mov    %esi,%eax
40001181:	83 c4 2c             	add    $0x2c,%esp
40001184:	5b                   	pop    %ebx
40001185:	5e                   	pop    %esi
40001186:	5f                   	pop    %edi
40001187:	5d                   	pop    %ebp
40001188:	c3                   	ret
40001189:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40001190:	0f bd c8             	bsr    %eax,%ecx
40001193:	83 f1 1f             	xor    $0x1f,%ecx
40001196:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
40001199:	75 45                	jne    400011e0 <__umoddi3+0xa0>
4000119b:	39 d8                	cmp    %ebx,%eax
4000119d:	0f 82 d5 00 00 00    	jb     40001278 <__umoddi3+0x138>
400011a3:	39 fe                	cmp    %edi,%esi
400011a5:	0f 83 cd 00 00 00    	jae    40001278 <__umoddi3+0x138>
400011ab:	8b 45 e0             	mov    -0x20(%ebp),%eax
400011ae:	83 c4 2c             	add    $0x2c,%esp
400011b1:	5b                   	pop    %ebx
400011b2:	5e                   	pop    %esi
400011b3:	5f                   	pop    %edi
400011b4:	5d                   	pop    %ebp
400011b5:	c3                   	ret
400011b6:	66 90                	xchg   %ax,%ax
400011b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
400011bf:	00 
400011c0:	89 f9                	mov    %edi,%ecx
400011c2:	85 ff                	test   %edi,%edi
400011c4:	75 0b                	jne    400011d1 <__umoddi3+0x91>
400011c6:	b8 01 00 00 00       	mov    $0x1,%eax
400011cb:	31 d2                	xor    %edx,%edx
400011cd:	f7 f7                	div    %edi
400011cf:	89 c1                	mov    %eax,%ecx
400011d1:	89 d8                	mov    %ebx,%eax
400011d3:	31 d2                	xor    %edx,%edx
400011d5:	f7 f1                	div    %ecx
400011d7:	89 f0                	mov    %esi,%eax
400011d9:	f7 f1                	div    %ecx
400011db:	eb 8a                	jmp    40001167 <__umoddi3+0x27>
400011dd:	8d 76 00             	lea    0x0(%esi),%esi
400011e0:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
400011e4:	ba 20 00 00 00       	mov    $0x20,%edx
400011e9:	2b 55 e4             	sub    -0x1c(%ebp),%edx
400011ec:	89 55 e0             	mov    %edx,-0x20(%ebp)
400011ef:	d3 e0                	shl    %cl,%eax
400011f1:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
400011f5:	89 45 dc             	mov    %eax,-0x24(%ebp)
400011f8:	89 f8                	mov    %edi,%eax
400011fa:	8b 55 dc             	mov    -0x24(%ebp),%edx
400011fd:	d3 e8                	shr    %cl,%eax
400011ff:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
40001203:	09 c2                	or     %eax,%edx
40001205:	d3 e7                	shl    %cl,%edi
40001207:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
4000120b:	89 55 dc             	mov    %edx,-0x24(%ebp)
4000120e:	89 da                	mov    %ebx,%edx
40001210:	89 7d d8             	mov    %edi,-0x28(%ebp)
40001213:	89 f7                	mov    %esi,%edi
40001215:	d3 ea                	shr    %cl,%edx
40001217:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
4000121b:	d3 e3                	shl    %cl,%ebx
4000121d:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
40001221:	d3 ef                	shr    %cl,%edi
40001223:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
40001227:	89 f8                	mov    %edi,%eax
40001229:	d3 e6                	shl    %cl,%esi
4000122b:	09 d8                	or     %ebx,%eax
4000122d:	f7 75 dc             	divl   -0x24(%ebp)
40001230:	89 d3                	mov    %edx,%ebx
40001232:	89 75 d4             	mov    %esi,-0x2c(%ebp)
40001235:	89 f7                	mov    %esi,%edi
40001237:	f7 65 d8             	mull   -0x28(%ebp)
4000123a:	89 c6                	mov    %eax,%esi
4000123c:	89 d1                	mov    %edx,%ecx
4000123e:	39 d3                	cmp    %edx,%ebx
40001240:	72 06                	jb     40001248 <__umoddi3+0x108>
40001242:	75 0e                	jne    40001252 <__umoddi3+0x112>
40001244:	39 c7                	cmp    %eax,%edi
40001246:	73 0a                	jae    40001252 <__umoddi3+0x112>
40001248:	2b 45 d8             	sub    -0x28(%ebp),%eax
4000124b:	1b 55 dc             	sbb    -0x24(%ebp),%edx
4000124e:	89 d1                	mov    %edx,%ecx
40001250:	89 c6                	mov    %eax,%esi
40001252:	8b 45 d4             	mov    -0x2c(%ebp),%eax
40001255:	29 f0                	sub    %esi,%eax
40001257:	19 cb                	sbb    %ecx,%ebx
40001259:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
4000125d:	89 da                	mov    %ebx,%edx
4000125f:	d3 e2                	shl    %cl,%edx
40001261:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
40001265:	d3 e8                	shr    %cl,%eax
40001267:	d3 eb                	shr    %cl,%ebx
40001269:	09 d0                	or     %edx,%eax
4000126b:	89 da                	mov    %ebx,%edx
4000126d:	83 c4 2c             	add    $0x2c,%esp
40001270:	5b                   	pop    %ebx
40001271:	5e                   	pop    %esi
40001272:	5f                   	pop    %edi
40001273:	5d                   	pop    %ebp
40001274:	c3                   	ret
40001275:	8d 76 00             	lea    0x0(%esi),%esi
40001278:	89 da                	mov    %ebx,%edx
4000127a:	29 fe                	sub    %edi,%esi
4000127c:	19 c2                	sbb    %eax,%edx
4000127e:	89 75 e0             	mov    %esi,-0x20(%ebp)
40001281:	e9 25 ff ff ff       	jmp    400011ab <__umoddi3+0x6b>
