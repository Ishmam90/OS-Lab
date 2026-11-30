
obj/boot/boot1.elf:     file format elf32-i386


Disassembly of section .text:

00007e00 <start>:
	.set SMAP_SIG, 0x0534D4150	# "SMAP"

	.globl start
start:
	.code16
	cli
    7e00:	fa                   	cli
	cld
    7e01:	fc                   	cld

00007e02 <seta20.1>:

	/* enable A20 */
seta20.1:
	inb	$0x64, %al
    7e02:	e4 64                	in     $0x64,%al
	testb	$0x2, %al
    7e04:	a8 02                	test   $0x2,%al
	jnz	seta20.1
    7e06:	75 fa                	jne    7e02 <seta20.1>
	movb	$0xd1, %al
    7e08:	b0 d1                	mov    $0xd1,%al
	outb	%al, $0x64
    7e0a:	e6 64                	out    %al,$0x64

00007e0c <seta20.2>:
seta20.2:
	inb	$0x64, %al
    7e0c:	e4 64                	in     $0x64,%al
	testb	$0x2, %al
    7e0e:	a8 02                	test   $0x2,%al
	jnz	seta20.2
    7e10:	75 fa                	jne    7e0c <seta20.2>
	movb	$0xdf, %al
    7e12:	b0 df                	mov    $0xdf,%al
	outb	%al, $0x60
    7e14:	e6 60                	out    %al,$0x60

00007e16 <set_video_mode.2>:

	/*
	 * print starting message
	 */
set_video_mode.2:
	movw	$STARTUP_MSG, %si
    7e16:	be ab 7e e8 81       	mov    $0x81e87eab,%esi
	call	putstr
    7e1b:	00               	add    %ah,0x31(%esi)

00007e1c <e820>:

	/*
	 * detect the physical memory map
	 */
e820:
	xorl	%ebx, %ebx		# ebx must be 0 when first calling e820
    7e1c:	66 31 db             	xor    %bx,%bx
	movl	$SMAP_SIG, %edx		# edx must be 'SMAP' when calling e820
    7e1f:	66 ba 50 41          	mov    $0x4150,%dx
    7e23:	4d                   	dec    %ebp
    7e24:	53                   	push   %ebx
	movw	$(smap + 4), %di	# set the address of the output buffer
    7e25:	bf 2a 7f         	mov    $0xb9667f2a,%edi

00007e28 <e820.1>:
e820.1:
	movl	$20, %ecx		# set the size of the output buffer
    7e28:	66 b9 14 00          	mov    $0x14,%cx
    7e2c:	00 00                	add    %al,(%eax)
	movl	$0xe820, %eax		# set the BIOS service code
    7e2e:	66 b8 20 e8          	mov    $0xe820,%ax
    7e32:	00 00                	add    %al,(%eax)
	int	$0x15			# call BIOS service e820h
    7e34:	cd 15                	int    $0x15

00007e36 <e820.2>:
e820.2:
	jc	e820.fail		# error during e820h
    7e36:	72 24                	jb     7e5c <e820.fail>
	cmpl	$SMAP_SIG, %eax		# check eax, which should be 'SMAP'
    7e38:	66 3d 50 41          	cmp    $0x4150,%ax
    7e3c:	4d                   	dec    %ebp
    7e3d:	53                   	push   %ebx
	jne	e820.fail
    7e3e:	75 1c                	jne    7e5c <e820.fail>

00007e40 <e820.3>:
e820.3:
	movl	$20, -4(%di)
    7e40:	66 c7 45 fc 14 00    	movw   $0x14,-0x4(%ebp)
    7e46:	00 00                	add    %al,(%eax)
	addw	$24, %di
    7e48:	83 c7 18             	add    $0x18,%edi
	cmpl	$0x0, %ebx		# whether it's the last descriptor
    7e4b:	66 83 fb 00          	cmp    $0x0,%bx
	je	e820.4
    7e4f:	74 02                	je     7e53 <e820.4>
	jmp	e820.1
    7e51:	eb d5                	jmp    7e28 <e820.1>

00007e53 <e820.4>:
e820.4:					# zero the descriptor after the last one
	xorb	%al, %al
    7e53:	30 c0                	xor    %al,%al
	movw	$20, %cx
    7e55:	b9 14 00 f3 aa       	mov    $0xaaf30014,%ecx
	rep	stosb
	jmp	switch_prot
    7e5a:	eb 09                	jmp    7e65 <switch_prot>

00007e5c <e820.fail>:
e820.fail:
	movw	$E820_FAIL_MSG, %si
    7e5c:	be bd 7e e8 3b       	mov    $0x3be87ebd,%esi
	call	putstr
    7e61:	00 eb                	add    %ch,%bl
	jmp	spin16
    7e63:	00                 	add    %dh,%ah

00007e64 <spin16>:

spin16:
	hlt
    7e64:	f4                   	hlt

00007e65 <switch_prot>:

	/*
	 * load the bootstrap GDT
	 */
switch_prot:
	lgdt	gdtdesc
    7e65:	0f 01 16             	lgdtl  (%esi)
    7e68:	20 7f 0f             	and    %bh,0xf(%edi)
	movl	%cr0, %eax
    7e6b:	20 c0                	and    %al,%al
	orl	$CR0_PE_ON, %eax
    7e6d:	66 83 c8 01          	or     $0x1,%ax
	movl	%eax, %cr0
    7e71:	0f 22 c0             	mov    %eax,%cr0
	/*
	 * switch to the protected mode
	 */
	ljmp	$PROT_MODE_CSEG, $protcseg
    7e74:	ea 79 7e 08 00   	ljmp   $0xb866,$0x87e79

00007e79 <protcseg>:

	.code32
protcseg:
	movw	$PROT_MODE_DSEG, %ax
    7e79:	66 b8 10 00          	mov    $0x10,%ax
	movw	%ax, %ds
    7e7d:	8e d8                	mov    %eax,%ds
	movw	%ax, %es
    7e7f:	8e c0                	mov    %eax,%es
	movw	%ax, %fs
    7e81:	8e e0                	mov    %eax,%fs
	movw	%ax, %gs
    7e83:	8e e8                	mov    %eax,%gs
	movw	%ax, %ss
    7e85:	8e d0                	mov    %eax,%ss

	/*
	 * jump to the C part
	 * (dev, lba, smap)
	 */
	pushl	$smap
    7e87:	68 26 7f 00 00       	push   $0x7f26
	pushl	$BOOT0
    7e8c:	68 00 7c 00 00       	push   $0x7c00
	movl	(BOOT0 - 4), %eax
    7e91:	a1 fc 7b 00 00       	mov    0x7bfc,%eax
	pushl	%eax
    7e96:	50                   	push   %eax
	call	boot1main
    7e97:	e8 ad 0f 00 00       	call   8e49 <boot1main>

00007e9c <spin>:

spin:
	hlt
    7e9c:	f4                   	hlt

00007e9d <putstr>:
/*
 * print a string (@ %si) to the screen
 */
	.globl putstr
putstr:
	pusha
    7e9d:	60                   	pusha
	movb	$0xe, %ah
    7e9e:	b4 0e                	mov    $0xe,%ah

00007ea0 <putstr.1>:
putstr.1:
	lodsb
    7ea0:	ac                   	lods   %ds:(%esi),%al
	cmp	$0, %al
    7ea1:	3c 00                	cmp    $0x0,%al
	je	putstr.2
    7ea3:	74 04                	je     7ea9 <putstr.2>
	int	$0x10
    7ea5:	cd 10                	int    $0x10
	jmp	putstr.1
    7ea7:	eb f7                	jmp    7ea0 <putstr.1>

00007ea9 <putstr.2>:
putstr.2:
	popa
    7ea9:	61                   	popa
	ret
    7eaa:	c3                   	ret

00007eab <STARTUP_MSG>:
    7eab:	53                   	push   %ebx
    7eac:	74 61                	je     7f0f <gdt+0x17>
    7eae:	72 74                	jb     7f24 <gdtdesc+0x4>
    7eb0:	20 62 6f             	and    %ah,0x6f(%edx)
    7eb3:	6f                   	outsl  %ds:(%esi),(%dx)
    7eb4:	74 31                	je     7ee7 <NO_BOOTABLE_MSG+0x8>
    7eb6:	20 2e                	and    %ch,(%esi)
    7eb8:	2e 2e 0d 0a 00   	cs cs or $0x7265000a,%eax

00007ebd <E820_FAIL_MSG>:
    7ebd:	65 72 72             	gs jb  7f32 <smap+0xc>
    7ec0:	6f                   	outsl  %ds:(%esi),(%dx)
    7ec1:	72 20                	jb     7ee3 <NO_BOOTABLE_MSG+0x4>
    7ec3:	77 68                	ja     7f2d <smap+0x7>
    7ec5:	65 6e                	outsb  %gs:(%esi),(%dx)
    7ec7:	20 64 65 74          	and    %ah,0x74(%ebp,%eiz,2)
    7ecb:	65 63 74 69 6e       	arpl   %esi,%gs:0x6e(%ecx,%ebp,2)
    7ed0:	67 20 6d 65          	and    %ch,0x65(%di)
    7ed4:	6d                   	insl   (%dx),%es:(%edi)
    7ed5:	6f                   	outsl  %ds:(%esi),(%dx)
    7ed6:	72 79                	jb     7f51 <smap+0x2b>
    7ed8:	20 6d 61             	and    %ch,0x61(%ebp)
    7edb:	70 0d                	jo     7eea <NO_BOOTABLE_MSG+0xb>
    7edd:	0a 00                	or     (%eax),%al

00007edf <NO_BOOTABLE_MSG>:
    7edf:	4e                   	dec    %esi
    7ee0:	6f                   	outsl  %ds:(%esi),(%dx)
    7ee1:	20 62 6f             	and    %ah,0x6f(%edx)
    7ee4:	6f                   	outsl  %ds:(%esi),(%dx)
    7ee5:	74 61                	je     7f48 <smap+0x22>
    7ee7:	62 6c 65 20          	bound  %ebp,0x20(%ebp,%eiz,2)
    7eeb:	70 61                	jo     7f4e <smap+0x28>
    7eed:	72 74                	jb     7f63 <smap+0x3d>
    7eef:	69 74 69 6f 6e 2e 0d 	imul   $0xa0d2e6e,0x6f(%ecx,%ebp,2),%esi
    7ef6:	0a 
    7ef7:	00                 	add    %al,(%eax)

00007ef8 <gdt>:
    7ef8:	00 00                	add    %al,(%eax)
    7efa:	00 00                	add    %al,(%eax)
    7efc:	00 00                	add    %al,(%eax)
    7efe:	00 00                	add    %al,(%eax)
    7f00:	ff                   	(bad)
    7f01:	ff 00                	incl   (%eax)
    7f03:	00 00                	add    %al,(%eax)
    7f05:	9a cf 00 ff ff 00 00 	lcall  $0x0,$0xffff00cf
    7f0c:	00 92 cf 00 ff ff    	add    %dl,-0xff31(%edx)
    7f12:	00 00                	add    %al,(%eax)
    7f14:	00 9e 00 00 ff ff    	add    %bl,-0x10000(%esi)
    7f1a:	00 00                	add    %al,(%eax)
    7f1c:	00 92 00 00      	add    %dl,0x270000(%edx)

00007f20 <gdtdesc>:
    7f20:	27                   	daa
    7f21:	00 f8                	add    %bh,%al
    7f23:	7e 00                	jle    7f25 <gdtdesc+0x5>
    7f25:	00                 	add    %al,(%eax)

00007f26 <smap>:
    7f26:	00 00                	add    %al,(%eax)
    7f28:	00 00                	add    %al,(%eax)
    7f2a:	00 00                	add    %al,(%eax)
    7f2c:	00 00                	add    %al,(%eax)
    7f2e:	00 00                	add    %al,(%eax)
    7f30:	00 00                	add    %al,(%eax)
    7f32:	00 00                	add    %al,(%eax)
    7f34:	00 00                	add    %al,(%eax)
    7f36:	00 00                	add    %al,(%eax)
    7f38:	00 00                	add    %al,(%eax)
    7f3a:	00 00                	add    %al,(%eax)
    7f3c:	00 00                	add    %al,(%eax)
    7f3e:	00 00                	add    %al,(%eax)
    7f40:	00 00                	add    %al,(%eax)
    7f42:	00 00                	add    %al,(%eax)
    7f44:	00 00                	add    %al,(%eax)
    7f46:	00 00                	add    %al,(%eax)
    7f48:	00 00                	add    %al,(%eax)
    7f4a:	00 00                	add    %al,(%eax)
    7f4c:	00 00                	add    %al,(%eax)
    7f4e:	00 00                	add    %al,(%eax)
    7f50:	00 00                	add    %al,(%eax)
    7f52:	00 00                	add    %al,(%eax)
    7f54:	00 00                	add    %al,(%eax)
    7f56:	00 00                	add    %al,(%eax)
    7f58:	00 00                	add    %al,(%eax)
    7f5a:	00 00                	add    %al,(%eax)
    7f5c:	00 00                	add    %al,(%eax)
    7f5e:	00 00                	add    %al,(%eax)
    7f60:	00 00                	add    %al,(%eax)
    7f62:	00 00                	add    %al,(%eax)
    7f64:	00 00                	add    %al,(%eax)
    7f66:	00 00                	add    %al,(%eax)
    7f68:	00 00                	add    %al,(%eax)
    7f6a:	00 00                	add    %al,(%eax)
    7f6c:	00 00                	add    %al,(%eax)
    7f6e:	00 00                	add    %al,(%eax)
    7f70:	00 00                	add    %al,(%eax)
    7f72:	00 00                	add    %al,(%eax)
    7f74:	00 00                	add    %al,(%eax)
    7f76:	00 00                	add    %al,(%eax)
    7f78:	00 00                	add    %al,(%eax)
    7f7a:	00 00                	add    %al,(%eax)
    7f7c:	00 00                	add    %al,(%eax)
    7f7e:	00 00                	add    %al,(%eax)
    7f80:	00 00                	add    %al,(%eax)
    7f82:	00 00                	add    %al,(%eax)
    7f84:	00 00                	add    %al,(%eax)
    7f86:	00 00                	add    %al,(%eax)
    7f88:	00 00                	add    %al,(%eax)
    7f8a:	00 00                	add    %al,(%eax)
    7f8c:	00 00                	add    %al,(%eax)
    7f8e:	00 00                	add    %al,(%eax)
    7f90:	00 00                	add    %al,(%eax)
    7f92:	00 00                	add    %al,(%eax)
    7f94:	00 00                	add    %al,(%eax)
    7f96:	00 00                	add    %al,(%eax)
    7f98:	00 00                	add    %al,(%eax)
    7f9a:	00 00                	add    %al,(%eax)
    7f9c:	00 00                	add    %al,(%eax)
    7f9e:	00 00                	add    %al,(%eax)
    7fa0:	00 00                	add    %al,(%eax)
    7fa2:	00 00                	add    %al,(%eax)
    7fa4:	00 00                	add    %al,(%eax)
    7fa6:	00 00                	add    %al,(%eax)
    7fa8:	00 00                	add    %al,(%eax)
    7faa:	00 00                	add    %al,(%eax)
    7fac:	00 00                	add    %al,(%eax)
    7fae:	00 00                	add    %al,(%eax)
    7fb0:	00 00                	add    %al,(%eax)
    7fb2:	00 00                	add    %al,(%eax)
    7fb4:	00 00                	add    %al,(%eax)
    7fb6:	00 00                	add    %al,(%eax)
    7fb8:	00 00                	add    %al,(%eax)
    7fba:	00 00                	add    %al,(%eax)
    7fbc:	00 00                	add    %al,(%eax)
    7fbe:	00 00                	add    %al,(%eax)
    7fc0:	00 00                	add    %al,(%eax)
    7fc2:	00 00                	add    %al,(%eax)
    7fc4:	00 00                	add    %al,(%eax)
    7fc6:	00 00                	add    %al,(%eax)
    7fc8:	00 00                	add    %al,(%eax)
    7fca:	00 00                	add    %al,(%eax)
    7fcc:	00 00                	add    %al,(%eax)
    7fce:	00 00                	add    %al,(%eax)
    7fd0:	00 00                	add    %al,(%eax)
    7fd2:	00 00                	add    %al,(%eax)
    7fd4:	00 00                	add    %al,(%eax)
    7fd6:	00 00                	add    %al,(%eax)
    7fd8:	00 00                	add    %al,(%eax)
    7fda:	00 00                	add    %al,(%eax)
    7fdc:	00 00                	add    %al,(%eax)
    7fde:	00 00                	add    %al,(%eax)
    7fe0:	00 00                	add    %al,(%eax)
    7fe2:	00 00                	add    %al,(%eax)
    7fe4:	00 00                	add    %al,(%eax)
    7fe6:	00 00                	add    %al,(%eax)
    7fe8:	00 00                	add    %al,(%eax)
    7fea:	00 00                	add    %al,(%eax)
    7fec:	00 00                	add    %al,(%eax)
    7fee:	00 00                	add    %al,(%eax)
    7ff0:	00 00                	add    %al,(%eax)
    7ff2:	00 00                	add    %al,(%eax)
    7ff4:	00 00                	add    %al,(%eax)
    7ff6:	00 00                	add    %al,(%eax)
    7ff8:	00 00                	add    %al,(%eax)
    7ffa:	00 00                	add    %al,(%eax)
    7ffc:	00 00                	add    %al,(%eax)
    7ffe:	00 00                	add    %al,(%eax)
    8000:	00 00                	add    %al,(%eax)
    8002:	00 00                	add    %al,(%eax)
    8004:	00 00                	add    %al,(%eax)
    8006:	00 00                	add    %al,(%eax)
    8008:	00 00                	add    %al,(%eax)
    800a:	00 00                	add    %al,(%eax)
    800c:	00 00                	add    %al,(%eax)
    800e:	00 00                	add    %al,(%eax)
    8010:	00 00                	add    %al,(%eax)
    8012:	00 00                	add    %al,(%eax)
    8014:	00 00                	add    %al,(%eax)
    8016:	00 00                	add    %al,(%eax)
    8018:	00 00                	add    %al,(%eax)
    801a:	00 00                	add    %al,(%eax)
    801c:	00 00                	add    %al,(%eax)
    801e:	00 00                	add    %al,(%eax)
    8020:	00 00                	add    %al,(%eax)
    8022:	00 00                	add    %al,(%eax)
    8024:	00 00                	add    %al,(%eax)
    8026:	00 00                	add    %al,(%eax)
    8028:	00 00                	add    %al,(%eax)
    802a:	00 00                	add    %al,(%eax)
    802c:	00 00                	add    %al,(%eax)
    802e:	00 00                	add    %al,(%eax)
    8030:	00 00                	add    %al,(%eax)
    8032:	00 00                	add    %al,(%eax)
    8034:	00 00                	add    %al,(%eax)
    8036:	00 00                	add    %al,(%eax)
    8038:	00 00                	add    %al,(%eax)
    803a:	00 00                	add    %al,(%eax)
    803c:	00 00                	add    %al,(%eax)
    803e:	00 00                	add    %al,(%eax)
    8040:	00 00                	add    %al,(%eax)
    8042:	00 00                	add    %al,(%eax)
    8044:	00 00                	add    %al,(%eax)
    8046:	00 00                	add    %al,(%eax)
    8048:	00 00                	add    %al,(%eax)
    804a:	00 00                	add    %al,(%eax)
    804c:	00 00                	add    %al,(%eax)
    804e:	00 00                	add    %al,(%eax)
    8050:	00 00                	add    %al,(%eax)
    8052:	00 00                	add    %al,(%eax)
    8054:	00 00                	add    %al,(%eax)
    8056:	00 00                	add    %al,(%eax)
    8058:	00 00                	add    %al,(%eax)
    805a:	00 00                	add    %al,(%eax)
    805c:	00 00                	add    %al,(%eax)
    805e:	00 00                	add    %al,(%eax)
    8060:	00 00                	add    %al,(%eax)
    8062:	00 00                	add    %al,(%eax)
    8064:	00 00                	add    %al,(%eax)
    8066:	00 00                	add    %al,(%eax)
    8068:	00 00                	add    %al,(%eax)
    806a:	00 00                	add    %al,(%eax)
    806c:	00 00                	add    %al,(%eax)
    806e:	00 00                	add    %al,(%eax)
    8070:	00 00                	add    %al,(%eax)
    8072:	00 00                	add    %al,(%eax)
    8074:	00 00                	add    %al,(%eax)
    8076:	00 00                	add    %al,(%eax)
    8078:	00 00                	add    %al,(%eax)
    807a:	00 00                	add    %al,(%eax)
    807c:	00 00                	add    %al,(%eax)
    807e:	00 00                	add    %al,(%eax)
    8080:	00 00                	add    %al,(%eax)
    8082:	00 00                	add    %al,(%eax)
    8084:	00 00                	add    %al,(%eax)
    8086:	00 00                	add    %al,(%eax)
    8088:	00 00                	add    %al,(%eax)
    808a:	00 00                	add    %al,(%eax)
    808c:	00 00                	add    %al,(%eax)
    808e:	00 00                	add    %al,(%eax)
    8090:	00 00                	add    %al,(%eax)
    8092:	00 00                	add    %al,(%eax)
    8094:	00 00                	add    %al,(%eax)
    8096:	00 00                	add    %al,(%eax)
    8098:	00 00                	add    %al,(%eax)
    809a:	00 00                	add    %al,(%eax)
    809c:	00 00                	add    %al,(%eax)
    809e:	00 00                	add    %al,(%eax)
    80a0:	00 00                	add    %al,(%eax)
    80a2:	00 00                	add    %al,(%eax)
    80a4:	00 00                	add    %al,(%eax)
    80a6:	00 00                	add    %al,(%eax)
    80a8:	00 00                	add    %al,(%eax)
    80aa:	00 00                	add    %al,(%eax)
    80ac:	00 00                	add    %al,(%eax)
    80ae:	00 00                	add    %al,(%eax)
    80b0:	00 00                	add    %al,(%eax)
    80b2:	00 00                	add    %al,(%eax)
    80b4:	00 00                	add    %al,(%eax)
    80b6:	00 00                	add    %al,(%eax)
    80b8:	00 00                	add    %al,(%eax)
    80ba:	00 00                	add    %al,(%eax)
    80bc:	00 00                	add    %al,(%eax)
    80be:	00 00                	add    %al,(%eax)
    80c0:	00 00                	add    %al,(%eax)
    80c2:	00 00                	add    %al,(%eax)
    80c4:	00 00                	add    %al,(%eax)
    80c6:	00 00                	add    %al,(%eax)
    80c8:	00 00                	add    %al,(%eax)
    80ca:	00 00                	add    %al,(%eax)
    80cc:	00 00                	add    %al,(%eax)
    80ce:	00 00                	add    %al,(%eax)
    80d0:	00 00                	add    %al,(%eax)
    80d2:	00 00                	add    %al,(%eax)
    80d4:	00 00                	add    %al,(%eax)
    80d6:	00 00                	add    %al,(%eax)
    80d8:	00 00                	add    %al,(%eax)
    80da:	00 00                	add    %al,(%eax)
    80dc:	00 00                	add    %al,(%eax)
    80de:	00 00                	add    %al,(%eax)
    80e0:	00 00                	add    %al,(%eax)
    80e2:	00 00                	add    %al,(%eax)
    80e4:	00 00                	add    %al,(%eax)
    80e6:	00 00                	add    %al,(%eax)
    80e8:	00 00                	add    %al,(%eax)
    80ea:	00 00                	add    %al,(%eax)
    80ec:	00 00                	add    %al,(%eax)
    80ee:	00 00                	add    %al,(%eax)
    80f0:	00 00                	add    %al,(%eax)
    80f2:	00 00                	add    %al,(%eax)
    80f4:	00 00                	add    %al,(%eax)
    80f6:	00 00                	add    %al,(%eax)
    80f8:	00 00                	add    %al,(%eax)
    80fa:	00 00                	add    %al,(%eax)
    80fc:	00 00                	add    %al,(%eax)
    80fe:	00 00                	add    %al,(%eax)
    8100:	00 00                	add    %al,(%eax)
    8102:	00 00                	add    %al,(%eax)
    8104:	00 00                	add    %al,(%eax)
    8106:	00 00                	add    %al,(%eax)
    8108:	00 00                	add    %al,(%eax)
    810a:	00 00                	add    %al,(%eax)
    810c:	00 00                	add    %al,(%eax)
    810e:	00 00                	add    %al,(%eax)
    8110:	00 00                	add    %al,(%eax)
    8112:	00 00                	add    %al,(%eax)
    8114:	00 00                	add    %al,(%eax)
    8116:	00 00                	add    %al,(%eax)
    8118:	00 00                	add    %al,(%eax)
    811a:	00 00                	add    %al,(%eax)
    811c:	00 00                	add    %al,(%eax)
    811e:	00 00                	add    %al,(%eax)
    8120:	00 00                	add    %al,(%eax)
    8122:	00 00                	add    %al,(%eax)
    8124:	00 00                	add    %al,(%eax)
    8126:	00 00                	add    %al,(%eax)
    8128:	00 00                	add    %al,(%eax)
    812a:	00 00                	add    %al,(%eax)
    812c:	00 00                	add    %al,(%eax)
    812e:	00 00                	add    %al,(%eax)
    8130:	00 00                	add    %al,(%eax)
    8132:	00 00                	add    %al,(%eax)
    8134:	00 00                	add    %al,(%eax)
    8136:	00 00                	add    %al,(%eax)
    8138:	00 00                	add    %al,(%eax)
    813a:	00 00                	add    %al,(%eax)
    813c:	00 00                	add    %al,(%eax)
    813e:	00 00                	add    %al,(%eax)
    8140:	00 00                	add    %al,(%eax)
    8142:	00 00                	add    %al,(%eax)
    8144:	00 00                	add    %al,(%eax)
    8146:	00 00                	add    %al,(%eax)
    8148:	00 00                	add    %al,(%eax)
    814a:	00 00                	add    %al,(%eax)
    814c:	00 00                	add    %al,(%eax)
    814e:	00 00                	add    %al,(%eax)
    8150:	00 00                	add    %al,(%eax)
    8152:	00 00                	add    %al,(%eax)
    8154:	00 00                	add    %al,(%eax)
    8156:	00 00                	add    %al,(%eax)
    8158:	00 00                	add    %al,(%eax)
    815a:	00 00                	add    %al,(%eax)
    815c:	00 00                	add    %al,(%eax)
    815e:	00 00                	add    %al,(%eax)
    8160:	00 00                	add    %al,(%eax)
    8162:	00 00                	add    %al,(%eax)
    8164:	00 00                	add    %al,(%eax)
    8166:	00 00                	add    %al,(%eax)
    8168:	00 00                	add    %al,(%eax)
    816a:	00 00                	add    %al,(%eax)
    816c:	00 00                	add    %al,(%eax)
    816e:	00 00                	add    %al,(%eax)
    8170:	00 00                	add    %al,(%eax)
    8172:	00 00                	add    %al,(%eax)
    8174:	00 00                	add    %al,(%eax)
    8176:	00 00                	add    %al,(%eax)
    8178:	00 00                	add    %al,(%eax)
    817a:	00 00                	add    %al,(%eax)
    817c:	00 00                	add    %al,(%eax)
    817e:	00 00                	add    %al,(%eax)
    8180:	00 00                	add    %al,(%eax)
    8182:	00 00                	add    %al,(%eax)
    8184:	00 00                	add    %al,(%eax)
    8186:	00 00                	add    %al,(%eax)
    8188:	00 00                	add    %al,(%eax)
    818a:	00 00                	add    %al,(%eax)
    818c:	00 00                	add    %al,(%eax)
    818e:	00 00                	add    %al,(%eax)
    8190:	00 00                	add    %al,(%eax)
    8192:	00 00                	add    %al,(%eax)
    8194:	00 00                	add    %al,(%eax)
    8196:	00 00                	add    %al,(%eax)
    8198:	00 00                	add    %al,(%eax)
    819a:	00 00                	add    %al,(%eax)
    819c:	00 00                	add    %al,(%eax)
    819e:	00 00                	add    %al,(%eax)
    81a0:	00 00                	add    %al,(%eax)
    81a2:	00 00                	add    %al,(%eax)
    81a4:	00 00                	add    %al,(%eax)
    81a6:	00 00                	add    %al,(%eax)
    81a8:	00 00                	add    %al,(%eax)
    81aa:	00 00                	add    %al,(%eax)
    81ac:	00 00                	add    %al,(%eax)
    81ae:	00 00                	add    %al,(%eax)
    81b0:	00 00                	add    %al,(%eax)
    81b2:	00 00                	add    %al,(%eax)
    81b4:	00 00                	add    %al,(%eax)
    81b6:	00 00                	add    %al,(%eax)
    81b8:	00 00                	add    %al,(%eax)
    81ba:	00 00                	add    %al,(%eax)
    81bc:	00 00                	add    %al,(%eax)
    81be:	00 00                	add    %al,(%eax)
    81c0:	00 00                	add    %al,(%eax)
    81c2:	00 00                	add    %al,(%eax)
    81c4:	00 00                	add    %al,(%eax)
    81c6:	00 00                	add    %al,(%eax)
    81c8:	00 00                	add    %al,(%eax)
    81ca:	00 00                	add    %al,(%eax)
    81cc:	00 00                	add    %al,(%eax)
    81ce:	00 00                	add    %al,(%eax)
    81d0:	00 00                	add    %al,(%eax)
    81d2:	00 00                	add    %al,(%eax)
    81d4:	00 00                	add    %al,(%eax)
    81d6:	00 00                	add    %al,(%eax)
    81d8:	00 00                	add    %al,(%eax)
    81da:	00 00                	add    %al,(%eax)
    81dc:	00 00                	add    %al,(%eax)
    81de:	00 00                	add    %al,(%eax)
    81e0:	00 00                	add    %al,(%eax)
    81e2:	00 00                	add    %al,(%eax)
    81e4:	00 00                	add    %al,(%eax)
    81e6:	00 00                	add    %al,(%eax)
    81e8:	00 00                	add    %al,(%eax)
    81ea:	00 00                	add    %al,(%eax)
    81ec:	00 00                	add    %al,(%eax)
    81ee:	00 00                	add    %al,(%eax)
    81f0:	00 00                	add    %al,(%eax)
    81f2:	00 00                	add    %al,(%eax)
    81f4:	00 00                	add    %al,(%eax)
    81f6:	00 00                	add    %al,(%eax)
    81f8:	00 00                	add    %al,(%eax)
    81fa:	00 00                	add    %al,(%eax)
    81fc:	00 00                	add    %al,(%eax)
    81fe:	00 00                	add    %al,(%eax)
    8200:	00 00                	add    %al,(%eax)
    8202:	00 00                	add    %al,(%eax)
    8204:	00 00                	add    %al,(%eax)
    8206:	00 00                	add    %al,(%eax)
    8208:	00 00                	add    %al,(%eax)
    820a:	00 00                	add    %al,(%eax)
    820c:	00 00                	add    %al,(%eax)
    820e:	00 00                	add    %al,(%eax)
    8210:	00 00                	add    %al,(%eax)
    8212:	00 00                	add    %al,(%eax)
    8214:	00 00                	add    %al,(%eax)
    8216:	00 00                	add    %al,(%eax)
    8218:	00 00                	add    %al,(%eax)
    821a:	00 00                	add    %al,(%eax)
    821c:	00 00                	add    %al,(%eax)
    821e:	00 00                	add    %al,(%eax)
    8220:	00 00                	add    %al,(%eax)
    8222:	00 00                	add    %al,(%eax)
    8224:	00 00                	add    %al,(%eax)
    8226:	00 00                	add    %al,(%eax)
    8228:	00 00                	add    %al,(%eax)
    822a:	00 00                	add    %al,(%eax)
    822c:	00 00                	add    %al,(%eax)
    822e:	00 00                	add    %al,(%eax)
    8230:	00 00                	add    %al,(%eax)
    8232:	00 00                	add    %al,(%eax)
    8234:	00 00                	add    %al,(%eax)
    8236:	00 00                	add    %al,(%eax)
    8238:	00 00                	add    %al,(%eax)
    823a:	00 00                	add    %al,(%eax)
    823c:	00 00                	add    %al,(%eax)
    823e:	00 00                	add    %al,(%eax)
    8240:	00 00                	add    %al,(%eax)
    8242:	00 00                	add    %al,(%eax)
    8244:	00 00                	add    %al,(%eax)
    8246:	00 00                	add    %al,(%eax)
    8248:	00 00                	add    %al,(%eax)
    824a:	00 00                	add    %al,(%eax)
    824c:	00 00                	add    %al,(%eax)
    824e:	00 00                	add    %al,(%eax)
    8250:	00 00                	add    %al,(%eax)
    8252:	00 00                	add    %al,(%eax)
    8254:	00 00                	add    %al,(%eax)
    8256:	00 00                	add    %al,(%eax)
    8258:	00 00                	add    %al,(%eax)
    825a:	00 00                	add    %al,(%eax)
    825c:	00 00                	add    %al,(%eax)
    825e:	00 00                	add    %al,(%eax)
    8260:	00 00                	add    %al,(%eax)
    8262:	00 00                	add    %al,(%eax)
    8264:	00 00                	add    %al,(%eax)
    8266:	00 00                	add    %al,(%eax)
    8268:	00 00                	add    %al,(%eax)
    826a:	00 00                	add    %al,(%eax)
    826c:	00 00                	add    %al,(%eax)
    826e:	00 00                	add    %al,(%eax)
    8270:	00 00                	add    %al,(%eax)
    8272:	00 00                	add    %al,(%eax)
    8274:	00 00                	add    %al,(%eax)
    8276:	00 00                	add    %al,(%eax)
    8278:	00 00                	add    %al,(%eax)
    827a:	00 00                	add    %al,(%eax)
    827c:	00 00                	add    %al,(%eax)
    827e:	00 00                	add    %al,(%eax)
    8280:	00 00                	add    %al,(%eax)
    8282:	00 00                	add    %al,(%eax)
    8284:	00 00                	add    %al,(%eax)
    8286:	00 00                	add    %al,(%eax)
    8288:	00 00                	add    %al,(%eax)
    828a:	00 00                	add    %al,(%eax)
    828c:	00 00                	add    %al,(%eax)
    828e:	00 00                	add    %al,(%eax)
    8290:	00 00                	add    %al,(%eax)
    8292:	00 00                	add    %al,(%eax)
    8294:	00 00                	add    %al,(%eax)
    8296:	00 00                	add    %al,(%eax)
    8298:	00 00                	add    %al,(%eax)
    829a:	00 00                	add    %al,(%eax)
    829c:	00 00                	add    %al,(%eax)
    829e:	00 00                	add    %al,(%eax)
    82a0:	00 00                	add    %al,(%eax)
    82a2:	00 00                	add    %al,(%eax)
    82a4:	00 00                	add    %al,(%eax)
    82a6:	00 00                	add    %al,(%eax)
    82a8:	00 00                	add    %al,(%eax)
    82aa:	00 00                	add    %al,(%eax)
    82ac:	00 00                	add    %al,(%eax)
    82ae:	00 00                	add    %al,(%eax)
    82b0:	00 00                	add    %al,(%eax)
    82b2:	00 00                	add    %al,(%eax)
    82b4:	00 00                	add    %al,(%eax)
    82b6:	00 00                	add    %al,(%eax)
    82b8:	00 00                	add    %al,(%eax)
    82ba:	00 00                	add    %al,(%eax)
    82bc:	00 00                	add    %al,(%eax)
    82be:	00 00                	add    %al,(%eax)
    82c0:	00 00                	add    %al,(%eax)
    82c2:	00 00                	add    %al,(%eax)
    82c4:	00 00                	add    %al,(%eax)
    82c6:	00 00                	add    %al,(%eax)
    82c8:	00 00                	add    %al,(%eax)
    82ca:	00 00                	add    %al,(%eax)
    82cc:	00 00                	add    %al,(%eax)
    82ce:	00 00                	add    %al,(%eax)
    82d0:	00 00                	add    %al,(%eax)
    82d2:	00 00                	add    %al,(%eax)
    82d4:	00 00                	add    %al,(%eax)
    82d6:	00 00                	add    %al,(%eax)
    82d8:	00 00                	add    %al,(%eax)
    82da:	00 00                	add    %al,(%eax)
    82dc:	00 00                	add    %al,(%eax)
    82de:	00 00                	add    %al,(%eax)
    82e0:	00 00                	add    %al,(%eax)
    82e2:	00 00                	add    %al,(%eax)
    82e4:	00 00                	add    %al,(%eax)
    82e6:	00 00                	add    %al,(%eax)
    82e8:	00 00                	add    %al,(%eax)
    82ea:	00 00                	add    %al,(%eax)
    82ec:	00 00                	add    %al,(%eax)
    82ee:	00 00                	add    %al,(%eax)
    82f0:	00 00                	add    %al,(%eax)
    82f2:	00 00                	add    %al,(%eax)
    82f4:	00 00                	add    %al,(%eax)
    82f6:	00 00                	add    %al,(%eax)
    82f8:	00 00                	add    %al,(%eax)
    82fa:	00 00                	add    %al,(%eax)
    82fc:	00 00                	add    %al,(%eax)
    82fe:	00 00                	add    %al,(%eax)
    8300:	00 00                	add    %al,(%eax)
    8302:	00 00                	add    %al,(%eax)
    8304:	00 00                	add    %al,(%eax)
    8306:	00 00                	add    %al,(%eax)
    8308:	00 00                	add    %al,(%eax)
    830a:	00 00                	add    %al,(%eax)
    830c:	00 00                	add    %al,(%eax)
    830e:	00 00                	add    %al,(%eax)
    8310:	00 00                	add    %al,(%eax)
    8312:	00 00                	add    %al,(%eax)
    8314:	00 00                	add    %al,(%eax)
    8316:	00 00                	add    %al,(%eax)
    8318:	00 00                	add    %al,(%eax)
    831a:	00 00                	add    %al,(%eax)
    831c:	00 00                	add    %al,(%eax)
    831e:	00 00                	add    %al,(%eax)
    8320:	00 00                	add    %al,(%eax)
    8322:	00 00                	add    %al,(%eax)
    8324:	00 00                	add    %al,(%eax)
    8326:	00 00                	add    %al,(%eax)
    8328:	00 00                	add    %al,(%eax)
    832a:	00 00                	add    %al,(%eax)
    832c:	00 00                	add    %al,(%eax)
    832e:	00 00                	add    %al,(%eax)
    8330:	00 00                	add    %al,(%eax)
    8332:	00 00                	add    %al,(%eax)
    8334:	00 00                	add    %al,(%eax)
    8336:	00 00                	add    %al,(%eax)
    8338:	00 00                	add    %al,(%eax)
    833a:	00 00                	add    %al,(%eax)
    833c:	00 00                	add    %al,(%eax)
    833e:	00 00                	add    %al,(%eax)
    8340:	00 00                	add    %al,(%eax)
    8342:	00 00                	add    %al,(%eax)
    8344:	00 00                	add    %al,(%eax)
    8346:	00 00                	add    %al,(%eax)
    8348:	00 00                	add    %al,(%eax)
    834a:	00 00                	add    %al,(%eax)
    834c:	00 00                	add    %al,(%eax)
    834e:	00 00                	add    %al,(%eax)
    8350:	00 00                	add    %al,(%eax)
    8352:	00 00                	add    %al,(%eax)
    8354:	00 00                	add    %al,(%eax)
    8356:	00 00                	add    %al,(%eax)
    8358:	00 00                	add    %al,(%eax)
    835a:	00 00                	add    %al,(%eax)
    835c:	00 00                	add    %al,(%eax)
    835e:	00 00                	add    %al,(%eax)
    8360:	00 00                	add    %al,(%eax)
    8362:	00 00                	add    %al,(%eax)
    8364:	00 00                	add    %al,(%eax)
    8366:	00 00                	add    %al,(%eax)
    8368:	00 00                	add    %al,(%eax)
    836a:	00 00                	add    %al,(%eax)
    836c:	00 00                	add    %al,(%eax)
    836e:	00 00                	add    %al,(%eax)
    8370:	00 00                	add    %al,(%eax)
    8372:	00 00                	add    %al,(%eax)
    8374:	00 00                	add    %al,(%eax)
    8376:	00 00                	add    %al,(%eax)
    8378:	00 00                	add    %al,(%eax)
    837a:	00 00                	add    %al,(%eax)
    837c:	00 00                	add    %al,(%eax)
    837e:	00 00                	add    %al,(%eax)
    8380:	00 00                	add    %al,(%eax)
    8382:	00 00                	add    %al,(%eax)
    8384:	00 00                	add    %al,(%eax)
    8386:	00 00                	add    %al,(%eax)
    8388:	00 00                	add    %al,(%eax)
    838a:	00 00                	add    %al,(%eax)
    838c:	00 00                	add    %al,(%eax)
    838e:	00 00                	add    %al,(%eax)
    8390:	00 00                	add    %al,(%eax)
    8392:	00 00                	add    %al,(%eax)
    8394:	00 00                	add    %al,(%eax)
    8396:	00 00                	add    %al,(%eax)
    8398:	00 00                	add    %al,(%eax)
    839a:	00 00                	add    %al,(%eax)
    839c:	00 00                	add    %al,(%eax)
    839e:	00 00                	add    %al,(%eax)
    83a0:	00 00                	add    %al,(%eax)
    83a2:	00 00                	add    %al,(%eax)
    83a4:	00 00                	add    %al,(%eax)
    83a6:	00 00                	add    %al,(%eax)
    83a8:	00 00                	add    %al,(%eax)
    83aa:	00 00                	add    %al,(%eax)
    83ac:	00 00                	add    %al,(%eax)
    83ae:	00 00                	add    %al,(%eax)
    83b0:	00 00                	add    %al,(%eax)
    83b2:	00 00                	add    %al,(%eax)
    83b4:	00 00                	add    %al,(%eax)
    83b6:	00 00                	add    %al,(%eax)
    83b8:	00 00                	add    %al,(%eax)
    83ba:	00 00                	add    %al,(%eax)
    83bc:	00 00                	add    %al,(%eax)
    83be:	00 00                	add    %al,(%eax)
    83c0:	00 00                	add    %al,(%eax)
    83c2:	00 00                	add    %al,(%eax)
    83c4:	00 00                	add    %al,(%eax)
    83c6:	00 00                	add    %al,(%eax)
    83c8:	00 00                	add    %al,(%eax)
    83ca:	00 00                	add    %al,(%eax)
    83cc:	00 00                	add    %al,(%eax)
    83ce:	00 00                	add    %al,(%eax)
    83d0:	00 00                	add    %al,(%eax)
    83d2:	00 00                	add    %al,(%eax)
    83d4:	00 00                	add    %al,(%eax)
    83d6:	00 00                	add    %al,(%eax)
    83d8:	00 00                	add    %al,(%eax)
    83da:	00 00                	add    %al,(%eax)
    83dc:	00 00                	add    %al,(%eax)
    83de:	00 00                	add    %al,(%eax)
    83e0:	00 00                	add    %al,(%eax)
    83e2:	00 00                	add    %al,(%eax)
    83e4:	00 00                	add    %al,(%eax)
    83e6:	00 00                	add    %al,(%eax)
    83e8:	00 00                	add    %al,(%eax)
    83ea:	00 00                	add    %al,(%eax)
    83ec:	00 00                	add    %al,(%eax)
    83ee:	00 00                	add    %al,(%eax)
    83f0:	00 00                	add    %al,(%eax)
    83f2:	00 00                	add    %al,(%eax)
    83f4:	00 00                	add    %al,(%eax)
    83f6:	00 00                	add    %al,(%eax)
    83f8:	00 00                	add    %al,(%eax)
    83fa:	00 00                	add    %al,(%eax)
    83fc:	00 00                	add    %al,(%eax)
    83fe:	00 00                	add    %al,(%eax)
    8400:	00 00                	add    %al,(%eax)
    8402:	00 00                	add    %al,(%eax)
    8404:	00 00                	add    %al,(%eax)
    8406:	00 00                	add    %al,(%eax)
    8408:	00 00                	add    %al,(%eax)
    840a:	00 00                	add    %al,(%eax)
    840c:	00 00                	add    %al,(%eax)
    840e:	00 00                	add    %al,(%eax)
    8410:	00 00                	add    %al,(%eax)
    8412:	00 00                	add    %al,(%eax)
    8414:	00 00                	add    %al,(%eax)
    8416:	00 00                	add    %al,(%eax)
    8418:	00 00                	add    %al,(%eax)
    841a:	00 00                	add    %al,(%eax)
    841c:	00 00                	add    %al,(%eax)
    841e:	00 00                	add    %al,(%eax)
    8420:	00 00                	add    %al,(%eax)
    8422:	00 00                	add    %al,(%eax)
    8424:	00 00                	add    %al,(%eax)
    8426:	00 00                	add    %al,(%eax)
    8428:	00 00                	add    %al,(%eax)
    842a:	00 00                	add    %al,(%eax)
    842c:	00 00                	add    %al,(%eax)
    842e:	00 00                	add    %al,(%eax)
    8430:	00 00                	add    %al,(%eax)
    8432:	00 00                	add    %al,(%eax)
    8434:	00 00                	add    %al,(%eax)
    8436:	00 00                	add    %al,(%eax)
    8438:	00 00                	add    %al,(%eax)
    843a:	00 00                	add    %al,(%eax)
    843c:	00 00                	add    %al,(%eax)
    843e:	00 00                	add    %al,(%eax)
    8440:	00 00                	add    %al,(%eax)
    8442:	00 00                	add    %al,(%eax)
    8444:	00 00                	add    %al,(%eax)
    8446:	00 00                	add    %al,(%eax)
    8448:	00 00                	add    %al,(%eax)
    844a:	00 00                	add    %al,(%eax)
    844c:	00 00                	add    %al,(%eax)
    844e:	00 00                	add    %al,(%eax)
    8450:	00 00                	add    %al,(%eax)
    8452:	00 00                	add    %al,(%eax)
    8454:	00 00                	add    %al,(%eax)
    8456:	00 00                	add    %al,(%eax)
    8458:	00 00                	add    %al,(%eax)
    845a:	00 00                	add    %al,(%eax)
    845c:	00 00                	add    %al,(%eax)
    845e:	00 00                	add    %al,(%eax)
    8460:	00 00                	add    %al,(%eax)
    8462:	00 00                	add    %al,(%eax)
    8464:	00 00                	add    %al,(%eax)
    8466:	00 00                	add    %al,(%eax)
    8468:	00 00                	add    %al,(%eax)
    846a:	00 00                	add    %al,(%eax)
    846c:	00 00                	add    %al,(%eax)
    846e:	00 00                	add    %al,(%eax)
    8470:	00 00                	add    %al,(%eax)
    8472:	00 00                	add    %al,(%eax)
    8474:	00 00                	add    %al,(%eax)
    8476:	00 00                	add    %al,(%eax)
    8478:	00 00                	add    %al,(%eax)
    847a:	00 00                	add    %al,(%eax)
    847c:	00 00                	add    %al,(%eax)
    847e:	00 00                	add    %al,(%eax)
    8480:	00 00                	add    %al,(%eax)
    8482:	00 00                	add    %al,(%eax)
    8484:	00 00                	add    %al,(%eax)
    8486:	00 00                	add    %al,(%eax)
    8488:	00 00                	add    %al,(%eax)
    848a:	00 00                	add    %al,(%eax)
    848c:	00 00                	add    %al,(%eax)
    848e:	00 00                	add    %al,(%eax)
    8490:	00 00                	add    %al,(%eax)
    8492:	00 00                	add    %al,(%eax)
    8494:	00 00                	add    %al,(%eax)
    8496:	00 00                	add    %al,(%eax)
    8498:	00 00                	add    %al,(%eax)
    849a:	00 00                	add    %al,(%eax)
    849c:	00 00                	add    %al,(%eax)
    849e:	00 00                	add    %al,(%eax)
    84a0:	00 00                	add    %al,(%eax)
    84a2:	00 00                	add    %al,(%eax)
    84a4:	00 00                	add    %al,(%eax)
    84a6:	00 00                	add    %al,(%eax)
    84a8:	00 00                	add    %al,(%eax)
    84aa:	00 00                	add    %al,(%eax)
    84ac:	00 00                	add    %al,(%eax)
    84ae:	00 00                	add    %al,(%eax)
    84b0:	00 00                	add    %al,(%eax)
    84b2:	00 00                	add    %al,(%eax)
    84b4:	00 00                	add    %al,(%eax)
    84b6:	00 00                	add    %al,(%eax)
    84b8:	00 00                	add    %al,(%eax)
    84ba:	00 00                	add    %al,(%eax)
    84bc:	00 00                	add    %al,(%eax)
    84be:	00 00                	add    %al,(%eax)
    84c0:	00 00                	add    %al,(%eax)
    84c2:	00 00                	add    %al,(%eax)
    84c4:	00 00                	add    %al,(%eax)
    84c6:	00 00                	add    %al,(%eax)
    84c8:	00 00                	add    %al,(%eax)
    84ca:	00 00                	add    %al,(%eax)
    84cc:	00 00                	add    %al,(%eax)
    84ce:	00 00                	add    %al,(%eax)
    84d0:	00 00                	add    %al,(%eax)
    84d2:	00 00                	add    %al,(%eax)
    84d4:	00 00                	add    %al,(%eax)
    84d6:	00 00                	add    %al,(%eax)
    84d8:	00 00                	add    %al,(%eax)
    84da:	00 00                	add    %al,(%eax)
    84dc:	00 00                	add    %al,(%eax)
    84de:	00 00                	add    %al,(%eax)
    84e0:	00 00                	add    %al,(%eax)
    84e2:	00 00                	add    %al,(%eax)
    84e4:	00 00                	add    %al,(%eax)
    84e6:	00 00                	add    %al,(%eax)
    84e8:	00 00                	add    %al,(%eax)
    84ea:	00 00                	add    %al,(%eax)
    84ec:	00 00                	add    %al,(%eax)
    84ee:	00 00                	add    %al,(%eax)
    84f0:	00 00                	add    %al,(%eax)
    84f2:	00 00                	add    %al,(%eax)
    84f4:	00 00                	add    %al,(%eax)
    84f6:	00 00                	add    %al,(%eax)
    84f8:	00 00                	add    %al,(%eax)
    84fa:	00 00                	add    %al,(%eax)
    84fc:	00 00                	add    %al,(%eax)
    84fe:	00 00                	add    %al,(%eax)
    8500:	00 00                	add    %al,(%eax)
    8502:	00 00                	add    %al,(%eax)
    8504:	00 00                	add    %al,(%eax)
    8506:	00 00                	add    %al,(%eax)
    8508:	00 00                	add    %al,(%eax)
    850a:	00 00                	add    %al,(%eax)
    850c:	00 00                	add    %al,(%eax)
    850e:	00 00                	add    %al,(%eax)
    8510:	00 00                	add    %al,(%eax)
    8512:	00 00                	add    %al,(%eax)
    8514:	00 00                	add    %al,(%eax)
    8516:	00 00                	add    %al,(%eax)
    8518:	00 00                	add    %al,(%eax)
    851a:	00 00                	add    %al,(%eax)
    851c:	00 00                	add    %al,(%eax)
    851e:	00 00                	add    %al,(%eax)
    8520:	00 00                	add    %al,(%eax)
    8522:	00 00                	add    %al,(%eax)
    8524:	00 00                	add    %al,(%eax)
    8526:	00 00                	add    %al,(%eax)
    8528:	00 00                	add    %al,(%eax)
    852a:	00 00                	add    %al,(%eax)
    852c:	00 00                	add    %al,(%eax)
    852e:	00 00                	add    %al,(%eax)
    8530:	00 00                	add    %al,(%eax)
    8532:	00 00                	add    %al,(%eax)
    8534:	00 00                	add    %al,(%eax)
    8536:	00 00                	add    %al,(%eax)
    8538:	00 00                	add    %al,(%eax)
    853a:	00 00                	add    %al,(%eax)
    853c:	00 00                	add    %al,(%eax)
    853e:	00 00                	add    %al,(%eax)
    8540:	00 00                	add    %al,(%eax)
    8542:	00 00                	add    %al,(%eax)
    8544:	00 00                	add    %al,(%eax)
    8546:	00 00                	add    %al,(%eax)
    8548:	00 00                	add    %al,(%eax)
    854a:	00 00                	add    %al,(%eax)
    854c:	00 00                	add    %al,(%eax)
    854e:	00 00                	add    %al,(%eax)
    8550:	00 00                	add    %al,(%eax)
    8552:	00 00                	add    %al,(%eax)
    8554:	00 00                	add    %al,(%eax)
    8556:	00 00                	add    %al,(%eax)
    8558:	00 00                	add    %al,(%eax)
    855a:	00 00                	add    %al,(%eax)
    855c:	00 00                	add    %al,(%eax)
    855e:	00 00                	add    %al,(%eax)
    8560:	00 00                	add    %al,(%eax)
    8562:	00 00                	add    %al,(%eax)
    8564:	00 00                	add    %al,(%eax)
    8566:	00 00                	add    %al,(%eax)
    8568:	00 00                	add    %al,(%eax)
    856a:	00 00                	add    %al,(%eax)
    856c:	00 00                	add    %al,(%eax)
    856e:	00 00                	add    %al,(%eax)
    8570:	00 00                	add    %al,(%eax)
    8572:	00 00                	add    %al,(%eax)
    8574:	00 00                	add    %al,(%eax)
    8576:	00 00                	add    %al,(%eax)
    8578:	00 00                	add    %al,(%eax)
    857a:	00 00                	add    %al,(%eax)
    857c:	00 00                	add    %al,(%eax)
    857e:	00 00                	add    %al,(%eax)
    8580:	00 00                	add    %al,(%eax)
    8582:	00 00                	add    %al,(%eax)
    8584:	00 00                	add    %al,(%eax)
    8586:	00 00                	add    %al,(%eax)
    8588:	00 00                	add    %al,(%eax)
    858a:	00 00                	add    %al,(%eax)
    858c:	00 00                	add    %al,(%eax)
    858e:	00 00                	add    %al,(%eax)
    8590:	00 00                	add    %al,(%eax)
    8592:	00 00                	add    %al,(%eax)
    8594:	00 00                	add    %al,(%eax)
    8596:	00 00                	add    %al,(%eax)
    8598:	00 00                	add    %al,(%eax)
    859a:	00 00                	add    %al,(%eax)
    859c:	00 00                	add    %al,(%eax)
    859e:	00 00                	add    %al,(%eax)
    85a0:	00 00                	add    %al,(%eax)
    85a2:	00 00                	add    %al,(%eax)
    85a4:	00 00                	add    %al,(%eax)
    85a6:	00 00                	add    %al,(%eax)
    85a8:	00 00                	add    %al,(%eax)
    85aa:	00 00                	add    %al,(%eax)
    85ac:	00 00                	add    %al,(%eax)
    85ae:	00 00                	add    %al,(%eax)
    85b0:	00 00                	add    %al,(%eax)
    85b2:	00 00                	add    %al,(%eax)
    85b4:	00 00                	add    %al,(%eax)
    85b6:	00 00                	add    %al,(%eax)
    85b8:	00 00                	add    %al,(%eax)
    85ba:	00 00                	add    %al,(%eax)
    85bc:	00 00                	add    %al,(%eax)
    85be:	00 00                	add    %al,(%eax)
    85c0:	00 00                	add    %al,(%eax)
    85c2:	00 00                	add    %al,(%eax)
    85c4:	00 00                	add    %al,(%eax)
    85c6:	00 00                	add    %al,(%eax)
    85c8:	00 00                	add    %al,(%eax)
    85ca:	00 00                	add    %al,(%eax)
    85cc:	00 00                	add    %al,(%eax)
    85ce:	00 00                	add    %al,(%eax)
    85d0:	00 00                	add    %al,(%eax)
    85d2:	00 00                	add    %al,(%eax)
    85d4:	00 00                	add    %al,(%eax)
    85d6:	00 00                	add    %al,(%eax)
    85d8:	00 00                	add    %al,(%eax)
    85da:	00 00                	add    %al,(%eax)
    85dc:	00 00                	add    %al,(%eax)
    85de:	00 00                	add    %al,(%eax)
    85e0:	00 00                	add    %al,(%eax)
    85e2:	00 00                	add    %al,(%eax)
    85e4:	00 00                	add    %al,(%eax)
    85e6:	00 00                	add    %al,(%eax)
    85e8:	00 00                	add    %al,(%eax)
    85ea:	00 00                	add    %al,(%eax)
    85ec:	00 00                	add    %al,(%eax)
    85ee:	00 00                	add    %al,(%eax)
    85f0:	00 00                	add    %al,(%eax)
    85f2:	00 00                	add    %al,(%eax)
    85f4:	00 00                	add    %al,(%eax)
    85f6:	00 00                	add    %al,(%eax)
    85f8:	00 00                	add    %al,(%eax)
    85fa:	00 00                	add    %al,(%eax)
    85fc:	00 00                	add    %al,(%eax)
    85fe:	00 00                	add    %al,(%eax)
    8600:	00 00                	add    %al,(%eax)
    8602:	00 00                	add    %al,(%eax)
    8604:	00 00                	add    %al,(%eax)
    8606:	00 00                	add    %al,(%eax)
    8608:	00 00                	add    %al,(%eax)
    860a:	00 00                	add    %al,(%eax)
    860c:	00 00                	add    %al,(%eax)
    860e:	00 00                	add    %al,(%eax)
    8610:	00 00                	add    %al,(%eax)
    8612:	00 00                	add    %al,(%eax)
    8614:	00 00                	add    %al,(%eax)
    8616:	00 00                	add    %al,(%eax)
    8618:	00 00                	add    %al,(%eax)
    861a:	00 00                	add    %al,(%eax)
    861c:	00 00                	add    %al,(%eax)
    861e:	00 00                	add    %al,(%eax)
    8620:	00 00                	add    %al,(%eax)
    8622:	00 00                	add    %al,(%eax)
    8624:	00 00                	add    %al,(%eax)
    8626:	00 00                	add    %al,(%eax)
    8628:	00 00                	add    %al,(%eax)
    862a:	00 00                	add    %al,(%eax)
    862c:	00 00                	add    %al,(%eax)
    862e:	00 00                	add    %al,(%eax)
    8630:	00 00                	add    %al,(%eax)
    8632:	00 00                	add    %al,(%eax)
    8634:	00 00                	add    %al,(%eax)
    8636:	00 00                	add    %al,(%eax)
    8638:	00 00                	add    %al,(%eax)
    863a:	00 00                	add    %al,(%eax)
    863c:	00 00                	add    %al,(%eax)
    863e:	00 00                	add    %al,(%eax)
    8640:	00 00                	add    %al,(%eax)
    8642:	00 00                	add    %al,(%eax)
    8644:	00 00                	add    %al,(%eax)
    8646:	00 00                	add    %al,(%eax)
    8648:	00 00                	add    %al,(%eax)
    864a:	00 00                	add    %al,(%eax)
    864c:	00 00                	add    %al,(%eax)
    864e:	00 00                	add    %al,(%eax)
    8650:	00 00                	add    %al,(%eax)
    8652:	00 00                	add    %al,(%eax)
    8654:	00 00                	add    %al,(%eax)
    8656:	00 00                	add    %al,(%eax)
    8658:	00 00                	add    %al,(%eax)
    865a:	00 00                	add    %al,(%eax)
    865c:	00 00                	add    %al,(%eax)
    865e:	00 00                	add    %al,(%eax)
    8660:	00 00                	add    %al,(%eax)
    8662:	00 00                	add    %al,(%eax)
    8664:	00 00                	add    %al,(%eax)
    8666:	00 00                	add    %al,(%eax)
    8668:	00 00                	add    %al,(%eax)
    866a:	00 00                	add    %al,(%eax)
    866c:	00 00                	add    %al,(%eax)
    866e:	00 00                	add    %al,(%eax)
    8670:	00 00                	add    %al,(%eax)
    8672:	00 00                	add    %al,(%eax)
    8674:	00 00                	add    %al,(%eax)
    8676:	00 00                	add    %al,(%eax)
    8678:	00 00                	add    %al,(%eax)
    867a:	00 00                	add    %al,(%eax)
    867c:	00 00                	add    %al,(%eax)
    867e:	00 00                	add    %al,(%eax)
    8680:	00 00                	add    %al,(%eax)
    8682:	00 00                	add    %al,(%eax)
    8684:	00 00                	add    %al,(%eax)
    8686:	00 00                	add    %al,(%eax)
    8688:	00 00                	add    %al,(%eax)
    868a:	00 00                	add    %al,(%eax)
    868c:	00 00                	add    %al,(%eax)
    868e:	00 00                	add    %al,(%eax)
    8690:	00 00                	add    %al,(%eax)
    8692:	00 00                	add    %al,(%eax)
    8694:	00 00                	add    %al,(%eax)
    8696:	00 00                	add    %al,(%eax)
    8698:	00 00                	add    %al,(%eax)
    869a:	00 00                	add    %al,(%eax)
    869c:	00 00                	add    %al,(%eax)
    869e:	00 00                	add    %al,(%eax)
    86a0:	00 00                	add    %al,(%eax)
    86a2:	00 00                	add    %al,(%eax)
    86a4:	00 00                	add    %al,(%eax)
    86a6:	00 00                	add    %al,(%eax)
    86a8:	00 00                	add    %al,(%eax)
    86aa:	00 00                	add    %al,(%eax)
    86ac:	00 00                	add    %al,(%eax)
    86ae:	00 00                	add    %al,(%eax)
    86b0:	00 00                	add    %al,(%eax)
    86b2:	00 00                	add    %al,(%eax)
    86b4:	00 00                	add    %al,(%eax)
    86b6:	00 00                	add    %al,(%eax)
    86b8:	00 00                	add    %al,(%eax)
    86ba:	00 00                	add    %al,(%eax)
    86bc:	00 00                	add    %al,(%eax)
    86be:	00 00                	add    %al,(%eax)
    86c0:	00 00                	add    %al,(%eax)
    86c2:	00 00                	add    %al,(%eax)
    86c4:	00 00                	add    %al,(%eax)
    86c6:	00 00                	add    %al,(%eax)
    86c8:	00 00                	add    %al,(%eax)
    86ca:	00 00                	add    %al,(%eax)
    86cc:	00 00                	add    %al,(%eax)
    86ce:	00 00                	add    %al,(%eax)
    86d0:	00 00                	add    %al,(%eax)
    86d2:	00 00                	add    %al,(%eax)
    86d4:	00 00                	add    %al,(%eax)
    86d6:	00 00                	add    %al,(%eax)
    86d8:	00 00                	add    %al,(%eax)
    86da:	00 00                	add    %al,(%eax)
    86dc:	00 00                	add    %al,(%eax)
    86de:	00 00                	add    %al,(%eax)
    86e0:	00 00                	add    %al,(%eax)
    86e2:	00 00                	add    %al,(%eax)
    86e4:	00 00                	add    %al,(%eax)
    86e6:	00 00                	add    %al,(%eax)
    86e8:	00 00                	add    %al,(%eax)
    86ea:	00 00                	add    %al,(%eax)
    86ec:	00 00                	add    %al,(%eax)
    86ee:	00 00                	add    %al,(%eax)
    86f0:	00 00                	add    %al,(%eax)
    86f2:	00 00                	add    %al,(%eax)
    86f4:	00 00                	add    %al,(%eax)
    86f6:	00 00                	add    %al,(%eax)
    86f8:	00 00                	add    %al,(%eax)
    86fa:	00 00                	add    %al,(%eax)
    86fc:	00 00                	add    %al,(%eax)
    86fe:	00 00                	add    %al,(%eax)
    8700:	00 00                	add    %al,(%eax)
    8702:	00 00                	add    %al,(%eax)
    8704:	00 00                	add    %al,(%eax)
    8706:	00 00                	add    %al,(%eax)
    8708:	00 00                	add    %al,(%eax)
    870a:	00 00                	add    %al,(%eax)
    870c:	00 00                	add    %al,(%eax)
    870e:	00 00                	add    %al,(%eax)
    8710:	00 00                	add    %al,(%eax)
    8712:	00 00                	add    %al,(%eax)
    8714:	00 00                	add    %al,(%eax)
    8716:	00 00                	add    %al,(%eax)
    8718:	00 00                	add    %al,(%eax)
    871a:	00 00                	add    %al,(%eax)
    871c:	00 00                	add    %al,(%eax)
    871e:	00 00                	add    %al,(%eax)
    8720:	00 00                	add    %al,(%eax)
    8722:	00 00                	add    %al,(%eax)
    8724:	00 00                	add    %al,(%eax)
    8726:	00 00                	add    %al,(%eax)
    8728:	00 00                	add    %al,(%eax)
    872a:	00 00                	add    %al,(%eax)
    872c:	00 00                	add    %al,(%eax)
    872e:	00 00                	add    %al,(%eax)
    8730:	00 00                	add    %al,(%eax)
    8732:	00 00                	add    %al,(%eax)
    8734:	00 00                	add    %al,(%eax)
    8736:	00 00                	add    %al,(%eax)
    8738:	00 00                	add    %al,(%eax)
    873a:	00 00                	add    %al,(%eax)
    873c:	00 00                	add    %al,(%eax)
    873e:	00 00                	add    %al,(%eax)
    8740:	00 00                	add    %al,(%eax)
    8742:	00 00                	add    %al,(%eax)
    8744:	00 00                	add    %al,(%eax)
    8746:	00 00                	add    %al,(%eax)
    8748:	00 00                	add    %al,(%eax)
    874a:	00 00                	add    %al,(%eax)
    874c:	00 00                	add    %al,(%eax)
    874e:	00 00                	add    %al,(%eax)
    8750:	00 00                	add    %al,(%eax)
    8752:	00 00                	add    %al,(%eax)
    8754:	00 00                	add    %al,(%eax)
    8756:	00 00                	add    %al,(%eax)
    8758:	00 00                	add    %al,(%eax)
    875a:	00 00                	add    %al,(%eax)
    875c:	00 00                	add    %al,(%eax)
    875e:	00 00                	add    %al,(%eax)
    8760:	00 00                	add    %al,(%eax)
    8762:	00 00                	add    %al,(%eax)
    8764:	00 00                	add    %al,(%eax)
    8766:	00 00                	add    %al,(%eax)
    8768:	00 00                	add    %al,(%eax)
    876a:	00 00                	add    %al,(%eax)
    876c:	00 00                	add    %al,(%eax)
    876e:	00 00                	add    %al,(%eax)
    8770:	00 00                	add    %al,(%eax)
    8772:	00 00                	add    %al,(%eax)
    8774:	00 00                	add    %al,(%eax)
    8776:	00 00                	add    %al,(%eax)
    8778:	00 00                	add    %al,(%eax)
    877a:	00 00                	add    %al,(%eax)
    877c:	00 00                	add    %al,(%eax)
    877e:	00 00                	add    %al,(%eax)
    8780:	00 00                	add    %al,(%eax)
    8782:	00 00                	add    %al,(%eax)
    8784:	00 00                	add    %al,(%eax)
    8786:	00 00                	add    %al,(%eax)
    8788:	00 00                	add    %al,(%eax)
    878a:	00 00                	add    %al,(%eax)
    878c:	00 00                	add    %al,(%eax)
    878e:	00 00                	add    %al,(%eax)
    8790:	00 00                	add    %al,(%eax)
    8792:	00 00                	add    %al,(%eax)
    8794:	00 00                	add    %al,(%eax)
    8796:	00 00                	add    %al,(%eax)
    8798:	00 00                	add    %al,(%eax)
    879a:	00 00                	add    %al,(%eax)
    879c:	00 00                	add    %al,(%eax)
    879e:	00 00                	add    %al,(%eax)
    87a0:	00 00                	add    %al,(%eax)
    87a2:	00 00                	add    %al,(%eax)
    87a4:	00 00                	add    %al,(%eax)
    87a6:	00 00                	add    %al,(%eax)
    87a8:	00 00                	add    %al,(%eax)
    87aa:	00 00                	add    %al,(%eax)
    87ac:	00 00                	add    %al,(%eax)
    87ae:	00 00                	add    %al,(%eax)
    87b0:	00 00                	add    %al,(%eax)
    87b2:	00 00                	add    %al,(%eax)
    87b4:	00 00                	add    %al,(%eax)
    87b6:	00 00                	add    %al,(%eax)
    87b8:	00 00                	add    %al,(%eax)
    87ba:	00 00                	add    %al,(%eax)
    87bc:	00 00                	add    %al,(%eax)
    87be:	00 00                	add    %al,(%eax)
    87c0:	00 00                	add    %al,(%eax)
    87c2:	00 00                	add    %al,(%eax)
    87c4:	00 00                	add    %al,(%eax)
    87c6:	00 00                	add    %al,(%eax)
    87c8:	00 00                	add    %al,(%eax)
    87ca:	00 00                	add    %al,(%eax)
    87cc:	00 00                	add    %al,(%eax)
    87ce:	00 00                	add    %al,(%eax)
    87d0:	00 00                	add    %al,(%eax)
    87d2:	00 00                	add    %al,(%eax)
    87d4:	00 00                	add    %al,(%eax)
    87d6:	00 00                	add    %al,(%eax)
    87d8:	00 00                	add    %al,(%eax)
    87da:	00 00                	add    %al,(%eax)
    87dc:	00 00                	add    %al,(%eax)
    87de:	00 00                	add    %al,(%eax)
    87e0:	00 00                	add    %al,(%eax)
    87e2:	00 00                	add    %al,(%eax)
    87e4:	00 00                	add    %al,(%eax)
    87e6:	00 00                	add    %al,(%eax)
    87e8:	00 00                	add    %al,(%eax)
    87ea:	00 00                	add    %al,(%eax)
    87ec:	00 00                	add    %al,(%eax)
    87ee:	00 00                	add    %al,(%eax)
    87f0:	00 00                	add    %al,(%eax)
    87f2:	00 00                	add    %al,(%eax)
    87f4:	00 00                	add    %al,(%eax)
    87f6:	00 00                	add    %al,(%eax)
    87f8:	00 00                	add    %al,(%eax)
    87fa:	00 00                	add    %al,(%eax)
    87fc:	00 00                	add    %al,(%eax)
    87fe:	00 00                	add    %al,(%eax)
    8800:	00 00                	add    %al,(%eax)
    8802:	00 00                	add    %al,(%eax)
    8804:	00 00                	add    %al,(%eax)
    8806:	00 00                	add    %al,(%eax)
    8808:	00 00                	add    %al,(%eax)
    880a:	00 00                	add    %al,(%eax)
    880c:	00 00                	add    %al,(%eax)
    880e:	00 00                	add    %al,(%eax)
    8810:	00 00                	add    %al,(%eax)
    8812:	00 00                	add    %al,(%eax)
    8814:	00 00                	add    %al,(%eax)
    8816:	00 00                	add    %al,(%eax)
    8818:	00 00                	add    %al,(%eax)
    881a:	00 00                	add    %al,(%eax)
    881c:	00 00                	add    %al,(%eax)
    881e:	00 00                	add    %al,(%eax)
    8820:	00 00                	add    %al,(%eax)
    8822:	00 00                	add    %al,(%eax)
    8824:	00 00                	add    %al,(%eax)
    8826:	00 00                	add    %al,(%eax)
    8828:	00 00                	add    %al,(%eax)
    882a:	00 00                	add    %al,(%eax)
    882c:	00 00                	add    %al,(%eax)
    882e:	00 00                	add    %al,(%eax)
    8830:	00 00                	add    %al,(%eax)
    8832:	00 00                	add    %al,(%eax)
    8834:	00 00                	add    %al,(%eax)
    8836:	00 00                	add    %al,(%eax)
    8838:	00 00                	add    %al,(%eax)
    883a:	00 00                	add    %al,(%eax)
    883c:	00 00                	add    %al,(%eax)
    883e:	00 00                	add    %al,(%eax)
    8840:	00 00                	add    %al,(%eax)
    8842:	00 00                	add    %al,(%eax)
    8844:	00 00                	add    %al,(%eax)
    8846:	00 00                	add    %al,(%eax)
    8848:	00 00                	add    %al,(%eax)
    884a:	00 00                	add    %al,(%eax)
    884c:	00 00                	add    %al,(%eax)
    884e:	00 00                	add    %al,(%eax)
    8850:	00 00                	add    %al,(%eax)
    8852:	00 00                	add    %al,(%eax)
    8854:	00 00                	add    %al,(%eax)
    8856:	00 00                	add    %al,(%eax)
    8858:	00 00                	add    %al,(%eax)
    885a:	00 00                	add    %al,(%eax)
    885c:	00 00                	add    %al,(%eax)
    885e:	00 00                	add    %al,(%eax)
    8860:	00 00                	add    %al,(%eax)
    8862:	00 00                	add    %al,(%eax)
    8864:	00 00                	add    %al,(%eax)
    8866:	00 00                	add    %al,(%eax)
    8868:	00 00                	add    %al,(%eax)
    886a:	00 00                	add    %al,(%eax)
    886c:	00 00                	add    %al,(%eax)
    886e:	00 00                	add    %al,(%eax)
    8870:	00 00                	add    %al,(%eax)
    8872:	00 00                	add    %al,(%eax)
    8874:	00 00                	add    %al,(%eax)
    8876:	00 00                	add    %al,(%eax)
    8878:	00 00                	add    %al,(%eax)
    887a:	00 00                	add    %al,(%eax)
    887c:	00 00                	add    %al,(%eax)
    887e:	00 00                	add    %al,(%eax)
    8880:	00 00                	add    %al,(%eax)
    8882:	00 00                	add    %al,(%eax)
    8884:	00 00                	add    %al,(%eax)
    8886:	00 00                	add    %al,(%eax)
    8888:	00 00                	add    %al,(%eax)
    888a:	00 00                	add    %al,(%eax)
    888c:	00 00                	add    %al,(%eax)
    888e:	00 00                	add    %al,(%eax)
    8890:	00 00                	add    %al,(%eax)
    8892:	00 00                	add    %al,(%eax)
    8894:	00 00                	add    %al,(%eax)
    8896:	00 00                	add    %al,(%eax)
    8898:	00 00                	add    %al,(%eax)
    889a:	00 00                	add    %al,(%eax)
    889c:	00 00                	add    %al,(%eax)
    889e:	00 00                	add    %al,(%eax)
    88a0:	00 00                	add    %al,(%eax)
    88a2:	00 00                	add    %al,(%eax)
    88a4:	00 00                	add    %al,(%eax)
    88a6:	00 00                	add    %al,(%eax)
    88a8:	00 00                	add    %al,(%eax)
    88aa:	00 00                	add    %al,(%eax)
    88ac:	00 00                	add    %al,(%eax)
    88ae:	00 00                	add    %al,(%eax)
    88b0:	00 00                	add    %al,(%eax)
    88b2:	00 00                	add    %al,(%eax)
    88b4:	00 00                	add    %al,(%eax)
    88b6:	00 00                	add    %al,(%eax)
    88b8:	00 00                	add    %al,(%eax)
    88ba:	00 00                	add    %al,(%eax)
    88bc:	00 00                	add    %al,(%eax)
    88be:	00 00                	add    %al,(%eax)
    88c0:	00 00                	add    %al,(%eax)
    88c2:	00 00                	add    %al,(%eax)
    88c4:	00 00                	add    %al,(%eax)
    88c6:	00 00                	add    %al,(%eax)
    88c8:	00 00                	add    %al,(%eax)
    88ca:	00 00                	add    %al,(%eax)
    88cc:	00 00                	add    %al,(%eax)
    88ce:	00 00                	add    %al,(%eax)
    88d0:	00 00                	add    %al,(%eax)
    88d2:	00 00                	add    %al,(%eax)
    88d4:	00 00                	add    %al,(%eax)
    88d6:	00 00                	add    %al,(%eax)
    88d8:	00 00                	add    %al,(%eax)
    88da:	00 00                	add    %al,(%eax)
    88dc:	00 00                	add    %al,(%eax)
    88de:	00 00                	add    %al,(%eax)
    88e0:	00 00                	add    %al,(%eax)
    88e2:	00 00                	add    %al,(%eax)
    88e4:	00 00                	add    %al,(%eax)
    88e6:	00 00                	add    %al,(%eax)
    88e8:	00 00                	add    %al,(%eax)
    88ea:	00 00                	add    %al,(%eax)
    88ec:	00 00                	add    %al,(%eax)
    88ee:	00 00                	add    %al,(%eax)
    88f0:	00 00                	add    %al,(%eax)
    88f2:	00 00                	add    %al,(%eax)
    88f4:	00 00                	add    %al,(%eax)
    88f6:	00 00                	add    %al,(%eax)
    88f8:	00 00                	add    %al,(%eax)
    88fa:	00 00                	add    %al,(%eax)
    88fc:	00 00                	add    %al,(%eax)
    88fe:	00 00                	add    %al,(%eax)
    8900:	00 00                	add    %al,(%eax)
    8902:	00 00                	add    %al,(%eax)
    8904:	00 00                	add    %al,(%eax)
    8906:	00 00                	add    %al,(%eax)
    8908:	00 00                	add    %al,(%eax)
    890a:	00 00                	add    %al,(%eax)
    890c:	00 00                	add    %al,(%eax)
    890e:	00 00                	add    %al,(%eax)
    8910:	00 00                	add    %al,(%eax)
    8912:	00 00                	add    %al,(%eax)
    8914:	00 00                	add    %al,(%eax)
    8916:	00 00                	add    %al,(%eax)
    8918:	00 00                	add    %al,(%eax)
    891a:	00 00                	add    %al,(%eax)
    891c:	00 00                	add    %al,(%eax)
    891e:	00 00                	add    %al,(%eax)
    8920:	00 00                	add    %al,(%eax)
    8922:	00 00                	add    %al,(%eax)
    8924:	00 00                	add    %al,(%eax)
    8926:	00 00                	add    %al,(%eax)
    8928:	00 00                	add    %al,(%eax)
    892a:	00 00                	add    %al,(%eax)
    892c:	00 00                	add    %al,(%eax)
    892e:	00 00                	add    %al,(%eax)
    8930:	00 00                	add    %al,(%eax)
    8932:	00 00                	add    %al,(%eax)
    8934:	00 00                	add    %al,(%eax)
    8936:	00 00                	add    %al,(%eax)
    8938:	00 00                	add    %al,(%eax)
    893a:	00 00                	add    %al,(%eax)
    893c:	00 00                	add    %al,(%eax)
    893e:	00 00                	add    %al,(%eax)
    8940:	00 00                	add    %al,(%eax)
    8942:	00 00                	add    %al,(%eax)
    8944:	00 00                	add    %al,(%eax)
    8946:	00 00                	add    %al,(%eax)
    8948:	00 00                	add    %al,(%eax)
    894a:	00 00                	add    %al,(%eax)
    894c:	00 00                	add    %al,(%eax)
    894e:	00 00                	add    %al,(%eax)
    8950:	00 00                	add    %al,(%eax)
    8952:	00 00                	add    %al,(%eax)
    8954:	00 00                	add    %al,(%eax)
    8956:	00 00                	add    %al,(%eax)
    8958:	00 00                	add    %al,(%eax)
    895a:	00 00                	add    %al,(%eax)
    895c:	00 00                	add    %al,(%eax)
    895e:	00 00                	add    %al,(%eax)
    8960:	00 00                	add    %al,(%eax)
    8962:	00 00                	add    %al,(%eax)
    8964:	00 00                	add    %al,(%eax)
    8966:	00 00                	add    %al,(%eax)
    8968:	00 00                	add    %al,(%eax)
    896a:	00 00                	add    %al,(%eax)
    896c:	00 00                	add    %al,(%eax)
    896e:	00 00                	add    %al,(%eax)
    8970:	00 00                	add    %al,(%eax)
    8972:	00 00                	add    %al,(%eax)
    8974:	00 00                	add    %al,(%eax)
    8976:	00 00                	add    %al,(%eax)
    8978:	00 00                	add    %al,(%eax)
    897a:	00 00                	add    %al,(%eax)
    897c:	00 00                	add    %al,(%eax)
    897e:	00 00                	add    %al,(%eax)
    8980:	00 00                	add    %al,(%eax)
    8982:	00 00                	add    %al,(%eax)
    8984:	00 00                	add    %al,(%eax)
    8986:	00 00                	add    %al,(%eax)
    8988:	00 00                	add    %al,(%eax)
    898a:	00 00                	add    %al,(%eax)
    898c:	00 00                	add    %al,(%eax)
    898e:	00 00                	add    %al,(%eax)
    8990:	00 00                	add    %al,(%eax)
    8992:	00 00                	add    %al,(%eax)
    8994:	00 00                	add    %al,(%eax)
    8996:	00 00                	add    %al,(%eax)
    8998:	00 00                	add    %al,(%eax)
    899a:	00 00                	add    %al,(%eax)
    899c:	00 00                	add    %al,(%eax)
    899e:	00 00                	add    %al,(%eax)
    89a0:	00 00                	add    %al,(%eax)
    89a2:	00 00                	add    %al,(%eax)
    89a4:	00 00                	add    %al,(%eax)
    89a6:	00 00                	add    %al,(%eax)
    89a8:	00 00                	add    %al,(%eax)
    89aa:	00 00                	add    %al,(%eax)
    89ac:	00 00                	add    %al,(%eax)
    89ae:	00 00                	add    %al,(%eax)
    89b0:	00 00                	add    %al,(%eax)
    89b2:	00 00                	add    %al,(%eax)
    89b4:	00 00                	add    %al,(%eax)
    89b6:	00 00                	add    %al,(%eax)
    89b8:	00 00                	add    %al,(%eax)
    89ba:	00 00                	add    %al,(%eax)
    89bc:	00 00                	add    %al,(%eax)
    89be:	00 00                	add    %al,(%eax)
    89c0:	00 00                	add    %al,(%eax)
    89c2:	00 00                	add    %al,(%eax)
    89c4:	00 00                	add    %al,(%eax)
    89c6:	00 00                	add    %al,(%eax)
    89c8:	00 00                	add    %al,(%eax)
    89ca:	00 00                	add    %al,(%eax)
    89cc:	00 00                	add    %al,(%eax)
    89ce:	00 00                	add    %al,(%eax)
    89d0:	00 00                	add    %al,(%eax)
    89d2:	00 00                	add    %al,(%eax)
    89d4:	00 00                	add    %al,(%eax)
    89d6:	00 00                	add    %al,(%eax)
    89d8:	00 00                	add    %al,(%eax)
    89da:	00 00                	add    %al,(%eax)
    89dc:	00 00                	add    %al,(%eax)
    89de:	00 00                	add    %al,(%eax)
    89e0:	00 00                	add    %al,(%eax)
    89e2:	00 00                	add    %al,(%eax)
    89e4:	00 00                	add    %al,(%eax)
    89e6:	00 00                	add    %al,(%eax)
    89e8:	00 00                	add    %al,(%eax)
    89ea:	00 00                	add    %al,(%eax)
    89ec:	00 00                	add    %al,(%eax)
    89ee:	00 00                	add    %al,(%eax)
    89f0:	00 00                	add    %al,(%eax)
    89f2:	00 00                	add    %al,(%eax)
    89f4:	00 00                	add    %al,(%eax)
    89f6:	00 00                	add    %al,(%eax)
    89f8:	00 00                	add    %al,(%eax)
    89fa:	00 00                	add    %al,(%eax)
    89fc:	00 00                	add    %al,(%eax)
    89fe:	00 00                	add    %al,(%eax)
    8a00:	00 00                	add    %al,(%eax)
    8a02:	00 00                	add    %al,(%eax)
    8a04:	00 00                	add    %al,(%eax)
    8a06:	00 00                	add    %al,(%eax)
    8a08:	00 00                	add    %al,(%eax)
    8a0a:	00 00                	add    %al,(%eax)
    8a0c:	00 00                	add    %al,(%eax)
    8a0e:	00 00                	add    %al,(%eax)
    8a10:	00 00                	add    %al,(%eax)
    8a12:	00 00                	add    %al,(%eax)
    8a14:	00 00                	add    %al,(%eax)
    8a16:	00 00                	add    %al,(%eax)
    8a18:	00 00                	add    %al,(%eax)
    8a1a:	00 00                	add    %al,(%eax)
    8a1c:	00 00                	add    %al,(%eax)
    8a1e:	00 00                	add    %al,(%eax)
    8a20:	00 00                	add    %al,(%eax)
    8a22:	00 00                	add    %al,(%eax)
    8a24:	00 00                	add    %al,(%eax)
    8a26:	00 00                	add    %al,(%eax)
    8a28:	00 00                	add    %al,(%eax)
    8a2a:	00 00                	add    %al,(%eax)
    8a2c:	00 00                	add    %al,(%eax)
    8a2e:	00 00                	add    %al,(%eax)
    8a30:	00 00                	add    %al,(%eax)
    8a32:	00 00                	add    %al,(%eax)
    8a34:	00 00                	add    %al,(%eax)
    8a36:	00 00                	add    %al,(%eax)
    8a38:	00 00                	add    %al,(%eax)
    8a3a:	00 00                	add    %al,(%eax)
    8a3c:	00 00                	add    %al,(%eax)
    8a3e:	00 00                	add    %al,(%eax)
    8a40:	00 00                	add    %al,(%eax)
    8a42:	00 00                	add    %al,(%eax)
    8a44:	00 00                	add    %al,(%eax)
    8a46:	00 00                	add    %al,(%eax)
    8a48:	00 00                	add    %al,(%eax)
    8a4a:	00 00                	add    %al,(%eax)
    8a4c:	00 00                	add    %al,(%eax)
    8a4e:	00 00                	add    %al,(%eax)
    8a50:	00 00                	add    %al,(%eax)
    8a52:	00 00                	add    %al,(%eax)
    8a54:	00 00                	add    %al,(%eax)
    8a56:	00 00                	add    %al,(%eax)
    8a58:	00 00                	add    %al,(%eax)
    8a5a:	00 00                	add    %al,(%eax)
    8a5c:	00 00                	add    %al,(%eax)
    8a5e:	00 00                	add    %al,(%eax)
    8a60:	00 00                	add    %al,(%eax)
    8a62:	00 00                	add    %al,(%eax)
    8a64:	00 00                	add    %al,(%eax)
    8a66:	00 00                	add    %al,(%eax)
    8a68:	00 00                	add    %al,(%eax)
    8a6a:	00 00                	add    %al,(%eax)
    8a6c:	00 00                	add    %al,(%eax)
    8a6e:	00 00                	add    %al,(%eax)
    8a70:	00 00                	add    %al,(%eax)
    8a72:	00 00                	add    %al,(%eax)
    8a74:	00 00                	add    %al,(%eax)
    8a76:	00 00                	add    %al,(%eax)
    8a78:	00 00                	add    %al,(%eax)
    8a7a:	00 00                	add    %al,(%eax)
    8a7c:	00 00                	add    %al,(%eax)
    8a7e:	00 00                	add    %al,(%eax)
    8a80:	00 00                	add    %al,(%eax)
    8a82:	00 00                	add    %al,(%eax)
    8a84:	00 00                	add    %al,(%eax)
    8a86:	00 00                	add    %al,(%eax)
    8a88:	00 00                	add    %al,(%eax)
    8a8a:	00 00                	add    %al,(%eax)
    8a8c:	00 00                	add    %al,(%eax)
    8a8e:	00 00                	add    %al,(%eax)
    8a90:	00 00                	add    %al,(%eax)
    8a92:	00 00                	add    %al,(%eax)
    8a94:	00 00                	add    %al,(%eax)
    8a96:	00 00                	add    %al,(%eax)
    8a98:	00 00                	add    %al,(%eax)
    8a9a:	00 00                	add    %al,(%eax)
    8a9c:	00 00                	add    %al,(%eax)
    8a9e:	00 00                	add    %al,(%eax)
    8aa0:	00 00                	add    %al,(%eax)
    8aa2:	00 00                	add    %al,(%eax)
    8aa4:	00 00                	add    %al,(%eax)
    8aa6:	00 00                	add    %al,(%eax)
    8aa8:	00 00                	add    %al,(%eax)
    8aaa:	00 00                	add    %al,(%eax)
    8aac:	00 00                	add    %al,(%eax)
    8aae:	00 00                	add    %al,(%eax)
    8ab0:	00 00                	add    %al,(%eax)
    8ab2:	00 00                	add    %al,(%eax)
    8ab4:	00 00                	add    %al,(%eax)
    8ab6:	00 00                	add    %al,(%eax)
    8ab8:	00 00                	add    %al,(%eax)
    8aba:	00 00                	add    %al,(%eax)
    8abc:	00 00                	add    %al,(%eax)
    8abe:	00 00                	add    %al,(%eax)
    8ac0:	00 00                	add    %al,(%eax)
    8ac2:	00 00                	add    %al,(%eax)
    8ac4:	00 00                	add    %al,(%eax)
    8ac6:	00 00                	add    %al,(%eax)
    8ac8:	00 00                	add    %al,(%eax)
    8aca:	00 00                	add    %al,(%eax)
    8acc:	00 00                	add    %al,(%eax)
    8ace:	00 00                	add    %al,(%eax)
    8ad0:	00 00                	add    %al,(%eax)
    8ad2:	00 00                	add    %al,(%eax)
    8ad4:	00 00                	add    %al,(%eax)
    8ad6:	00 00                	add    %al,(%eax)
    8ad8:	00 00                	add    %al,(%eax)
    8ada:	00 00                	add    %al,(%eax)
    8adc:	00 00                	add    %al,(%eax)
    8ade:	00 00                	add    %al,(%eax)
    8ae0:	00 00                	add    %al,(%eax)
    8ae2:	00 00                	add    %al,(%eax)
    8ae4:	00 00                	add    %al,(%eax)
    8ae6:	00 00                	add    %al,(%eax)
    8ae8:	00 00                	add    %al,(%eax)
    8aea:	00 00                	add    %al,(%eax)
    8aec:	00 00                	add    %al,(%eax)
    8aee:	00 00                	add    %al,(%eax)
    8af0:	00 00                	add    %al,(%eax)
    8af2:	00 00                	add    %al,(%eax)
    8af4:	00 00                	add    %al,(%eax)
    8af6:	00 00                	add    %al,(%eax)
    8af8:	00 00                	add    %al,(%eax)
    8afa:	00 00                	add    %al,(%eax)
    8afc:	00 00                	add    %al,(%eax)
    8afe:	00 00                	add    %al,(%eax)
    8b00:	00 00                	add    %al,(%eax)
    8b02:	00 00                	add    %al,(%eax)
    8b04:	00 00                	add    %al,(%eax)
    8b06:	00 00                	add    %al,(%eax)
    8b08:	00 00                	add    %al,(%eax)
    8b0a:	00 00                	add    %al,(%eax)
    8b0c:	00 00                	add    %al,(%eax)
    8b0e:	00 00                	add    %al,(%eax)
    8b10:	00 00                	add    %al,(%eax)
    8b12:	00 00                	add    %al,(%eax)
    8b14:	00 00                	add    %al,(%eax)
    8b16:	00 00                	add    %al,(%eax)
    8b18:	00 00                	add    %al,(%eax)
    8b1a:	00 00                	add    %al,(%eax)
    8b1c:	00 00                	add    %al,(%eax)
    8b1e:	00 00                	add    %al,(%eax)
    8b20:	00 00                	add    %al,(%eax)
    8b22:	00 00                	add    %al,(%eax)
    8b24:	00 00                	add    %al,(%eax)

00008b26 <putc>:
 * video
 */
volatile char *video = (volatile char *) 0xB8000;

void putc(int l, int color, char ch)
{
    8b26:	55                   	push   %ebp
    8b27:	89 e5                	mov    %esp,%ebp
    8b29:	8b 45 08             	mov    0x8(%ebp),%eax
    volatile char *p = video + l * 2;
    *p = ch;
    8b2c:	8a 55 10             	mov    0x10(%ebp),%dl
    volatile char *p = video + l * 2;
    8b2f:	01 c0                	add    %eax,%eax
    8b31:	03 05 84 92 00 00    	add    0x9284,%eax
    *p = ch;
    8b37:	88 10                	mov    %dl,(%eax)
    *(p + 1) = color;
    8b39:	8b 55 0c             	mov    0xc(%ebp),%edx
    8b3c:	88 50 01             	mov    %dl,0x1(%eax)
}
    8b3f:	5d                   	pop    %ebp
    8b40:	c3                   	ret

00008b41 <puts>:

int puts(int r, int c, int color, const char *string)
{
    8b41:	55                   	push   %ebp
    8b42:	89 e5                	mov    %esp,%ebp
    8b44:	53                   	push   %ebx
    int l = r * 80 + c;
    8b45:	6b 5d 08 50          	imul   $0x50,0x8(%ebp),%ebx
    8b49:	03 5d 0c             	add    0xc(%ebp),%ebx
    8b4c:	89 d9                	mov    %ebx,%ecx
    while (*string != 0) {
    8b4e:	8b 45 14             	mov    0x14(%ebp),%eax
    8b51:	29 d8                	sub    %ebx,%eax
    8b53:	0f be 04 08          	movsbl (%eax,%ecx,1),%eax
    8b57:	84 c0                	test   %al,%al
    8b59:	74 10                	je     8b6b <puts+0x2a>
        putc(l++, color, *string++);
    8b5b:	50                   	push   %eax
    8b5c:	ff 75 10             	push   0x10(%ebp)
    8b5f:	51                   	push   %ecx
    8b60:	41                   	inc    %ecx
    8b61:	e8 c0 ff ff ff       	call   8b26 <putc>
    8b66:	83 c4 0c             	add    $0xc,%esp
    8b69:	eb e3                	jmp    8b4e <puts+0xd>
    }
    return l;
}
    8b6b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    8b6e:	89 c8                	mov    %ecx,%eax
    8b70:	c9                   	leave
    8b71:	c3                   	ret

00008b72 <putline>:

char *blank =
    "                                                                                ";

void putline(char *s)
{
    8b72:	55                   	push   %ebp
    puts(row = (row >= CRT_ROWS) ? 0 : row + 1, 0, VGA_CLR_BLACK, blank);
    8b73:	a1 28 93 00 00       	mov    0x9328,%eax
{
    8b78:	89 e5                	mov    %esp,%ebp
    8b7a:	53                   	push   %ebx
    puts(row = (row >= CRT_ROWS) ? 0 : row + 1, 0, VGA_CLR_BLACK, blank);
    8b7b:	ff 35 80 92 00 00    	push   0x9280
    8b81:	8d 58 01             	lea    0x1(%eax),%ebx
    8b84:	83 f8 19             	cmp    $0x19,%eax
    8b87:	b8 00 00 00 00       	mov    $0x0,%eax
    8b8c:	0f 4d d8             	cmovge %eax,%ebx
    8b8f:	6a 00                	push   $0x0
    8b91:	6a 00                	push   $0x0
    8b93:	53                   	push   %ebx
    8b94:	89 1d 28 93 00 00    	mov    %ebx,0x9328
    8b9a:	e8 a2 ff ff ff       	call   8b41 <puts>
    puts(row, 0, VGA_CLR_WHITE, s);
    8b9f:	ff 75 08             	push   0x8(%ebp)
    8ba2:	6a 0f                	push   $0xf
    8ba4:	6a 00                	push   $0x0
    8ba6:	53                   	push   %ebx
    8ba7:	e8 95 ff ff ff       	call   8b41 <puts>
}
    8bac:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    8baf:	83 c4 20             	add    $0x20,%esp
    8bb2:	c9                   	leave
    8bb3:	c3                   	ret

00008bb4 <roll>:

void roll(int r)
{
    8bb4:	55                   	push   %ebp
    8bb5:	89 e5                	mov    %esp,%ebp
    row = r;
    8bb7:	8b 45 08             	mov    0x8(%ebp),%eax
}
    8bba:	5d                   	pop    %ebp
    row = r;
    8bbb:	a3 28 93 00 00       	mov    %eax,0x9328
}
    8bc0:	c3                   	ret

00008bc1 <panic>:

void panic(char *m)
{
    8bc1:	55                   	push   %ebp
    8bc2:	89 e5                	mov    %esp,%ebp
    puts(0, 0, VGA_CLR_RED, m);
    8bc4:	ff 75 08             	push   0x8(%ebp)
    8bc7:	6a 04                	push   $0x4
    8bc9:	6a 00                	push   $0x0
    8bcb:	6a 00                	push   $0x0
    8bcd:	e8 6f ff ff ff       	call   8b41 <puts>
    8bd2:	83 c4 10             	add    $0x10,%esp
    while (1) {
        asm volatile ("hlt");
    8bd5:	f4                   	hlt
    while (1) {
    8bd6:	eb fd                	jmp    8bd5 <panic+0x14>

00008bd8 <strlen>:

/**
 * string
 */
int strlen(const char *s)
{
    8bd8:	55                   	push   %ebp
    int n;

    for (n = 0; *s != '\0'; s++)
    8bd9:	31 c0                	xor    %eax,%eax
{
    8bdb:	89 e5                	mov    %esp,%ebp
    8bdd:	8b 55 08             	mov    0x8(%ebp),%edx
    for (n = 0; *s != '\0'; s++)
    8be0:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
    8be4:	74 03                	je     8be9 <strlen+0x11>
        n++;
    8be6:	40                   	inc    %eax
    for (n = 0; *s != '\0'; s++)
    8be7:	eb f7                	jmp    8be0 <strlen+0x8>
    return n;
}
    8be9:	5d                   	pop    %ebp
    8bea:	c3                   	ret

00008beb <reverse>:

/* reverse: reverse string s in place */
void reverse(char s[])
{
    8beb:	55                   	push   %ebp
    8bec:	89 e5                	mov    %esp,%ebp
    8bee:	53                   	push   %ebx
    int i, j;
    char c;

    for (i = 0, j = strlen(s) - 1; i < j; i++, j--) {
    8bef:	31 db                	xor    %ebx,%ebx
{
    8bf1:	50                   	push   %eax
    8bf2:	8b 4d 08             	mov    0x8(%ebp),%ecx
    for (i = 0, j = strlen(s) - 1; i < j; i++, j--) {
    8bf5:	51                   	push   %ecx
    8bf6:	e8 dd ff ff ff       	call   8bd8 <strlen>
    8bfb:	5a                   	pop    %edx
    8bfc:	48                   	dec    %eax
    8bfd:	39 c3                	cmp    %eax,%ebx
    8bff:	7d 16                	jge    8c17 <reverse+0x2c>
        c = s[i];
    8c01:	8a 14 19             	mov    (%ecx,%ebx,1),%dl
    8c04:	88 55 fb             	mov    %dl,-0x5(%ebp)
        s[i] = s[j];
    8c07:	8a 14 01             	mov    (%ecx,%eax,1),%dl
    8c0a:	88 14 19             	mov    %dl,(%ecx,%ebx,1)
        s[j] = c;
    8c0d:	8a 55 fb             	mov    -0x5(%ebp),%dl
    for (i = 0, j = strlen(s) - 1; i < j; i++, j--) {
    8c10:	43                   	inc    %ebx
        s[j] = c;
    8c11:	88 14 01             	mov    %dl,(%ecx,%eax,1)
    for (i = 0, j = strlen(s) - 1; i < j; i++, j--) {
    8c14:	48                   	dec    %eax
    8c15:	eb e6                	jmp    8bfd <reverse+0x12>
    }
}
    8c17:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    8c1a:	c9                   	leave
    8c1b:	c3                   	ret

00008c1c <itox>:

/* itoa: convert n to characters in s */
void itox(int n, char s[], int root, char *table)
{
    8c1c:	55                   	push   %ebp
    8c1d:	89 e5                	mov    %esp,%ebp
    8c1f:	57                   	push   %edi
    8c20:	56                   	push   %esi
    8c21:	53                   	push   %ebx
    8c22:	83 ec 08             	sub    $0x8,%esp
    8c25:	8b 75 08             	mov    0x8(%ebp),%esi
    8c28:	8b 45 10             	mov    0x10(%ebp),%eax
    8c2b:	8b 5d 0c             	mov    0xc(%ebp),%ebx
    8c2e:	8b 7d 14             	mov    0x14(%ebp),%edi
    8c31:	89 45 ec             	mov    %eax,-0x14(%ebp)
    int i, sign;

    if ((sign = n) < 0)            /* record sign */
    8c34:	89 f0                	mov    %esi,%eax
    8c36:	f7 d8                	neg    %eax
    8c38:	0f 48 c6             	cmovs  %esi,%eax
        n = -n;                    /* make n positive */
    i = 0;
    8c3b:	31 c9                	xor    %ecx,%ecx
    do {                           /* generate digits in reverse order */
        s[i++] = table[n % root];  /* get next digit */
    8c3d:	89 4d f0             	mov    %ecx,-0x10(%ebp)
    8c40:	99                   	cltd
    8c41:	41                   	inc    %ecx
    } while ((n /= root) > 0);     /* delete it */
    8c42:	f7 7d ec             	idivl  -0x14(%ebp)
        s[i++] = table[n % root];  /* get next digit */
    8c45:	8a 14 17             	mov    (%edi,%edx,1),%dl
    } while ((n /= root) > 0);     /* delete it */
    8c48:	85 c0                	test   %eax,%eax
        s[i++] = table[n % root];  /* get next digit */
    8c4a:	88 54 0b ff          	mov    %dl,-0x1(%ebx,%ecx,1)
    8c4e:	89 ca                	mov    %ecx,%edx
    } while ((n /= root) > 0);     /* delete it */
    8c50:	7f eb                	jg     8c3d <itox+0x21>
    if (sign < 0)
    8c52:	85 f6                	test   %esi,%esi
    8c54:	79 0a                	jns    8c60 <itox+0x44>
        s[i++] = '-';
    8c56:	c6 04 13 2d          	movb   $0x2d,(%ebx,%edx,1)
    8c5a:	8b 4d f0             	mov    -0x10(%ebp),%ecx
    8c5d:	83 c1 02             	add    $0x2,%ecx
    s[i] = '\0';
    8c60:	c6 04 0b 00          	movb   $0x0,(%ebx,%ecx,1)
    reverse(s);
    8c64:	89 5d 08             	mov    %ebx,0x8(%ebp)
}
    8c67:	58                   	pop    %eax
    8c68:	5a                   	pop    %edx
    8c69:	5b                   	pop    %ebx
    8c6a:	5e                   	pop    %esi
    8c6b:	5f                   	pop    %edi
    8c6c:	5d                   	pop    %ebp
    reverse(s);
    8c6d:	e9 79 ff ff ff       	jmp    8beb <reverse>

00008c72 <itoa>:

void itoa(int n, char s[])
{
    8c72:	55                   	push   %ebp
    8c73:	89 e5                	mov    %esp,%ebp
    static char dec[] = "0123456789";
    itox(n, s, 10, dec);
    8c75:	68 74 92 00 00       	push   $0x9274
    8c7a:	6a 0a                	push   $0xa
    8c7c:	ff 75 0c             	push   0xc(%ebp)
    8c7f:	ff 75 08             	push   0x8(%ebp)
    8c82:	e8 95 ff ff ff       	call   8c1c <itox>
}
    8c87:	83 c4 10             	add    $0x10,%esp
    8c8a:	c9                   	leave
    8c8b:	c3                   	ret

00008c8c <itoh>:

void itoh(int n, char *s)
{
    8c8c:	55                   	push   %ebp
    8c8d:	89 e5                	mov    %esp,%ebp
    static char hex[] = "0123456789abcdef";
    itox(n, s, 16, hex);
    8c8f:	68 60 92 00 00       	push   $0x9260
    8c94:	6a 10                	push   $0x10
    8c96:	ff 75 0c             	push   0xc(%ebp)
    8c99:	ff 75 08             	push   0x8(%ebp)
    8c9c:	e8 7b ff ff ff       	call   8c1c <itox>
}
    8ca1:	83 c4 10             	add    $0x10,%esp
    8ca4:	c9                   	leave
    8ca5:	c3                   	ret

00008ca6 <puti>:
{
    8ca6:	55                   	push   %ebp
    8ca7:	89 e5                	mov    %esp,%ebp
    itoh(i, puti_str);
    8ca9:	68 00 93 00 00       	push   $0x9300
    8cae:	ff 75 08             	push   0x8(%ebp)
    8cb1:	e8 d6 ff ff ff       	call   8c8c <itoh>
    putline(puti_str);
    8cb6:	58                   	pop    %eax
    8cb7:	5a                   	pop    %edx
    8cb8:	c7 45 08 00 93 00 00 	movl   $0x9300,0x8(%ebp)
}
    8cbf:	c9                   	leave
    putline(puti_str);
    8cc0:	e9 ad fe ff ff       	jmp    8b72 <putline>

00008cc5 <readsector>:
    while ((inb(0x1F7) & 0xC0) != 0x40)
        /* do nothing */ ;
}

void readsector(void *dst, uint32_t offset)
{
    8cc5:	55                   	push   %ebp
    8cc6:	89 e5                	mov    %esp,%ebp
    8cc8:	57                   	push   %edi
    8cc9:	8b 4d 0c             	mov    0xc(%ebp),%ecx
}

static inline uint8_t inb(int port)
{
    uint8_t data;
    __asm __volatile ("inb %w1,%0" : "=a" (data) : "d" (port));
    8ccc:	ba f7 01 00 00       	mov    $0x1f7,%edx
    8cd1:	ec                   	in     (%dx),%al
    while ((inb(0x1F7) & 0xC0) != 0x40)
    8cd2:	24 c0                	and    $0xc0,%al
    8cd4:	3c 40                	cmp    $0x40,%al
    8cd6:	75 f4                	jne    8ccc <readsector+0x7>
    __asm __volatile ("outb %0,%w1" :: "a" (data), "d" (port));
    8cd8:	b0 01                	mov    $0x1,%al
    8cda:	ba f2 01 00 00       	mov    $0x1f2,%edx
    8cdf:	ee                   	out    %al,(%dx)
    8ce0:	ba f3 01 00 00       	mov    $0x1f3,%edx
    8ce5:	88 c8                	mov    %cl,%al
    8ce7:	ee                   	out    %al,(%dx)
    // wait for disk to be ready
    waitdisk();

    outb(0x1F2, 1);     // count = 1
    outb(0x1F3, offset);
    outb(0x1F4, offset >> 8);
    8ce8:	89 c8                	mov    %ecx,%eax
    8cea:	ba f4 01 00 00       	mov    $0x1f4,%edx
    8cef:	c1 e8 08             	shr    $0x8,%eax
    8cf2:	ee                   	out    %al,(%dx)
    outb(0x1F5, offset >> 16);
    8cf3:	89 c8                	mov    %ecx,%eax
    8cf5:	ba f5 01 00 00       	mov    $0x1f5,%edx
    8cfa:	c1 e8 10             	shr    $0x10,%eax
    8cfd:	ee                   	out    %al,(%dx)
    outb(0x1F6, (offset >> 24) | 0xE0);
    8cfe:	c1 e9 18             	shr    $0x18,%ecx
    8d01:	ba f6 01 00 00       	mov    $0x1f6,%edx
    8d06:	88 c8                	mov    %cl,%al
    8d08:	0c e0                	or     $0xe0,%al
    8d0a:	ee                   	out    %al,(%dx)
    8d0b:	b0 20                	mov    $0x20,%al
    8d0d:	ba f7 01 00 00       	mov    $0x1f7,%edx
    8d12:	ee                   	out    %al,(%dx)
    __asm __volatile ("inb %w1,%0" : "=a" (data) : "d" (port));
    8d13:	ba f7 01 00 00       	mov    $0x1f7,%edx
    8d18:	ec                   	in     (%dx),%al
    while ((inb(0x1F7) & 0xC0) != 0x40)
    8d19:	24 c0                	and    $0xc0,%al
    8d1b:	3c 40                	cmp    $0x40,%al
    8d1d:	75 f9                	jne    8d18 <readsector+0x53>
    return data;
}

static inline void insl(int port, void *addr, int cnt)
{
    __asm __volatile ("cld\n\trepne\n\tinsl"
    8d1f:	8b 7d 08             	mov    0x8(%ebp),%edi
    8d22:	b9 80 00 00 00       	mov    $0x80,%ecx
    8d27:	ba f0 01 00 00       	mov    $0x1f0,%edx
    8d2c:	fc                   	cld
    8d2d:	f2 6d                	repnz insl (%dx),%es:(%edi)
    // wait for disk to be ready
    waitdisk();

    // read a sector
    insl(0x1F0, dst, SECTOR_SIZE / 4);
}
    8d2f:	5f                   	pop    %edi
    8d30:	5d                   	pop    %ebp
    8d31:	c3                   	ret

00008d32 <readsection>:

// Read 'count' bytes at 'offset' from kernel into virtual address 'va'.
// Might copy more than asked
void readsection(uint32_t va, uint32_t count, uint32_t offset, uint32_t lba)
{
    8d32:	55                   	push   %ebp
    8d33:	89 e5                	mov    %esp,%ebp
    8d35:	57                   	push   %edi
    8d36:	56                   	push   %esi
    8d37:	53                   	push   %ebx
    8d38:	8b 5d 08             	mov    0x8(%ebp),%ebx
    end_va = va + count;
    // round down to sector boundary
    va &= ~(SECTOR_SIZE - 1);

    // translate from bytes to sectors, and kernel starts at sector 1
    offset = (offset / SECTOR_SIZE) + lba;
    8d3b:	8b 75 10             	mov    0x10(%ebp),%esi
    va &= 0xFFFFFF;
    8d3e:	89 df                	mov    %ebx,%edi
    va &= ~(SECTOR_SIZE - 1);
    8d40:	81 e3 00 fe ff 00    	and    $0xfffe00,%ebx
    offset = (offset / SECTOR_SIZE) + lba;
    8d46:	c1 ee 09             	shr    $0x9,%esi
    va &= 0xFFFFFF;
    8d49:	81 e7 ff ff ff 00    	and    $0xffffff,%edi
    end_va = va + count;
    8d4f:	03 7d 0c             	add    0xc(%ebp),%edi
    offset = (offset / SECTOR_SIZE) + lba;
    8d52:	03 75 14             	add    0x14(%ebp),%esi

    // If this is too slow, we could read lots of sectors at a time.
    // We'd write more to memory than asked, but it doesn't matter --
    // we load in increasing order.
    while (va < end_va) {
    8d55:	39 fb                	cmp    %edi,%ebx
    8d57:	73 12                	jae    8d6b <readsection+0x39>
        readsector((uint8_t *) va, offset);
    8d59:	56                   	push   %esi
        va += SECTOR_SIZE;
        offset++;
    8d5a:	46                   	inc    %esi
        readsector((uint8_t *) va, offset);
    8d5b:	53                   	push   %ebx
        va += SECTOR_SIZE;
    8d5c:	81 c3 00 02 00 00    	add    $0x200,%ebx
        readsector((uint8_t *) va, offset);
    8d62:	e8 5e ff ff ff       	call   8cc5 <readsector>
        offset++;
    8d67:	58                   	pop    %eax
    8d68:	5a                   	pop    %edx
    8d69:	eb ea                	jmp    8d55 <readsection+0x23>
    }
}
    8d6b:	8d 65 f4             	lea    -0xc(%ebp),%esp
    8d6e:	5b                   	pop    %ebx
    8d6f:	5e                   	pop    %esi
    8d70:	5f                   	pop    %edi
    8d71:	5d                   	pop    %ebp
    8d72:	c3                   	ret

00008d73 <load_kernel>:
}

#define ELFHDR ((elfhdr *) 0x20000)

uint32_t load_kernel(uint32_t dkernel)
{
    8d73:	55                   	push   %ebp
    8d74:	89 e5                	mov    %esp,%ebp
    8d76:	57                   	push   %edi
    8d77:	56                   	push   %esi
    8d78:	53                   	push   %ebx
    8d79:	8b 7d 08             	mov    0x8(%ebp),%edi
    // load kernel from the beginning of the first bootable partition
    proghdr *ph, *eph;

    readsection((uint32_t) ELFHDR, SECTOR_SIZE * 8, 0, dkernel);
    8d7c:	57                   	push   %edi
    8d7d:	6a 00                	push   $0x0
    8d7f:	68 00 10 00 00       	push   $0x1000
    8d84:	68 00 00 02 00       	push   $0x20000
    8d89:	e8 a4 ff ff ff       	call   8d32 <readsection>

    // is this a valid ELF?
    if (ELFHDR->e_magic != ELF_MAGIC)
    8d8e:	83 c4 10             	add    $0x10,%esp
    8d91:	81 3d 00 00 02 00 7f 	cmpl   $0x464c457f,0x20000
    8d98:	45 4c 46 
    8d9b:	74 0b                	je     8da8 <load_kernel+0x35>
        panic("Kernel is not a valid elf.");
    8d9d:	68 37 8f 00 00       	push   $0x8f37
    8da2:	e8 1a fe ff ff       	call   8bc1 <panic>
    8da7:	58                   	pop    %eax

    // load each program segment (ignores ph flags)
    ph = (proghdr *) ((uint8_t *) ELFHDR + ELFHDR->e_phoff);
    8da8:	a1 1c 00 02 00       	mov    0x2001c,%eax
    eph = ph + ELFHDR->e_phnum;
    8dad:	0f b7 35 2c 00 02 00 	movzwl 0x2002c,%esi
    ph = (proghdr *) ((uint8_t *) ELFHDR + ELFHDR->e_phoff);
    8db4:	8d 98 00 00 02 00    	lea    0x20000(%eax),%ebx
    eph = ph + ELFHDR->e_phnum;
    8dba:	c1 e6 05             	shl    $0x5,%esi
    8dbd:	01 de                	add    %ebx,%esi

    for (; ph < eph; ph++) {
    8dbf:	39 f3                	cmp    %esi,%ebx
    8dc1:	73 17                	jae    8dda <load_kernel+0x67>
        readsection(ph->p_va, ph->p_memsz, ph->p_offset, dkernel);
    8dc3:	57                   	push   %edi
    for (; ph < eph; ph++) {
    8dc4:	83 c3 20             	add    $0x20,%ebx
        readsection(ph->p_va, ph->p_memsz, ph->p_offset, dkernel);
    8dc7:	ff 73 e4             	push   -0x1c(%ebx)
    8dca:	ff 73 f4             	push   -0xc(%ebx)
    8dcd:	ff 73 e8             	push   -0x18(%ebx)
    8dd0:	e8 5d ff ff ff       	call   8d32 <readsection>
    for (; ph < eph; ph++) {
    8dd5:	83 c4 10             	add    $0x10,%esp
    8dd8:	eb e5                	jmp    8dbf <load_kernel+0x4c>
    }

    return (ELFHDR->e_entry & 0xFFFFFF);
    8dda:	a1 18 00 02 00       	mov    0x20018,%eax
}
    8ddf:	8d 65 f4             	lea    -0xc(%ebp),%esp
    8de2:	5b                   	pop    %ebx
    8de3:	5e                   	pop    %esi
    return (ELFHDR->e_entry & 0xFFFFFF);
    8de4:	25 ff ff ff 00       	and    $0xffffff,%eax
}
    8de9:	5f                   	pop    %edi
    8dea:	5d                   	pop    %ebp
    8deb:	c3                   	ret

00008dec <parse_e820>:

mboot_info_t *parse_e820(bios_smap_t *smap)
{
    8dec:	55                   	push   %ebp
    8ded:	89 e5                	mov    %esp,%ebp
    8def:	56                   	push   %esi
    8df0:	53                   	push   %ebx
    bios_smap_t *p;
    uint32_t mmap_len;
    p = smap;
    mmap_len = 0;
    8df1:	31 db                	xor    %ebx,%ebx
{
    8df3:	8b 75 08             	mov    0x8(%ebp),%esi
    putline("* E820 Memory Map *");
    8df6:	68 52 8f 00 00       	push   $0x8f52
    8dfb:	e8 72 fd ff ff       	call   8b72 <putline>
    while (p->base_addr != 0 || p->length != 0 || p->type != 0) {
    8e00:	5a                   	pop    %edx
    8e01:	83 7c 1e 08 00       	cmpl   $0x0,0x8(%esi,%ebx,1)
    8e06:	8b 44 1e 04          	mov    0x4(%esi,%ebx,1),%eax
    8e0a:	74 0c                	je     8e18 <parse_e820+0x2c>
        puti(p->base_addr);
    8e0c:	50                   	push   %eax
        p++;
        mmap_len += sizeof(bios_smap_t);
    8e0d:	83 c3 18             	add    $0x18,%ebx
        puti(p->base_addr);
    8e10:	e8 91 fe ff ff       	call   8ca6 <puti>
        mmap_len += sizeof(bios_smap_t);
    8e15:	58                   	pop    %eax
    8e16:	eb e9                	jmp    8e01 <parse_e820+0x15>
    while (p->base_addr != 0 || p->length != 0 || p->type != 0) {
    8e18:	85 c0                	test   %eax,%eax
    8e1a:	75 f0                	jne    8e0c <parse_e820+0x20>
    8e1c:	83 7c 1e 10 00       	cmpl   $0x0,0x10(%esi,%ebx,1)
    8e21:	75 e9                	jne    8e0c <parse_e820+0x20>
    8e23:	83 7c 1e 0c 00       	cmpl   $0x0,0xc(%esi,%ebx,1)
    8e28:	75 e2                	jne    8e0c <parse_e820+0x20>
    8e2a:	83 7c 1e 14 00       	cmpl   $0x0,0x14(%esi,%ebx,1)
    8e2f:	75 db                	jne    8e0c <parse_e820+0x20>
    }
    mboot_info.mmap_length = mmap_len;
    8e31:	89 1d cc 92 00 00    	mov    %ebx,0x92cc
    mboot_info.mmap_addr = (uint32_t) smap;
    return &mboot_info;
}
    8e37:	b8 a0 92 00 00       	mov    $0x92a0,%eax
    mboot_info.mmap_addr = (uint32_t) smap;
    8e3c:	89 35 d0 92 00 00    	mov    %esi,0x92d0
}
    8e42:	8d 65 f8             	lea    -0x8(%ebp),%esp
    8e45:	5b                   	pop    %ebx
    8e46:	5e                   	pop    %esi
    8e47:	5d                   	pop    %ebp
    8e48:	c3                   	ret

00008e49 <boot1main>:
{
    8e49:	55                   	push   %ebp
    8e4a:	89 e5                	mov    %esp,%ebp
    8e4c:	56                   	push   %esi
    8e4d:	53                   	push   %ebx
    8e4e:	8b 75 0c             	mov    0xc(%ebp),%esi
    8e51:	8b 5d 10             	mov    0x10(%ebp),%ebx
    roll(3);
    8e54:	6a 03                	push   $0x3
    8e56:	e8 59 fd ff ff       	call   8bb4 <roll>
    putline("Start boot1 main ...");
    8e5b:	68 66 8f 00 00       	push   $0x8f66
    8e60:	e8 0d fd ff ff       	call   8b72 <putline>
    for (i = 0; i < 4; i++) {
    8e65:	31 c0                	xor    %eax,%eax
    putline("Start boot1 main ...");
    8e67:	5a                   	pop    %edx
    8e68:	59                   	pop    %ecx
        if (mbr->partition[i].bootable == BOOTABLE_PARTITION) {
    8e69:	89 c2                	mov    %eax,%edx
    8e6b:	c1 e2 04             	shl    $0x4,%edx
    8e6e:	80 bc 16 be 01 00 00 	cmpb   $0x80,0x1be(%esi,%edx,1)
    8e75:	80 
    8e76:	75 09                	jne    8e81 <boot1main+0x38>
            bootable_lba = mbr->partition[i].first_lba;
    8e78:	8b b4 16 c6 01 00 00 	mov    0x1c6(%esi,%edx,1),%esi
    if (i == 4)
    8e7f:	eb 13                	jmp    8e94 <boot1main+0x4b>
    for (i = 0; i < 4; i++) {
    8e81:	40                   	inc    %eax
    8e82:	83 f8 04             	cmp    $0x4,%eax
    8e85:	75 e2                	jne    8e69 <boot1main+0x20>
        panic("Cannot find bootable partition!");
    8e87:	68 7b 8f 00 00       	push   $0x8f7b
    8e8c:	31 f6                	xor    %esi,%esi
    8e8e:	e8 2e fd ff ff       	call   8bc1 <panic>
    8e93:	58                   	pop    %eax
    parse_e820(smap);
    8e94:	53                   	push   %ebx
    8e95:	e8 52 ff ff ff       	call   8dec <parse_e820>
    putline("Load kernel ...\n");
    8e9a:	68 9b 8f 00 00       	push   $0x8f9b
    8e9f:	e8 ce fc ff ff       	call   8b72 <putline>
    uint32_t entry = load_kernel(bootable_lba);
    8ea4:	56                   	push   %esi
    8ea5:	e8 c9 fe ff ff       	call   8d73 <load_kernel>
    putline("Start kernel ...\n");
    8eaa:	68 ac 8f 00 00       	push   $0x8fac
    uint32_t entry = load_kernel(bootable_lba);
    8eaf:	89 c3                	mov    %eax,%ebx
    putline("Start kernel ...\n");
    8eb1:	e8 bc fc ff ff       	call   8b72 <putline>
    exec_kernel(entry, &mboot_info);
    8eb6:	68 a0 92 00 00       	push   $0x92a0
    8ebb:	53                   	push   %ebx
    8ebc:	e8 15 00 00 00       	call   8ed6 <exec_kernel>
    panic("Fail to load kernel.");
    8ec1:	83 c4 18             	add    $0x18,%esp
    8ec4:	c7 45 08 be 8f 00 00 	movl   $0x8fbe,0x8(%ebp)
}
    8ecb:	8d 65 f8             	lea    -0x8(%ebp),%esp
    8ece:	5b                   	pop    %ebx
    8ecf:	5e                   	pop    %esi
    8ed0:	5d                   	pop    %ebp
    panic("Fail to load kernel.");
    8ed1:	e9 eb fc ff ff       	jmp    8bc1 <panic>

00008ed6 <exec_kernel>:
	.set MBOOT_INFO_MAGIC, 0x2badb002

	.globl exec_kernel
	.code32
exec_kernel:
	cli
    8ed6:	fa                   	cli
	movl	$MBOOT_INFO_MAGIC, %eax
    8ed7:	b8 02 b0 ad 2b       	mov    $0x2badb002,%eax
	movl	8(%esp), %ebx
    8edc:	8b 5c 24 08          	mov    0x8(%esp),%ebx
	movl	4(%esp), %edx
    8ee0:	8b 54 24 04          	mov    0x4(%esp),%edx
	jmp	*%edx
    8ee4:	ff e2                	jmp    *%edx

Disassembly of section .rodata:

00008ee6 <.rodata>:
    8ee6:	20 20                	and    %ah,(%eax)
    8ee8:	20 20                	and    %ah,(%eax)
    8eea:	20 20                	and    %ah,(%eax)
    8eec:	20 20                	and    %ah,(%eax)
    8eee:	20 20                	and    %ah,(%eax)
    8ef0:	20 20                	and    %ah,(%eax)
    8ef2:	20 20                	and    %ah,(%eax)
    8ef4:	20 20                	and    %ah,(%eax)
    8ef6:	20 20                	and    %ah,(%eax)
    8ef8:	20 20                	and    %ah,(%eax)
    8efa:	20 20                	and    %ah,(%eax)
    8efc:	20 20                	and    %ah,(%eax)
    8efe:	20 20                	and    %ah,(%eax)
    8f00:	20 20                	and    %ah,(%eax)
    8f02:	20 20                	and    %ah,(%eax)
    8f04:	20 20                	and    %ah,(%eax)
    8f06:	20 20                	and    %ah,(%eax)
    8f08:	20 20                	and    %ah,(%eax)
    8f0a:	20 20                	and    %ah,(%eax)
    8f0c:	20 20                	and    %ah,(%eax)
    8f0e:	20 20                	and    %ah,(%eax)
    8f10:	20 20                	and    %ah,(%eax)
    8f12:	20 20                	and    %ah,(%eax)
    8f14:	20 20                	and    %ah,(%eax)
    8f16:	20 20                	and    %ah,(%eax)
    8f18:	20 20                	and    %ah,(%eax)
    8f1a:	20 20                	and    %ah,(%eax)
    8f1c:	20 20                	and    %ah,(%eax)
    8f1e:	20 20                	and    %ah,(%eax)
    8f20:	20 20                	and    %ah,(%eax)
    8f22:	20 20                	and    %ah,(%eax)
    8f24:	20 20                	and    %ah,(%eax)
    8f26:	20 20                	and    %ah,(%eax)
    8f28:	20 20                	and    %ah,(%eax)
    8f2a:	20 20                	and    %ah,(%eax)
    8f2c:	20 20                	and    %ah,(%eax)
    8f2e:	20 20                	and    %ah,(%eax)
    8f30:	20 20                	and    %ah,(%eax)
    8f32:	20 20                	and    %ah,(%eax)
    8f34:	20 20                	and    %ah,(%eax)
    8f36:	00 4b 65             	add    %cl,0x65(%ebx)
    8f39:	72 6e                	jb     8fa9 <exec_kernel+0xd3>
    8f3b:	65 6c                	gs insb (%dx),%es:(%edi)
    8f3d:	20 69 73             	and    %ch,0x73(%ecx)
    8f40:	20 6e 6f             	and    %ch,0x6f(%esi)
    8f43:	74 20                	je     8f65 <exec_kernel+0x8f>
    8f45:	61                   	popa
    8f46:	20 76 61             	and    %dh,0x61(%esi)
    8f49:	6c                   	insb   (%dx),%es:(%edi)
    8f4a:	69 64 20 65 6c 66 2e 	imul   $0x2e666c,0x65(%eax,%eiz,1),%esp
    8f51:	00 
    8f52:	2a 20                	sub    (%eax),%ah
    8f54:	45                   	inc    %ebp
    8f55:	38 32                	cmp    %dh,(%edx)
    8f57:	30 20                	xor    %ah,(%eax)
    8f59:	4d                   	dec    %ebp
    8f5a:	65 6d                	gs insl (%dx),%es:(%edi)
    8f5c:	6f                   	outsl  %ds:(%esi),(%dx)
    8f5d:	72 79                	jb     8fd8 <exec_kernel+0x102>
    8f5f:	20 4d 61             	and    %cl,0x61(%ebp)
    8f62:	70 20                	jo     8f84 <exec_kernel+0xae>
    8f64:	2a 00                	sub    (%eax),%al
    8f66:	53                   	push   %ebx
    8f67:	74 61                	je     8fca <exec_kernel+0xf4>
    8f69:	72 74                	jb     8fdf <exec_kernel+0x109>
    8f6b:	20 62 6f             	and    %ah,0x6f(%edx)
    8f6e:	6f                   	outsl  %ds:(%esi),(%dx)
    8f6f:	74 31                	je     8fa2 <exec_kernel+0xcc>
    8f71:	20 6d 61             	and    %ch,0x61(%ebp)
    8f74:	69 6e 20 2e 2e 2e 00 	imul   $0x2e2e2e,0x20(%esi),%ebp
    8f7b:	43                   	inc    %ebx
    8f7c:	61                   	popa
    8f7d:	6e                   	outsb  %ds:(%esi),(%dx)
    8f7e:	6e                   	outsb  %ds:(%esi),(%dx)
    8f7f:	6f                   	outsl  %ds:(%esi),(%dx)
    8f80:	74 20                	je     8fa2 <exec_kernel+0xcc>
    8f82:	66 69 6e 64 20 62    	imul   $0x6220,0x64(%esi),%bp
    8f88:	6f                   	outsl  %ds:(%esi),(%dx)
    8f89:	6f                   	outsl  %ds:(%esi),(%dx)
    8f8a:	74 61                	je     8fed <exec_kernel+0x117>
    8f8c:	62 6c 65 20          	bound  %ebp,0x20(%ebp,%eiz,2)
    8f90:	70 61                	jo     8ff3 <exec_kernel+0x11d>
    8f92:	72 74                	jb     9008 <exec_kernel+0x132>
    8f94:	69 74 69 6f 6e 21 00 	imul   $0x4c00216e,0x6f(%ecx,%ebp,2),%esi
    8f9b:	4c 
    8f9c:	6f                   	outsl  %ds:(%esi),(%dx)
    8f9d:	61                   	popa
    8f9e:	64 20 6b 65          	and    %ch,%fs:0x65(%ebx)
    8fa2:	72 6e                	jb     9012 <exec_kernel+0x13c>
    8fa4:	65 6c                	gs insb (%dx),%es:(%edi)
    8fa6:	20 2e                	and    %ch,(%esi)
    8fa8:	2e 2e 0a 00          	cs or  %cs:(%eax),%al
    8fac:	53                   	push   %ebx
    8fad:	74 61                	je     9010 <exec_kernel+0x13a>
    8faf:	72 74                	jb     9025 <exec_kernel+0x14f>
    8fb1:	20 6b 65             	and    %ch,0x65(%ebx)
    8fb4:	72 6e                	jb     9024 <exec_kernel+0x14e>
    8fb6:	65 6c                	gs insb (%dx),%es:(%edi)
    8fb8:	20 2e                	and    %ch,(%esi)
    8fba:	2e 2e 0a 00          	cs or  %cs:(%eax),%al
    8fbe:	46                   	inc    %esi
    8fbf:	61                   	popa
    8fc0:	69 6c 20 74 6f 20 6c 	imul   $0x6f6c206f,0x74(%eax,%eiz,1),%ebp
    8fc7:	6f 
    8fc8:	61                   	popa
    8fc9:	64 20 6b 65          	and    %ch,%fs:0x65(%ebx)
    8fcd:	72 6e                	jb     903d <exec_kernel+0x167>
    8fcf:	65 6c                	gs insb (%dx),%es:(%edi)
    8fd1:	2e                   	cs
    8fd2:	00                   	.byte 0

Disassembly of section .eh_frame:

00008fd4 <.eh_frame>:
    8fd4:	14 00                	adc    $0x0,%al
    8fd6:	00 00                	add    %al,(%eax)
    8fd8:	00 00                	add    %al,(%eax)
    8fda:	00 00                	add    %al,(%eax)
    8fdc:	01 7a 52             	add    %edi,0x52(%edx)
    8fdf:	00 01                	add    %al,(%ecx)
    8fe1:	7c 08                	jl     8feb <exec_kernel+0x115>
    8fe3:	01 1b                	add    %ebx,(%ebx)
    8fe5:	0c 04                	or     $0x4,%al
    8fe7:	04 88                	add    $0x88,%al
    8fe9:	01 00                	add    %eax,(%eax)
    8feb:	00 1c 00             	add    %bl,(%eax,%eax,1)
    8fee:	00 00                	add    %al,(%eax)
    8ff0:	1c 00                	sbb    $0x0,%al
    8ff2:	00 00                	add    %al,(%eax)
    8ff4:	32 fb                	xor    %bl,%bh
    8ff6:	ff                   	(bad)
    8ff7:	ff 1b                	lcall  *(%ebx)
    8ff9:	00 00                	add    %al,(%eax)
    8ffb:	00 00                	add    %al,(%eax)
    8ffd:	41                   	inc    %ecx
    8ffe:	0e                   	push   %cs
    8fff:	08 85 02 42 0d 05    	or     %al,0x50d4202(%ebp)
    9005:	57                   	push   %edi
    9006:	c5 0c 04             	lds    (%esp,%eax,1),%ecx
    9009:	04 00                	add    $0x0,%al
    900b:	00 20                	add    %ah,(%eax)
    900d:	00 00                	add    %al,(%eax)
    900f:	00 3c 00             	add    %bh,(%eax,%eax,1)
    9012:	00 00                	add    %al,(%eax)
    9014:	2d fb ff ff 31       	sub    $0x31fffffb,%eax
    9019:	00 00                	add    %al,(%eax)
    901b:	00 00                	add    %al,(%eax)
    901d:	41                   	inc    %ecx
    901e:	0e                   	push   %cs
    901f:	08 85 02 42 0d 05    	or     %al,0x50d4202(%ebp)
    9025:	41                   	inc    %ecx
    9026:	83 03 6c             	addl   $0x6c,(%ebx)
    9029:	c5 c3 0c             	(bad)
    902c:	04 04                	add    $0x4,%al
    902e:	00 00                	add    %al,(%eax)
    9030:	20 00                	and    %al,(%eax)
    9032:	00 00                	add    %al,(%eax)
    9034:	60                   	pusha
    9035:	00 00                	add    %al,(%eax)
    9037:	00 3a                	add    %bh,(%edx)
    9039:	fb                   	sti
    903a:	ff                   	(bad)
    903b:	ff 42 00             	incl   0x0(%edx)
    903e:	00 00                	add    %al,(%eax)
    9040:	00 41 0e             	add    %al,0xe(%ecx)
    9043:	08 85 02 47 0d 05    	or     %al,0x50d4702(%ebp)
    9049:	41                   	inc    %ecx
    904a:	83 03 78             	addl   $0x78,(%ebx)
    904d:	c5 c3 0c             	(bad)
    9050:	04 04                	add    $0x4,%al
    9052:	00 00                	add    %al,(%eax)
    9054:	1c 00                	sbb    $0x0,%al
    9056:	00 00                	add    %al,(%eax)
    9058:	84 00                	test   %al,(%eax)
    905a:	00 00                	add    %al,(%eax)
    905c:	58                   	pop    %eax
    905d:	fb                   	sti
    905e:	ff                   	(bad)
    905f:	ff 0d 00 00 00 00    	decl   0x0
    9065:	41                   	inc    %ecx
    9066:	0e                   	push   %cs
    9067:	08 85 02 42 0d 05    	or     %al,0x50d4202(%ebp)
    906d:	44                   	inc    %esp
    906e:	c5 0c 04             	lds    (%esp,%eax,1),%ecx
    9071:	04 00                	add    $0x0,%al
    9073:	00 18                	add    %bl,(%eax)
    9075:	00 00                	add    %al,(%eax)
    9077:	00 a4 00 00 00 45 fb 	add    %ah,-0x4bb0000(%eax,%eax,1)
    907e:	ff                   	(bad)
    907f:	ff 17                	call   *(%edi)
    9081:	00 00                	add    %al,(%eax)
    9083:	00 00                	add    %al,(%eax)
    9085:	41                   	inc    %ecx
    9086:	0e                   	push   %cs
    9087:	08 85 02 42 0d 05    	or     %al,0x50d4202(%ebp)
    908d:	00 00                	add    %al,(%eax)
    908f:	00 1c 00             	add    %bl,(%eax,%eax,1)
    9092:	00 00                	add    %al,(%eax)
    9094:	c0 00 00             	rolb   $0x0,(%eax)
    9097:	00 40 fb             	add    %al,-0x5(%eax)
    909a:	ff                   	(bad)
    909b:	ff 13                	call   *(%ebx)
    909d:	00 00                	add    %al,(%eax)
    909f:	00 00                	add    %al,(%eax)
    90a1:	41                   	inc    %ecx
    90a2:	0e                   	push   %cs
    90a3:	08 85 02 44 0d 05    	or     %al,0x50d4402(%ebp)
    90a9:	4d                   	dec    %ebp
    90aa:	c5 0c 04             	lds    (%esp,%eax,1),%ecx
    90ad:	04 00                	add    $0x0,%al
    90af:	00 20                	add    %ah,(%eax)
    90b1:	00 00                	add    %al,(%eax)
    90b3:	00 e0                	add    %ah,%al
    90b5:	00 00                	add    %al,(%eax)
    90b7:	00 33                	add    %dh,(%ebx)
    90b9:	fb                   	sti
    90ba:	ff                   	(bad)
    90bb:	ff 31                	push   (%ecx)
    90bd:	00 00                	add    %al,(%eax)
    90bf:	00 00                	add    %al,(%eax)
    90c1:	41                   	inc    %ecx
    90c2:	0e                   	push   %cs
    90c3:	08 85 02 42 0d 05    	or     %al,0x50d4202(%ebp)
    90c9:	41                   	inc    %ecx
    90ca:	83 03 6c             	addl   $0x6c,(%ebx)
    90cd:	c5 c3 0c             	(bad)
    90d0:	04 04                	add    $0x4,%al
    90d2:	00 00                	add    %al,(%eax)
    90d4:	28 00                	sub    %al,(%eax)
    90d6:	00 00                	add    %al,(%eax)
    90d8:	04 01                	add    $0x1,%al
    90da:	00 00                	add    %al,(%eax)
    90dc:	40                   	inc    %eax
    90dd:	fb                   	sti
    90de:	ff                   	(bad)
    90df:	ff 56 00             	call   *0x0(%esi)
    90e2:	00 00                	add    %al,(%eax)
    90e4:	00 41 0e             	add    %al,0xe(%ecx)
    90e7:	08 85 02 42 0d 05    	or     %al,0x50d4202(%ebp)
    90ed:	46                   	inc    %esi
    90ee:	87 03                	xchg   %eax,(%ebx)
    90f0:	86 04 83             	xchg   %al,(%ebx,%eax,4)
    90f3:	05 02 45 c3 41       	add    $0x41c34502,%eax
    90f8:	c6 41 c7 41          	movb   $0x41,-0x39(%ecx)
    90fc:	c5 0c 04             	lds    (%esp,%eax,1),%ecx
    90ff:	04 1c                	add    $0x1c,%al
    9101:	00 00                	add    %al,(%eax)
    9103:	00 30                	add    %dh,(%eax)
    9105:	01 00                	add    %eax,(%eax)
    9107:	00 6a fb             	add    %ch,-0x5(%edx)
    910a:	ff                   	(bad)
    910b:	ff 1a                	lcall  *(%edx)
    910d:	00 00                	add    %al,(%eax)
    910f:	00 00                	add    %al,(%eax)
    9111:	41                   	inc    %ecx
    9112:	0e                   	push   %cs
    9113:	08 85 02 42 0d 05    	or     %al,0x50d4202(%ebp)
    9119:	56                   	push   %esi
    911a:	c5 0c 04             	lds    (%esp,%eax,1),%ecx
    911d:	04 00                	add    $0x0,%al
    911f:	00 1c 00             	add    %bl,(%eax,%eax,1)
    9122:	00 00                	add    %al,(%eax)
    9124:	50                   	push   %eax
    9125:	01 00                	add    %eax,(%eax)
    9127:	00 64 fb ff          	add    %ah,-0x1(%ebx,%edi,8)
    912b:	ff 1a                	lcall  *(%edx)
    912d:	00 00                	add    %al,(%eax)
    912f:	00 00                	add    %al,(%eax)
    9131:	41                   	inc    %ecx
    9132:	0e                   	push   %cs
    9133:	08 85 02 42 0d 05    	or     %al,0x50d4202(%ebp)
    9139:	56                   	push   %esi
    913a:	c5 0c 04             	lds    (%esp,%eax,1),%ecx
    913d:	04 00                	add    $0x0,%al
    913f:	00 1c 00             	add    %bl,(%eax,%eax,1)
    9142:	00 00                	add    %al,(%eax)
    9144:	70 01                	jo     9147 <exec_kernel+0x271>
    9146:	00 00                	add    %al,(%eax)
    9148:	5e                   	pop    %esi
    9149:	fb                   	sti
    914a:	ff                   	(bad)
    914b:	ff 1f                	lcall  *(%edi)
    914d:	00 00                	add    %al,(%eax)
    914f:	00 00                	add    %al,(%eax)
    9151:	41                   	inc    %ecx
    9152:	0e                   	push   %cs
    9153:	08 85 02 42 0d 05    	or     %al,0x50d4202(%ebp)
    9159:	57                   	push   %edi
    915a:	c5 0c 04             	lds    (%esp,%eax,1),%ecx
    915d:	04 00                	add    $0x0,%al
    915f:	00 20                	add    %ah,(%eax)
    9161:	00 00                	add    %al,(%eax)
    9163:	00 90 01 00 00 5d    	add    %dl,0x5d000001(%eax)
    9169:	fb                   	sti
    916a:	ff                   	(bad)
    916b:	ff 6d 00             	ljmp   *0x0(%ebp)
    916e:	00 00                	add    %al,(%eax)
    9170:	00 41 0e             	add    %al,0xe(%ecx)
    9173:	08 85 02 42 0d 05    	or     %al,0x50d4202(%ebp)
    9179:	41                   	inc    %ecx
    917a:	87 03                	xchg   %eax,(%ebx)
    917c:	02 67 c7             	add    -0x39(%edi),%ah
    917f:	41                   	inc    %ecx
    9180:	c5 0c 04             	lds    (%esp,%eax,1),%ecx
    9183:	04 28                	add    $0x28,%al
    9185:	00 00                	add    %al,(%eax)
    9187:	00 b4 01 00 00 a6 fb 	add    %dh,-0x45a0000(%ecx,%eax,1)
    918e:	ff                   	(bad)
    918f:	ff 41 00             	incl   0x0(%ecx)
    9192:	00 00                	add    %al,(%eax)
    9194:	00 41 0e             	add    %al,0xe(%ecx)
    9197:	08 85 02 42 0d 05    	or     %al,0x50d4202(%ebp)
    919d:	43                   	inc    %ebx
    919e:	87 03                	xchg   %eax,(%ebx)
    91a0:	86 04 83             	xchg   %al,(%ebx,%eax,4)
    91a3:	05 77 c3 41 c6       	add    $0xc641c377,%eax
    91a8:	41                   	inc    %ecx
    91a9:	c7 41 c5 0c 04 04 00 	movl   $0x4040c,-0x3b(%ecx)
    91b0:	28 00                	sub    %al,(%eax)
    91b2:	00 00                	add    %al,(%eax)
    91b4:	e0 01                	loopne 91b7 <exec_kernel+0x2e1>
    91b6:	00 00                	add    %al,(%eax)
    91b8:	bb fb ff ff 79       	mov    $0x79fffffb,%ebx
    91bd:	00 00                	add    %al,(%eax)
    91bf:	00 00                	add    %al,(%eax)
    91c1:	41                   	inc    %ecx
    91c2:	0e                   	push   %cs
    91c3:	08 85 02 42 0d 05    	or     %al,0x50d4202(%ebp)
    91c9:	43                   	inc    %ebx
    91ca:	87 03                	xchg   %eax,(%ebx)
    91cc:	86 04 83             	xchg   %al,(%ebx,%eax,4)
    91cf:	05 02 6a c3 41       	add    $0x41c36a02,%eax
    91d4:	c6 46 c7 41          	movb   $0x41,-0x39(%esi)
    91d8:	c5 0c 04             	lds    (%esp,%eax,1),%ecx
    91db:	04 24                	add    $0x24,%al
    91dd:	00 00                	add    %al,(%eax)
    91df:	00 0c 02             	add    %cl,(%edx,%eax,1)
    91e2:	00 00                	add    %al,(%eax)
    91e4:	08 fc                	or     %bh,%ah
    91e6:	ff                   	(bad)
    91e7:	ff 5d 00             	lcall  *0x0(%ebp)
    91ea:	00 00                	add    %al,(%eax)
    91ec:	00 41 0e             	add    %al,0xe(%ecx)
    91ef:	08 85 02 42 0d 05    	or     %al,0x50d4202(%ebp)
    91f5:	42                   	inc    %edx
    91f6:	86 03                	xchg   %al,(%ebx)
    91f8:	83 04 02 55          	addl   $0x55,(%edx,%eax,1)
    91fc:	c3                   	ret
    91fd:	41                   	inc    %ecx
    91fe:	c6 41 c5 0c          	movb   $0xc,-0x3b(%ecx)
    9202:	04 04                	add    $0x4,%al
    9204:	24 00                	and    $0x0,%al
    9206:	00 00                	add    %al,(%eax)
    9208:	34 02                	xor    $0x2,%al
    920a:	00 00                	add    %al,(%eax)
    920c:	3d fc ff ff 8d       	cmp    $0x8dfffffc,%eax
    9211:	00 00                	add    %al,(%eax)
    9213:	00 00                	add    %al,(%eax)
    9215:	41                   	inc    %ecx
    9216:	0e                   	push   %cs
    9217:	08 85 02 42 0d 05    	or     %al,0x50d4202(%ebp)
    921d:	42                   	inc    %edx
    921e:	86 03                	xchg   %al,(%ebx)
    9220:	83 04 02 81          	addl   $0xffffff81,(%edx,%eax,1)
    9224:	c3                   	ret
    9225:	41                   	inc    %ecx
    9226:	c6 41 c5 0c          	movb   $0xc,-0x3b(%ecx)
    922a:	04 04                	add    $0x4,%al

Disassembly of section .note.gnu.property:

0000922c <.note.gnu.property>:
    922c:	04 00                	add    $0x0,%al
    922e:	00 00                	add    %al,(%eax)
    9230:	18 00                	sbb    %al,(%eax)
    9232:	00 00                	add    %al,(%eax)
    9234:	05 00 00 00 47       	add    $0x47000000,%eax
    9239:	4e                   	dec    %esi
    923a:	55                   	push   %ebp
    923b:	00 01                	add    %al,(%ecx)
    923d:	00 01                	add    %al,(%ecx)
    923f:	c0 04 00 00          	rolb   $0x0,(%eax,%eax,1)
    9243:	00 01                	add    %al,(%ecx)
    9245:	00 00                	add    %al,(%eax)
    9247:	00 02                	add    %al,(%edx)
    9249:	00 01                	add    %al,(%ecx)
    924b:	c0 04 00 00          	rolb   $0x0,(%eax,%eax,1)
    924f:	00 01                	add    %al,(%ecx)
    9251:	00 00                	add    %al,(%eax)
    9253:	00                   	.byte 0

Disassembly of section .data:

00009260 <hex.0>:
    static char hex[] = "0123456789abcdef";
    9260:	30 31                	xor    %dh,(%ecx)
    9262:	32 33                	xor    (%ebx),%dh
    9264:	34 35                	xor    $0x35,%al
    9266:	36 37                	ss aaa
    9268:	38 39                	cmp    %bh,(%ecx)
    926a:	61                   	popa
    926b:	62 63 64             	bound  %esp,0x64(%ebx)
    926e:	65 66 00 00          	data16 add %al,%gs:(%eax)
    9272:	00 00                	add    %al,(%eax)

00009274 <dec.1>:
    static char dec[] = "0123456789";
    9274:	30 31                	xor    %dh,(%ecx)
    9276:	32 33                	xor    (%ebx),%dh
    9278:	34 35                	xor    $0x35,%al
    927a:	36 37                	ss aaa
    927c:	38 39                	cmp    %bh,(%ecx)
    927e:	00 00                	add    %al,(%eax)

00009280 <blank>:
char *blank =
    9280:	e6 8e                	out    %al,$0x8e
    9282:	00 00                	add    %al,(%eax)

00009284 <video>:
volatile char *video = (volatile char *) 0xB8000;
    9284:	00 80 0b 00 00 00    	add    %al,0xb(%eax)
    928a:	00 00                	add    %al,(%eax)
    928c:	00 00                	add    %al,(%eax)
    928e:	00 00                	add    %al,(%eax)
    9290:	00 00                	add    %al,(%eax)
    9292:	00 00                	add    %al,(%eax)
    9294:	00 00                	add    %al,(%eax)
    9296:	00 00                	add    %al,(%eax)
    9298:	00 00                	add    %al,(%eax)
    929a:	00 00                	add    %al,(%eax)
    929c:	00 00                	add    %al,(%eax)
    929e:	00 00                	add    %al,(%eax)

000092a0 <mboot_info>:
mboot_info_t mboot_info = {.flags = (1 << 6), };
    92a0:	40                   	inc    %eax
    92a1:	00 00                	add    %al,(%eax)
    92a3:	00 00                	add    %al,(%eax)
    92a5:	00 00                	add    %al,(%eax)
    92a7:	00 00                	add    %al,(%eax)
    92a9:	00 00                	add    %al,(%eax)
    92ab:	00 00                	add    %al,(%eax)
    92ad:	00 00                	add    %al,(%eax)
    92af:	00 00                	add    %al,(%eax)
    92b1:	00 00                	add    %al,(%eax)
    92b3:	00 00                	add    %al,(%eax)
    92b5:	00 00                	add    %al,(%eax)
    92b7:	00 00                	add    %al,(%eax)
    92b9:	00 00                	add    %al,(%eax)
    92bb:	00 00                	add    %al,(%eax)
    92bd:	00 00                	add    %al,(%eax)
    92bf:	00 00                	add    %al,(%eax)
    92c1:	00 00                	add    %al,(%eax)
    92c3:	00 00                	add    %al,(%eax)
    92c5:	00 00                	add    %al,(%eax)
    92c7:	00 00                	add    %al,(%eax)
    92c9:	00 00                	add    %al,(%eax)
    92cb:	00 00                	add    %al,(%eax)
    92cd:	00 00                	add    %al,(%eax)
    92cf:	00 00                	add    %al,(%eax)
    92d1:	00 00                	add    %al,(%eax)
    92d3:	00 00                	add    %al,(%eax)
    92d5:	00 00                	add    %al,(%eax)
    92d7:	00 00                	add    %al,(%eax)
    92d9:	00 00                	add    %al,(%eax)
    92db:	00 00                	add    %al,(%eax)
    92dd:	00 00                	add    %al,(%eax)
    92df:	00 00                	add    %al,(%eax)
    92e1:	00 00                	add    %al,(%eax)
    92e3:	00 00                	add    %al,(%eax)
    92e5:	00 00                	add    %al,(%eax)
    92e7:	00 00                	add    %al,(%eax)
    92e9:	00 00                	add    %al,(%eax)
    92eb:	00 00                	add    %al,(%eax)
    92ed:	00 00                	add    %al,(%eax)
    92ef:	00 00                	add    %al,(%eax)
    92f1:	00 00                	add    %al,(%eax)
    92f3:	00 00                	add    %al,(%eax)
    92f5:	00 00                	add    %al,(%eax)
    92f7:	00 00                	add    %al,(%eax)
    92f9:	00 00                	add    %al,(%eax)
    92fb:	00 00                	add    %al,(%eax)
    92fd:	00 00                	add    %al,(%eax)
    92ff:	00                   	.byte 0

Disassembly of section .comment:

00000000 <.comment>:
   0:	47                   	inc    %edi
   1:	43                   	inc    %ebx
   2:	43                   	inc    %ebx
   3:	3a 20                	cmp    (%eax),%ah
   5:	28 47 4e             	sub    %al,0x4e(%edi)
   8:	55                   	push   %ebp
   9:	29 20                	sub    %esp,(%eax)
   b:	31 36                	xor    %esi,(%esi)
   d:	2e 32 2e             	xor    %cs:(%esi),%ch
  10:	31 20                	xor    %esp,(%eax)
  12:	32 30                	xor    (%eax),%dh
  14:	32 36                	xor    (%esi),%dh
  16:	30 38                	xor    %bh,(%eax)
  18:	31 30                	xor    %esi,(%eax)
  1a:	00                   	.byte 0

Disassembly of section .debug_aranges:

00000000 <.debug_aranges>:
   0:	1c 00                	sbb    $0x0,%al
   2:	00 00                	add    %al,(%eax)
   4:	02 00                	add    (%eax),%al
   6:	00 00                	add    %al,(%eax)
   8:	00 00                	add    %al,(%eax)
   a:	04 00                	add    $0x0,%al
   c:	00 00                	add    %al,(%eax)
   e:	00 00                	add    %al,(%eax)
  10:	00 7e 00             	add    %bh,0x0(%esi)
  13:	00 26                	add    %ah,(%esi)
  15:	0d 00 00 00 00       	or     $0x0,%eax
  1a:	00 00                	add    %al,(%eax)
  1c:	00 00                	add    %al,(%eax)
  1e:	00 00                	add    %al,(%eax)
  20:	1c 00                	sbb    $0x0,%al
  22:	00 00                	add    %al,(%eax)
  24:	02 00                	add    (%eax),%al
  26:	25 00 00 00 04       	and    $0x4000000,%eax
  2b:	00 00                	add    %al,(%eax)
  2d:	00 00                	add    %al,(%eax)
  2f:	00 26                	add    %ah,(%esi)
  31:	8b 00                	mov    (%eax),%eax
  33:	00 4d 02             	add    %cl,0x2(%ebp)
  36:	00 00                	add    %al,(%eax)
  38:	00 00                	add    %al,(%eax)
  3a:	00 00                	add    %al,(%eax)
  3c:	00 00                	add    %al,(%eax)
  3e:	00 00                	add    %al,(%eax)
  40:	1c 00                	sbb    $0x0,%al
  42:	00 00                	add    %al,(%eax)
  44:	02 00                	add    (%eax),%al
  46:	67 07                	addr16 pop %es
  48:	00 00                	add    %al,(%eax)
  4a:	04 00                	add    $0x0,%al
  4c:	00 00                	add    %al,(%eax)
  4e:	00 00                	add    %al,(%eax)
  50:	73 8d                	jae    ffffffdf <SMAP_SIG+0xacb2be8f>
  52:	00 00                	add    %al,(%eax)
  54:	63 01                	arpl   %eax,(%ecx)
  56:	00 00                	add    %al,(%eax)
  58:	00 00                	add    %al,(%eax)
  5a:	00 00                	add    %al,(%eax)
  5c:	00 00                	add    %al,(%eax)
  5e:	00 00                	add    %al,(%eax)
  60:	1c 00                	sbb    $0x0,%al
  62:	00 00                	add    %al,(%eax)
  64:	02 00                	add    (%eax),%al
  66:	b0 0e                	mov    $0xe,%al
  68:	00 00                	add    %al,(%eax)
  6a:	04 00                	add    $0x0,%al
  6c:	00 00                	add    %al,(%eax)
  6e:	00 00                	add    %al,(%eax)
  70:	d6                   	salc
  71:	8e 00                	mov    (%eax),%es
  73:	00 10                	add    %dl,(%eax)
  75:	00 00                	add    %al,(%eax)
  77:	00 00                	add    %al,(%eax)
  79:	00 00                	add    %al,(%eax)
  7b:	00 00                	add    %al,(%eax)
  7d:	00 00                	add    %al,(%eax)
  7f:	00                   	.byte 0

Disassembly of section .debug_info:

00000000 <.debug_info>:
   0:	21 00                	and    %eax,(%eax)
   2:	00 00                	add    %al,(%eax)
   4:	05 00 01 04 00       	add    $0x40100,%eax
   9:	00 00                	add    %al,(%eax)
   b:	00 01                	add    %al,(%ecx)
   d:	00 00                	add    %al,(%eax)
   f:	00 00                	add    %al,(%eax)
  11:	00 7e 00             	add    %bh,0x0(%esi)
  14:	00 a6 1a 00 00 00    	add    %ah,0x1a(%esi)
  1a:	00 13                	add    %dl,(%ebx)
  1c:	00 00                	add    %al,(%eax)
  1e:	00 5c 00 00          	add    %bl,0x0(%eax,%eax,1)
  22:	00 01                	add    %al,(%ecx)
  24:	80 3e 07             	cmpb   $0x7,(%esi)
  27:	00 00                	add    %al,(%eax)
  29:	05 00 01 04 14       	add    $0x14040100,%eax
  2e:	00 00                	add    %al,(%eax)
  30:	00 17                	add    %dl,(%edi)
  32:	3f                   	aas
  33:	01 00                	add    %eax,(%eax)
  35:	00 1d 5c 00 00 00    	add    %bl,0x5c
  3b:	00 00                	add    %al,(%eax)
  3d:	00 00                	add    %al,(%eax)
  3f:	26 8b 00             	mov    %es:(%eax),%eax
  42:	00 4d 02             	add    %cl,0x2(%ebp)
  45:	00 00                	add    %al,(%eax)
  47:	87 00                	xchg   %eax,(%eax)
  49:	00 00                	add    %al,(%eax)
  4b:	05 01 06 e5 00       	add    $0xe50601,%eax
  50:	00 00                	add    %al,(%eax)
  52:	0c b2                	or     $0xb2,%al
  54:	00 00                	add    %al,(%eax)
  56:	00 0d 37 00 00 00    	add    %cl,0x37
  5c:	05 01 08 e3 00       	add    $0xe30801,%eax
  61:	00 00                	add    %al,(%eax)
  63:	05 02 05 80 00       	add    $0x800502,%eax
  68:	00 00                	add    %al,(%eax)
  6a:	05 02 07 25 01       	add    $0x1250702,%eax
  6f:	00 00                	add    %al,(%eax)
  71:	0c 13                	or     $0x13,%al
  73:	01 00                	add    %eax,(%eax)
  75:	00 10                	add    %dl,(%eax)
  77:	56                   	push   %esi
  78:	00 00                	add    %al,(%eax)
  7a:	00 18                	add    %bl,(%eax)
  7c:	04 05                	add    $0x5,%al
  7e:	69 6e 74 00 0c 12 01 	imul   $0x1120c00,0x74(%esi),%ebp
  85:	00 00                	add    %al,(%eax)
  87:	11 67 00             	adc    %esp,0x0(%edi)
  8a:	00 00                	add    %al,(%eax)
  8c:	05 04 07 05 01       	add    $0x1050704,%eax
  91:	00 00                	add    %al,(%eax)
  93:	05 08 05 c4 00       	add    $0xc40508,%eax
  98:	00 00                	add    %al,(%eax)
  9a:	05 08 07 fb 00       	add    $0xfb0708,%eax
  9f:	00 00                	add    %al,(%eax)
  a1:	12 39                	adc    (%ecx),%bh
  a3:	02 00                	add    (%eax),%al
  a5:	00 06                	add    %al,(%esi)
  a7:	10 8d 00 00 00 05    	adc    %cl,0x5000000(%ebp)
  ad:	03 84 92 00 00 0d 99 	add    -0x66f30000(%edx,%edx,4),%eax
  b4:	00 00                	add    %al,(%eax)
  b6:	00 05 01 06 ec 00    	add    %al,0xec0601
  bc:	00 00                	add    %al,(%eax)
  be:	19 92 00 00 00 1a    	sbb    %edx,0x1a000000(%edx)
  c4:	92                   	xchg   %eax,%edx
  c5:	00 00                	add    %al,(%eax)
  c7:	00 0e                	add    %cl,(%esi)
  c9:	72 6f                	jb     13a <PR_BOOTABLE+0xba>
  cb:	77 00                	ja     cd <PR_BOOTABLE+0x4d>
  cd:	18 0c 56             	sbb    %cl,(%esi,%edx,2)
  d0:	00 00                	add    %al,(%eax)
  d2:	00 05 03 28 93 00    	add    %al,0x932803
  d8:	00 12                	add    %dl,(%edx)
  da:	2e 02 00             	add    %cs:(%eax),%al
  dd:	00 1a                	add    %bl,(%edx)
  df:	07                   	pop    %es
  e0:	c5 00                	lds    (%eax),%eax
  e2:	00 00                	add    %al,(%eax)
  e4:	05 03 80 92 00       	add    $0x928003,%eax
  e9:	00 0d 92 00 00 00    	add    %cl,0x92
  ef:	0f 92 00             	setb   (%eax)
  f2:	00 00                	add    %al,(%eax)
  f4:	da 00                	fiaddl (%eax)
  f6:	00 00                	add    %al,(%eax)
  f8:	10 67 00             	adc    %ah,0x0(%edi)
  fb:	00 00                	add    %al,(%eax)
  fd:	27                   	daa
  fe:	00 1b                	add    %bl,(%ebx)
 100:	25 02 00 00 01       	and    $0x1000002,%eax
 105:	30 0d ca 00 00 00    	xor    %cl,0xca
 10b:	05 03 00 93 00       	add    $0x930003,%eax
 110:	00 02                	add    %al,(%edx)
 112:	d2 00                	rolb   %cl,(%eax)
 114:	00 00                	add    %al,(%eax)
 116:	8d 32                	lea    (%edx),%esi
 118:	8d 00                	lea    (%eax),%eax
 11a:	00 41 00             	add    %al,0x0(%ecx)
 11d:	00 00                	add    %al,(%eax)
 11f:	01 9c 68 01 00 00 06 	add    %ebx,0x6000001(%eax,%ebp,2)
 126:	76 61                	jbe    189 <PR_BOOTABLE+0x109>
 128:	00 8d 1b 5d 00 00    	add    %cl,0x5d1b(%ebp)
 12e:	00 1e                	add    %bl,(%esi)
 130:	00 00                	add    %al,(%eax)
 132:	00 0c 00             	add    %cl,(%eax,%eax,1)
 135:	00 00                	add    %al,(%eax)
 137:	0a e1                	or     %cl,%ah
 139:	04 00                	add    $0x0,%al
 13b:	00 8d 28 5d 00 00    	add    %cl,0x5d28(%ebp)
 141:	00 80 00 00 00 7c    	add    %al,0x7c000000(%eax)
 147:	00 00                	add    %al,(%eax)
 149:	00 0a                	add    %cl,(%edx)
 14b:	a4                   	movsb  %ds:(%esi),%es:(%edi)
 14c:	02 00                	add    (%eax),%al
 14e:	00 8d 38 5d 00 00    	add    %cl,0x5d38(%ebp)
 154:	00 9b 00 00 00 91    	add    %bl,-0x6f000000(%ebx)
 15a:	00 00                	add    %al,(%eax)
 15c:	00 06                	add    %al,(%esi)
 15e:	6c                   	insb   (%dx),%es:(%edi)
 15f:	62 61 00             	bound  %esp,0x0(%ecx)
 162:	8d 49 5d             	lea    0x5d(%ecx),%ecx
 165:	00 00                	add    %al,(%eax)
 167:	00 c7                	add    %al,%bh
 169:	00 00                	add    %al,(%eax)
 16b:	00 c3                	add    %al,%bl
 16d:	00 00                	add    %al,(%eax)
 16f:	00 13                	add    %dl,(%ebx)
 171:	68 00 00 00 8f       	push   $0x8f000000
 176:	0e                   	push   %cs
 177:	5d                   	pop    %ebp
 178:	00 00                	add    %al,(%eax)
 17a:	00 de                	add    %bl,%dh
 17c:	00 00                	add    %al,(%eax)
 17e:	00 d8                	add    %bl,%al
 180:	00 00                	add    %al,(%eax)
 182:	00 04 67             	add    %al,(%edi,%eiz,2)
 185:	8d 00                	lea    (%eax),%eax
 187:	00 68 01             	add    %ch,0x1(%eax)
 18a:	00 00                	add    %al,(%eax)
 18c:	00 02                	add    %al,(%edx)
 18e:	a7                   	cmpsl  %es:(%edi),%ds:(%esi)
 18f:	00 00                	add    %al,(%eax)
 191:	00 78 c5             	add    %bh,-0x3b(%eax)
 194:	8c 00                	mov    %es,(%eax)
 196:	00 6d 00             	add    %ch,0x0(%ebp)
 199:	00 00                	add    %al,(%eax)
 19b:	01 9c 74 03 00 00 03 	add    %ebx,0x3000003(%esp,%esi,2)
 1a2:	64 73 74             	fs jae 219 <PR_BOOTABLE+0x199>
 1a5:	00 78 17             	add    %bh,0x17(%eax)
 1a8:	74 03                	je     1ad <PR_BOOTABLE+0x12d>
 1aa:	00 00                	add    %al,(%eax)
 1ac:	02 91 00 0b a4 02    	add    0x2a40b00(%ecx),%dl
 1b2:	00 00                	add    %al,(%eax)
 1b4:	78 25                	js     1db <PR_BOOTABLE+0x15b>
 1b6:	5d                   	pop    %ebp
 1b7:	00 00                	add    %al,(%eax)
 1b9:	00 02                	add    %al,(%edx)
 1bb:	91                   	xchg   %eax,%ecx
 1bc:	04 08                	add    $0x8,%al
 1be:	76 03                	jbe    1c3 <PR_BOOTABLE+0x143>
 1c0:	00 00                	add    %al,(%eax)
 1c2:	cc                   	int3
 1c3:	8c 00                	mov    %es,(%eax)
 1c5:	00 01                	add    %al,(%ecx)
 1c7:	cc                   	int3
 1c8:	8c 00                	mov    %es,(%eax)
 1ca:	00 0c 00             	add    %cl,(%eax,%eax,1)
 1cd:	00 00                	add    %al,(%eax)
 1cf:	7b d9                	jnp    1aa <PR_BOOTABLE+0x12a>
 1d1:	01 00                	add    %eax,(%eax)
 1d3:	00 1c f8             	add    %bl,(%eax,%edi,8)
 1d6:	06                   	push   %es
 1d7:	00 00                	add    %al,(%eax)
 1d9:	cc                   	int3
 1da:	8c 00                	mov    %es,(%eax)
 1dc:	00 04 cc             	add    %al,(%esp,%ecx,8)
 1df:	8c 00                	mov    %es,(%eax)
 1e1:	00 06                	add    %al,(%esi)
 1e3:	00 00                	add    %al,(%eax)
 1e5:	00 01                	add    %al,(%ecx)
 1e7:	74 0d                	je     1f6 <PR_BOOTABLE+0x176>
 1e9:	01 01                	add    %eax,(%ecx)
 1eb:	09 07                	or     %eax,(%edi)
 1ed:	00 00                	add    %al,(%eax)
 1ef:	10 01                	adc    %al,(%ecx)
 1f1:	00 00                	add    %al,(%eax)
 1f3:	0e                   	push   %cs
 1f4:	01 00                	add    %eax,(%eax)
 1f6:	00 14 14             	add    %dl,(%esp,%edx,1)
 1f9:	07                   	pop    %es
 1fa:	00 00                	add    %al,(%eax)
 1fc:	00 00                	add    %al,(%eax)
 1fe:	08 21                	or     %ah,(%ecx)
 200:	07                   	pop    %es
 201:	00 00                	add    %al,(%eax)
 203:	d8 8c 00 00 01 d8 8c 	fmuls  -0x7327ff00(%eax,%eax,1)
 20a:	00 00                	add    %al,(%eax)
 20c:	08 00                	or     %al,(%eax)
 20e:	00 00                	add    %al,(%eax)
 210:	7d 0b                	jge    21d <PR_BOOTABLE+0x19d>
 212:	02 00                	add    (%eax),%al
 214:	00 01                	add    %al,(%ecx)
 216:	2a 07                	sub    (%edi),%al
 218:	00 00                	add    %al,(%eax)
 21a:	1d 01 00 00 1b       	sbb    $0x1b000001,%eax
 21f:	01 00                	add    %eax,(%eax)
 221:	00 01                	add    %al,(%ecx)
 223:	35 07 00 00 2a       	xor    $0x2a000007,%eax
 228:	01 00                	add    %eax,(%eax)
 22a:	00 28                	add    %ch,(%eax)
 22c:	01 00                	add    %eax,(%eax)
 22e:	00 00                	add    %al,(%eax)
 230:	08 21                	or     %ah,(%ecx)
 232:	07                   	pop    %es
 233:	00 00                	add    %al,(%eax)
 235:	e0 8c                	loopne 1c3 <PR_BOOTABLE+0x143>
 237:	00 00                	add    %al,(%eax)
 239:	02 e0                	add    %al,%ah
 23b:	8c 00                	mov    %es,(%eax)
 23d:	00 08                	add    %cl,(%eax)
 23f:	00 00                	add    %al,(%eax)
 241:	00 7e 3d             	add    %bh,0x3d(%esi)
 244:	02 00                	add    (%eax),%al
 246:	00 01                	add    %al,(%ecx)
 248:	2a 07                	sub    (%edi),%al
 24a:	00 00                	add    %al,(%eax)
 24c:	35 01 00 00 33       	xor    $0x33000001,%eax
 251:	01 00                	add    %eax,(%eax)
 253:	00 01                	add    %al,(%ecx)
 255:	35 07 00 00 42       	xor    $0x42000007,%eax
 25a:	01 00                	add    %eax,(%eax)
 25c:	00 40 01             	add    %al,0x1(%eax)
 25f:	00 00                	add    %al,(%eax)
 261:	00 11                	add    %dl,(%ecx)
 263:	21 07                	and    %eax,(%edi)
 265:	00 00                	add    %al,(%eax)
 267:	e8 8c 00 00 02       	call   20002f8 <_end+0x1ff6fcc>
 26c:	0c 00                	or     $0x0,%al
 26e:	00 00                	add    %al,(%eax)
 270:	7f 6b                	jg     2dd <PR_BOOTABLE+0x25d>
 272:	02 00                	add    (%eax),%al
 274:	00 01                	add    %al,(%ecx)
 276:	2a 07                	sub    (%edi),%al
 278:	00 00                	add    %al,(%eax)
 27a:	4c                   	dec    %esp
 27b:	01 00                	add    %eax,(%eax)
 27d:	00 4a 01             	add    %cl,0x1(%edx)
 280:	00 00                	add    %al,(%eax)
 282:	01 35 07 00 00 59    	add    %esi,0x59000007
 288:	01 00                	add    %eax,(%eax)
 28a:	00 57 01             	add    %dl,0x1(%edi)
 28d:	00 00                	add    %al,(%eax)
 28f:	00 11                	add    %dl,(%ecx)
 291:	21 07                	and    %eax,(%edi)
 293:	00 00                	add    %al,(%eax)
 295:	f3 8c 00             	repz mov %es,(%eax)
 298:	00 02                	add    %al,(%edx)
 29a:	1c 00                	sbb    $0x0,%al
 29c:	00 00                	add    %al,(%eax)
 29e:	80 99 02 00 00 01 2a 	sbbb   $0x2a,0x1000002(%ecx)
 2a5:	07                   	pop    %es
 2a6:	00 00                	add    %al,(%eax)
 2a8:	64 01 00             	add    %eax,%fs:(%eax)
 2ab:	00 62 01             	add    %ah,0x1(%edx)
 2ae:	00 00                	add    %al,(%eax)
 2b0:	01 35 07 00 00 71    	add    %esi,0x71000007
 2b6:	01 00                	add    %eax,(%eax)
 2b8:	00 6f 01             	add    %ch,0x1(%edi)
 2bb:	00 00                	add    %al,(%eax)
 2bd:	00 11                	add    %dl,(%ecx)
 2bf:	21 07                	and    %eax,(%edi)
 2c1:	00 00                	add    %al,(%eax)
 2c3:	fe 8c 00 00 02 2c 00 	decb   0x2c0200(%eax,%eax,1)
 2ca:	00 00                	add    %al,(%eax)
 2cc:	81 c7 02 00 00 01    	add    $0x1000002,%edi
 2d2:	2a 07                	sub    (%edi),%al
 2d4:	00 00                	add    %al,(%eax)
 2d6:	7c 01                	jl     2d9 <PR_BOOTABLE+0x259>
 2d8:	00 00                	add    %al,(%eax)
 2da:	7a 01                	jp     2dd <PR_BOOTABLE+0x25d>
 2dc:	00 00                	add    %al,(%eax)
 2de:	01 35 07 00 00 89    	add    %esi,0x89000007
 2e4:	01 00                	add    %eax,(%eax)
 2e6:	00 87 01 00 00 00    	add    %al,0x1(%edi)
 2ec:	08 21                	or     %ah,(%ecx)
 2ee:	07                   	pop    %es
 2ef:	00 00                	add    %al,(%eax)
 2f1:	0b 8d 00 00 02 0b    	or     0xb020000(%ebp),%ecx
 2f7:	8d 00                	lea    (%eax),%eax
 2f9:	00 08                	add    %cl,(%eax)
 2fb:	00 00                	add    %al,(%eax)
 2fd:	00 82 f9 02 00 00    	add    %al,0x2f9(%edx)
 303:	01 2a                	add    %ebp,(%edx)
 305:	07                   	pop    %es
 306:	00 00                	add    %al,(%eax)
 308:	9a 01 00 00 98 01 00 	lcall  $0x1,$0x98000001
 30f:	00 01                	add    %al,(%ecx)
 311:	35 07 00 00 a7       	xor    $0xa7000007,%eax
 316:	01 00                	add    %eax,(%eax)
 318:	00 a5 01 00 00 00    	add    %ah,0x1(%ebp)
 31e:	08 76 03             	or     %dh,0x3(%esi)
 321:	00 00                	add    %al,(%eax)
 323:	13 8d 00 00 02 13    	adc    0x13020000(%ebp),%ecx
 329:	8d 00                	lea    (%eax),%eax
 32b:	00 0c 00             	add    %cl,(%eax,%eax,1)
 32e:	00 00                	add    %al,(%eax)
 330:	85 36                	test   %esi,(%esi)
 332:	03 00                	add    (%eax),%eax
 334:	00 1d f8 06 00 00    	add    %bl,0x6f8
 33a:	18 8d 00 00 01 3c    	sbb    %cl,0x3c010000(%ebp)
 340:	00 00                	add    %al,(%eax)
 342:	00 01                	add    %al,(%ecx)
 344:	74 0d                	je     353 <PR_BOOTABLE+0x2d3>
 346:	01 01                	add    %eax,(%ecx)
 348:	09 07                	or     %eax,(%edi)
 34a:	00 00                	add    %al,(%eax)
 34c:	b3 01                	mov    $0x1,%bl
 34e:	00 00                	add    %al,(%eax)
 350:	b1 01                	mov    $0x1,%cl
 352:	00 00                	add    %al,(%eax)
 354:	14 14                	adc    $0x14,%al
 356:	07                   	pop    %es
 357:	00 00                	add    %al,(%eax)
 359:	00 00                	add    %al,(%eax)
 35b:	1e                   	push   %ds
 35c:	c8 06 00 00          	enter  $0x6,$0x0
 360:	1f                   	pop    %ds
 361:	8d 00                	lea    (%eax),%eax
 363:	00 01                	add    %al,(%ecx)
 365:	1f                   	pop    %ds
 366:	8d 00                	lea    (%eax),%eax
 368:	00 10                	add    %dl,(%eax)
 36a:	00 00                	add    %al,(%eax)
 36c:	00 01                	add    %al,(%ecx)
 36e:	88 05 01 d5 06 00    	mov    %al,0x6d501
 374:	00 c0                	add    %al,%al
 376:	01 00                	add    %eax,(%eax)
 378:	00 be 01 00 00 01    	add    %bh,0x1000001(%esi)
 37e:	e0 06                	loopne 386 <PR_BOOTABLE+0x306>
 380:	00 00                	add    %al,(%eax)
 382:	cd 01                	int    $0x1
 384:	00 00                	add    %al,(%eax)
 386:	cb                   	lret
 387:	01 00                	add    %eax,(%eax)
 389:	00 01                	add    %al,(%ecx)
 38b:	eb 06                	jmp    393 <PR_BOOTABLE+0x313>
 38d:	00 00                	add    %al,(%eax)
 38f:	d8 01                	fadds  (%ecx)
 391:	00 00                	add    %al,(%eax)
 393:	d6                   	salc
 394:	01 00                	add    %eax,(%eax)
 396:	00 00                	add    %al,(%eax)
 398:	00 1f                	add    %bl,(%edi)
 39a:	04 20                	add    $0x20,%al
 39c:	6f                   	outsl  %ds:(%esi),(%dx)
 39d:	00 00                	add    %al,(%eax)
 39f:	00 01                	add    %al,(%ecx)
 3a1:	71 0d                	jno    3b0 <PR_BOOTABLE+0x330>
 3a3:	01 02                	add    %eax,(%edx)
 3a5:	f1                   	int1
 3a6:	00 00                	add    %al,(%eax)
 3a8:	00 68 8c             	add    %ch,-0x74(%eax)
 3ab:	8c 00                	mov    %es,(%eax)
 3ad:	00 1a                	add    %bl,(%edx)
 3af:	00 00                	add    %al,(%eax)
 3b1:	00 01                	add    %al,(%ecx)
 3b3:	9c                   	pushf
 3b4:	cb                   	lret
 3b5:	03 00                	add    (%eax),%eax
 3b7:	00 03                	add    %al,(%ebx)
 3b9:	6e                   	outsb  %ds:(%esi),(%dx)
 3ba:	00 68 0f             	add    %ch,0xf(%eax)
 3bd:	56                   	push   %esi
 3be:	00 00                	add    %al,(%eax)
 3c0:	00 02                	add    %al,(%edx)
 3c2:	91                   	xchg   %eax,%ecx
 3c3:	00 06                	add    %al,(%esi)
 3c5:	73 00                	jae    3c7 <PR_BOOTABLE+0x347>
 3c7:	68 18 c5 00 00       	push   $0xc518
 3cc:	00 e6                	add    %ah,%dh
 3ce:	01 00                	add    %eax,(%eax)
 3d0:	00 e2                	add    %ah,%dl
 3d2:	01 00                	add    %eax,(%eax)
 3d4:	00 0e                	add    %cl,(%esi)
 3d6:	68 65 78 00 6a       	push   $0x6a007865
 3db:	11 cb                	adc    %ecx,%ebx
 3dd:	03 00                	add    (%eax),%eax
 3df:	00 05 03 60 92 00    	add    %al,0x926003
 3e5:	00 04 a1             	add    %al,(%ecx,%eiz,4)
 3e8:	8c 00                	mov    %es,(%eax)
 3ea:	00 37                	add    %dh,(%edi)
 3ec:	04 00                	add    $0x0,%al
 3ee:	00 00                	add    %al,(%eax)
 3f0:	0f 92 00             	setb   (%eax)
 3f3:	00 00                	add    %al,(%eax)
 3f5:	db 03                	fildl  (%ebx)
 3f7:	00 00                	add    %al,(%eax)
 3f9:	10 67 00             	adc    %ah,0x0(%edi)
 3fc:	00 00                	add    %al,(%eax)
 3fe:	10 00                	adc    %al,(%eax)
 400:	02 de                	add    %dh,%bl
 402:	00 00                	add    %al,(%eax)
 404:	00 62 72             	add    %ah,0x72(%edx)
 407:	8c 00                	mov    %es,(%eax)
 409:	00 1a                	add    %bl,(%edx)
 40b:	00 00                	add    %al,(%eax)
 40d:	00 01                	add    %al,(%ecx)
 40f:	9c                   	pushf
 410:	27                   	daa
 411:	04 00                	add    $0x0,%al
 413:	00 03                	add    %al,(%ebx)
 415:	6e                   	outsb  %ds:(%esi),(%dx)
 416:	00 62 0f             	add    %ah,0xf(%edx)
 419:	56                   	push   %esi
 41a:	00 00                	add    %al,(%eax)
 41c:	00 02                	add    %al,(%edx)
 41e:	91                   	xchg   %eax,%ecx
 41f:	00 06                	add    %al,(%esi)
 421:	73 00                	jae    423 <PR_BOOTABLE+0x3a3>
 423:	62 17                	bound  %edx,(%edi)
 425:	c5 00                	lds    (%eax),%eax
 427:	00 00                	add    %al,(%eax)
 429:	fb                   	sti
 42a:	01 00                	add    %eax,(%eax)
 42c:	00 f7                	add    %dh,%bh
 42e:	01 00                	add    %eax,(%eax)
 430:	00 0e                	add    %cl,(%esi)
 432:	64 65 63 00          	fs arpl %eax,%gs:(%eax)
 436:	64 11 27             	adc    %esp,%fs:(%edi)
 439:	04 00                	add    $0x0,%al
 43b:	00 05 03 74 92 00    	add    %al,0x927403
 441:	00 04 87             	add    %al,(%edi,%eax,4)
 444:	8c 00                	mov    %es,(%eax)
 446:	00 37                	add    %dh,(%edi)
 448:	04 00                	add    $0x0,%al
 44a:	00 00                	add    %al,(%eax)
 44c:	0f 92 00             	setb   (%eax)
 44f:	00 00                	add    %al,(%eax)
 451:	37                   	aaa
 452:	04 00                	add    $0x0,%al
 454:	00 10                	add    %dl,(%eax)
 456:	67 00 00             	add    %al,(%bx,%si)
 459:	00 0a                	add    %cl,(%edx)
 45b:	00 02                	add    %al,(%edx)
 45d:	1b 01                	sbb    (%ecx),%eax
 45f:	00 00                	add    %al,(%eax)
 461:	52                   	push   %edx
 462:	1c 8c                	sbb    $0x8c,%al
 464:	00 00                	add    %al,(%eax)
 466:	56                   	push   %esi
 467:	00 00                	add    %al,(%eax)
 469:	00 01                	add    %al,(%ecx)
 46b:	9c                   	pushf
 46c:	b2 04                	mov    $0x4,%dl
 46e:	00 00                	add    %al,(%eax)
 470:	06                   	push   %es
 471:	6e                   	outsb  %ds:(%esi),(%dx)
 472:	00 52 0f             	add    %dl,0xf(%edx)
 475:	56                   	push   %esi
 476:	00 00                	add    %al,(%eax)
 478:	00 10                	add    %dl,(%eax)
 47a:	02 00                	add    (%eax),%al
 47c:	00 0c 02             	add    %cl,(%edx,%eax,1)
 47f:	00 00                	add    %al,(%eax)
 481:	03 73 00             	add    0x0(%ebx),%esi
 484:	52                   	push   %edx
 485:	17                   	pop    %ss
 486:	c5 00                	lds    (%eax),%eax
 488:	00 00                	add    %al,(%eax)
 48a:	02 91 04 0b 34 02    	add    0x2340b04(%ecx),%dl
 490:	00 00                	add    %al,(%eax)
 492:	52                   	push   %edx
 493:	20 56 00             	and    %dl,0x0(%esi)
 496:	00 00                	add    %al,(%eax)
 498:	02 91 08 0b 3d 04    	add    0x43d0b08(%ecx),%dl
 49e:	00 00                	add    %al,(%eax)
 4a0:	52                   	push   %edx
 4a1:	2c c5                	sub    $0xc5,%al
 4a3:	00 00                	add    %al,(%eax)
 4a5:	00 02                	add    %al,(%edx)
 4a7:	91                   	xchg   %eax,%ecx
 4a8:	0c 07                	or     $0x7,%al
 4aa:	69 00 54 09 56 00    	imul   $0x560954,(%eax),%eax
 4b0:	00 00                	add    %al,(%eax)
 4b2:	28 02                	sub    %al,(%edx)
 4b4:	00 00                	add    %al,(%eax)
 4b6:	20 02                	and    %al,(%edx)
 4b8:	00 00                	add    %al,(%eax)
 4ba:	13 18                	adc    (%eax),%ebx
 4bc:	02 00                	add    (%eax),%al
 4be:	00 54 0c 56          	add    %dl,0x56(%esp,%ecx,1)
 4c2:	00 00                	add    %al,(%eax)
 4c4:	00 48 02             	add    %cl,0x2(%eax)
 4c7:	00 00                	add    %al,(%eax)
 4c9:	46                   	inc    %esi
 4ca:	02 00                	add    (%eax),%al
 4cc:	00 15 72 8c 00 00    	add    %dl,0x8c72
 4d2:	b2 04                	mov    $0x4,%dl
 4d4:	00 00                	add    %al,(%eax)
 4d6:	00 02                	add    %al,(%edx)
 4d8:	1d 02 00 00 45       	sbb    $0x45000002,%eax
 4dd:	eb 8b                	jmp    46a <PR_BOOTABLE+0x3ea>
 4df:	00 00                	add    %al,(%eax)
 4e1:	31 00                	xor    %eax,(%eax)
 4e3:	00 00                	add    %al,(%eax)
 4e5:	01 9c 0f 05 00 00 03 	add    %ebx,0x3000005(%edi,%ecx,1)
 4ec:	73 00                	jae    4ee <PR_BOOTABLE+0x46e>
 4ee:	45                   	inc    %ebp
 4ef:	13 c5                	adc    %ebp,%eax
 4f1:	00 00                	add    %al,(%eax)
 4f3:	00 02                	add    %al,(%edx)
 4f5:	91                   	xchg   %eax,%ecx
 4f6:	00 07                	add    %al,(%edi)
 4f8:	69 00 47 09 56 00    	imul   $0x560947,(%eax),%eax
 4fe:	00 00                	add    %al,(%eax)
 500:	58                   	pop    %eax
 501:	02 00                	add    (%eax),%al
 503:	00 50 02             	add    %dl,0x2(%eax)
 506:	00 00                	add    %al,(%eax)
 508:	07                   	pop    %es
 509:	6a 00                	push   $0x0
 50b:	47                   	inc    %edi
 50c:	0c 56                	or     $0x56,%al
 50e:	00 00                	add    %al,(%eax)
 510:	00 7e 02             	add    %bh,0x2(%esi)
 513:	00 00                	add    %al,(%eax)
 515:	78 02                	js     519 <PR_BOOTABLE+0x499>
 517:	00 00                	add    %al,(%eax)
 519:	07                   	pop    %es
 51a:	63 00                	arpl   %eax,(%eax)
 51c:	48                   	dec    %eax
 51d:	0a 92 00 00 00 9c    	or     -0x64000000(%edx),%dl
 523:	02 00                	add    (%eax),%al
 525:	00 96 02 00 00 04    	add    %dl,0x4000002(%esi)
 52b:	fb                   	sti
 52c:	8b 00                	mov    (%eax),%eax
 52e:	00 0f                	add    %cl,(%edi)
 530:	05 00 00 00 16       	add    $0x16000000,%eax
 535:	38 01                	cmp    %al,(%ecx)
 537:	00 00                	add    %al,(%eax)
 539:	3b 56 00             	cmp    0x0(%esi),%edx
 53c:	00 00                	add    %al,(%eax)
 53e:	d8 8b 00 00 13 00    	fmuls  0x130000(%ebx)
 544:	00 00                	add    %al,(%eax)
 546:	01 9c 4a 05 00 00 06 	add    %ebx,0x6000005(%edx,%ecx,2)
 54d:	73 00                	jae    54f <PR_BOOTABLE+0x4cf>
 54f:	3b 18                	cmp    (%eax),%ebx
 551:	4a                   	dec    %edx
 552:	05 00 00 bf 02       	add    $0x2bf0000,%eax
 557:	00 00                	add    %al,(%eax)
 559:	b7 02                	mov    $0x2,%bh
 55b:	00 00                	add    %al,(%eax)
 55d:	07                   	pop    %es
 55e:	6e                   	outsb  %ds:(%esi),(%dx)
 55f:	00 3d 09 56 00 00    	add    %bh,0x5609
 565:	00 f5                	add    %dh,%ch
 567:	02 00                	add    (%eax),%al
 569:	00 f1                	add    %dh,%cl
 56b:	02 00                	add    (%eax),%al
 56d:	00 00                	add    %al,(%eax)
 56f:	0d 9e 00 00 00       	or     $0x9e,%eax
 574:	02 a2 00 00 00 32    	add    0x32000000(%edx),%ah
 57a:	a6                   	cmpsb  %es:(%edi),%ds:(%esi)
 57b:	8c 00                	mov    %es,(%eax)
 57d:	00 1f                	add    %bl,(%edi)
 57f:	00 00                	add    %al,(%eax)
 581:	00 01                	add    %al,(%ecx)
 583:	9c                   	pushf
 584:	87 05 00 00 06 69    	xchg   %eax,0x69060000
 58a:	00 32                	add    %dh,(%edx)
 58c:	13 4c 00 00          	adc    0x0(%eax,%eax,1),%ecx
 590:	00 07                	add    %al,(%edi)
 592:	03 00                	add    (%eax),%eax
 594:	00 05 03 00 00 04    	add    %al,0x4000003
 59a:	b6 8c                	mov    $0x8c,%dh
 59c:	00 00                	add    %al,(%eax)
 59e:	7f 03                	jg     5a3 <PR_BOOTABLE+0x523>
 5a0:	00 00                	add    %al,(%eax)
 5a2:	15 c5 8c 00 00       	adc    $0x8cc5,%eax
 5a7:	d2 05 00 00 00 02    	rolb   %cl,0x2000000
 5ad:	9c                   	pushf
 5ae:	00 00                	add    %al,(%eax)
 5b0:	00 28                	add    %ch,(%eax)
 5b2:	c1 8b 00 00 17 00 00 	rorl   $0x0,0x170000(%ebx)
 5b9:	00 01                	add    %al,(%ecx)
 5bb:	9c                   	pushf
 5bc:	b1 05                	mov    $0x5,%cl
 5be:	00 00                	add    %al,(%eax)
 5c0:	03 6d 00             	add    0x0(%ebp),%ebp
 5c3:	28 12                	sub    %dl,(%edx)
 5c5:	c5 00                	lds    (%eax),%eax
 5c7:	00 00                	add    %al,(%eax)
 5c9:	02 91 00 04 d2 8b    	add    -0x742dfc00(%ecx),%dl
 5cf:	00 00                	add    %al,(%eax)
 5d1:	05 06 00 00 00       	add    $0x6,%eax
 5d6:	02 90 00 00 00 23    	add    0x23000000(%eax),%dl
 5dc:	b4 8b                	mov    $0x8b,%ah
 5de:	00 00                	add    %al,(%eax)
 5e0:	0d 00 00 00 01       	or     $0x1000000,%eax
 5e5:	9c                   	pushf
 5e6:	d2 05 00 00 03 72    	rolb   %cl,0x72030000
 5ec:	00 23                	add    %ah,(%ebx)
 5ee:	0f 56 00             	orps   (%eax),%xmm0
 5f1:	00 00                	add    %al,(%eax)
 5f3:	02 91 00 00 02 78    	add    0x78020000(%ecx),%dl
 5f9:	00 00                	add    %al,(%eax)
 5fb:	00 1d 72 8b 00 00    	add    %bl,0x8b72
 601:	42                   	inc    %edx
 602:	00 00                	add    %al,(%eax)
 604:	00 01                	add    %al,(%ecx)
 606:	9c                   	pushf
 607:	05 06 00 00 03       	add    $0x3000006,%eax
 60c:	73 00                	jae    60e <PR_BOOTABLE+0x58e>
 60e:	1d 14 c5 00 00       	sbb    $0xc514,%eax
 613:	00 02                	add    %al,(%edx)
 615:	91                   	xchg   %eax,%ecx
 616:	00 04 9f             	add    %al,(%edi,%ebx,4)
 619:	8b 00                	mov    (%eax),%eax
 61b:	00 05 06 00 00 04    	add    %al,0x4000006
 621:	ac                   	lods   %ds:(%esi),%al
 622:	8b 00                	mov    (%eax),%eax
 624:	00 05 06 00 00 00    	add    %al,0x6
 62a:	16                   	push   %ss
 62b:	20 01                	and    %al,(%ecx)
 62d:	00 00                	add    %al,(%eax)
 62f:	0f 56 00             	orps   (%eax),%xmm0
 632:	00 00                	add    %al,(%eax)
 634:	41                   	inc    %ecx
 635:	8b 00                	mov    (%eax),%eax
 637:	00 31                	add    %dh,(%ecx)
 639:	00 00                	add    %al,(%eax)
 63b:	00 01                	add    %al,(%ecx)
 63d:	9c                   	pushf
 63e:	7b 06                	jnp    646 <PR_BOOTABLE+0x5c6>
 640:	00 00                	add    %al,(%eax)
 642:	03 72 00             	add    0x0(%edx),%esi
 645:	0f 0e                	femms
 647:	56                   	push   %esi
 648:	00 00                	add    %al,(%eax)
 64a:	00 02                	add    %al,(%edx)
 64c:	91                   	xchg   %eax,%ecx
 64d:	00 06                	add    %al,(%esi)
 64f:	63 00                	arpl   %eax,(%eax)
 651:	0f 15 56 00          	unpckhps 0x0(%esi),%xmm2
 655:	00 00                	add    %al,(%eax)
 657:	14 03                	adc    $0x3,%al
 659:	00 00                	add    %al,(%eax)
 65b:	10 03                	adc    %al,(%ebx)
 65d:	00 00                	add    %al,(%eax)
 65f:	0a 8a 00 00 00 0f    	or     0xf000000(%edx),%cl
 665:	1c 56                	sbb    $0x56,%al
 667:	00 00                	add    %al,(%eax)
 669:	00 25 03 00 00 21    	add    %ah,0x21000003
 66f:	03 00                	add    (%eax),%eax
 671:	00 0a                	add    %cl,(%edx)
 673:	95                   	xchg   %eax,%ebp
 674:	00 00                	add    %al,(%eax)
 676:	00 0f                	add    %cl,(%edi)
 678:	2f                   	das
 679:	4a                   	dec    %edx
 67a:	05 00 00 40 03       	add    $0x3400000,%eax
 67f:	00 00                	add    %al,(%eax)
 681:	32 03                	xor    (%ebx),%al
 683:	00 00                	add    %al,(%eax)
 685:	07                   	pop    %es
 686:	6c                   	insb   (%dx),%es:(%edi)
 687:	00 11                	add    %dl,(%ecx)
 689:	09 56 00             	or     %edx,0x0(%esi)
 68c:	00 00                	add    %al,(%eax)
 68e:	b8 03 00 00 b0       	mov    $0xb0000003,%eax
 693:	03 00                	add    (%eax),%eax
 695:	00 04 66             	add    %al,(%esi,%eiz,2)
 698:	8b 00                	mov    (%eax),%eax
 69a:	00 7b 06             	add    %bh,0x6(%ebx)
 69d:	00 00                	add    %al,(%eax)
 69f:	00 02                	add    %al,(%edx)
 6a1:	f6 00 00             	testb  $0x0,(%eax)
 6a4:	00 08                	add    %cl,(%eax)
 6a6:	26 8b 00             	mov    %es:(%eax),%eax
 6a9:	00 1b                	add    %bl,(%ebx)
 6ab:	00 00                	add    %al,(%eax)
 6ad:	00 01                	add    %al,(%ecx)
 6af:	9c                   	pushf
 6b0:	c8 06 00 00          	enter  $0x6,$0x0
 6b4:	03 6c 00 08          	add    0x8(%eax,%eax,1),%ebp
 6b8:	0f 56 00             	orps   (%eax),%xmm0
 6bb:	00 00                	add    %al,(%eax)
 6bd:	02 91 00 0b 8a 00    	add    0x8a0b00(%ecx),%dl
 6c3:	00 00                	add    %al,(%eax)
 6c5:	08 16                	or     %dl,(%esi)
 6c7:	56                   	push   %esi
 6c8:	00 00                	add    %al,(%eax)
 6ca:	00 02                	add    %al,(%edx)
 6cc:	91                   	xchg   %eax,%ecx
 6cd:	04 03                	add    $0x3,%al
 6cf:	63 68 00             	arpl   %ebp,0x0(%eax)
 6d2:	08 22                	or     %ah,(%edx)
 6d4:	92                   	xchg   %eax,%edx
 6d5:	00 00                	add    %al,(%eax)
 6d7:	00 02                	add    %al,(%edx)
 6d9:	91                   	xchg   %eax,%ecx
 6da:	08 07                	or     %al,(%edi)
 6dc:	70 00                	jo     6de <PR_BOOTABLE+0x65e>
 6de:	0a 14 8d 00 00 00 d1 	or     -0x2f000000(,%ecx,4),%dl
 6e5:	03 00                	add    (%eax),%eax
 6e7:	00 cf                	add    %cl,%bh
 6e9:	03 00                	add    (%eax),%eax
 6eb:	00 00                	add    %al,(%eax)
 6ed:	21 bf 00 00 00 02    	and    %edi,0x2000000(%edi)
 6f3:	29 14 03             	sub    %edx,(%ebx,%eax,1)
 6f6:	f8                   	clc
 6f7:	06                   	push   %es
 6f8:	00 00                	add    %al,(%eax)
 6fa:	09 13                	or     %edx,(%ebx)
 6fc:	02 00                	add    (%eax),%al
 6fe:	00 29                	add    %ch,(%ecx)
 700:	1d 56 00 00 00       	sbb    $0x56,%eax
 705:	09 59 04             	or     %ebx,0x4(%ecx)
 708:	00 00                	add    %al,(%eax)
 70a:	29 29                	sub    %ebp,(%ecx)
 70c:	74 03                	je     711 <PR_BOOTABLE+0x691>
 70e:	00 00                	add    %al,(%eax)
 710:	22 63 6e             	and    0x6e(%ebx),%ah
 713:	74 00                	je     715 <PR_BOOTABLE+0x695>
 715:	02 29                	add    (%ecx),%ch
 717:	33 56 00             	xor    0x0(%esi),%edx
 71a:	00 00                	add    %al,(%eax)
 71c:	00 23                	add    %ah,(%ebx)
 71e:	69 6e 62 00 02 22 17 	imul   $0x17220200,0x62(%esi),%ebp
 725:	2d 00 00 00 03       	sub    $0x3000000,%eax
 72a:	21 07                	and    %eax,(%edi)
 72c:	00 00                	add    %al,(%eax)
 72e:	09 13                	or     %edx,(%ebx)
 730:	02 00                	add    (%eax),%al
 732:	00 22                	add    %ah,(%edx)
 734:	1f                   	pop    %ds
 735:	56                   	push   %esi
 736:	00 00                	add    %al,(%eax)
 738:	00 24 0e             	add    %ah,(%esi,%ecx,1)
 73b:	02 00                	add    (%eax),%al
 73d:	00 02                	add    %al,(%edx)
 73f:	24 0d                	and    $0xd,%al
 741:	2d 00 00 00 00       	sub    $0x0,%eax
 746:	25 ba 00 00 00       	and    $0xba,%eax
 74b:	02 18                	add    (%eax),%bl
 74d:	14 03                	adc    $0x3,%al
 74f:	09 13                	or     %edx,(%ebx)
 751:	02 00                	add    (%eax),%al
 753:	00 18                	add    %bl,(%eax)
 755:	1d 56 00 00 00       	sbb    $0x56,%eax
 75a:	09 0e                	or     %ecx,(%esi)
 75c:	02 00                	add    (%eax),%al
 75e:	00 18                	add    %bl,(%eax)
 760:	2b 2d 00 00 00 00    	sub    0x0,%ebp
 766:	00 45 07             	add    %al,0x7(%ebp)
 769:	00 00                	add    %al,(%eax)
 76b:	05 00 01 04 83       	add    $0x83040100,%eax
 770:	02 00                	add    (%eax),%al
 772:	00 13                	add    %dl,(%ebx)
 774:	3f                   	aas
 775:	01 00                	add    %eax,(%eax)
 777:	00 1d 7d 00 00 00    	add    %bl,0x7d
 77d:	00 00                	add    %al,(%eax)
 77f:	00 00                	add    %al,(%eax)
 781:	73 8d                	jae    710 <PR_BOOTABLE+0x690>
 783:	00 00                	add    %al,(%eax)
 785:	63 01                	arpl   %eax,(%ecx)
 787:	00 00                	add    %al,(%eax)
 789:	78 04                	js     78f <PR_BOOTABLE+0x70f>
 78b:	00 00                	add    %al,(%eax)
 78d:	05 01 06 e5 00       	add    $0xe50601,%eax
 792:	00 00                	add    %al,(%eax)
 794:	03 b2 00 00 00 0d    	add    0xd000000(%edx),%esi
 79a:	1c 38                	sbb    $0x38,%al
 79c:	00 00                	add    %al,(%eax)
 79e:	00 05 01 08 e3 00    	add    %al,0xe30801
 7a4:	00 00                	add    %al,(%eax)
 7a6:	05 02 05 80 00       	add    $0x800502,%eax
 7ab:	00 00                	add    %al,(%eax)
 7ad:	03 cb                	add    %ebx,%ecx
 7af:	03 00                	add    (%eax),%eax
 7b1:	00 0f                	add    %cl,(%edi)
 7b3:	1c 51                	sbb    $0x51,%al
 7b5:	00 00                	add    %al,(%eax)
 7b7:	00 05 02 07 25 01    	add    %al,0x1250702
 7bd:	00 00                	add    %al,(%eax)
 7bf:	03 13                	add    (%ebx),%edx
 7c1:	01 00                	add    %eax,(%eax)
 7c3:	00 10                	add    %dl,(%eax)
 7c5:	1c 63                	sbb    $0x63,%al
 7c7:	00 00                	add    %al,(%eax)
 7c9:	00 14 04             	add    %dl,(%esp,%eax,1)
 7cc:	05 69 6e 74 00       	add    $0x746e69,%eax
 7d1:	03 12                	add    (%edx),%edx
 7d3:	01 00                	add    %eax,(%eax)
 7d5:	00 11                	add    %dl,(%ecx)
 7d7:	1c 75                	sbb    $0x75,%al
 7d9:	00 00                	add    %al,(%eax)
 7db:	00 05 04 07 05 01    	add    %al,0x1050704
 7e1:	00 00                	add    %al,(%eax)
 7e3:	05 08 05 c4 00       	add    $0xc40508,%eax
 7e8:	00 00                	add    %al,(%eax)
 7ea:	03 85 02 00 00 13    	add    0x13000002(%ebp),%eax
 7f0:	1c 8e                	sbb    $0x8e,%al
 7f2:	00 00                	add    %al,(%eax)
 7f4:	00 05 08 07 fb 00    	add    %al,0xfb0708
 7fa:	00 00                	add    %al,(%eax)
 7fc:	0a 10                	or     (%eax),%dl
 7fe:	5e                   	pop    %esi
 7ff:	05 e5 00 00 00       	add    $0xe5,%eax
 804:	01 bd 03 00 00 5f    	add    %edi,0x5f000003(%ebp)
 80a:	11 2d 00 00 00 00    	adc    %ebp,0x0
 810:	01 9f 03 00 00 62    	add    %ebx,0x62000003(%edi)
 816:	11 e5                	adc    %esp,%ebp
 818:	00 00                	add    %al,(%eax)
 81a:	00 01                	add    %al,(%ecx)
 81c:	0f 69 64 00 63       	punpckhwd 0x63(%eax,%eax,1),%mm4
 821:	11 2d 00 00 00 04    	adc    %ebp,0x4000000
 827:	01 4b 04             	add    %ecx,0x4(%ebx)
 82a:	00 00                	add    %al,(%eax)
 82c:	67 11 e5             	addr16 adc %esp,%ebp
 82f:	00 00                	add    %al,(%eax)
 831:	00 05 01 8f 04 00    	add    %al,0x48f01
 837:	00 68 12             	add    %ch,0x12(%eax)
 83a:	6a 00                	push   $0x0
 83c:	00 00                	add    %al,(%eax)
 83e:	08 01                	or     %al,(%ecx)
 840:	34 05                	xor    $0x5,%al
 842:	00 00                	add    %al,(%eax)
 844:	69 12 6a 00 00 00    	imul   $0x6a,(%edx),%edx
 84a:	0c 00                	or     $0x0,%al
 84c:	06                   	push   %es
 84d:	2d 00 00 00 f5       	sub    $0xf5000000,%eax
 852:	00 00                	add    %al,(%eax)
 854:	00 08                	add    %cl,(%eax)
 856:	75 00                	jne    858 <PR_BOOTABLE+0x7d8>
 858:	00 00                	add    %al,(%eax)
 85a:	02 00                	add    (%eax),%al
 85c:	15 6d 62 72 00       	adc    $0x72626d,%eax
 861:	00 02                	add    %al,(%edx)
 863:	02 5b 10             	add    0x10(%ebx),%bl
 866:	37                   	aaa
 867:	01 00                	add    %eax,(%eax)
 869:	00 01                	add    %al,(%ecx)
 86b:	ab                   	stos   %eax,%es:(%edi)
 86c:	02 00                	add    (%eax),%al
 86e:	00 5c 0d 37          	add    %bl,0x37(%ebp,%ecx,1)
 872:	01 00                	add    %eax,(%eax)
 874:	00 00                	add    %al,(%eax)
 876:	0d 3f 02 00 00       	or     $0x23f,%eax
 87b:	5d                   	pop    %ebp
 87c:	0d 48 01 00 00       	or     $0x148,%eax
 881:	b4 01                	mov    $0x1,%ah
 883:	0d 48 03 00 00       	or     $0x348,%eax
 888:	6a 12                	push   $0x12
 88a:	58                   	pop    %eax
 88b:	01 00                	add    %eax,(%eax)
 88d:	00 be 01 0d b8 04    	add    %bh,0x4b80d01(%esi)
 893:	00 00                	add    %al,(%eax)
 895:	6b 0d 68 01 00 00 fe 	imul   $0xfffffffe,0x168,%ecx
 89c:	01 00                	add    %eax,(%eax)
 89e:	06                   	push   %es
 89f:	2d 00 00 00 48       	sub    $0x48000000,%eax
 8a4:	01 00                	add    %eax,(%eax)
 8a6:	00 16                	add    %dl,(%esi)
 8a8:	75 00                	jne    8aa <PR_BOOTABLE+0x82a>
 8aa:	00 00                	add    %al,(%eax)
 8ac:	b3 01                	mov    $0x1,%bl
 8ae:	00 06                	add    %al,(%esi)
 8b0:	2d 00 00 00 58       	sub    $0x58000000,%eax
 8b5:	01 00                	add    %eax,(%eax)
 8b7:	00 08                	add    %cl,(%eax)
 8b9:	75 00                	jne    8bb <PR_BOOTABLE+0x83b>
 8bb:	00 00                	add    %al,(%eax)
 8bd:	09 00                	or     %eax,(%eax)
 8bf:	06                   	push   %es
 8c0:	95                   	xchg   %eax,%ebp
 8c1:	00 00                	add    %al,(%eax)
 8c3:	00 68 01             	add    %ch,0x1(%eax)
 8c6:	00 00                	add    %al,(%eax)
 8c8:	08 75 00             	or     %dh,0x0(%ebp)
 8cb:	00 00                	add    %al,(%eax)
 8cd:	03 00                	add    (%eax),%eax
 8cf:	06                   	push   %es
 8d0:	2d 00 00 00 78       	sub    $0x78000000,%eax
 8d5:	01 00                	add    %eax,(%eax)
 8d7:	00 08                	add    %cl,(%eax)
 8d9:	75 00                	jne    8db <PR_BOOTABLE+0x85b>
 8db:	00 00                	add    %al,(%eax)
 8dd:	01 00                	add    %eax,(%eax)
 8df:	03 26                	add    (%esi),%esp
 8e1:	03 00                	add    (%eax),%eax
 8e3:	00 6c 0e f5          	add    %ch,-0xb(%esi,%ecx,1)
 8e7:	00 00                	add    %al,(%eax)
 8e9:	00 0b                	add    %cl,(%ebx)
 8eb:	a9 03 00 00 18       	test   $0x18000003,%eax
 8f0:	76 bf                	jbe    8b1 <PR_BOOTABLE+0x831>
 8f2:	01 00                	add    %eax,(%eax)
 8f4:	00 01                	add    %al,(%ecx)
 8f6:	8a 04 00             	mov    (%eax,%eax,1),%al
 8f9:	00 77 0e             	add    %dh,0xe(%edi)
 8fc:	6a 00                	push   $0x0
 8fe:	00 00                	add    %al,(%eax)
 900:	00 01                	add    %al,(%ecx)
 902:	54                   	push   %esp
 903:	04 00                	add    $0x0,%al
 905:	00 78 0e             	add    %bh,0xe(%eax)
 908:	83 00 00             	addl   $0x0,(%eax)
 90b:	00 04 01             	add    %al,(%ecx,%eax,1)
 90e:	d9 03                	flds   (%ebx)
 910:	00 00                	add    %al,(%eax)
 912:	79 0e                	jns    922 <PR_BOOTABLE+0x8a2>
 914:	83 00 00             	addl   $0x0,(%eax)
 917:	00 0c 01             	add    %cl,(%ecx,%eax,1)
 91a:	2e 03 00             	add    %cs:(%eax),%eax
 91d:	00 7a 0e             	add    %bh,0xe(%edx)
 920:	6a 00                	push   $0x0
 922:	00 00                	add    %al,(%eax)
 924:	14 00                	adc    $0x0,%al
 926:	03 52 03             	add    0x3(%edx),%edx
 929:	00 00                	add    %al,(%eax)
 92b:	7b 0e                	jnp    93b <PR_BOOTABLE+0x8bb>
 92d:	83 01 00             	addl   $0x0,(%ecx)
 930:	00 0b                	add    %cl,(%ebx)
 932:	48                   	dec    %eax
 933:	02 00                	add    (%eax),%al
 935:	00 34 83             	add    %dh,(%ebx,%eax,4)
 938:	8a 02                	mov    (%edx),%al
 93a:	00 00                	add    %al,(%eax)
 93c:	01 43 04             	add    %eax,0x4(%ebx)
 93f:	00 00                	add    %al,(%eax)
 941:	84 0e                	test   %cl,(%esi)
 943:	6a 00                	push   $0x0
 945:	00 00                	add    %al,(%eax)
 947:	00 01                	add    %al,(%ecx)
 949:	14 04                	adc    $0x4,%al
 94b:	00 00                	add    %al,(%eax)
 94d:	85 0d 8a 02 00 00    	test   %ecx,0x28a
 953:	04 01                	add    $0x1,%al
 955:	2c 03                	sub    $0x3,%al
 957:	00 00                	add    %al,(%eax)
 959:	86 0e                	xchg   %cl,(%esi)
 95b:	46                   	inc    %esi
 95c:	00 00                	add    %al,(%eax)
 95e:	00 10                	add    %dl,(%eax)
 960:	01 c6                	add    %eax,%esi
 962:	02 00                	add    (%eax),%al
 964:	00 87 0e 46 00 00    	add    %al,0x460e(%edi)
 96a:	00 12                	add    %dl,(%edx)
 96c:	01 82 03 00 00 88    	add    %eax,-0x77fffffd(%edx)
 972:	0e                   	push   %cs
 973:	6a 00                	push   $0x0
 975:	00 00                	add    %al,(%eax)
 977:	14 01                	adc    $0x1,%al
 979:	7d 02                	jge    97d <PR_BOOTABLE+0x8fd>
 97b:	00 00                	add    %al,(%eax)
 97d:	89 0e                	mov    %ecx,(%esi)
 97f:	6a 00                	push   $0x0
 981:	00 00                	add    %al,(%eax)
 983:	18 01                	sbb    %al,(%ecx)
 985:	2e 04 00             	cs add $0x0,%al
 988:	00 8a 0e 6a 00 00    	add    %cl,0x6a0e(%edx)
 98e:	00 1c 01             	add    %bl,(%ecx,%eax,1)
 991:	67 04 00             	addr16 add $0x0,%al
 994:	00 8b 0e 6a 00 00    	add    %cl,0x6a0e(%ebx)
 99a:	00 20                	add    %ah,(%eax)
 99c:	01 b6 02 00 00 8c    	add    %esi,-0x73fffffe(%esi)
 9a2:	0e                   	push   %cs
 9a3:	6a 00                	push   $0x0
 9a5:	00 00                	add    %al,(%eax)
 9a7:	24 01                	and    $0x1,%al
 9a9:	3f                   	aas
 9aa:	03 00                	add    (%eax),%eax
 9ac:	00 8d 0e 46 00 00    	add    %cl,0x460e(%ebp)
 9b2:	00 28                	add    %ch,(%eax)
 9b4:	01 d0                	add    %edx,%eax
 9b6:	02 00                	add    (%eax),%al
 9b8:	00 8e 0e 46 00 00    	add    %cl,0x460e(%esi)
 9be:	00 2a                	add    %ch,(%edx)
 9c0:	01 b0 04 00 00 8f    	add    %esi,-0x70fffffc(%eax)
 9c6:	0e                   	push   %cs
 9c7:	46                   	inc    %esi
 9c8:	00 00                	add    %al,(%eax)
 9ca:	00 2c 01             	add    %ch,(%ecx,%eax,1)
 9cd:	14 03                	adc    $0x3,%al
 9cf:	00 00                	add    %al,(%eax)
 9d1:	90                   	nop
 9d2:	0e                   	push   %cs
 9d3:	46                   	inc    %esi
 9d4:	00 00                	add    %al,(%eax)
 9d6:	00 2e                	add    %ch,(%esi)
 9d8:	01 d4                	add    %edx,%esp
 9da:	04 00                	add    $0x0,%al
 9dc:	00 91 0e 46 00 00    	add    %dl,0x460e(%ecx)
 9e2:	00 30                	add    %dh,(%eax)
 9e4:	01 4f 02             	add    %ecx,0x2(%edi)
 9e7:	00 00                	add    %al,(%eax)
 9e9:	92                   	xchg   %eax,%edx
 9ea:	0e                   	push   %cs
 9eb:	46                   	inc    %esi
 9ec:	00 00                	add    %al,(%eax)
 9ee:	00 32                	add    %dh,(%edx)
 9f0:	00 06                	add    %al,(%esi)
 9f2:	2d 00 00 00 9a       	sub    $0x9a000000,%eax
 9f7:	02 00                	add    (%eax),%al
 9f9:	00 08                	add    %cl,(%eax)
 9fb:	75 00                	jne    9fd <PR_BOOTABLE+0x97d>
 9fd:	00 00                	add    %al,(%eax)
 9ff:	0b 00                	or     (%eax),%eax
 a01:	03 64 02 00          	add    0x0(%edx,%eax,1),%esp
 a05:	00 93 03 ca 01 00    	add    %dl,0x1ca03(%ebx)
 a0b:	00 0b                	add    %cl,(%ebx)
 a0d:	0c 03                	or     $0x3,%al
 a0f:	00 00                	add    %al,(%eax)
 a11:	20 96 11 03 00 00    	and    %dl,0x311(%esi)
 a17:	01 05 03 00 00 97    	add    %eax,0x97000003
 a1d:	0e                   	push   %cs
 a1e:	6a 00                	push   $0x0
 a20:	00 00                	add    %al,(%eax)
 a22:	00 01                	add    %al,(%ecx)
 a24:	a2 02 00 00 98       	mov    %al,0x98000002
 a29:	0e                   	push   %cs
 a2a:	6a 00                	push   $0x0
 a2c:	00 00                	add    %al,(%eax)
 a2e:	04 01                	add    $0x1,%al
 a30:	eb 03                	jmp    a35 <PR_BOOTABLE+0x9b5>
 a32:	00 00                	add    %al,(%eax)
 a34:	99                   	cltd
 a35:	0e                   	push   %cs
 a36:	6a 00                	push   $0x0
 a38:	00 00                	add    %al,(%eax)
 a3a:	08 01                	or     %al,(%ecx)
 a3c:	2f                   	das
 a3d:	05 00 00 9a 0e       	add    $0xe9a0000,%eax
 a42:	6a 00                	push   $0x0
 a44:	00 00                	add    %al,(%eax)
 a46:	0c 01                	or     $0x1,%al
 a48:	a7                   	cmpsl  %es:(%edi),%ds:(%esi)
 a49:	04 00                	add    $0x0,%al
 a4b:	00 9b 0e 6a 00 00    	add    %bl,0x6a0e(%ebx)
 a51:	00 10                	add    %dl,(%eax)
 a53:	01 9a 02 00 00 9c    	add    %ebx,-0x63fffffe(%edx)
 a59:	0e                   	push   %cs
 a5a:	6a 00                	push   $0x0
 a5c:	00 00                	add    %al,(%eax)
 a5e:	14 01                	adc    $0x1,%al
 a60:	01 04 00             	add    %eax,(%eax,%eax,1)
 a63:	00 9d 0e 6a 00 00    	add    %bl,0x6a0e(%ebp)
 a69:	00 18                	add    %bl,(%eax)
 a6b:	01 1d 05 00 00 9e    	add    %ebx,0x9e000005
 a71:	0e                   	push   %cs
 a72:	6a 00                	push   $0x0
 a74:	00 00                	add    %al,(%eax)
 a76:	1c 00                	sbb    $0x0,%al
 a78:	03 0c 03             	add    (%ebx,%eax,1),%ecx
 a7b:	00 00                	add    %al,(%eax)
 a7d:	9f                   	lahf
 a7e:	03 a5 02 00 00 0a    	add    0xa000002(%ebp),%esp
 a84:	04 ad                	add    $0xad,%al
 a86:	05 55 03 00 00       	add    $0x355,%eax
 a8b:	01 98 03 00 00 ae    	add    %ebx,-0x51fffffd(%eax)
 a91:	11 2d 00 00 00 00    	adc    %ebp,0x0
 a97:	01 8c 03 00 00 af 11 	add    %ecx,0x11af0000(%ebx,%eax,1)
 a9e:	2d 00 00 00 01       	sub    $0x1000000,%eax
 aa3:	01 92 03 00 00 b0    	add    %edx,-0x4ffffffd(%edx)
 aa9:	11 2d 00 00 00 02    	adc    %ebp,0x2000000
 aaf:	01 ff                	add    %edi,%edi
 ab1:	02 00                	add    (%eax),%al
 ab3:	00 b1 11 2d 00 00    	add    %dh,0x2d11(%ecx)
 ab9:	00 03                	add    %al,(%ebx)
 abb:	00 0a                	add    %cl,(%edx)
 abd:	10 be 09 8e 03 00    	adc    %bh,0x38e09(%esi)
 ac3:	00 01                	add    %al,(%ecx)
 ac5:	87 04 00             	xchg   %eax,(%eax,%eax,1)
 ac8:	00 bf 16 6a 00 00    	add    %bh,0x6a16(%edi)
 ace:	00 00                	add    %al,(%eax)
 ad0:	01 f7                	add    %esi,%edi
 ad2:	02 00                	add    (%eax),%al
 ad4:	00 c0                	add    %al,%al
 ad6:	16                   	push   %ss
 ad7:	6a 00                	push   $0x0
 ad9:	00 00                	add    %al,(%eax)
 adb:	04 01                	add    $0x1,%al
 add:	59                   	pop    %ecx
 ade:	04 00                	add    $0x0,%al
 ae0:	00 c1                	add    %al,%cl
 ae2:	16                   	push   %ss
 ae3:	6a 00                	push   $0x0
 ae5:	00 00                	add    %al,(%eax)
 ae7:	08 01                	or     %al,(%ecx)
 ae9:	e7 04                	out    %eax,$0x4
 aeb:	00 00                	add    %al,(%eax)
 aed:	c2 16 6a             	ret    $0x6a16
 af0:	00 00                	add    %al,(%eax)
 af2:	00 0c 00             	add    %cl,(%eax,%eax,1)
 af5:	0a 10                	or     (%eax),%dl
 af7:	c4 09                	les    (%ecx),%ecx
 af9:	c7 03 00 00 0f 6e    	movl   $0x6e0f0000,(%ebx)
 aff:	75 6d                	jne    b6e <PR_BOOTABLE+0xaee>
 b01:	00 c5                	add    %al,%ch
 b03:	16                   	push   %ss
 b04:	6a 00                	push   $0x0
 b06:	00 00                	add    %al,(%eax)
 b08:	00 01                	add    %al,(%ecx)
 b0a:	8a 04 00             	mov    (%eax,%eax,1),%al
 b0d:	00 c6                	add    %al,%dh
 b0f:	16                   	push   %ss
 b10:	6a 00                	push   $0x0
 b12:	00 00                	add    %al,(%eax)
 b14:	04 01                	add    $0x1,%al
 b16:	59                   	pop    %ecx
 b17:	04 00                	add    $0x0,%al
 b19:	00 c7                	add    %al,%bh
 b1b:	16                   	push   %ss
 b1c:	6a 00                	push   $0x0
 b1e:	00 00                	add    %al,(%eax)
 b20:	08 01                	or     %al,(%ecx)
 b22:	20 03                	and    %al,(%ebx)
 b24:	00 00                	add    %al,(%eax)
 b26:	c8 16 6a 00          	enter  $0x6a16,$0x0
 b2a:	00 00                	add    %al,(%eax)
 b2c:	0c 00                	or     $0x0,%al
 b2e:	17                   	pop    %ss
 b2f:	10 02                	adc    %al,(%edx)
 b31:	bd 05 e9 03 00       	mov    $0x3e905,%ebp
 b36:	00 18                	add    %bl,(%eax)
 b38:	f2 02 00             	repnz add (%eax),%al
 b3b:	00 02                	add    %al,(%edx)
 b3d:	c3                   	ret
 b3e:	0b 55 03             	or     0x3(%ebp),%edx
 b41:	00 00                	add    %al,(%eax)
 b43:	19 65 6c             	sbb    %esp,0x6c(%ebp)
 b46:	66 00 02             	data16 add %al,(%edx)
 b49:	c9                   	leave
 b4a:	0b 8e 03 00 00 00    	or     0x3(%esi),%ecx
 b50:	0b e0                	or     %eax,%esp
 b52:	03 00                	add    (%eax),%eax
 b54:	00 60 a5             	add    %ah,-0x5b(%eax)
 b57:	f1                   	int1
 b58:	04 00                	add    $0x0,%al
 b5a:	00 01                	add    %al,(%ecx)
 b5c:	b8 02 00 00 a6       	mov    $0xa6000002,%eax
 b61:	0e                   	push   %cs
 b62:	6a 00                	push   $0x0
 b64:	00 00                	add    %al,(%eax)
 b66:	00 01                	add    %al,(%ecx)
 b68:	b3 03                	mov    $0x3,%bl
 b6a:	00 00                	add    %al,(%eax)
 b6c:	a9 0e 6a 00 00       	test   $0x6a0e,%eax
 b71:	00 04 01             	add    %al,(%ecx,%eax,1)
 b74:	6f                   	outsl  %ds:(%esi),(%dx)
 b75:	04 00                	add    $0x0,%al
 b77:	00 aa 0e 6a 00 00    	add    %ch,0x6a0e(%edx)
 b7d:	00 08                	add    %cl,(%eax)
 b7f:	01 1a                	add    %ebx,(%edx)
 b81:	04 00                	add    $0x0,%al
 b83:	00 b2 07 1c 03 00    	add    %dh,0x31c07(%edx)
 b89:	00 0c 01             	add    %cl,(%ecx,%eax,1)
 b8c:	be 02 00 00 b5       	mov    $0xb5000002,%esi
 b91:	0e                   	push   %cs
 b92:	6a 00                	push   $0x0
 b94:	00 00                	add    %al,(%eax)
 b96:	10 01                	adc    %al,(%ecx)
 b98:	dc 04 00             	faddl  (%eax,%eax,1)
 b9b:	00 b9 0e 6a 00 00    	add    %bh,0x6a0e(%ecx)
 ba1:	00 14 01             	add    %dl,(%ecx,%eax,1)
 ba4:	e8 02 00 00 ba       	call   ba000bab <SMAP_SIG+0x66b2ca5b>
 ba9:	0e                   	push   %cs
 baa:	6a 00                	push   $0x0
 bac:	00 00                	add    %al,(%eax)
 bae:	18 01                	sbb    %al,(%ecx)
 bb0:	c6 03 00             	movb   $0x0,(%ebx)
 bb3:	00 ca                	add    %cl,%dl
 bb5:	07                   	pop    %es
 bb6:	c7 03 00 00 1c 01    	movl   $0x11c0000,(%ebx)
 bbc:	d4 03                	aam    $0x3
 bbe:	00 00                	add    %al,(%eax)
 bc0:	cd 0e                	int    $0xe
 bc2:	6a 00                	push   $0x0
 bc4:	00 00                	add    %al,(%eax)
 bc6:	2c 01                	sub    $0x1,%al
 bc8:	5a                   	pop    %edx
 bc9:	02 00                	add    (%eax),%al
 bcb:	00 cf                	add    %cl,%bh
 bcd:	0e                   	push   %cs
 bce:	6a 00                	push   $0x0
 bd0:	00 00                	add    %al,(%eax)
 bd2:	30 01                	xor    %al,(%ecx)
 bd4:	99                   	cltd
 bd5:	04 00                	add    $0x0,%al
 bd7:	00 d3                	add    %dl,%bl
 bd9:	0e                   	push   %cs
 bda:	6a 00                	push   $0x0
 bdc:	00 00                	add    %al,(%eax)
 bde:	34 01                	xor    $0x1,%al
 be0:	33 03                	xor    (%ebx),%eax
 be2:	00 00                	add    %al,(%eax)
 be4:	d4 0e                	aam    $0xe
 be6:	6a 00                	push   $0x0
 be8:	00 00                	add    %al,(%eax)
 bea:	38 01                	cmp    %al,(%ecx)
 bec:	36 04 00             	ss add $0x0,%al
 bef:	00 d7                	add    %dl,%bh
 bf1:	0e                   	push   %cs
 bf2:	6a 00                	push   $0x0
 bf4:	00 00                	add    %al,(%eax)
 bf6:	3c 01                	cmp    $0x1,%al
 bf8:	f1                   	int1
 bf9:	04 00                	add    $0x0,%al
 bfb:	00 da                	add    %bl,%dl
 bfd:	0e                   	push   %cs
 bfe:	6a 00                	push   $0x0
 c00:	00 00                	add    %al,(%eax)
 c02:	40                   	inc    %eax
 c03:	01 25 05 00 00 dd    	add    %esp,0xdd000005
 c09:	0e                   	push   %cs
 c0a:	6a 00                	push   $0x0
 c0c:	00 00                	add    %al,(%eax)
 c0e:	44                   	inc    %esp
 c0f:	01 f0                	add    %esi,%eax
 c11:	03 00                	add    (%eax),%eax
 c13:	00 e0                	add    %ah,%al
 c15:	0e                   	push   %cs
 c16:	6a 00                	push   $0x0
 c18:	00 00                	add    %al,(%eax)
 c1a:	48                   	dec    %eax
 c1b:	01 79 04             	add    %edi,0x4(%ecx)
 c1e:	00 00                	add    %al,(%eax)
 c20:	e1 0e                	loope  c30 <PR_BOOTABLE+0xbb0>
 c22:	6a 00                	push   $0x0
 c24:	00 00                	add    %al,(%eax)
 c26:	4c                   	dec    %esp
 c27:	01 5e 04             	add    %ebx,0x4(%esi)
 c2a:	00 00                	add    %al,(%eax)
 c2c:	e2 0e                	loop   c3c <PR_BOOTABLE+0xbbc>
 c2e:	6a 00                	push   $0x0
 c30:	00 00                	add    %al,(%eax)
 c32:	50                   	push   %eax
 c33:	01 02                	add    %eax,(%edx)
 c35:	05 00 00 e3 0e       	add    $0xee30000,%eax
 c3a:	6a 00                	push   $0x0
 c3c:	00 00                	add    %al,(%eax)
 c3e:	54                   	push   %esp
 c3f:	01 6b 02             	add    %ebp,0x2(%ebx)
 c42:	00 00                	add    %al,(%eax)
 c44:	e4 0e                	in     $0xe,%al
 c46:	6a 00                	push   $0x0
 c48:	00 00                	add    %al,(%eax)
 c4a:	58                   	pop    %eax
 c4b:	01 c2                	add    %eax,%edx
 c4d:	04 00                	add    $0x0,%al
 c4f:	00 e5                	add    %ah,%ch
 c51:	0e                   	push   %cs
 c52:	6a 00                	push   $0x0
 c54:	00 00                	add    %al,(%eax)
 c56:	5c                   	pop    %esp
 c57:	00 03                	add    %al,(%ebx)
 c59:	5e                   	pop    %esi
 c5a:	03 00                	add    (%eax),%eax
 c5c:	00 e6                	add    %ah,%dh
 c5e:	03 e9                	add    %ecx,%ebp
 c60:	03 00                	add    (%eax),%eax
 c62:	00 1a                	add    %bl,(%edx)
 c64:	e0 03                	loopne c69 <PR_BOOTABLE+0xbe9>
 c66:	00 00                	add    %al,(%eax)
 c68:	01 08                	add    %ecx,(%eax)
 c6a:	0e                   	push   %cs
 c6b:	f1                   	int1
 c6c:	04 00                	add    $0x0,%al
 c6e:	00 05 03 a0 92 00    	add    %al,0x92a003
 c74:	00 07                	add    %al,(%edi)
 c76:	a2 00 00 00 02       	mov    %al,0x2000000
 c7b:	4a                   	dec    %edx
 c7c:	06                   	push   %es
 c7d:	20 05 00 00 04 58    	and    %al,0x58040000
 c83:	00 00                	add    %al,(%eax)
 c85:	00 00                	add    %al,(%eax)
 c87:	07                   	pop    %es
 c88:	d2 00                	rolb   %cl,(%eax)
 c8a:	00 00                	add    %al,(%eax)
 c8c:	02 70 06             	add    0x6(%eax),%dh
 c8f:	41                   	inc    %ecx
 c90:	05 00 00 04 6a       	add    $0x6a040000,%eax
 c95:	00 00                	add    %al,(%eax)
 c97:	00 04 6a             	add    %al,(%edx,%ebp,2)
 c9a:	00 00                	add    %al,(%eax)
 c9c:	00 04 6a             	add    %al,(%edx,%ebp,2)
 c9f:	00 00                	add    %al,(%eax)
 ca1:	00 04 6a             	add    %al,(%edx,%ebp,2)
 ca4:	00 00                	add    %al,(%eax)
 ca6:	00 00                	add    %al,(%eax)
 ca8:	07                   	pop    %es
 ca9:	dc 02                	faddl  (%edx)
 cab:	00 00                	add    %al,(%eax)
 cad:	01 06                	add    %eax,(%esi)
 caf:	0d 58 05 00 00       	or     $0x558,%eax
 cb4:	04 6a                	add    $0x6a,%al
 cb6:	00 00                	add    %al,(%eax)
 cb8:	00 04 58             	add    %al,(%eax,%ebx,2)
 cbb:	05 00 00 00 09       	add    $0x9000000,%eax
 cc0:	f1                   	int1
 cc1:	04 00                	add    $0x0,%al
 cc3:	00 07                	add    %al,(%edi)
 cc5:	9c                   	pushf
 cc6:	00 00                	add    %al,(%eax)
 cc8:	00 02                	add    %al,(%edx)
 cca:	4c                   	dec    %esp
 ccb:	06                   	push   %es
 ccc:	6f                   	outsl  %ds:(%esi),(%dx)
 ccd:	05 00 00 04 6f       	add    $0x6f040000,%eax
 cd2:	05 00 00 00 09       	add    $0x9000000,%eax
 cd7:	74 05                	je     cde <PR_BOOTABLE+0xc5e>
 cd9:	00 00                	add    %al,(%eax)
 cdb:	05 01 06 ec 00       	add    $0xec0601,%eax
 ce0:	00 00                	add    %al,(%eax)
 ce2:	07                   	pop    %es
 ce3:	78 00                	js     ce5 <PR_BOOTABLE+0xc65>
 ce5:	00 00                	add    %al,(%eax)
 ce7:	02 49 06             	add    0x6(%ecx),%cl
 cea:	8d 05 00 00 04 6f    	lea    0x6f040000,%eax
 cf0:	05 00 00 00 07       	add    $0x7000000,%eax
 cf5:	90                   	nop
 cf6:	00 00                	add    %al,(%eax)
 cf8:	00 02                	add    %al,(%edx)
 cfa:	4b                   	dec    %ebx
 cfb:	06                   	push   %es
 cfc:	9f                   	lahf
 cfd:	05 00 00 04 63       	add    $0x63040000,%eax
 d02:	00 00                	add    %al,(%eax)
 d04:	00 00                	add    %al,(%eax)
 d06:	10 09                	adc    %cl,(%ecx)
 d08:	04 00                	add    $0x0,%al
 d0a:	00 41 0f             	add    %al,0xf(%ecx)
 d0d:	58                   	pop    %eax
 d0e:	05 00 00 ec 8d       	add    $0x8dec0000,%eax
 d13:	00 00                	add    %al,(%eax)
 d15:	5d                   	pop    %ebp
 d16:	00 00                	add    %al,(%eax)
 d18:	00 01                	add    %al,(%ecx)
 d1a:	9c                   	pushf
 d1b:	fc                   	cld
 d1c:	05 00 00 11 ae       	add    $0xae110000,%eax
 d21:	03 00                	add    (%eax),%eax
 d23:	00 41 27             	add    %al,0x27(%ecx)
 d26:	fc                   	cld
 d27:	05 00 00 02 91       	add    $0x91020000,%eax
 d2c:	00 0c 70             	add    %cl,(%eax,%esi,2)
 d2f:	00 43 12             	add    %al,0x12(%ebx)
 d32:	fc                   	cld
 d33:	05 00 00 ef 03       	add    $0x3ef0000,%eax
 d38:	00 00                	add    %al,(%eax)
 d3a:	e3 03                	jecxz  d3f <PR_BOOTABLE+0xcbf>
 d3c:	00 00                	add    %al,(%eax)
 d3e:	0e                   	push   %cs
 d3f:	14 05                	adc    $0x5,%al
 d41:	00 00                	add    %al,(%eax)
 d43:	44                   	inc    %esp
 d44:	6a 00                	push   $0x0
 d46:	00 00                	add    %al,(%eax)
 d48:	48                   	dec    %eax
 d49:	04 00                	add    $0x0,%al
 d4b:	00 3e                	add    %bh,(%esi)
 d4d:	04 00                	add    $0x0,%al
 d4f:	00 02                	add    %al,(%edx)
 d51:	00 8e 00 00 7b 05    	add    %cl,0x57b0000(%esi)
 d57:	00 00                	add    %al,(%eax)
 d59:	02 15 8e 00 00 0e    	add    0xe00008e,%dl
 d5f:	05 00 00 00 09       	add    $0x9000000,%eax
 d64:	bf 01 00 00 10       	mov    $0x10000001,%edi
 d69:	8e 02                	mov    (%edx),%es
 d6b:	00 00                	add    %al,(%eax)
 d6d:	2b 0a                	sub    (%edx),%ecx
 d6f:	6a 00                	push   $0x0
 d71:	00 00                	add    %al,(%eax)
 d73:	73 8d                	jae    d02 <PR_BOOTABLE+0xc82>
 d75:	00 00                	add    %al,(%eax)
 d77:	79 00                	jns    d79 <PR_BOOTABLE+0xcf9>
 d79:	00 00                	add    %al,(%eax)
 d7b:	01 9c 69 06 00 00 11 	add    %ebx,0x11000006(%ecx,%ebp,2)
 d82:	26 04 00             	es add $0x0,%al
 d85:	00 2b                	add    %ch,(%ebx)
 d87:	1f                   	pop    %ds
 d88:	6a 00                	push   $0x0
 d8a:	00 00                	add    %al,(%eax)
 d8c:	02 91 00 0c 70 68    	add    0x68700c00(%ecx),%dl
 d92:	00 2e                	add    %ch,(%esi)
 d94:	0e                   	push   %cs
 d95:	69 06 00 00 79 04    	imul   $0x4790000,(%esi),%eax
 d9b:	00 00                	add    %al,(%eax)
 d9d:	73 04                	jae    da3 <PR_BOOTABLE+0xd23>
 d9f:	00 00                	add    %al,(%eax)
 da1:	0c 65                	or     $0x65,%al
 da3:	70 68                	jo     e0d <PR_BOOTABLE+0xd8d>
 da5:	00 2e                	add    %ch,(%esi)
 da7:	13 69 06             	adc    0x6(%ecx),%ebp
 daa:	00 00                	add    %al,(%eax)
 dac:	8d 04 00             	lea    (%eax,%eax,1),%eax
 daf:	00 8b 04 00 00 02    	add    %cl,0x2000004(%ebx)
 db5:	8e 8d 00 00 20 05    	mov    0x5200000(%ebp),%cs
 dbb:	00 00                	add    %al,(%eax)
 dbd:	02 a7 8d 00 00 5d    	add    0x5d00008d(%edi),%ah
 dc3:	05 00 00 02 d5       	add    $0xd5020000,%eax
 dc8:	8d 00                	lea    (%eax),%eax
 dca:	00 20                	add    %ah,(%eax)
 dcc:	05 00 00 00 09       	add    $0x9000000,%eax
 dd1:	11 03                	adc    %eax,(%ebx)
 dd3:	00 00                	add    %al,(%eax)
 dd5:	1b 78 03             	sbb    0x3(%eax),%edi
 dd8:	00 00                	add    %al,(%eax)
 dda:	01 0a                	add    %ecx,(%edx)
 ddc:	06                   	push   %es
 ddd:	49                   	dec    %ecx
 dde:	8e 00                	mov    (%eax),%es
 de0:	00 8d 00 00 00 01    	add    %cl,0x1000000(%ebp)
 de6:	9c                   	pushf
 de7:	43                   	inc    %ebx
 de8:	07                   	pop    %es
 de9:	00 00                	add    %al,(%eax)
 deb:	12 64 65 76          	adc    0x76(%ebp,%eiz,2),%ah
 def:	00 19                	add    %bl,(%ecx)
 df1:	6a 00                	push   $0x0
 df3:	00 00                	add    %al,(%eax)
 df5:	95                   	xchg   %eax,%ebp
 df6:	04 00                	add    $0x0,%al
 df8:	00 93 04 00 00 12    	add    %dl,0x12000004(%ebx)
 dfe:	6d                   	insl   (%dx),%es:(%edi)
 dff:	62 72 00             	bound  %esi,0x0(%edx)
 e02:	25 43 07 00 00       	and    $0x743,%eax
 e07:	a2 04 00 00 9e       	mov    %al,0x9e000004
 e0c:	04 00                	add    $0x0,%al
 e0e:	00 1c ae             	add    %bl,(%esi,%ebp,4)
 e11:	03 00                	add    (%eax),%eax
 e13:	00 01                	add    %al,(%ecx)
 e15:	0a 37                	or     (%edi),%dh
 e17:	fc                   	cld
 e18:	05 00 00 b7 04       	add    $0x4b70000,%eax
 e1d:	00 00                	add    %al,(%eax)
 e1f:	b3 04                	mov    $0x4,%bl
 e21:	00 00                	add    %al,(%eax)
 e23:	0c 69                	or     $0x69,%al
 e25:	00 10                	add    %dl,(%eax)
 e27:	09 63 00             	or     %esp,0x0(%ebx)
 e2a:	00 00                	add    %al,(%eax)
 e2c:	cc                   	int3
 e2d:	04 00                	add    $0x0,%al
 e2f:	00 c8                	add    %cl,%al
 e31:	04 00                	add    $0x0,%al
 e33:	00 0e                	add    %cl,(%esi)
 e35:	6b 03 00             	imul   $0x0,(%ebx),%eax
 e38:	00 11                	add    %dl,(%ecx)
 e3a:	6a 00                	push   $0x0
 e3c:	00 00                	add    %al,(%eax)
 e3e:	e2 04                	loop   e44 <PR_BOOTABLE+0xdc4>
 e40:	00 00                	add    %al,(%eax)
 e42:	dc 04 00             	faddl  (%eax,%eax,1)
 e45:	00 0e                	add    %cl,(%esi)
 e47:	7f 02                	jg     e4b <PR_BOOTABLE+0xdcb>
 e49:	00 00                	add    %al,(%eax)
 e4b:	1f                   	pop    %ds
 e4c:	6a 00                	push   $0x0
 e4e:	00 00                	add    %al,(%eax)
 e50:	fe 04 00             	incb   (%eax,%eax,1)
 e53:	00 fa                	add    %bh,%dl
 e55:	04 00                	add    $0x0,%al
 e57:	00 02                	add    %al,(%edx)
 e59:	5b                   	pop    %ebx
 e5a:	8e 00                	mov    (%eax),%es
 e5c:	00 8d 05 00 00 02    	add    %cl,0x2000005(%ebp)
 e62:	65 8e 00             	mov    %gs:(%eax),%es
 e65:	00 7b 05             	add    %bh,0x5(%ebx)
 e68:	00 00                	add    %al,(%eax)
 e6a:	02 93 8e 00 00 5d    	add    0x5d00008e(%ebx),%dl
 e70:	05 00 00 02 9a       	add    $0x9a020000,%eax
 e75:	8e 00                	mov    (%eax),%es
 e77:	00 9f 05 00 00 02    	add    %bl,0x2000005(%edi)
 e7d:	a4                   	movsb  %ds:(%esi),%es:(%edi)
 e7e:	8e 00                	mov    (%eax),%es
 e80:	00 7b 05             	add    %bh,0x5(%ebx)
 e83:	00 00                	add    %al,(%eax)
 e85:	02 aa 8e 00 00 01    	add    0x100008e(%edx),%ch
 e8b:	06                   	push   %es
 e8c:	00 00                	add    %al,(%eax)
 e8e:	02 b6 8e 00 00 7b    	add    0x7b00008e(%esi),%dh
 e94:	05 00 00 02 c1       	add    $0xc1020000,%eax
 e99:	8e 00                	mov    (%eax),%es
 e9b:	00 41 05             	add    %al,0x5(%ecx)
 e9e:	00 00                	add    %al,(%eax)
 ea0:	1d d6 8e 00 00       	sbb    $0x8ed6,%eax
 ea5:	5d                   	pop    %ebp
 ea6:	05 00 00 00 09       	add    $0x9000000,%eax
 eab:	78 01                	js     eae <PR_BOOTABLE+0xe2e>
 ead:	00 00                	add    %al,(%eax)
 eaf:	00 20                	add    %ah,(%eax)
 eb1:	00 00                	add    %al,(%eax)
 eb3:	00 05 00 01 04 5d    	add    %al,0x5d040100
 eb9:	04 00                	add    $0x0,%al
 ebb:	00 01                	add    %al,(%ecx)
 ebd:	19 06                	sbb    %eax,(%esi)
 ebf:	00 00                	add    %al,(%eax)
 ec1:	d6                   	salc
 ec2:	8e 00                	mov    (%eax),%es
 ec4:	00 10                	add    %dl,(%eax)
 ec6:	42                   	inc    %edx
 ec7:	05 00 00 13 00       	add    $0x130000,%eax
 ecc:	00 00                	add    %al,(%eax)
 ece:	5c                   	pop    %esp
 ecf:	00 00                	add    %al,(%eax)
 ed1:	00 01                	add    %al,(%ecx)
 ed3:	80                   	.byte 0x80

Disassembly of section .debug_abbrev:

00000000 <.debug_abbrev>:
   0:	01 11                	add    %edx,(%ecx)
   2:	00 10                	add    %dl,(%eax)
   4:	17                   	pop    %ss
   5:	11 01                	adc    %eax,(%ecx)
   7:	12 0f                	adc    (%edi),%cl
   9:	03 0e                	add    (%esi),%ecx
   b:	1b 0e                	sbb    (%esi),%ecx
   d:	25 0e 13 05 00       	and    $0x5130e,%eax
  12:	00 00                	add    %al,(%eax)
  14:	01 05 00 31 13 02    	add    %eax,0x2133100
  1a:	17                   	pop    %ss
  1b:	b7 42                	mov    $0x42,%bh
  1d:	17                   	pop    %ss
  1e:	00 00                	add    %al,(%eax)
  20:	02 2e                	add    (%esi),%ch
  22:	01 3f                	add    %edi,(%edi)
  24:	19 03                	sbb    %eax,(%ebx)
  26:	0e                   	push   %cs
  27:	3a 21                	cmp    (%ecx),%ah
  29:	01 3b                	add    %edi,(%ebx)
  2b:	0b 39                	or     (%ecx),%edi
  2d:	21 06                	and    %eax,(%esi)
  2f:	27                   	daa
  30:	19 11                	sbb    %edx,(%ecx)
  32:	01 12                	add    %edx,(%edx)
  34:	06                   	push   %es
  35:	40                   	inc    %eax
  36:	18 7a 19             	sbb    %bh,0x19(%edx)
  39:	01 13                	add    %edx,(%ebx)
  3b:	00 00                	add    %al,(%eax)
  3d:	03 05 00 03 08 3a    	add    0x3a080300,%eax
  43:	21 01                	and    %eax,(%ecx)
  45:	3b 0b                	cmp    (%ebx),%ecx
  47:	39 0b                	cmp    %ecx,(%ebx)
  49:	49                   	dec    %ecx
  4a:	13 02                	adc    (%edx),%eax
  4c:	18 00                	sbb    %al,(%eax)
  4e:	00 04 48             	add    %al,(%eax,%ecx,2)
  51:	00 7d 01             	add    %bh,0x1(%ebp)
  54:	7f 13                	jg     69 <PROT_MODE_DSEG+0x59>
  56:	00 00                	add    %al,(%eax)
  58:	05 24 00 0b 0b       	add    $0xb0b0024,%eax
  5d:	3e 0b 03             	or     %ds:(%ebx),%eax
  60:	0e                   	push   %cs
  61:	00 00                	add    %al,(%eax)
  63:	06                   	push   %es
  64:	05 00 03 08 3a       	add    $0x3a080300,%eax
  69:	21 01                	and    %eax,(%ecx)
  6b:	3b 0b                	cmp    (%ebx),%ecx
  6d:	39 0b                	cmp    %ecx,(%ebx)
  6f:	49                   	dec    %ecx
  70:	13 02                	adc    (%edx),%eax
  72:	17                   	pop    %ss
  73:	b7 42                	mov    $0x42,%bh
  75:	17                   	pop    %ss
  76:	00 00                	add    %al,(%eax)
  78:	07                   	pop    %es
  79:	34 00                	xor    $0x0,%al
  7b:	03 08                	add    (%eax),%ecx
  7d:	3a 21                	cmp    (%ecx),%ah
  7f:	01 3b                	add    %edi,(%ebx)
  81:	0b 39                	or     (%ecx),%edi
  83:	0b 49 13             	or     0x13(%ecx),%ecx
  86:	02 17                	add    (%edi),%dl
  88:	b7 42                	mov    $0x42,%bh
  8a:	17                   	pop    %ss
  8b:	00 00                	add    %al,(%eax)
  8d:	08 1d 01 31 13 52    	or     %bl,0x52133101
  93:	01 b8 42 0b 11 01    	add    %edi,0x1110b42(%eax)
  99:	12 06                	adc    (%esi),%al
  9b:	58                   	pop    %eax
  9c:	21 01                	and    %eax,(%ecx)
  9e:	59                   	pop    %ecx
  9f:	0b 57 21             	or     0x21(%edi),%edx
  a2:	05 01 13 00 00       	add    $0x1301,%eax
  a7:	09 05 00 03 0e 3a    	or     %eax,0x3a0e0300
  ad:	21 02                	and    %eax,(%edx)
  af:	3b 0b                	cmp    (%ebx),%ecx
  b1:	39 0b                	cmp    %ecx,(%ebx)
  b3:	49                   	dec    %ecx
  b4:	13 00                	adc    (%eax),%eax
  b6:	00 0a                	add    %cl,(%edx)
  b8:	05 00 03 0e 3a       	add    $0x3a0e0300,%eax
  bd:	21 01                	and    %eax,(%ecx)
  bf:	3b 0b                	cmp    (%ebx),%ecx
  c1:	39 0b                	cmp    %ecx,(%ebx)
  c3:	49                   	dec    %ecx
  c4:	13 02                	adc    (%edx),%eax
  c6:	17                   	pop    %ss
  c7:	b7 42                	mov    $0x42,%bh
  c9:	17                   	pop    %ss
  ca:	00 00                	add    %al,(%eax)
  cc:	0b 05 00 03 0e 3a    	or     0x3a0e0300,%eax
  d2:	21 01                	and    %eax,(%ecx)
  d4:	3b 0b                	cmp    (%ebx),%ecx
  d6:	39 0b                	cmp    %ecx,(%ebx)
  d8:	49                   	dec    %ecx
  d9:	13 02                	adc    (%edx),%eax
  db:	18 00                	sbb    %al,(%eax)
  dd:	00 0c 16             	add    %cl,(%esi,%edx,1)
  e0:	00 03                	add    %al,(%ebx)
  e2:	0e                   	push   %cs
  e3:	3a 21                	cmp    (%ecx),%ah
  e5:	02 3b                	add    (%ebx),%bh
  e7:	0b 39                	or     (%ecx),%edi
  e9:	21 1c 49             	and    %ebx,(%ecx,%ecx,2)
  ec:	13 00                	adc    (%eax),%eax
  ee:	00 0d 0f 00 0b 21    	add    %cl,0x210b000f
  f4:	04 49                	add    $0x49,%al
  f6:	13 00                	adc    (%eax),%eax
  f8:	00 0e                	add    %cl,(%esi)
  fa:	34 00                	xor    $0x0,%al
  fc:	03 08                	add    (%eax),%ecx
  fe:	3a 21                	cmp    (%ecx),%ah
 100:	01 3b                	add    %edi,(%ebx)
 102:	0b 39                	or     (%ecx),%edi
 104:	0b 49 13             	or     0x13(%ecx),%ecx
 107:	02 18                	add    (%eax),%bl
 109:	00 00                	add    %al,(%eax)
 10b:	0f 01 01             	sgdtl  (%ecx)
 10e:	49                   	dec    %ecx
 10f:	13 01                	adc    (%ecx),%eax
 111:	13 00                	adc    (%eax),%eax
 113:	00 10                	add    %dl,(%eax)
 115:	21 00                	and    %eax,(%eax)
 117:	49                   	dec    %ecx
 118:	13 2f                	adc    (%edi),%ebp
 11a:	0b 00                	or     (%eax),%eax
 11c:	00 11                	add    %dl,(%ecx)
 11e:	1d 01 31 13 52       	sbb    $0x52133101,%eax
 123:	01 b8 42 0b 55 17    	add    %edi,0x17550b42(%eax)
 129:	58                   	pop    %eax
 12a:	21 01                	and    %eax,(%ecx)
 12c:	59                   	pop    %ecx
 12d:	0b 57 21             	or     0x21(%edi),%edx
 130:	05 01 13 00 00       	add    $0x1301,%eax
 135:	12 34 00             	adc    (%eax,%eax,1),%dh
 138:	03 0e                	add    (%esi),%ecx
 13a:	3a 21                	cmp    (%ecx),%ah
 13c:	01 3b                	add    %edi,(%ebx)
 13e:	0b 39                	or     (%ecx),%edi
 140:	0b 49 13             	or     0x13(%ecx),%ecx
 143:	3f                   	aas
 144:	19 02                	sbb    %eax,(%edx)
 146:	18 00                	sbb    %al,(%eax)
 148:	00 13                	add    %dl,(%ebx)
 14a:	34 00                	xor    $0x0,%al
 14c:	03 0e                	add    (%esi),%ecx
 14e:	3a 21                	cmp    (%ecx),%ah
 150:	01 3b                	add    %edi,(%ebx)
 152:	0b 39                	or     (%ecx),%edi
 154:	0b 49 13             	or     0x13(%ecx),%ecx
 157:	02 17                	add    (%edi),%dl
 159:	b7 42                	mov    $0x42,%bh
 15b:	17                   	pop    %ss
 15c:	00 00                	add    %al,(%eax)
 15e:	14 34                	adc    $0x34,%al
 160:	00 31                	add    %dh,(%ecx)
 162:	13 00                	adc    (%eax),%eax
 164:	00 15 48 00 7d 01    	add    %dl,0x17d0048
 16a:	82 01 19             	addb   $0x19,(%ecx)
 16d:	7f 13                	jg     182 <PR_BOOTABLE+0x102>
 16f:	00 00                	add    %al,(%eax)
 171:	16                   	push   %ss
 172:	2e 01 3f             	add    %edi,%cs:(%edi)
 175:	19 03                	sbb    %eax,(%ebx)
 177:	0e                   	push   %cs
 178:	3a 21                	cmp    (%ecx),%ah
 17a:	01 3b                	add    %edi,(%ebx)
 17c:	0b 39                	or     (%ecx),%edi
 17e:	21 05 27 19 49 13    	and    %eax,0x13491927
 184:	11 01                	adc    %eax,(%ecx)
 186:	12 06                	adc    (%esi),%al
 188:	40                   	inc    %eax
 189:	18 7a 19             	sbb    %bh,0x19(%edx)
 18c:	01 13                	add    %edx,(%ebx)
 18e:	00 00                	add    %al,(%eax)
 190:	17                   	pop    %ss
 191:	11 01                	adc    %eax,(%ecx)
 193:	25 0e 13 0b 03       	and    $0x30b130e,%eax
 198:	1f                   	pop    %ds
 199:	1b 1f                	sbb    (%edi),%ebx
 19b:	11 01                	adc    %eax,(%ecx)
 19d:	12 06                	adc    (%esi),%al
 19f:	10 17                	adc    %dl,(%edi)
 1a1:	00 00                	add    %al,(%eax)
 1a3:	18 24 00             	sbb    %ah,(%eax,%eax,1)
 1a6:	0b 0b                	or     (%ebx),%ecx
 1a8:	3e 0b 03             	or     %ds:(%ebx),%eax
 1ab:	08 00                	or     %al,(%eax)
 1ad:	00 19                	add    %bl,(%ecx)
 1af:	35 00 49 13 00       	xor    $0x134900,%eax
 1b4:	00 1a                	add    %bl,(%edx)
 1b6:	26 00 49 13          	add    %cl,%es:0x13(%ecx)
 1ba:	00 00                	add    %al,(%eax)
 1bc:	1b 34 00             	sbb    (%eax,%eax,1),%esi
 1bf:	03 0e                	add    (%esi),%ecx
 1c1:	3a 0b                	cmp    (%ebx),%cl
 1c3:	3b 0b                	cmp    (%ebx),%ecx
 1c5:	39 0b                	cmp    %ecx,(%ebx)
 1c7:	49                   	dec    %ecx
 1c8:	13 02                	adc    (%edx),%eax
 1ca:	18 00                	sbb    %al,(%eax)
 1cc:	00 1c 1d 01 31 13 52 	add    %bl,0x52133101(,%ebx,1)
 1d3:	01 b8 42 0b 11 01    	add    %edi,0x1110b42(%eax)
 1d9:	12 06                	adc    (%esi),%al
 1db:	58                   	pop    %eax
 1dc:	0b 59 0b             	or     0xb(%ecx),%ebx
 1df:	57                   	push   %edi
 1e0:	0b b6 42 0b 00 00    	or     0xb42(%esi),%esi
 1e6:	1d 1d 01 31 13       	sbb    $0x1331011d,%eax
 1eb:	52                   	push   %edx
 1ec:	01 b8 42 0b 55 17    	add    %edi,0x17550b42(%eax)
 1f2:	58                   	pop    %eax
 1f3:	0b 59 0b             	or     0xb(%ecx),%ebx
 1f6:	57                   	push   %edi
 1f7:	0b b6 42 0b 00 00    	or     0xb42(%esi),%esi
 1fd:	1e                   	push   %ds
 1fe:	1d 01 31 13 52       	sbb    $0x52133101,%eax
 203:	01 b8 42 0b 11 01    	add    %edi,0x1110b42(%eax)
 209:	12 06                	adc    (%esi),%al
 20b:	58                   	pop    %eax
 20c:	0b 59 0b             	or     0xb(%ecx),%ebx
 20f:	57                   	push   %edi
 210:	0b 00                	or     (%eax),%eax
 212:	00 1f                	add    %bl,(%edi)
 214:	0f 00 0b             	str    (%ebx)
 217:	0b 00                	or     (%eax),%eax
 219:	00 20                	add    %ah,(%eax)
 21b:	2e 00 03             	add    %al,%cs:(%ebx)
 21e:	0e                   	push   %cs
 21f:	3a 0b                	cmp    (%ebx),%cl
 221:	3b 0b                	cmp    (%ebx),%ecx
 223:	39 0b                	cmp    %ecx,(%ebx)
 225:	27                   	daa
 226:	19 20                	sbb    %esp,(%eax)
 228:	0b 00                	or     (%eax),%eax
 22a:	00 21                	add    %ah,(%ecx)
 22c:	2e 01 03             	add    %eax,%cs:(%ebx)
 22f:	0e                   	push   %cs
 230:	3a 0b                	cmp    (%ebx),%cl
 232:	3b 0b                	cmp    (%ebx),%ecx
 234:	39 0b                	cmp    %ecx,(%ebx)
 236:	27                   	daa
 237:	19 20                	sbb    %esp,(%eax)
 239:	0b 01                	or     (%ecx),%eax
 23b:	13 00                	adc    (%eax),%eax
 23d:	00 22                	add    %ah,(%edx)
 23f:	05 00 03 08 3a       	add    $0x3a080300,%eax
 244:	0b 3b                	or     (%ebx),%edi
 246:	0b 39                	or     (%ecx),%edi
 248:	0b 49 13             	or     0x13(%ecx),%ecx
 24b:	00 00                	add    %al,(%eax)
 24d:	23 2e                	and    (%esi),%ebp
 24f:	01 03                	add    %eax,(%ebx)
 251:	08 3a                	or     %bh,(%edx)
 253:	0b 3b                	or     (%ebx),%edi
 255:	0b 39                	or     (%ecx),%edi
 257:	0b 27                	or     (%edi),%esp
 259:	19 49 13             	sbb    %ecx,0x13(%ecx)
 25c:	20 0b                	and    %cl,(%ebx)
 25e:	01 13                	add    %edx,(%ebx)
 260:	00 00                	add    %al,(%eax)
 262:	24 34                	and    $0x34,%al
 264:	00 03                	add    %al,(%ebx)
 266:	0e                   	push   %cs
 267:	3a 0b                	cmp    (%ebx),%cl
 269:	3b 0b                	cmp    (%ebx),%ecx
 26b:	39 0b                	cmp    %ecx,(%ebx)
 26d:	49                   	dec    %ecx
 26e:	13 00                	adc    (%eax),%eax
 270:	00 25 2e 01 03 0e    	add    %ah,0xe03012e
 276:	3a 0b                	cmp    (%ebx),%cl
 278:	3b 0b                	cmp    (%ebx),%ecx
 27a:	39 0b                	cmp    %ecx,(%ebx)
 27c:	27                   	daa
 27d:	19 20                	sbb    %esp,(%eax)
 27f:	0b 00                	or     (%eax),%eax
 281:	00 00                	add    %al,(%eax)
 283:	01 0d 00 03 0e 3a    	add    %ecx,0x3a0e0300
 289:	21 02                	and    %eax,(%edx)
 28b:	3b 0b                	cmp    (%ebx),%ecx
 28d:	39 0b                	cmp    %ecx,(%ebx)
 28f:	49                   	dec    %ecx
 290:	13 38                	adc    (%eax),%edi
 292:	0b 00                	or     (%eax),%eax
 294:	00 02                	add    %al,(%edx)
 296:	48                   	dec    %eax
 297:	00 7d 01             	add    %bh,0x1(%ebp)
 29a:	7f 13                	jg     2af <PR_BOOTABLE+0x22f>
 29c:	00 00                	add    %al,(%eax)
 29e:	03 16                	add    (%esi),%edx
 2a0:	00 03                	add    %al,(%ebx)
 2a2:	0e                   	push   %cs
 2a3:	3a 21                	cmp    (%ecx),%ah
 2a5:	02 3b                	add    (%ebx),%bh
 2a7:	0b 39                	or     (%ecx),%edi
 2a9:	0b 49 13             	or     0x13(%ecx),%ecx
 2ac:	00 00                	add    %al,(%eax)
 2ae:	04 05                	add    $0x5,%al
 2b0:	00 49 13             	add    %cl,0x13(%ecx)
 2b3:	00 00                	add    %al,(%eax)
 2b5:	05 24 00 0b 0b       	add    $0xb0b0024,%eax
 2ba:	3e 0b 03             	or     %ds:(%ebx),%eax
 2bd:	0e                   	push   %cs
 2be:	00 00                	add    %al,(%eax)
 2c0:	06                   	push   %es
 2c1:	01 01                	add    %eax,(%ecx)
 2c3:	49                   	dec    %ecx
 2c4:	13 01                	adc    (%ecx),%eax
 2c6:	13 00                	adc    (%eax),%eax
 2c8:	00 07                	add    %al,(%edi)
 2ca:	2e 01 3f             	add    %edi,%cs:(%edi)
 2cd:	19 03                	sbb    %eax,(%ebx)
 2cf:	0e                   	push   %cs
 2d0:	3a 0b                	cmp    (%ebx),%cl
 2d2:	3b 0b                	cmp    (%ebx),%ecx
 2d4:	39 0b                	cmp    %ecx,(%ebx)
 2d6:	27                   	daa
 2d7:	19 3c 19             	sbb    %edi,(%ecx,%ebx,1)
 2da:	01 13                	add    %edx,(%ebx)
 2dc:	00 00                	add    %al,(%eax)
 2de:	08 21                	or     %ah,(%ecx)
 2e0:	00 49 13             	add    %cl,0x13(%ecx)
 2e3:	2f                   	das
 2e4:	0b 00                	or     (%eax),%eax
 2e6:	00 09                	add    %cl,(%ecx)
 2e8:	0f 00 0b             	str    (%ebx)
 2eb:	21 04 49             	and    %eax,(%ecx,%ecx,2)
 2ee:	13 00                	adc    (%eax),%eax
 2f0:	00 0a                	add    %cl,(%edx)
 2f2:	13 01                	adc    (%ecx),%eax
 2f4:	0b 0b                	or     (%ebx),%ecx
 2f6:	3a 21                	cmp    (%ecx),%ah
 2f8:	02 3b                	add    (%ebx),%bh
 2fa:	0b 39                	or     (%ecx),%edi
 2fc:	0b 01                	or     (%ecx),%eax
 2fe:	13 00                	adc    (%eax),%eax
 300:	00 0b                	add    %cl,(%ebx)
 302:	13 01                	adc    (%ecx),%eax
 304:	03 0e                	add    (%esi),%ecx
 306:	0b 0b                	or     (%ebx),%ecx
 308:	3a 21                	cmp    (%ecx),%ah
 30a:	02 3b                	add    (%ebx),%bh
 30c:	0b 39                	or     (%ecx),%edi
 30e:	21 10                	and    %edx,(%eax)
 310:	01 13                	add    %edx,(%ebx)
 312:	00 00                	add    %al,(%eax)
 314:	0c 34                	or     $0x34,%al
 316:	00 03                	add    %al,(%ebx)
 318:	08 3a                	or     %bh,(%edx)
 31a:	21 01                	and    %eax,(%ecx)
 31c:	3b 0b                	cmp    (%ebx),%ecx
 31e:	39 0b                	cmp    %ecx,(%ebx)
 320:	49                   	dec    %ecx
 321:	13 02                	adc    (%edx),%eax
 323:	17                   	pop    %ss
 324:	b7 42                	mov    $0x42,%bh
 326:	17                   	pop    %ss
 327:	00 00                	add    %al,(%eax)
 329:	0d 0d 00 03 0e       	or     $0xe03000d,%eax
 32e:	3a 21                	cmp    (%ecx),%ah
 330:	02 3b                	add    (%ebx),%bh
 332:	0b 39                	or     (%ecx),%edi
 334:	0b 49 13             	or     0x13(%ecx),%ecx
 337:	38 05 00 00 0e 34    	cmp    %al,0x340e0000
 33d:	00 03                	add    %al,(%ebx)
 33f:	0e                   	push   %cs
 340:	3a 21                	cmp    (%ecx),%ah
 342:	01 3b                	add    %edi,(%ebx)
 344:	0b 39                	or     (%ecx),%edi
 346:	21 0e                	and    %ecx,(%esi)
 348:	49                   	dec    %ecx
 349:	13 02                	adc    (%edx),%eax
 34b:	17                   	pop    %ss
 34c:	b7 42                	mov    $0x42,%bh
 34e:	17                   	pop    %ss
 34f:	00 00                	add    %al,(%eax)
 351:	0f 0d 00             	prefetch (%eax)
 354:	03 08                	add    (%eax),%ecx
 356:	3a 21                	cmp    (%ecx),%ah
 358:	02 3b                	add    (%ebx),%bh
 35a:	0b 39                	or     (%ecx),%edi
 35c:	0b 49 13             	or     0x13(%ecx),%ecx
 35f:	38 0b                	cmp    %cl,(%ebx)
 361:	00 00                	add    %al,(%eax)
 363:	10 2e                	adc    %ch,(%esi)
 365:	01 3f                	add    %edi,(%edi)
 367:	19 03                	sbb    %eax,(%ebx)
 369:	0e                   	push   %cs
 36a:	3a 21                	cmp    (%ecx),%ah
 36c:	01 3b                	add    %edi,(%ebx)
 36e:	0b 39                	or     (%ecx),%edi
 370:	0b 27                	or     (%edi),%esp
 372:	19 49 13             	sbb    %ecx,0x13(%ecx)
 375:	11 01                	adc    %eax,(%ecx)
 377:	12 06                	adc    (%esi),%al
 379:	40                   	inc    %eax
 37a:	18 7a 19             	sbb    %bh,0x19(%edx)
 37d:	01 13                	add    %edx,(%ebx)
 37f:	00 00                	add    %al,(%eax)
 381:	11 05 00 03 0e 3a    	adc    %eax,0x3a0e0300
 387:	21 01                	and    %eax,(%ecx)
 389:	3b 0b                	cmp    (%ebx),%ecx
 38b:	39 0b                	cmp    %ecx,(%ebx)
 38d:	49                   	dec    %ecx
 38e:	13 02                	adc    (%edx),%eax
 390:	18 00                	sbb    %al,(%eax)
 392:	00 12                	add    %dl,(%edx)
 394:	05 00 03 08 3a       	add    $0x3a080300,%eax
 399:	21 01                	and    %eax,(%ecx)
 39b:	3b 21                	cmp    (%ecx),%esp
 39d:	0a 39                	or     (%ecx),%bh
 39f:	0b 49 13             	or     0x13(%ecx),%ecx
 3a2:	02 17                	add    (%edi),%dl
 3a4:	b7 42                	mov    $0x42,%bh
 3a6:	17                   	pop    %ss
 3a7:	00 00                	add    %al,(%eax)
 3a9:	13 11                	adc    (%ecx),%edx
 3ab:	01 25 0e 13 0b 03    	add    %esp,0x30b130e
 3b1:	1f                   	pop    %ds
 3b2:	1b 1f                	sbb    (%edi),%ebx
 3b4:	11 01                	adc    %eax,(%ecx)
 3b6:	12 06                	adc    (%esi),%al
 3b8:	10 17                	adc    %dl,(%edi)
 3ba:	00 00                	add    %al,(%eax)
 3bc:	14 24                	adc    $0x24,%al
 3be:	00 0b                	add    %cl,(%ebx)
 3c0:	0b 3e                	or     (%esi),%edi
 3c2:	0b 03                	or     (%ebx),%eax
 3c4:	08 00                	or     %al,(%eax)
 3c6:	00 15 13 01 03 08    	add    %dl,0x8030113
 3cc:	0b 05 3a 0b 3b 0b    	or     0xb3b0b3a,%eax
 3d2:	39 0b                	cmp    %ecx,(%ebx)
 3d4:	01 13                	add    %edx,(%ebx)
 3d6:	00 00                	add    %al,(%eax)
 3d8:	16                   	push   %ss
 3d9:	21 00                	and    %eax,(%eax)
 3db:	49                   	dec    %ecx
 3dc:	13 2f                	adc    (%edi),%ebp
 3de:	05 00 00 17 17       	add    $0x17170000,%eax
 3e3:	01 0b                	add    %ecx,(%ebx)
 3e5:	0b 3a                	or     (%edx),%edi
 3e7:	0b 3b                	or     (%ebx),%edi
 3e9:	0b 39                	or     (%ecx),%edi
 3eb:	0b 01                	or     (%ecx),%eax
 3ed:	13 00                	adc    (%eax),%eax
 3ef:	00 18                	add    %bl,(%eax)
 3f1:	0d 00 03 0e 3a       	or     $0x3a0e0300,%eax
 3f6:	0b 3b                	or     (%ebx),%edi
 3f8:	0b 39                	or     (%ecx),%edi
 3fa:	0b 49 13             	or     0x13(%ecx),%ecx
 3fd:	00 00                	add    %al,(%eax)
 3ff:	19 0d 00 03 08 3a    	sbb    %ecx,0x3a080300
 405:	0b 3b                	or     (%ebx),%edi
 407:	0b 39                	or     (%ecx),%edi
 409:	0b 49 13             	or     0x13(%ecx),%ecx
 40c:	00 00                	add    %al,(%eax)
 40e:	1a 34 00             	sbb    (%eax,%eax,1),%dh
 411:	03 0e                	add    (%esi),%ecx
 413:	3a 0b                	cmp    (%ebx),%cl
 415:	3b 0b                	cmp    (%ebx),%ecx
 417:	39 0b                	cmp    %ecx,(%ebx)
 419:	49                   	dec    %ecx
 41a:	13 3f                	adc    (%edi),%edi
 41c:	19 02                	sbb    %eax,(%edx)
 41e:	18 00                	sbb    %al,(%eax)
 420:	00 1b                	add    %bl,(%ebx)
 422:	2e 01 3f             	add    %edi,%cs:(%edi)
 425:	19 03                	sbb    %eax,(%ebx)
 427:	0e                   	push   %cs
 428:	3a 0b                	cmp    (%ebx),%cl
 42a:	3b 0b                	cmp    (%ebx),%ecx
 42c:	39 0b                	cmp    %ecx,(%ebx)
 42e:	27                   	daa
 42f:	19 11                	sbb    %edx,(%ecx)
 431:	01 12                	add    %edx,(%edx)
 433:	06                   	push   %es
 434:	40                   	inc    %eax
 435:	18 7a 19             	sbb    %bh,0x19(%edx)
 438:	01 13                	add    %edx,(%ebx)
 43a:	00 00                	add    %al,(%eax)
 43c:	1c 05                	sbb    $0x5,%al
 43e:	00 03                	add    %al,(%ebx)
 440:	0e                   	push   %cs
 441:	3a 0b                	cmp    (%ebx),%cl
 443:	3b 0b                	cmp    (%ebx),%ecx
 445:	39 0b                	cmp    %ecx,(%ebx)
 447:	49                   	dec    %ecx
 448:	13 02                	adc    (%edx),%eax
 44a:	17                   	pop    %ss
 44b:	b7 42                	mov    $0x42,%bh
 44d:	17                   	pop    %ss
 44e:	00 00                	add    %al,(%eax)
 450:	1d 48 00 7d 01       	sbb    $0x17d0048,%eax
 455:	82 01 19             	addb   $0x19,(%ecx)
 458:	7f 13                	jg     46d <PR_BOOTABLE+0x3ed>
 45a:	00 00                	add    %al,(%eax)
 45c:	00 01                	add    %al,(%ecx)
 45e:	11 00                	adc    %eax,(%eax)
 460:	10 17                	adc    %dl,(%edi)
 462:	11 01                	adc    %eax,(%ecx)
 464:	12 0f                	adc    (%edi),%cl
 466:	03 0e                	add    (%esi),%ecx
 468:	1b 0e                	sbb    (%esi),%ecx
 46a:	25 0e 13 05 00       	and    $0x5130e,%eax
 46f:	00 00                	add    %al,(%eax)

Disassembly of section .debug_line:

00000000 <.debug_line>:
   0:	83 00 00             	addl   $0x0,(%eax)
   3:	00 05 00 04 00 2e    	add    %al,0x2e000400
   9:	00 00                	add    %al,(%eax)
   b:	00 01                	add    %al,(%ecx)
   d:	01 01                	add    %eax,(%ecx)
   f:	fb                   	sti
  10:	0e                   	push   %cs
  11:	0d 00 01 01 01       	or     $0x1010100,%eax
  16:	01 00                	add    %eax,(%eax)
  18:	00 00                	add    %al,(%eax)
  1a:	01 00                	add    %eax,(%eax)
  1c:	00 01                	add    %al,(%ecx)
  1e:	01 01                	add    %eax,(%ecx)
  20:	1f                   	pop    %ds
  21:	02 00                	add    (%eax),%al
  23:	00 00                	add    %al,(%eax)
  25:	00 49 00             	add    %cl,0x0(%ecx)
  28:	00 00                	add    %al,(%eax)
  2a:	02 01                	add    (%ecx),%al
  2c:	1f                   	pop    %ds
  2d:	02 0f                	add    (%edi),%cl
  2f:	02 54 00 00          	add    0x0(%eax,%eax,1),%dl
  33:	00 01                	add    %al,(%ecx)
  35:	54                   	push   %esp
  36:	00 00                	add    %al,(%eax)
  38:	00 01                	add    %al,(%ecx)
  3a:	00 05 02 00 7e 00    	add    %al,0x7e0002
  40:	00 03                	add    %al,(%ebx)
  42:	29 01                	sub    %eax,(%ecx)
  44:	21 24 2f             	and    %esp,(%edi,%ebp,1)
  47:	2f                   	das
  48:	2f                   	das
  49:	2f                   	das
  4a:	30 2f                	xor    %ch,(%edi)
  4c:	2f                   	das
  4d:	2f                   	das
  4e:	2f                   	das
  4f:	34 3d                	xor    $0x3d,%al
  51:	42                   	inc    %edx
  52:	3d 67 3e 67 67       	cmp    $0x67673e67,%eax
  57:	30 2f                	xor    %ch,(%edi)
  59:	67 30 83 3d 4b       	xor    %al,0x4b3d(%bp,%di)
  5e:	2f                   	das
  5f:	30 2f                	xor    %ch,(%edi)
  61:	3d 2f 30 3d 3d       	cmp    $0x3d3d302f,%eax
  66:	31 26                	xor    %esp,(%esi)
  68:	59                   	pop    %ecx
  69:	3d 4b 40 5c 4b       	cmp    $0x4b5c404b,%eax
  6e:	2f                   	das
  6f:	2f                   	das
  70:	2f                   	das
  71:	2f                   	das
  72:	34 59                	xor    $0x59,%al
  74:	59                   	pop    %ecx
  75:	59                   	pop    %ecx
  76:	21 5b 27             	and    %ebx,0x27(%ebx)
  79:	21 30                	and    %esi,(%eax)
  7b:	21 2f                	and    %ebp,(%edi)
  7d:	2f                   	das
  7e:	2f                   	das
  7f:	30 21                	xor    %ah,(%ecx)
  81:	02 fc                	add    %ah,%bh
  83:	18 00                	sbb    %al,(%eax)
  85:	01 01                	add    %eax,(%ecx)
  87:	ed                   	in     (%dx),%eax
  88:	03 00                	add    (%eax),%eax
  8a:	00 05 00 04 00 33    	add    %al,0x33000400
  90:	00 00                	add    %al,(%eax)
  92:	00 01                	add    %al,(%ecx)
  94:	01 01                	add    %eax,(%ecx)
  96:	fb                   	sti
  97:	0e                   	push   %cs
  98:	0d 00 01 01 01       	or     $0x1010100,%eax
  9d:	01 00                	add    %eax,(%eax)
  9f:	00 00                	add    %al,(%eax)
  a1:	01 00                	add    %eax,(%eax)
  a3:	00 01                	add    %al,(%ecx)
  a5:	01 01                	add    %eax,(%ecx)
  a7:	1f                   	pop    %ds
  a8:	02 00                	add    (%eax),%al
  aa:	00 00                	add    %al,(%eax)
  ac:	00 49 00             	add    %cl,0x0(%ecx)
  af:	00 00                	add    %al,(%eax)
  b1:	02 01                	add    (%ecx),%al
  b3:	1f                   	pop    %ds
  b4:	02 0f                	add    (%edi),%cl
  b6:	03 67 00             	add    0x0(%edi),%esp
  b9:	00 00                	add    %al,(%eax)
  bb:	01 67 00             	add    %esp,0x0(%edi)
  be:	00 00                	add    %al,(%eax)
  c0:	01 72 00             	add    %esi,0x0(%edx)
  c3:	00 00                	add    %al,(%eax)
  c5:	01 05 01 00 05 02    	add    %eax,0x2050001
  cb:	26 8b 00             	mov    %es:(%eax),%eax
  ce:	00 1a                	add    %bl,(%edx)
  d0:	05 05 13 05 01       	add    $0x1051305,%eax
  d5:	06                   	push   %es
  d6:	11 3c 05 08 3e 05 22 	adc    %edi,0x22053e08(,%eax,1)
  dd:	3b 05 14 2e 05 05    	cmp    0x5052e14,%eax
  e3:	06                   	push   %es
  e4:	67 05 08 06 01 05    	addr16 add $0x5010608,%eax
  ea:	05 06 2f 05 0e       	add    $0xe052f06,%eax
  ef:	06                   	push   %es
  f0:	01 05 01 67 06 31    	add    %eax,0x31066701
  f6:	05 05 13 05 01       	add    $0x1051305,%eax
  fb:	06                   	push   %es
  fc:	11 05 0f 4b 05 09    	adc    %eax,0x9054b0f
 102:	4a                   	dec    %edx
 103:	05 05 06 3d 05       	add    $0x53d0605,%eax
 108:	09 06                	or     %eax,(%esi)
 10a:	11 05 14 00 02 04    	adc    %eax,0x4020014
 110:	01 06                	add    %eax,(%esi)
 112:	2f                   	das
 113:	05 0c 00 02 04       	add    $0x402000c,%eax
 118:	01 06                	add    %eax,(%esi)
 11a:	01 05 14 00 02 04    	add    %eax,0x4020014
 120:	01 90 05 09 06 4b    	add    %edx,0x4b060905(%eax)
 126:	06                   	push   %es
 127:	01 66 58             	add    %esp,0x58(%esi)
 12a:	05 05 06 5a 05       	add    $0x55a0605,%eax
 12f:	01 06                	add    %eax,(%esi)
 131:	13 3c 3c             	adc    (%esp,%edi,1),%edi
 134:	06                   	push   %es
 135:	28 05 05 13 05 01    	sub    %al,0x1051305
 13b:	06                   	push   %es
 13c:	11 05 15 21 05 01    	adc    %eax,0x1052115
 142:	57                   	push   %edi
 143:	05 05 00 02 04       	add    $0x4020005,%eax
 148:	03 3d 05 26 00 02    	add    0x2002605,%edi
 14e:	04 01                	add    $0x1,%al
 150:	66 05 05 00          	add    $0x5,%ax
 154:	02 04 03             	add    (%ebx,%eax,1),%al
 157:	d6                   	salc
 158:	06                   	push   %es
 159:	f3 05 01 06 c9 06    	repz add $0x6c90601,%eax
 15f:	85 05 05 13 05 01    	test   %eax,0x1051305
 165:	06                   	push   %es
 166:	11 05 09 3d 05 01    	adc    %eax,0x1053d09
 16c:	3d 05 09 1f 05       	cmp    $0x51f0905,%eax
 171:	01 59 06             	add    %ebx,0x6(%ecx)
 174:	23 05 05 13 05 01    	and    0x1051305,%eax
 17a:	06                   	push   %es
 17b:	11 05 05 3d 06 08    	adc    %eax,0x8063d05
 181:	13 05 09 13 05 0b    	adc    0xb051309,%eax
 187:	1f                   	pop    %ds
 188:	05 01 03 11 2e       	add    $0x2e110301,%eax
 18d:	05 05 13 14 05       	add    $0x5141305,%eax
 192:	01 06                	add    %eax,(%esi)
 194:	0f 05                	syscall
 196:	0c 23                	or     $0x23,%al
 198:	05 01 2b 2e 05       	add    $0x52e2b01,%eax
 19d:	14 00                	adc    $0x0,%al
 19f:	02 04 02             	add    (%edx,%eax,1),%al
 1a2:	06                   	push   %es
 1a3:	3f                   	aas
 1a4:	05 09 67 05 0a       	add    $0xa056709,%eax
 1a9:	06                   	push   %es
 1aa:	01 05 1e 00 02 04    	add    %eax,0x402001e
 1b0:	01 06                	add    %eax,(%esi)
 1b2:	1f                   	pop    %ds
 1b3:	05 05 30 05 01       	add    $0x1053005,%eax
 1b8:	06                   	push   %es
 1b9:	13 06                	adc    (%esi),%eax
 1bb:	32 05 05 13 13 14    	xor    0x14131305,%al
 1c1:	05 01 06 0e 05       	add    $0x50e0601,%eax
 1c6:	0c 4e                	or     $0x4e,%al
 1c8:	05 01 2a 20 05       	add    $0x5202a01,%eax
 1cd:	15 40 05 13 00       	adc    $0x130540,%eax
 1d2:	02 04 01             	add    (%ecx,%eax,1),%al
 1d5:	74 05                	je     1dc <PR_BOOTABLE+0x15c>
 1d7:	26 00 02             	add    %al,%es:(%edx)
 1da:	04 03                	add    $0x3,%al
 1dc:	06                   	push   %es
 1dd:	20 05 09 4b 05 0b    	and    %al,0xb054b09
 1e3:	06                   	push   %es
 1e4:	01 05 09 06 67 05    	add    %eax,0x5670609
 1ea:	0e                   	push   %cs
 1eb:	06                   	push   %es
 1ec:	01 3c 05 09 06 3d 05 	add    %edi,0x53d0609(,%eax,1)
 1f3:	0e                   	push   %cs
 1f4:	06                   	push   %es
 1f5:	01 05 2c 00 02 04    	add    %eax,0x402002c
 1fb:	02 39                	add    (%ecx),%bh
 1fd:	05 0e 23 05 2e       	add    $0x2e05230e,%eax
 202:	00 02                	add    %al,(%edx)
 204:	04 02                	add    $0x2,%al
 206:	06                   	push   %es
 207:	39 05 31 00 02 04    	cmp    %eax,0x4020031
 20d:	02 06                	add    (%esi),%al
 20f:	01 00                	add    %eax,(%eax)
 211:	02 04 02             	add    (%edx,%eax,1),%al
 214:	20 05 01 33 3c 06    	and    %al,0x63c3301
 21a:	32 05 05 13 14 05    	xor    0x5141305,%al
 220:	01 06                	add    %eax,(%esi)
 222:	0f 90 3c 05 08 bd 05 	seto   0x505bd08(,%eax,1)
 229:	05 
 22a:	06                   	push   %es
 22b:	76 05                	jbe    232 <PR_BOOTABLE+0x1b2>
 22d:	07                   	pop    %es
 22e:	06                   	push   %es
 22f:	01 05 05 06 2f 05    	add    %eax,0x52f0605
 235:	09 13                	or     %edx,(%ebx)
 237:	05 0c 06 4a 05       	add    $0x54a060c,%eax
 23c:	1a 06                	sbb    (%esi),%al
 23e:	21 05 17 06 3b 05    	and    %eax,0x53b0617
 244:	1a 3d 05 17 2d 05    	sbb    0x52d1705,%bh
 24a:	1a 67 05             	sbb    0x5(%edi),%ah
 24d:	05 06 2f 05 08       	add    $0x8052f06,%eax
 252:	06                   	push   %es
 253:	01 05 09 06 4b 05    	add    %eax,0x54b0609
 259:	10 06                	adc    %al,(%esi)
 25b:	01 05 0c 4a 3c 05    	add    %eax,0x53c4a0c
 261:	05 06 3d 05 0a       	add    $0xa053d06,%eax
 266:	06                   	push   %es
 267:	01 05 05 06 4b 05    	add    %eax,0x54b0605
 26d:	01 06                	add    %eax,(%esi)
 26f:	3d 20 3c 05 05       	cmp    $0x5053c20,%eax
 274:	2d 58 05 01 06       	sub    $0x6010558,%eax
 279:	00 05 02 72 8c 00    	add    %al,0x8c7202
 27f:	00 16                	add    %dl,(%esi)
 281:	05 05 13 13 05       	add    $0x5131305,%eax
 286:	01 06                	add    %eax,(%esi)
 288:	10 05 05 3e 05 01    	adc    %al,0x1053e05
 28e:	08 21                	or     %ah,(%ecx)
 290:	4a                   	dec    %edx
 291:	06                   	push   %es
 292:	23 05 05 13 13 05    	and    0x5131305,%eax
 298:	01 06                	add    %eax,(%esi)
 29a:	10 05 05 3e 05 01    	adc    %al,0x1053e05
 2a0:	08 21                	or     %ah,(%ecx)
 2a2:	4a                   	dec    %edx
 2a3:	06                   	push   %es
 2a4:	03 47 20             	add    0x20(%edi),%eax
 2a7:	05 05 13 05 01       	add    $0x1051305,%eax
 2ac:	06                   	push   %es
 2ad:	11 05 05 3d 06 c9    	adc    %eax,0xc9063d05
 2b3:	05 01 06 91 05       	add    $0x5910601,%eax
 2b8:	05 1f 05 01 06       	add    $0x601051f,%eax
 2bd:	03 c4                	add    %esp,%eax
 2bf:	00 58 06             	add    %bl,0x6(%eax)
 2c2:	01 05 05 06 76 05    	add    %eax,0x5760605
 2c8:	0d 03 76 01 05       	or     $0x5017603,%eax
 2cd:	05 15 05 20 00       	add    $0x200515,%eax
 2d2:	02 04 01             	add    (%ecx,%eax,1),%al
 2d5:	01 04 02             	add    %eax,(%edx,%eax,1)
 2d8:	05 17 03 ae 7f       	add    $0x7fae0317,%eax
 2dd:	01 05 05 14 13 67    	add    %eax,0x67131405
 2e3:	06                   	push   %es
 2e4:	01 04 01             	add    %eax,(%ecx,%eax,1)
 2e7:	05 20 00 02 04       	add    $0x4020020,%eax
 2ec:	02 03                	add    (%ebx),%al
 2ee:	ce                   	into
 2ef:	00 01                	add    %al,(%ecx)
 2f1:	05 05 06 03 09       	add    $0x9030605,%eax
 2f6:	66 04 02             	data16 add $0x2,%al
 2f9:	05 14 03 9b 7f       	add    $0x7f9b0314,%eax
 2fe:	01 05 05 14 06 82    	add    %eax,0x82061405
 304:	04 01                	add    $0x1,%al
 306:	06                   	push   %es
 307:	03 e4                	add    %esp,%esp
 309:	00 01                	add    %al,(%ecx)
 30b:	04 02                	add    $0x2,%al
 30d:	05 14 03 9a 7f       	add    $0x7f9a0314,%eax
 312:	01 05 05 14 06 82    	add    %eax,0x82061405
 318:	04 01                	add    $0x1,%al
 31a:	06                   	push   %es
 31b:	03 e5                	add    %ebp,%esp
 31d:	00 01                	add    %al,(%ecx)
 31f:	04 02                	add    $0x2,%al
 321:	05 14 03 99 7f       	add    $0x7f990314,%eax
 326:	01 05 05 14 04 01    	add    %eax,0x1041405
 32c:	05 18 06 03 e5       	add    $0xe5030618,%eax
 331:	00 01                	add    %al,(%ecx)
 333:	04 02                	add    $0x2,%al
 335:	05 05 03 9b 7f       	add    $0x7f9b0305,%eax
 33a:	2e 04 01             	cs add $0x1,%al
 33d:	05 18 03 e5 00       	add    $0xe50318,%eax
 342:	58                   	pop    %eax
 343:	04 02                	add    $0x2,%al
 345:	05 05 03 9b 7f       	add    $0x7f9b0305,%eax
 34a:	3c 20                	cmp    $0x20,%al
 34c:	04 01                	add    $0x1,%al
 34e:	06                   	push   %es
 34f:	03 e6                	add    %esi,%esp
 351:	00 01                	add    %al,(%ecx)
 353:	04 02                	add    $0x2,%al
 355:	05 14 03 98 7f       	add    $0x7f980314,%eax
 35a:	01 05 05 14 04 01    	add    %eax,0x1041405
 360:	05 18 06 03 e6       	add    $0xe6030618,%eax
 365:	00 01                	add    %al,(%ecx)
 367:	04 02                	add    $0x2,%al
 369:	05 05 03 9a 7f       	add    $0x7f9a0305,%eax
 36e:	2e 04 01             	cs add $0x1,%al
 371:	05 18 03 e6 00       	add    $0xe60318,%eax
 376:	58                   	pop    %eax
 377:	04 02                	add    $0x2,%al
 379:	05 05 03 9a 7f       	add    $0x7f9a0305,%eax
 37e:	3c 20                	cmp    $0x20,%al
 380:	04 01                	add    $0x1,%al
 382:	06                   	push   %es
 383:	03 e7                	add    %edi,%esp
 385:	00 01                	add    %al,(%ecx)
 387:	04 02                	add    $0x2,%al
 389:	05 14 03 97 7f       	add    $0x7f970314,%eax
 38e:	01 05 05 14 04 01    	add    %eax,0x1041405
 394:	05 19 06 03 e7       	add    $0xe7030619,%eax
 399:	00 01                	add    %al,(%ecx)
 39b:	04 02                	add    $0x2,%al
 39d:	05 05 03 99 7f       	add    $0x7f990305,%eax
 3a2:	3c 04                	cmp    $0x4,%al
 3a4:	01 03                	add    %eax,(%ebx)
 3a6:	e7 00                	out    %eax,$0x0
 3a8:	58                   	pop    %eax
 3a9:	04 02                	add    $0x2,%al
 3ab:	03 99 7f 4a 20 04    	add    0x4204a7f(%ecx),%ebx
 3b1:	01 06                	add    %eax,(%esi)
 3b3:	03 e8                	add    %eax,%ebp
 3b5:	00 01                	add    %al,(%ecx)
 3b7:	04 02                	add    $0x2,%al
 3b9:	05 14 03 96 7f       	add    $0x7f960314,%eax
 3be:	01 05 05 14 06 82    	add    %eax,0x82061405
 3c4:	04 01                	add    $0x1,%al
 3c6:	06                   	push   %es
 3c7:	03 eb                	add    %ebx,%ebp
 3c9:	00 01                	add    %al,(%ecx)
 3cb:	05 0d 03 6c 01       	add    $0x16c030d,%eax
 3d0:	05 05 15 04 02       	add    $0x2041505,%eax
 3d5:	06                   	push   %es
 3d6:	03 b1 7f 01 04 01    	add    0x104017f(%ecx),%esi
 3dc:	05 20 00 02 04       	add    $0x4020020,%eax
 3e1:	01 06                	add    %eax,(%esi)
 3e3:	03 cf                	add    %edi,%ecx
 3e5:	00 58 04             	add    %bl,0x4(%eax)
 3e8:	02 05 17 03 ae 7f    	add    0x7fae0317,%al
 3ee:	01 05 05 14 13 21    	add    %eax,0x21131405
 3f4:	06                   	push   %es
 3f5:	01 04 01             	add    %eax,(%ecx,%eax,1)
 3f8:	05 20 00 02 04       	add    $0x4020020,%eax
 3fd:	02 03                	add    (%ebx),%al
 3ff:	ce                   	into
 400:	00 01                	add    %al,(%ecx)
 402:	05 05 06 03 14       	add    $0x14030605,%eax
 407:	66 04 02             	data16 add $0x2,%al
 40a:	05 14 03 a1 7f       	add    $0x7fa10314,%eax
 40f:	01 05 05 14 06 f2    	add    %eax,0xf2061405
 415:	04 01                	add    $0x1,%al
 417:	05 01 03 de 00       	add    $0xde0301,%eax
 41c:	01 06                	add    %eax,(%esi)
 41e:	41                   	inc    %ecx
 41f:	05 05 13 14 05       	add    $0x5141305,%eax
 424:	01 06                	add    %eax,(%esi)
 426:	0f 66 05 05 06 40 05 	pcmpgtd 0x5400605,%mm0
 42d:	16                   	push   %ss
 42e:	06                   	push   %es
 42f:	17                   	pop    %ss
 430:	05 08 03 7a 3c       	add    $0x3c7a0308,%eax
 435:	31 05 16 69 05 08    	xor    %eax,0x8056916
 43b:	03 7a 3c             	add    0x3c(%edx),%edi
 43e:	05 0c 67 05 05       	add    $0x505670c,%eax
 443:	06                   	push   %es
 444:	3e 15 05 0c 06 01    	ds adc $0x1060c05,%eax
 44a:	05 05 06 41 05       	add    $0x5410605,%eax
 44f:	0f 00 02             	sldt   (%edx)
 452:	04 01                	add    $0x1,%al
 454:	01 05 09 4b 05 0f    	add    %eax,0xf054b09
 45a:	06                   	push   %es
 45b:	22 05 09 1e 05 0c    	and    0xc051e09,%al
 461:	21 05 09 65 06 59    	and    %eax,0x59066509
 467:	13 05 0f 06 01 05    	adc    0x501060f,%eax
 46d:	01 4c 4a 20          	add    %ecx,0x20(%edx,%ecx,2)
 471:	20 20                	and    %ah,(%eax)
 473:	02 01                	add    (%ecx),%al
 475:	00 01                	add    %al,(%ecx)
 477:	01 9d 01 00 00 05    	add    %ebx,0x5000001(%ebp)
 47d:	00 04 00             	add    %al,(%eax,%eax,1)
 480:	33 00                	xor    (%eax),%eax
 482:	00 00                	add    %al,(%eax)
 484:	01 01                	add    %eax,(%ecx)
 486:	01 fb                	add    %edi,%ebx
 488:	0e                   	push   %cs
 489:	0d 00 01 01 01       	or     $0x1010100,%eax
 48e:	01 00                	add    %eax,(%eax)
 490:	00 00                	add    %al,(%eax)
 492:	01 00                	add    %eax,(%eax)
 494:	00 01                	add    %al,(%ecx)
 496:	01 01                	add    %eax,(%ecx)
 498:	1f                   	pop    %ds
 499:	02 00                	add    (%eax),%al
 49b:	00 00                	add    %al,(%eax)
 49d:	00 49 00             	add    %cl,0x0(%ecx)
 4a0:	00 00                	add    %al,(%eax)
 4a2:	02 01                	add    (%ecx),%al
 4a4:	1f                   	pop    %ds
 4a5:	02 0f                	add    (%edi),%cl
 4a7:	03 88 00 00 00 01    	add    0x1000000(%eax),%ecx
 4ad:	88 00                	mov    %al,(%eax)
 4af:	00 00                	add    %al,(%eax)
 4b1:	01 72 00             	add    %esi,0x0(%edx)
 4b4:	00 00                	add    %al,(%eax)
 4b6:	01 05 01 00 05 02    	add    %eax,0x2050001
 4bc:	73 8d                	jae    44b <PR_BOOTABLE+0x3cb>
 4be:	00 00                	add    %al,(%eax)
 4c0:	03 2b                	add    (%ebx),%ebp
 4c2:	01 05 05 14 14 05    	add    %eax,0x5141405
 4c8:	01 06                	add    %eax,(%esi)
 4ca:	0e                   	push   %cs
 4cb:	66 05 05 40          	add    $0x4005,%ax
 4cf:	06                   	push   %es
 4d0:	08 23                	or     %ah,(%ebx)
 4d2:	05 08 06 01 05       	add    $0x5010608,%eax
 4d7:	09 06                	or     %eax,(%esi)
 4d9:	e5 05                	in     $0x5,%eax
 4db:	05 af 05 08 06       	add    $0x60805af,%eax
 4e0:	01 05 16 59 05 08    	add    %eax,0x8055916
 4e6:	73 05                	jae    4ed <PR_BOOTABLE+0x46d>
 4e8:	05 06 67 05 0e       	add    $0xe056706,%eax
 4ed:	06                   	push   %es
 4ee:	01 05 09 3c 05 05    	add    %eax,0x5053c09
 4f4:	06                   	push   %es
 4f5:	30 05 0f 00 02 04    	xor    %al,0x402000f
 4fb:	02 01                	add    (%ecx),%al
 4fd:	05 09 4b 05 18       	add    $0x18054b09,%eax
 502:	00 02                	add    %al,(%edx)
 504:	04 01                	add    $0x1,%al
 506:	06                   	push   %es
 507:	1f                   	pop    %ds
 508:	05 09 3d 05 18       	add    $0x18053d09,%eax
 50d:	00 02                	add    %al,(%edx)
 50f:	04 01                	add    $0x1,%al
 511:	06                   	push   %es
 512:	d5 00                	aad    $0x0
 514:	02 04 01             	add    (%ecx,%eax,1),%al
 517:	06                   	push   %es
 518:	01 05 05 06 5c 05    	add    %eax,0x55c0605
 51e:	1d 06 01 05 01       	sbb    $0x1050106,%eax
 523:	59                   	pop    %ecx
 524:	4a                   	dec    %edx
 525:	05 1d 1f 05 01       	add    $0x1051f1d,%eax
 52a:	59                   	pop    %ecx
 52b:	06                   	push   %es
 52c:	3f                   	aas
 52d:	05 05 13 13 13       	add    $0x13131305,%eax
 532:	05 01 06 0f 05       	add    $0x50f0601,%eax
 537:	0e                   	push   %cs
 538:	5c                   	pop    %esp
 539:	05 01 2a 05 05       	add    $0x5052a01,%eax
 53e:	06                   	push   %es
 53f:	40                   	inc    %eax
 540:	13 9f 05 0b 06 01    	adc    0x1060b05(%edi),%ebx
 546:	05 30 00 02 04       	add    $0x4020030,%eax
 54b:	01 06                	add    %eax,(%esi)
 54d:	20 05 0d 00 02 04    	and    %al,0x402000d
 553:	01 06                	add    %eax,(%esi)
 555:	58                   	pop    %eax
 556:	05 30 00 02 04       	add    $0x4020030,%eax
 55b:	01 4a 05             	add    %ecx,0x5(%edx)
 55e:	09 06                	or     %eax,(%esi)
 560:	2f                   	das
 561:	05 12 06 22 05       	add    $0x5220612,%eax
 566:	09 3a                	or     %edi,(%edx)
 568:	06                   	push   %es
 569:	59                   	pop    %ecx
 56a:	13 05 12 06 01 05    	adc    0x5010612,%eax
 570:	30 00                	xor    %al,(%eax)
 572:	02 04 01             	add    (%ecx,%eax,1),%al
 575:	39 05 1e 00 02 04    	cmp    %eax,0x402001e
 57b:	02 4a 05             	add    0x5(%edx),%cl
 57e:	30 00                	xor    %al,(%eax)
 580:	02 04 03             	add    (%ebx,%eax,1),%al
 583:	d6                   	salc
 584:	05 05 06 79 05       	add    $0x5790605,%eax
 589:	1c 06                	sbb    $0x6,%al
 58b:	01 05 05 06 67 05    	add    %eax,0x5670605
 591:	01 06                	add    %eax,(%esi)
 593:	14 05                	adc    $0x5,%al
 595:	1a 56 05             	sbb    0x5(%esi),%dl
 598:	05 06 67 05 01       	add    $0x1056706,%eax
 59d:	06                   	push   %es
 59e:	13 4a 20             	adc    0x20(%edx),%ecx
 5a1:	06                   	push   %es
 5a2:	03 bb 7f 2e 05 05    	add    0x5052e7f(%ebx),%edi
 5a8:	13 05 01 06 11 58    	adc    0x58110601,%eax
 5ae:	05 05 67 06 75       	add    $0x75066705,%eax
 5b3:	a1 13 13 05 13       	mov    0x13051313,%eax
 5b8:	00 02                	add    %al,(%edx)
 5ba:	04 02                	add    $0x2,%al
 5bc:	01 05 0c 06 01 05    	add    %eax,0x501060c
 5c2:	05 29 05 09 06       	add    $0x6090529,%eax
 5c7:	34 05                	xor    $0x5,%al
 5c9:	1e                   	push   %ds
 5ca:	06                   	push   %es
 5cb:	01 05 0c 58 05 0d    	add    %eax,0xd05580c
 5d1:	06                   	push   %es
 5d2:	9f                   	lahf
 5d3:	05 1a 06 01 05       	add    $0x501061a,%eax
 5d8:	0d 06 75 05 05       	or     $0x5057506,%eax
 5dd:	16                   	push   %ss
 5de:	05 19 00 02 04       	add    $0x4020019,%eax
 5e3:	01 03                	add    %eax,(%ebx)
 5e5:	79 2e                	jns    615 <PR_BOOTABLE+0x595>
 5e7:	05 13 00 02 04       	add    $0x4020013,%eax
 5ec:	02 20                	add    (%eax),%ah
 5ee:	05 05 5f 05 09       	add    $0x9055f05,%eax
 5f3:	13 06                	adc    (%esi),%eax
 5f5:	ba 05 05 06 22       	mov    $0x22060505,%edx
 5fa:	68 9f 05 16 06       	push   $0x616059f
 5ff:	01 05 05 68 05 16    	add    %eax,0x16056805
 605:	56                   	push   %esi
 606:	05 05 06 30 5a       	add    $0x5a300605,%eax
 60b:	ae                   	scas   %es:(%edi),%al
 60c:	05 01 06 a0 4a       	add    $0x4aa00601,%eax
 611:	05 05 2c 02 05       	add    $0x5022c05,%eax
 616:	00 01                	add    %al,(%ecx)
 618:	01 47 00             	add    %eax,0x0(%edi)
 61b:	00 00                	add    %al,(%eax)
 61d:	05 00 04 00 2e       	add    $0x2e000400,%eax
 622:	00 00                	add    %al,(%eax)
 624:	00 01                	add    %al,(%ecx)
 626:	01 01                	add    %eax,(%ecx)
 628:	fb                   	sti
 629:	0e                   	push   %cs
 62a:	0d 00 01 01 01       	or     $0x1010100,%eax
 62f:	01 00                	add    %eax,(%eax)
 631:	00 00                	add    %al,(%eax)
 633:	01 00                	add    %eax,(%eax)
 635:	00 01                	add    %al,(%ecx)
 637:	01 01                	add    %eax,(%ecx)
 639:	1f                   	pop    %ds
 63a:	02 00                	add    (%eax),%al
 63c:	00 00                	add    %al,(%eax)
 63e:	00 49 00             	add    %cl,0x0(%ecx)
 641:	00 00                	add    %al,(%eax)
 643:	02 01                	add    (%ecx),%al
 645:	1f                   	pop    %ds
 646:	02 0f                	add    (%edi),%cl
 648:	02 94 00 00 00 01 94 	add    -0x6bff0000(%eax,%eax,1),%dl
 64f:	00 00                	add    %al,(%eax)
 651:	00 01                	add    %al,(%ecx)
 653:	00 05 02 d6 8e 00    	add    %al,0x8ed602
 659:	00 17                	add    %dl,(%edi)
 65b:	21 59 4b             	and    %ebx,0x4b(%ecx)
 65e:	4b                   	dec    %ebx
 65f:	02 02                	add    (%edx),%al
 661:	00 01                	add    %al,(%ecx)
 663:	01                   	.byte 0x1

Disassembly of section .debug_str:

00000000 <.debug_str>:
   0:	62 6f 6f             	bound  %ebp,0x6f(%edi)
   3:	74 2f                	je     34 <PROT_MODE_DSEG+0x24>
   5:	62 6f 6f             	bound  %ebp,0x6f(%edi)
   8:	74 31                	je     3b <PROT_MODE_DSEG+0x2b>
   a:	2f                   	das
   b:	62 6f 6f             	bound  %ebp,0x6f(%edi)
   e:	74 31                	je     41 <PROT_MODE_DSEG+0x31>
  10:	2e 53                	cs push %ebx
  12:	00 2f                	add    %ch,(%edi)
  14:	68 6f 6d 65 2f       	push   $0x2f656d6f
  19:	6f                   	outsl  %ds:(%esi),(%dx)
  1a:	6d                   	insl   (%dx),%es:(%edi)
  1b:	65 67 61             	gs addr16 popa
  1e:	2f                   	das
  1f:	44                   	inc    %esp
  20:	6f                   	outsl  %ds:(%esi),(%dx)
  21:	63 75 6d             	arpl   %esi,0x6d(%ebp)
  24:	65 6e                	outsb  %gs:(%esi),(%dx)
  26:	74 73                	je     9b <PR_BOOTABLE+0x1b>
  28:	2f                   	das
  29:	53                   	push   %ebx
  2a:	74 75                	je     a1 <PR_BOOTABLE+0x21>
  2c:	64 79 2d             	fs jns 5c <PROT_MODE_DSEG+0x4c>
  2f:	4d                   	dec    %ebp
  30:	61                   	popa
  31:	74 65                	je     98 <PR_BOOTABLE+0x18>
  33:	72 69                	jb     9e <PR_BOOTABLE+0x1e>
  35:	61                   	popa
  36:	6c                   	insb   (%dx),%es:(%edi)
  37:	73 2f                	jae    68 <PROT_MODE_DSEG+0x58>
  39:	33 2d 31 2f 4f 70    	xor    0x704f2f31,%ebp
  3f:	65 72 61             	gs jb  a3 <PR_BOOTABLE+0x23>
  42:	74 69                	je     ad <PR_BOOTABLE+0x2d>
  44:	6e                   	outsb  %ds:(%esi),(%dx)
  45:	67 20 53 79          	and    %dl,0x79(%bp,%di)
  49:	73 74                	jae    bf <PR_BOOTABLE+0x3f>
  4b:	65 6d                	gs insl (%dx),%es:(%edi)
  4d:	2f                   	das
  4e:	4c                   	dec    %esp
  4f:	61                   	popa
  50:	62 2f                	bound  %ebp,(%edi)
  52:	6d                   	insl   (%dx),%es:(%edi)
  53:	63 65 72             	arpl   %esp,0x72(%ebp)
  56:	74 69                	je     c1 <PR_BOOTABLE+0x41>
  58:	6b 6f 73 00          	imul   $0x0,0x73(%edi),%ebp
  5c:	47                   	inc    %edi
  5d:	4e                   	dec    %esi
  5e:	55                   	push   %ebp
  5f:	20 41 53             	and    %al,0x53(%ecx)
  62:	20 32                	and    %dh,(%edx)
  64:	2e 34 37             	cs xor $0x37,%al
  67:	00 65 6e             	add    %ah,0x6e(%ebp)
  6a:	64 5f                	fs pop %edi
  6c:	76 61                	jbe    cf <PR_BOOTABLE+0x4f>
  6e:	00 77 61             	add    %dh,0x61(%edi)
  71:	69 74 64 69 73 6b 00 	imul   $0x70006b73,0x69(%esp,%eiz,2),%esi
  78:	70 
  79:	75 74                	jne    ef <PR_BOOTABLE+0x6f>
  7b:	6c                   	insb   (%dx),%es:(%edi)
  7c:	69 6e 65 00 73 68 6f 	imul   $0x6f687300,0x65(%esi),%ebp
  83:	72 74                	jb     f9 <PR_BOOTABLE+0x79>
  85:	20 69 6e             	and    %ch,0x6e(%ecx)
  88:	74 00                	je     8a <PR_BOOTABLE+0xa>
  8a:	63 6f 6c             	arpl   %ebp,0x6c(%edi)
  8d:	6f                   	outsl  %ds:(%esi),(%dx)
  8e:	72 00                	jb     90 <PR_BOOTABLE+0x10>
  90:	72 6f                	jb     101 <PR_BOOTABLE+0x81>
  92:	6c                   	insb   (%dx),%es:(%edi)
  93:	6c                   	insb   (%dx),%es:(%edi)
  94:	00 73 74             	add    %dh,0x74(%ebx)
  97:	72 69                	jb     102 <PR_BOOTABLE+0x82>
  99:	6e                   	outsb  %ds:(%esi),(%dx)
  9a:	67 00 70 61          	add    %dh,0x61(%bx,%si)
  9e:	6e                   	outsb  %ds:(%esi),(%dx)
  9f:	69 63 00 70 75 74 69 	imul   $0x69747570,0x0(%ebx),%esp
  a6:	00 72 65             	add    %dh,0x65(%edx)
  a9:	61                   	popa
  aa:	64 73 65             	fs jae 112 <PR_BOOTABLE+0x92>
  ad:	63 74 6f 72          	arpl   %esi,0x72(%edi,%ebp,2)
  b1:	00 75 69             	add    %dh,0x69(%ebp)
  b4:	6e                   	outsb  %ds:(%esi),(%dx)
  b5:	74 38                	je     ef <PR_BOOTABLE+0x6f>
  b7:	5f                   	pop    %edi
  b8:	74 00                	je     ba <PR_BOOTABLE+0x3a>
  ba:	6f                   	outsl  %ds:(%esi),(%dx)
  bb:	75 74                	jne    131 <PR_BOOTABLE+0xb1>
  bd:	62 00                	bound  %eax,(%eax)
  bf:	69 6e 73 6c 00 6c 6f 	imul   $0x6f6c006c,0x73(%esi),%ebp
  c6:	6e                   	outsb  %ds:(%esi),(%dx)
  c7:	67 20 6c 6f          	and    %ch,0x6f(%si)
  cb:	6e                   	outsb  %ds:(%esi),(%dx)
  cc:	67 20 69 6e          	and    %ch,0x6e(%bx,%di)
  d0:	74 00                	je     d2 <PR_BOOTABLE+0x52>
  d2:	72 65                	jb     139 <PR_BOOTABLE+0xb9>
  d4:	61                   	popa
  d5:	64 73 65             	fs jae 13d <PR_BOOTABLE+0xbd>
  d8:	63 74 69 6f          	arpl   %esi,0x6f(%ecx,%ebp,2)
  dc:	6e                   	outsb  %ds:(%esi),(%dx)
  dd:	00 69 74             	add    %ch,0x74(%ecx)
  e0:	6f                   	outsl  %ds:(%esi),(%dx)
  e1:	61                   	popa
  e2:	00 75 6e             	add    %dh,0x6e(%ebp)
  e5:	73 69                	jae    150 <PR_BOOTABLE+0xd0>
  e7:	67 6e                	outsb  %ds:(%si),(%dx)
  e9:	65 64 20 63 68       	gs and %ah,%fs:0x68(%ebx)
  ee:	61                   	popa
  ef:	72 00                	jb     f1 <PR_BOOTABLE+0x71>
  f1:	69 74 6f 68 00 70 75 	imul   $0x74757000,0x68(%edi,%ebp,2),%esi
  f8:	74 
  f9:	63 00                	arpl   %eax,(%eax)
  fb:	6c                   	insb   (%dx),%es:(%edi)
  fc:	6f                   	outsl  %ds:(%esi),(%dx)
  fd:	6e                   	outsb  %ds:(%esi),(%dx)
  fe:	67 20 6c 6f          	and    %ch,0x6f(%si)
 102:	6e                   	outsb  %ds:(%esi),(%dx)
 103:	67 20 75 6e          	and    %dh,0x6e(%di)
 107:	73 69                	jae    172 <PR_BOOTABLE+0xf2>
 109:	67 6e                	outsb  %ds:(%si),(%dx)
 10b:	65 64 20 69 6e       	gs and %ch,%fs:0x6e(%ecx)
 110:	74 00                	je     112 <PR_BOOTABLE+0x92>
 112:	75 69                	jne    17d <PR_BOOTABLE+0xfd>
 114:	6e                   	outsb  %ds:(%esi),(%dx)
 115:	74 33                	je     14a <PR_BOOTABLE+0xca>
 117:	32 5f 74             	xor    0x74(%edi),%bl
 11a:	00 69 74             	add    %ch,0x74(%ecx)
 11d:	6f                   	outsl  %ds:(%esi),(%dx)
 11e:	78 00                	js     120 <PR_BOOTABLE+0xa0>
 120:	70 75                	jo     197 <PR_BOOTABLE+0x117>
 122:	74 73                	je     197 <PR_BOOTABLE+0x117>
 124:	00 73 68             	add    %dh,0x68(%ebx)
 127:	6f                   	outsl  %ds:(%esi),(%dx)
 128:	72 74                	jb     19e <PR_BOOTABLE+0x11e>
 12a:	20 75 6e             	and    %dh,0x6e(%ebp)
 12d:	73 69                	jae    198 <PR_BOOTABLE+0x118>
 12f:	67 6e                	outsb  %ds:(%si),(%dx)
 131:	65 64 20 69 6e       	gs and %ch,%fs:0x6e(%ecx)
 136:	74 00                	je     138 <PR_BOOTABLE+0xb8>
 138:	73 74                	jae    1ae <PR_BOOTABLE+0x12e>
 13a:	72 6c                	jb     1a8 <PR_BOOTABLE+0x128>
 13c:	65 6e                	outsb  %gs:(%esi),(%dx)
 13e:	00 47 4e             	add    %al,0x4e(%edi)
 141:	55                   	push   %ebp
 142:	20 43 31             	and    %al,0x31(%ebx)
 145:	31 20                	xor    %esp,(%eax)
 147:	31 36                	xor    %esi,(%esi)
 149:	2e 32 2e             	xor    %cs:(%esi),%ch
 14c:	31 20                	xor    %esp,(%eax)
 14e:	32 30                	xor    (%eax),%dh
 150:	32 36                	xor    (%esi),%dh
 152:	30 38                	xor    %bh,(%eax)
 154:	31 30                	xor    %esi,(%eax)
 156:	20 2d 6d 61 72 63    	and    %ch,0x6372616d
 15c:	68 3d 69 36 38       	push   $0x3836693d
 161:	36 20 2d 6d 70 72 65 	and    %ch,%ss:0x6572706d
 168:	66 65 72 72          	data16 gs jb 1de <PR_BOOTABLE+0x15e>
 16c:	65 64 2d 73 74 61 63 	gs fs sub $0x63617473,%eax
 173:	6b 2d 62 6f 75 6e 64 	imul   $0x64,0x6e756f62,%ebp
 17a:	61                   	popa
 17b:	72 79                	jb     1f6 <PR_BOOTABLE+0x176>
 17d:	3d 32 20 2d 6d       	cmp    $0x6d2d2032,%eax
 182:	6e                   	outsb  %ds:(%esi),(%dx)
 183:	6f                   	outsl  %ds:(%esi),(%dx)
 184:	2d 73 73 65 20       	sub    $0x20657373,%eax
 189:	2d 6d 6e 6f 2d       	sub    $0x2d6f6e6d,%eax
 18e:	73 73                	jae    203 <PR_BOOTABLE+0x183>
 190:	65 32 20             	xor    %gs:(%eax),%ah
 193:	2d 6d 6e 6f 2d       	sub    $0x2d6f6e6d,%eax
 198:	6d                   	insl   (%dx),%es:(%edi)
 199:	6d                   	insl   (%dx),%es:(%edi)
 19a:	78 20                	js     1bc <PR_BOOTABLE+0x13c>
 19c:	2d 6d 33 32 20       	sub    $0x2032336d,%eax
 1a1:	2d 67 20 2d 4f       	sub    $0x4f2d2067,%eax
 1a6:	73 20                	jae    1c8 <PR_BOOTABLE+0x148>
 1a8:	2d 4f 73 20 2d       	sub    $0x2d20734f,%eax
 1ad:	73 74                	jae    223 <PR_BOOTABLE+0x1a3>
 1af:	64 3d 67 6e 75 31    	fs cmp $0x31756e67,%eax
 1b5:	31 20                	xor    %esp,(%eax)
 1b7:	2d 66 6e 6f 2d       	sub    $0x2d6f6e66,%eax
 1bc:	62 75 69             	bound  %esi,0x69(%ebp)
 1bf:	6c                   	insb   (%dx),%es:(%edi)
 1c0:	74 69                	je     22b <PR_BOOTABLE+0x1ab>
 1c2:	6e                   	outsb  %ds:(%esi),(%dx)
 1c3:	20 2d 66 6e 6f 2d    	and    %ch,0x2d6f6e66
 1c9:	73 74                	jae    23f <PR_BOOTABLE+0x1bf>
 1cb:	61                   	popa
 1cc:	63 6b 2d             	arpl   %ebp,0x2d(%ebx)
 1cf:	70 72                	jo     243 <PR_BOOTABLE+0x1c3>
 1d1:	6f                   	outsl  %ds:(%esi),(%dx)
 1d2:	74 65                	je     239 <PR_BOOTABLE+0x1b9>
 1d4:	63 74 6f 72          	arpl   %esi,0x72(%edi,%ebp,2)
 1d8:	20 2d 66 6e 6f 2d    	and    %ch,0x2d6f6e66
 1de:	70 69                	jo     249 <PR_BOOTABLE+0x1c9>
 1e0:	63 20                	arpl   %esp,(%eax)
 1e2:	2d 66 63 66 2d       	sub    $0x2d666366,%eax
 1e7:	70 72                	jo     25b <PR_BOOTABLE+0x1db>
 1e9:	6f                   	outsl  %ds:(%esi),(%dx)
 1ea:	74 65                	je     251 <PR_BOOTABLE+0x1d1>
 1ec:	63 74 69 6f          	arpl   %esi,0x6f(%ecx,%ebp,2)
 1f0:	6e                   	outsb  %ds:(%esi),(%dx)
 1f1:	3d 6e 6f 6e 65       	cmp    $0x656e6f6e,%eax
 1f6:	20 2d 2d 70 61 72    	and    %ch,0x7261702d
 1fc:	61                   	popa
 1fd:	6d                   	insl   (%dx),%es:(%edi)
 1fe:	3d 6d 69 6e 2d       	cmp    $0x2d6e696d,%eax
 203:	70 61                	jo     266 <PR_BOOTABLE+0x1e6>
 205:	67 65 73 69          	addr16 gs jae 272 <PR_BOOTABLE+0x1f2>
 209:	7a 65                	jp     270 <PR_BOOTABLE+0x1f0>
 20b:	3d 30 00 64 61       	cmp    $0x61640030,%eax
 210:	74 61                	je     273 <PR_BOOTABLE+0x1f3>
 212:	00 70 6f             	add    %dh,0x6f(%eax)
 215:	72 74                	jb     28b <PR_BOOTABLE+0x20b>
 217:	00 73 69             	add    %dh,0x69(%ebx)
 21a:	67 6e                	outsb  %ds:(%si),(%dx)
 21c:	00 72 65             	add    %dh,0x65(%edx)
 21f:	76 65                	jbe    286 <PR_BOOTABLE+0x206>
 221:	72 73                	jb     296 <PR_BOOTABLE+0x216>
 223:	65 00 70 75          	add    %dh,%gs:0x75(%eax)
 227:	74 69                	je     292 <PR_BOOTABLE+0x212>
 229:	5f                   	pop    %edi
 22a:	73 74                	jae    2a0 <PR_BOOTABLE+0x220>
 22c:	72 00                	jb     22e <PR_BOOTABLE+0x1ae>
 22e:	62 6c 61 6e          	bound  %ebp,0x6e(%ecx,%eiz,2)
 232:	6b 00 72             	imul   $0x72,(%eax),%eax
 235:	6f                   	outsl  %ds:(%esi),(%dx)
 236:	6f                   	outsl  %ds:(%esi),(%dx)
 237:	74 00                	je     239 <PR_BOOTABLE+0x1b9>
 239:	76 69                	jbe    2a4 <PR_BOOTABLE+0x224>
 23b:	64 65 6f             	fs outsl %gs:(%esi),(%dx)
 23e:	00 64 69 73          	add    %ah,0x73(%ecx,%ebp,2)
 242:	6b 5f 73 69          	imul   $0x69,0x73(%edi),%ebx
 246:	67 00 65 6c          	add    %ah,0x6c(%di)
 24a:	66 68 64 66          	pushw  $0x6664
 24e:	00 65 5f             	add    %ah,0x5f(%ebp)
 251:	73 68                	jae    2bb <PR_BOOTABLE+0x23b>
 253:	73 74                	jae    2c9 <PR_BOOTABLE+0x249>
 255:	72 6e                	jb     2c5 <PR_BOOTABLE+0x245>
 257:	64 78 00             	fs js  25a <PR_BOOTABLE+0x1da>
 25a:	6d                   	insl   (%dx),%es:(%edi)
 25b:	6d                   	insl   (%dx),%es:(%edi)
 25c:	61                   	popa
 25d:	70 5f                	jo     2be <PR_BOOTABLE+0x23e>
 25f:	61                   	popa
 260:	64 64 72 00          	fs fs jb 264 <PR_BOOTABLE+0x1e4>
 264:	65 6c                	gs insb (%dx),%es:(%edi)
 266:	66 68 64 72          	pushw  $0x7264
 26a:	00 76 62             	add    %dh,0x62(%esi)
 26d:	65 5f                	gs pop %edi
 26f:	69 6e 74 65 72 66 61 	imul   $0x61667265,0x74(%esi),%ebp
 276:	63 65 5f             	arpl   %esp,0x5f(%ebp)
 279:	6f                   	outsl  %ds:(%esi),(%dx)
 27a:	66 66 00 65 5f       	data16 data16 add %ah,0x5f(%ebp)
 27f:	65 6e                	outsb  %gs:(%esi),(%dx)
 281:	74 72                	je     2f5 <PR_BOOTABLE+0x275>
 283:	79 00                	jns    285 <PR_BOOTABLE+0x205>
 285:	75 69                	jne    2f0 <PR_BOOTABLE+0x270>
 287:	6e                   	outsb  %ds:(%esi),(%dx)
 288:	74 36                	je     2c0 <PR_BOOTABLE+0x240>
 28a:	34 5f                	xor    $0x5f,%al
 28c:	74 00                	je     28e <PR_BOOTABLE+0x20e>
 28e:	6c                   	insb   (%dx),%es:(%edi)
 28f:	6f                   	outsl  %ds:(%esi),(%dx)
 290:	61                   	popa
 291:	64 5f                	fs pop %edi
 293:	6b 65 72 6e          	imul   $0x6e,0x72(%ebp),%esp
 297:	65 6c                	gs insb (%dx),%es:(%edi)
 299:	00 70 5f             	add    %dh,0x5f(%eax)
 29c:	6d                   	insl   (%dx),%es:(%edi)
 29d:	65 6d                	gs insl (%dx),%es:(%edi)
 29f:	73 7a                	jae    31b <PR_BOOTABLE+0x29b>
 2a1:	00 70 5f             	add    %dh,0x5f(%eax)
 2a4:	6f                   	outsl  %ds:(%esi),(%dx)
 2a5:	66 66 73 65          	data16 data16 jae 30e <PR_BOOTABLE+0x28e>
 2a9:	74 00                	je     2ab <PR_BOOTABLE+0x22b>
 2ab:	62 6f 6f             	bound  %ebp,0x6f(%edi)
 2ae:	74 6c                	je     31c <PR_BOOTABLE+0x29c>
 2b0:	6f                   	outsl  %ds:(%esi),(%dx)
 2b1:	61                   	popa
 2b2:	64 65 72 00          	fs gs jb 2b6 <PR_BOOTABLE+0x236>
 2b6:	65 5f                	gs pop %edi
 2b8:	66 6c                	data16 insb (%dx),%es:(%edi)
 2ba:	61                   	popa
 2bb:	67 73 00             	addr16 jae 2be <PR_BOOTABLE+0x23e>
 2be:	63 6d 64             	arpl   %ebp,0x64(%ebp)
 2c1:	6c                   	insb   (%dx),%es:(%edi)
 2c2:	69 6e 65 00 65 5f 6d 	imul   $0x6d5f6500,0x65(%esi),%ebp
 2c9:	61                   	popa
 2ca:	63 68 69             	arpl   %ebp,0x69(%eax)
 2cd:	6e                   	outsb  %ds:(%esi),(%dx)
 2ce:	65 00 65 5f          	add    %ah,%gs:0x5f(%ebp)
 2d2:	70 68                	jo     33c <PR_BOOTABLE+0x2bc>
 2d4:	65 6e                	outsb  %gs:(%esi),(%dx)
 2d6:	74 73                	je     34b <PR_BOOTABLE+0x2cb>
 2d8:	69 7a 65 00 65 78 65 	imul   $0x65786500,0x65(%edx),%edi
 2df:	63 5f 6b             	arpl   %ebx,0x6b(%edi)
 2e2:	65 72 6e             	gs jb  353 <PR_BOOTABLE+0x2d3>
 2e5:	65 6c                	gs insb (%dx),%es:(%edi)
 2e7:	00 6d 6f             	add    %ch,0x6f(%ebp)
 2ea:	64 73 5f             	fs jae 34c <PR_BOOTABLE+0x2cc>
 2ed:	61                   	popa
 2ee:	64 64 72 00          	fs fs jb 2f2 <PR_BOOTABLE+0x272>
 2f2:	61                   	popa
 2f3:	6f                   	outsl  %ds:(%esi),(%dx)
 2f4:	75 74                	jne    36a <PR_BOOTABLE+0x2ea>
 2f6:	00 73 74             	add    %dh,0x74(%ebx)
 2f9:	72 73                	jb     36e <PR_BOOTABLE+0x2ee>
 2fb:	69 7a 65 00 70 61 72 	imul   $0x72617000,0x65(%edx),%edi
 302:	74 33                	je     337 <PR_BOOTABLE+0x2b7>
 304:	00 70 5f             	add    %dh,0x5f(%eax)
 307:	74 79                	je     382 <PR_BOOTABLE+0x302>
 309:	70 65                	jo     370 <PR_BOOTABLE+0x2f0>
 30b:	00 70 72             	add    %dh,0x72(%eax)
 30e:	6f                   	outsl  %ds:(%esi),(%dx)
 30f:	67 68 64 72 00 65    	addr16 push $0x65007264
 315:	5f                   	pop    %edi
 316:	73 68                	jae    380 <PR_BOOTABLE+0x300>
 318:	65 6e                	outsb  %gs:(%esi),(%dx)
 31a:	74 73                	je     38f <PR_BOOTABLE+0x30f>
 31c:	69 7a 65 00 73 68 6e 	imul   $0x6e687300,0x65(%edx),%edi
 323:	64 78 00             	fs js  326 <PR_BOOTABLE+0x2a6>
 326:	6d                   	insl   (%dx),%es:(%edi)
 327:	62 72 5f             	bound  %esi,0x5f(%edx)
 32a:	74 00                	je     32c <PR_BOOTABLE+0x2ac>
 32c:	65 5f                	gs pop %edi
 32e:	74 79                	je     3a9 <PR_BOOTABLE+0x329>
 330:	70 65                	jo     397 <PR_BOOTABLE+0x317>
 332:	00 64 72 69          	add    %ah,0x69(%edx,%esi,2)
 336:	76 65                	jbe    39d <PR_BOOTABLE+0x31d>
 338:	73 5f                	jae    399 <PR_BOOTABLE+0x319>
 33a:	61                   	popa
 33b:	64 64 72 00          	fs fs jb 33f <PR_BOOTABLE+0x2bf>
 33f:	65 5f                	gs pop %edi
 341:	65 68 73 69 7a 65    	gs push $0x657a6973
 347:	00 70 61             	add    %dh,0x61(%eax)
 34a:	72 74                	jb     3c0 <PR_BOOTABLE+0x340>
 34c:	69 74 69 6f 6e 00 62 	imul   $0x6962006e,0x6f(%ecx,%ebp,2),%esi
 353:	69 
 354:	6f                   	outsl  %ds:(%esi),(%dx)
 355:	73 5f                	jae    3b6 <PR_BOOTABLE+0x336>
 357:	73 6d                	jae    3c6 <PR_BOOTABLE+0x346>
 359:	61                   	popa
 35a:	70 5f                	jo     3bb <PR_BOOTABLE+0x33b>
 35c:	74 00                	je     35e <PR_BOOTABLE+0x2de>
 35e:	6d                   	insl   (%dx),%es:(%edi)
 35f:	62 6f 6f             	bound  %ebp,0x6f(%edi)
 362:	74 5f                	je     3c3 <PR_BOOTABLE+0x343>
 364:	69 6e 66 6f 5f 74 00 	imul   $0x745f6f,0x66(%esi),%ebp
 36b:	62 6f 6f             	bound  %ebp,0x6f(%edi)
 36e:	74 61                	je     3d1 <PR_BOOTABLE+0x351>
 370:	62 6c 65 5f          	bound  %ebp,0x5f(%ebp,%eiz,2)
 374:	6c                   	insb   (%dx),%es:(%edi)
 375:	62 61 00             	bound  %esp,0x0(%ecx)
 378:	62 6f 6f             	bound  %ebp,0x6f(%edi)
 37b:	74 31                	je     3ae <PR_BOOTABLE+0x32e>
 37d:	6d                   	insl   (%dx),%es:(%edi)
 37e:	61                   	popa
 37f:	69 6e 00 65 5f 76 65 	imul   $0x65765f65,0x0(%esi),%ebp
 386:	72 73                	jb     3fb <PR_BOOTABLE+0x37b>
 388:	69 6f 6e 00 70 61 72 	imul   $0x72617000,0x6e(%edi),%ebp
 38f:	74 31                	je     3c2 <PR_BOOTABLE+0x342>
 391:	00 70 61             	add    %dh,0x61(%eax)
 394:	72 74                	jb     40a <PR_BOOTABLE+0x38a>
 396:	32 00                	xor    (%eax),%al
 398:	64 72 69             	fs jb  404 <PR_BOOTABLE+0x384>
 39b:	76 65                	jbe    402 <PR_BOOTABLE+0x382>
 39d:	72 00                	jb     39f <PR_BOOTABLE+0x31f>
 39f:	66 69 72 73 74 5f    	imul   $0x5f74,0x73(%edx),%si
 3a5:	63 68 73             	arpl   %ebp,0x73(%eax)
 3a8:	00 62 69             	add    %ah,0x69(%edx)
 3ab:	6f                   	outsl  %ds:(%esi),(%dx)
 3ac:	73 5f                	jae    40d <PR_BOOTABLE+0x38d>
 3ae:	73 6d                	jae    41d <PR_BOOTABLE+0x39d>
 3b0:	61                   	popa
 3b1:	70 00                	jo     3b3 <PR_BOOTABLE+0x333>
 3b3:	6d                   	insl   (%dx),%es:(%edi)
 3b4:	65 6d                	gs insl (%dx),%es:(%edi)
 3b6:	5f                   	pop    %edi
 3b7:	6c                   	insb   (%dx),%es:(%edi)
 3b8:	6f                   	outsl  %ds:(%esi),(%dx)
 3b9:	77 65                	ja     420 <PR_BOOTABLE+0x3a0>
 3bb:	72 00                	jb     3bd <PR_BOOTABLE+0x33d>
 3bd:	62 6f 6f             	bound  %ebp,0x6f(%edi)
 3c0:	74 61                	je     423 <PR_BOOTABLE+0x3a3>
 3c2:	62 6c 65 00          	bound  %ebp,0x0(%ebp,%eiz,2)
 3c6:	73 79                	jae    441 <PR_BOOTABLE+0x3c1>
 3c8:	6d                   	insl   (%dx),%es:(%edi)
 3c9:	73 00                	jae    3cb <PR_BOOTABLE+0x34b>
 3cb:	75 69                	jne    436 <PR_BOOTABLE+0x3b6>
 3cd:	6e                   	outsb  %ds:(%esi),(%dx)
 3ce:	74 31                	je     401 <PR_BOOTABLE+0x381>
 3d0:	36 5f                	ss pop %edi
 3d2:	74 00                	je     3d4 <PR_BOOTABLE+0x354>
 3d4:	6d                   	insl   (%dx),%es:(%edi)
 3d5:	6d                   	insl   (%dx),%es:(%edi)
 3d6:	61                   	popa
 3d7:	70 5f                	jo     438 <PR_BOOTABLE+0x3b8>
 3d9:	6c                   	insb   (%dx),%es:(%edi)
 3da:	65 6e                	outsb  %gs:(%esi),(%dx)
 3dc:	67 74 68             	addr16 je 447 <PR_BOOTABLE+0x3c7>
 3df:	00 6d 62             	add    %ch,0x62(%ebp)
 3e2:	6f                   	outsl  %ds:(%esi),(%dx)
 3e3:	6f                   	outsl  %ds:(%esi),(%dx)
 3e4:	74 5f                	je     445 <PR_BOOTABLE+0x3c5>
 3e6:	69 6e 66 6f 00 70 5f 	imul   $0x5f70006f,0x66(%esi),%ebp
 3ed:	76 61                	jbe    450 <PR_BOOTABLE+0x3d0>
 3ef:	00 76 62             	add    %dh,0x62(%esi)
 3f2:	65 5f                	gs pop %edi
 3f4:	63 6f 6e             	arpl   %ebp,0x6e(%edi)
 3f7:	74 72                	je     46b <PR_BOOTABLE+0x3eb>
 3f9:	6f                   	outsl  %ds:(%esi),(%dx)
 3fa:	6c                   	insb   (%dx),%es:(%edi)
 3fb:	5f                   	pop    %edi
 3fc:	69 6e 66 6f 00 70 5f 	imul   $0x5f70006f,0x66(%esi),%ebp
 403:	66 6c                	data16 insb (%dx),%es:(%edi)
 405:	61                   	popa
 406:	67 73 00             	addr16 jae 409 <PR_BOOTABLE+0x389>
 409:	70 61                	jo     46c <PR_BOOTABLE+0x3ec>
 40b:	72 73                	jb     480 <PR_BOOTABLE+0x400>
 40d:	65 5f                	gs pop %edi
 40f:	65 38 32             	cmp    %dh,%gs:(%edx)
 412:	30 00                	xor    %al,(%eax)
 414:	65 5f                	gs pop %edi
 416:	65 6c                	gs insb (%dx),%es:(%edi)
 418:	66 00 62 6f          	data16 add %ah,0x6f(%edx)
 41c:	6f                   	outsl  %ds:(%esi),(%dx)
 41d:	74 5f                	je     47e <PR_BOOTABLE+0x3fe>
 41f:	64 65 76 69          	fs gs jbe 48c <PR_BOOTABLE+0x40c>
 423:	63 65 00             	arpl   %esp,0x0(%ebp)
 426:	64 6b 65 72 6e       	imul   $0x6e,%fs:0x72(%ebp),%esp
 42b:	65 6c                	gs insb (%dx),%es:(%edi)
 42d:	00 65 5f             	add    %ah,0x5f(%ebp)
 430:	70 68                	jo     49a <PR_BOOTABLE+0x41a>
 432:	6f                   	outsl  %ds:(%esi),(%dx)
 433:	66 66 00 63 6f       	data16 data16 add %ah,0x6f(%ebx)
 438:	6e                   	outsb  %ds:(%esi),(%dx)
 439:	66 69 67 5f 74 61    	imul   $0x6174,0x5f(%edi),%sp
 43f:	62 6c 65 00          	bound  %ebp,0x0(%ebp,%eiz,2)
 443:	65 5f                	gs pop %edi
 445:	6d                   	insl   (%dx),%es:(%edi)
 446:	61                   	popa
 447:	67 69 63 00 6c 61 73 	imul   $0x7473616c,0x0(%bp,%di),%esp
 44e:	74 
 44f:	5f                   	pop    %edi
 450:	63 68 73             	arpl   %ebp,0x73(%eax)
 453:	00 62 61             	add    %ah,0x61(%edx)
 456:	73 65                	jae    4bd <PR_BOOTABLE+0x43d>
 458:	5f                   	pop    %edi
 459:	61                   	popa
 45a:	64 64 72 00          	fs fs jb 45e <PR_BOOTABLE+0x3de>
 45e:	76 62                	jbe    4c2 <PR_BOOTABLE+0x442>
 460:	65 5f                	gs pop %edi
 462:	6d                   	insl   (%dx),%es:(%edi)
 463:	6f                   	outsl  %ds:(%esi),(%dx)
 464:	64 65 00 65 5f       	fs add %ah,%gs:0x5f(%ebp)
 469:	73 68                	jae    4d3 <PR_BOOTABLE+0x453>
 46b:	6f                   	outsl  %ds:(%esi),(%dx)
 46c:	66 66 00 6d 65       	data16 data16 add %ch,0x65(%ebp)
 471:	6d                   	insl   (%dx),%es:(%edi)
 472:	5f                   	pop    %edi
 473:	75 70                	jne    4e5 <PR_BOOTABLE+0x465>
 475:	70 65                	jo     4dc <PR_BOOTABLE+0x45c>
 477:	72 00                	jb     479 <PR_BOOTABLE+0x3f9>
 479:	76 62                	jbe    4dd <PR_BOOTABLE+0x45d>
 47b:	65 5f                	gs pop %edi
 47d:	6d                   	insl   (%dx),%es:(%edi)
 47e:	6f                   	outsl  %ds:(%esi),(%dx)
 47f:	64 65 5f             	fs gs pop %edi
 482:	69 6e 66 6f 00 74 61 	imul   $0x6174006f,0x66(%esi),%ebp
 489:	62 73 69             	bound  %esi,0x69(%ebx)
 48c:	7a 65                	jp     4f3 <PR_BOOTABLE+0x473>
 48e:	00 66 69             	add    %ah,0x69(%esi)
 491:	72 73                	jb     506 <PR_BOOTABLE+0x486>
 493:	74 5f                	je     4f4 <PR_BOOTABLE+0x474>
 495:	6c                   	insb   (%dx),%es:(%edi)
 496:	62 61 00             	bound  %esp,0x0(%ecx)
 499:	64 72 69             	fs jb  505 <PR_BOOTABLE+0x485>
 49c:	76 65                	jbe    503 <PR_BOOTABLE+0x483>
 49e:	73 5f                	jae    4ff <PR_BOOTABLE+0x47f>
 4a0:	6c                   	insb   (%dx),%es:(%edi)
 4a1:	65 6e                	outsb  %gs:(%esi),(%dx)
 4a3:	67 74 68             	addr16 je 50e <PR_BOOTABLE+0x48e>
 4a6:	00 70 5f             	add    %dh,0x5f(%eax)
 4a9:	66 69 6c 65 73 7a 00 	imul   $0x7a,0x73(%ebp,%eiz,2),%bp
 4b0:	65 5f                	gs pop %edi
 4b2:	70 68                	jo     51c <PR_BOOTABLE+0x49c>
 4b4:	6e                   	outsb  %ds:(%esi),(%dx)
 4b5:	75 6d                	jne    524 <PR_BOOTABLE+0x4a4>
 4b7:	00 73 69             	add    %dh,0x69(%ebx)
 4ba:	67 6e                	outsb  %ds:(%si),(%dx)
 4bc:	61                   	popa
 4bd:	74 75                	je     534 <PR_BOOTABLE+0x4b4>
 4bf:	72 65                	jb     526 <PR_BOOTABLE+0x4a6>
 4c1:	00 76 62             	add    %dh,0x62(%esi)
 4c4:	65 5f                	gs pop %edi
 4c6:	69 6e 74 65 72 66 61 	imul   $0x61667265,0x74(%esi),%ebp
 4cd:	63 65 5f             	arpl   %esp,0x5f(%ebp)
 4d0:	6c                   	insb   (%dx),%es:(%edi)
 4d1:	65 6e                	outsb  %gs:(%esi),(%dx)
 4d3:	00 65 5f             	add    %ah,0x5f(%ebp)
 4d6:	73 68                	jae    540 <PR_BOOTABLE+0x4c0>
 4d8:	6e                   	outsb  %ds:(%esi),(%dx)
 4d9:	75 6d                	jne    548 <PR_BOOTABLE+0x4c8>
 4db:	00 6d 6f             	add    %ch,0x6f(%ebp)
 4de:	64 73 5f             	fs jae 540 <PR_BOOTABLE+0x4c0>
 4e1:	63 6f 75             	arpl   %ebp,0x75(%edi)
 4e4:	6e                   	outsb  %ds:(%esi),(%dx)
 4e5:	74 00                	je     4e7 <PR_BOOTABLE+0x467>
 4e7:	5f                   	pop    %edi
 4e8:	72 65                	jb     54f <PR_BOOTABLE+0x4cf>
 4ea:	73 65                	jae    551 <PR_BOOTABLE+0x4d1>
 4ec:	72 76                	jb     564 <PR_BOOTABLE+0x4e4>
 4ee:	65 64 00 62 6f       	gs add %ah,%fs:0x6f(%edx)
 4f3:	6f                   	outsl  %ds:(%esi),(%dx)
 4f4:	74 5f                	je     555 <PR_BOOTABLE+0x4d5>
 4f6:	6c                   	insb   (%dx),%es:(%edi)
 4f7:	6f                   	outsl  %ds:(%esi),(%dx)
 4f8:	61                   	popa
 4f9:	64 65 72 5f          	fs gs jb 55c <PR_BOOTABLE+0x4dc>
 4fd:	6e                   	outsb  %ds:(%esi),(%dx)
 4fe:	61                   	popa
 4ff:	6d                   	insl   (%dx),%es:(%edi)
 500:	65 00 76 62          	add    %dh,%gs:0x62(%esi)
 504:	65 5f                	gs pop %edi
 506:	69 6e 74 65 72 66 61 	imul   $0x61667265,0x74(%esi),%ebp
 50d:	63 65 5f             	arpl   %esp,0x5f(%ebp)
 510:	73 65                	jae    577 <PR_BOOTABLE+0x4f7>
 512:	67 00 6d 6d          	add    %ch,0x6d(%di)
 516:	61                   	popa
 517:	70 5f                	jo     578 <PR_BOOTABLE+0x4f8>
 519:	6c                   	insb   (%dx),%es:(%edi)
 51a:	65 6e                	outsb  %gs:(%esi),(%dx)
 51c:	00 70 5f             	add    %dh,0x5f(%eax)
 51f:	61                   	popa
 520:	6c                   	insb   (%dx),%es:(%edi)
 521:	69 67 6e 00 61 70 6d 	imul   $0x6d706100,0x6e(%edi),%esp
 528:	5f                   	pop    %edi
 529:	74 61                	je     58c <PR_BOOTABLE+0x50c>
 52b:	62 6c 65 00          	bound  %ebp,0x0(%ebp,%eiz,2)
 52f:	70 5f                	jo     590 <PR_BOOTABLE+0x510>
 531:	70 61                	jo     594 <PR_BOOTABLE+0x514>
 533:	00 73 65             	add    %dh,0x65(%ebx)
 536:	63 74 6f 72          	arpl   %esi,0x72(%edi,%ebp,2)
 53a:	73 5f                	jae    59b <PR_BOOTABLE+0x51b>
 53c:	63 6f 75             	arpl   %ebp,0x75(%edi)
 53f:	6e                   	outsb  %ds:(%esi),(%dx)
 540:	74 00                	je     542 <PR_BOOTABLE+0x4c2>
 542:	62 6f 6f             	bound  %ebp,0x6f(%edi)
 545:	74 2f                	je     576 <PR_BOOTABLE+0x4f6>
 547:	62 6f 6f             	bound  %ebp,0x6f(%edi)
 54a:	74 31                	je     57d <PR_BOOTABLE+0x4fd>
 54c:	2f                   	das
 54d:	65 78 65             	gs js  5b5 <PR_BOOTABLE+0x535>
 550:	63 5f 6b             	arpl   %ebx,0x6b(%edi)
 553:	65 72 6e             	gs jb  5c4 <PR_BOOTABLE+0x544>
 556:	65 6c                	gs insb (%dx),%es:(%edi)
 558:	2e 53                	cs push %ebx
 55a:	00                   	.byte 0

Disassembly of section .debug_line_str:

00000000 <.debug_line_str>:
   0:	2f                   	das
   1:	68 6f 6d 65 2f       	push   $0x2f656d6f
   6:	6f                   	outsl  %ds:(%esi),(%dx)
   7:	6d                   	insl   (%dx),%es:(%edi)
   8:	65 67 61             	gs addr16 popa
   b:	2f                   	das
   c:	44                   	inc    %esp
   d:	6f                   	outsl  %ds:(%esi),(%dx)
   e:	63 75 6d             	arpl   %esi,0x6d(%ebp)
  11:	65 6e                	outsb  %gs:(%esi),(%dx)
  13:	74 73                	je     88 <PR_BOOTABLE+0x8>
  15:	2f                   	das
  16:	53                   	push   %ebx
  17:	74 75                	je     8e <PR_BOOTABLE+0xe>
  19:	64 79 2d             	fs jns 49 <PROT_MODE_DSEG+0x39>
  1c:	4d                   	dec    %ebp
  1d:	61                   	popa
  1e:	74 65                	je     85 <PR_BOOTABLE+0x5>
  20:	72 69                	jb     8b <PR_BOOTABLE+0xb>
  22:	61                   	popa
  23:	6c                   	insb   (%dx),%es:(%edi)
  24:	73 2f                	jae    55 <PROT_MODE_DSEG+0x45>
  26:	33 2d 31 2f 4f 70    	xor    0x704f2f31,%ebp
  2c:	65 72 61             	gs jb  90 <PR_BOOTABLE+0x10>
  2f:	74 69                	je     9a <PR_BOOTABLE+0x1a>
  31:	6e                   	outsb  %ds:(%esi),(%dx)
  32:	67 20 53 79          	and    %dl,0x79(%bp,%di)
  36:	73 74                	jae    ac <PR_BOOTABLE+0x2c>
  38:	65 6d                	gs insl (%dx),%es:(%edi)
  3a:	2f                   	das
  3b:	4c                   	dec    %esp
  3c:	61                   	popa
  3d:	62 2f                	bound  %ebp,(%edi)
  3f:	6d                   	insl   (%dx),%es:(%edi)
  40:	63 65 72             	arpl   %esp,0x72(%ebp)
  43:	74 69                	je     ae <PR_BOOTABLE+0x2e>
  45:	6b 6f 73 00          	imul   $0x0,0x73(%edi),%ebp
  49:	62 6f 6f             	bound  %ebp,0x6f(%edi)
  4c:	74 2f                	je     7d <PROT_MODE_DSEG+0x6d>
  4e:	62 6f 6f             	bound  %ebp,0x6f(%edi)
  51:	74 31                	je     84 <PR_BOOTABLE+0x4>
  53:	00 62 6f             	add    %ah,0x6f(%edx)
  56:	6f                   	outsl  %ds:(%esi),(%dx)
  57:	74 31                	je     8a <PR_BOOTABLE+0xa>
  59:	2e 53                	cs push %ebx
  5b:	00 62 6f             	add    %ah,0x6f(%edx)
  5e:	6f                   	outsl  %ds:(%esi),(%dx)
  5f:	74 2f                	je     90 <PR_BOOTABLE+0x10>
  61:	62 6f 6f             	bound  %ebp,0x6f(%edi)
  64:	74 31                	je     97 <PR_BOOTABLE+0x17>
  66:	2f                   	das
  67:	62 6f 6f             	bound  %ebp,0x6f(%edi)
  6a:	74 31                	je     9d <PR_BOOTABLE+0x1d>
  6c:	6c                   	insb   (%dx),%es:(%edi)
  6d:	69 62 2e 63 00 62 6f 	imul   $0x6f620063,0x2e(%edx),%esp
  74:	6f                   	outsl  %ds:(%esi),(%dx)
  75:	74 31                	je     a8 <PR_BOOTABLE+0x28>
  77:	6c                   	insb   (%dx),%es:(%edi)
  78:	69 62 2e 68 00 62 6f 	imul   $0x6f620068,0x2e(%edx),%esp
  7f:	6f                   	outsl  %ds:(%esi),(%dx)
  80:	74 2f                	je     b1 <PR_BOOTABLE+0x31>
  82:	62 6f 6f             	bound  %ebp,0x6f(%edi)
  85:	74 31                	je     b8 <PR_BOOTABLE+0x38>
  87:	2f                   	das
  88:	62 6f 6f             	bound  %ebp,0x6f(%edi)
  8b:	74 31                	je     be <PR_BOOTABLE+0x3e>
  8d:	6d                   	insl   (%dx),%es:(%edi)
  8e:	61                   	popa
  8f:	69 6e 2e 63 00 65 78 	imul   $0x78650063,0x2e(%esi),%ebp
  96:	65 63 5f 6b          	arpl   %ebx,%gs:0x6b(%edi)
  9a:	65 72 6e             	gs jb  10b <PR_BOOTABLE+0x8b>
  9d:	65 6c                	gs insb (%dx),%es:(%edi)
  9f:	2e 53                	cs push %ebx
  a1:	00                   	.byte 0

Disassembly of section .debug_loclists:

00000000 <.debug_loclists>:
   0:	d3 03                	roll   %cl,(%ebx)
   2:	00 00                	add    %al,(%eax)
   4:	05 00 04 00 00       	add    $0x400,%eax
   9:	00 00                	add    %al,(%eax)
   b:	00 00                	add    %al,(%eax)
   d:	00 00                	add    %al,(%eax)
   f:	00 00                	add    %al,(%eax)
  11:	00 00                	add    %al,(%eax)
  13:	00 00                	add    %al,(%eax)
  15:	01 01                	add    %eax,(%ecx)
  17:	00 00                	add    %al,(%eax)
  19:	00 00                	add    %al,(%eax)
  1b:	01 01                	add    %eax,(%ecx)
  1d:	00 04 8c             	add    %al,(%esp,%ecx,4)
  20:	04 95                	add    $0x95,%al
  22:	04 02                	add    $0x2,%al
  24:	91                   	xchg   %eax,%ecx
  25:	00 04 95 04 a0 04 09 	add    %al,0x904a004(,%edx,4)
  2c:	73 00                	jae    2e <PROT_MODE_DSEG+0x1e>
  2e:	0c ff                	or     $0xff,%al
  30:	ff                   	(bad)
  31:	ff 00                	incl   (%eax)
  33:	1a 9f 04 a0 04 a9    	sbb    -0x56fb5ffc(%edi),%bl
  39:	04 09                	add    $0x9,%al
  3b:	77 00                	ja     3d <PROT_MODE_DSEG+0x2d>
  3d:	0c ff                	or     $0xff,%al
  3f:	ff                   	(bad)
  40:	ff 00                	incl   (%eax)
  42:	1a 9f 04 a9 04 ac    	sbb    -0x53fb56fc(%edi),%bl
  48:	04 01                	add    $0x1,%al
  4a:	57                   	push   %edi
  4b:	04 ac                	add    $0xac,%al
  4d:	04 ac                	add    $0xac,%al
  4f:	04 0a                	add    $0xa,%al
  51:	91                   	xchg   %eax,%ecx
  52:	00 06                	add    %al,(%esi)
  54:	0c ff                	or     $0xff,%al
  56:	ff                   	(bad)
  57:	ff 00                	incl   (%eax)
  59:	1a 9f 04 ac 04 bc    	sbb    -0x43fb53fc(%edi),%bl
  5f:	04 01                	add    $0x1,%al
  61:	53                   	push   %ebx
  62:	04 bc                	add    $0xbc,%al
  64:	04 c0                	add    $0xc0,%al
  66:	04 02                	add    $0x2,%al
  68:	74 00                	je     6a <PROT_MODE_DSEG+0x5a>
  6a:	04 c0                	add    $0xc0,%al
  6c:	04 c1                	add    $0xc1,%al
  6e:	04 04                	add    $0x4,%al
  70:	73 80                	jae    fffffff2 <SMAP_SIG+0xacb2bea2>
  72:	7c 9f                	jl     13 <PROT_MODE_DSEG+0x3>
  74:	04 c1                	add    $0xc1,%al
  76:	04 c9                	add    $0xc9,%al
  78:	04 01                	add    $0x1,%al
  7a:	53                   	push   %ebx
  7b:	00 00                	add    %al,(%eax)
  7d:	00 00                	add    %al,(%eax)
  7f:	00 04 8c             	add    %al,(%esp,%ecx,4)
  82:	04 cc                	add    $0xcc,%al
  84:	04 02                	add    $0x2,%al
  86:	91                   	xchg   %eax,%ecx
  87:	04 04                	add    $0x4,%al
  89:	cc                   	int3
  8a:	04 cd                	add    $0xcd,%al
  8c:	04 02                	add    $0x2,%al
  8e:	74 08                	je     98 <PR_BOOTABLE+0x18>
  90:	00 00                	add    %al,(%eax)
  92:	00 00                	add    %al,(%eax)
  94:	00 00                	add    %al,(%eax)
  96:	00 00                	add    %al,(%eax)
  98:	02 02                	add    (%edx),%al
  9a:	00 04 8c             	add    %al,(%esp,%ecx,4)
  9d:	04 af                	add    $0xaf,%al
  9f:	04 02                	add    $0x2,%al
  a1:	91                   	xchg   %eax,%ecx
  a2:	08 04 af             	or     %al,(%edi,%ebp,4)
  a5:	04 b5                	add    $0xb5,%al
  a7:	04 01                	add    $0x1,%al
  a9:	56                   	push   %esi
  aa:	04 b5                	add    $0xb5,%al
  ac:	04 b6                	add    $0xb6,%al
  ae:	04 02                	add    $0x2,%al
  b0:	74 00                	je     b2 <PR_BOOTABLE+0x32>
  b2:	04 b6                	add    $0xb6,%al
  b4:	04 c1                	add    $0xc1,%al
  b6:	04 03                	add    $0x3,%al
  b8:	76 7f                	jbe    139 <PR_BOOTABLE+0xb9>
  ba:	9f                   	lahf
  bb:	04 c1                	add    $0xc1,%al
  bd:	04 ca                	add    $0xca,%al
  bf:	04 01                	add    $0x1,%al
  c1:	56                   	push   %esi
  c2:	00 00                	add    %al,(%eax)
  c4:	00 00                	add    %al,(%eax)
  c6:	00 04 8c             	add    %al,(%esp,%ecx,4)
  c9:	04 cc                	add    $0xcc,%al
  cb:	04 02                	add    $0x2,%al
  cd:	91                   	xchg   %eax,%ecx
  ce:	0c 04                	or     $0x4,%al
  d0:	cc                   	int3
  d1:	04 cd                	add    $0xcd,%al
  d3:	04 02                	add    $0x2,%al
  d5:	74 10                	je     e7 <PR_BOOTABLE+0x67>
  d7:	00 00                	add    %al,(%eax)
  d9:	00 00                	add    %al,(%eax)
  db:	00 00                	add    %al,(%eax)
  dd:	00 04 ac             	add    %al,(%esp,%ebp,4)
  e0:	04 cb                	add    $0xcb,%al
  e2:	04 01                	add    $0x1,%al
  e4:	57                   	push   %edi
  e5:	04 cb                	add    $0xcb,%al
  e7:	04 cc                	add    $0xcc,%al
  e9:	04 0e                	add    $0xe,%al
  eb:	91                   	xchg   %eax,%ecx
  ec:	00 06                	add    %al,(%esi)
  ee:	0c ff                	or     $0xff,%al
  f0:	ff                   	(bad)
  f1:	ff 00                	incl   (%eax)
  f3:	1a 91 04 06 22 9f    	sbb    -0x60ddf9fc(%ecx),%dl
  f9:	04 cc                	add    $0xcc,%al
  fb:	04 cd                	add    $0xcd,%al
  fd:	04 0e                	add    $0xe,%al
  ff:	91                   	xchg   %eax,%ecx
 100:	00 06                	add    %al,(%esi)
 102:	0c ff                	or     $0xff,%al
 104:	ff                   	(bad)
 105:	ff 00                	incl   (%eax)
 107:	1a 74 08 06          	sbb    0x6(%eax,%ecx,1),%dh
 10b:	22 9f 00 04 01 04    	and    0x4010400(%edi),%bl
 111:	a6                   	cmpsb  %es:(%edi),%ds:(%esi)
 112:	03 ac 03 04 0a f7 01 	add    0x1f70a04(%ebx,%eax,1),%ebp
 119:	9f                   	lahf
 11a:	00 01                	add    %al,(%ecx)
 11c:	00 04 b2             	add    %al,(%edx,%esi,4)
 11f:	03 ba 03 04 0a f2    	add    -0xdf5fbfd(%edx),%edi
 125:	01 9f 00 01 00 04    	add    %ebx,0x4000100(%edi)
 12b:	b2 03                	mov    $0x3,%dl
 12d:	ba 03 02 31 9f       	mov    $0x9f310203,%edx
 132:	00 02                	add    %al,(%edx)
 134:	00 04 ba             	add    %al,(%edx,%edi,4)
 137:	03 c2                	add    %edx,%eax
 139:	03 04 0a             	add    (%edx,%ecx,1),%eax
 13c:	f3 01 9f 00 02 00 04 	repz add %ebx,0x4000200(%edi)
 143:	ba 03 c2 03 01       	mov    $0x103c203,%edx
 148:	51                   	push   %ecx
 149:	00 02                	add    %al,(%edx)
 14b:	00 04 c2             	add    %al,(%edx,%eax,8)
 14e:	03 cd                	add    %ebp,%ecx
 150:	03 04 0a             	add    (%edx,%ecx,1),%eax
 153:	f4                   	hlt
 154:	01 9f 00 02 00 04    	add    %ebx,0x4000200(%edi)
 15a:	c2 03 cd             	ret    $0xcd03
 15d:	03 02                	add    (%edx),%eax
 15f:	91                   	xchg   %eax,%ecx
 160:	05 00 02 00 04       	add    $0x4000200,%eax
 165:	cd 03                	int    $0x3
 167:	d8 03                	fadds  (%ebx)
 169:	04 0a                	add    $0xa,%al
 16b:	f5                   	cmc
 16c:	01 9f 00 02 00 04    	add    %ebx,0x4000200(%edi)
 172:	cd 03                	int    $0x3
 174:	d8 03                	fadds  (%ebx)
 176:	02 91 06 00 02 00    	add    0x20006(%ecx),%dl
 17c:	04 d8                	add    $0xd8,%al
 17e:	03 e5                	add    %ebp,%esp
 180:	03 04 0a             	add    (%edx,%ecx,1),%eax
 183:	f6 01 9f             	testb  $0x9f,(%ecx)
 186:	00 02                	add    %al,(%edx)
 188:	00 04 d8             	add    %al,(%eax,%ebx,8)
 18b:	03 e5                	add    %ebp,%esp
 18d:	03 08                	add    (%eax),%ecx
 18f:	91                   	xchg   %eax,%ecx
 190:	07                   	pop    %es
 191:	94                   	xchg   %eax,%esp
 192:	01 09                	add    %ecx,(%ecx)
 194:	e0 21                	loopne 1b7 <PR_BOOTABLE+0x137>
 196:	9f                   	lahf
 197:	00 02                	add    %al,(%edx)
 199:	00 04 e5 03 ed 03 04 	add    %al,0x403ed03(,%eiz,8)
 1a0:	0a f7                	or     %bh,%dh
 1a2:	01 9f 00 02 00 04    	add    %ebx,0x4000200(%edi)
 1a8:	e5 03                	in     $0x3,%eax
 1aa:	ed                   	in     (%dx),%eax
 1ab:	03 03                	add    (%ebx),%eax
 1ad:	08 20                	or     %ah,(%eax)
 1af:	9f                   	lahf
 1b0:	00 01                	add    %al,(%ecx)
 1b2:	01 04 f2             	add    %eax,(%edx,%esi,8)
 1b5:	03 f3                	add    %ebx,%esi
 1b7:	03 04 0a             	add    (%edx,%ecx,1),%eax
 1ba:	f7 01 9f 00 01 00    	testl  $0x1009f,(%ecx)
 1c0:	04 f9                	add    $0xf9,%al
 1c2:	03 89 04 04 0a f0    	add    -0xff5fbfc(%ecx),%ecx
 1c8:	01 9f 00 01 00 04    	add    %ebx,0x4000100(%edi)
 1ce:	f9                   	stc
 1cf:	03 89 04 02 91 00    	add    0x910204(%ecx),%ecx
 1d5:	00 01                	add    %al,(%ecx)
 1d7:	00 04 f9             	add    %al,(%ecx,%edi,8)
 1da:	03 89 04 03 08 80    	add    -0x7ff7fcfc(%ecx),%ecx
 1e0:	9f                   	lahf
 1e1:	00 00                	add    %al,(%eax)
 1e3:	00 00                	add    %al,(%eax)
 1e5:	00 04 e6             	add    %al,(%esi,%eiz,8)
 1e8:	02 ff                	add    %bh,%bh
 1ea:	02 02                	add    (%edx),%al
 1ec:	91                   	xchg   %eax,%ecx
 1ed:	04 04                	add    $0x4,%al
 1ef:	ff 02                	incl   (%edx)
 1f1:	80 03 02             	addb   $0x2,(%ebx)
 1f4:	74 08                	je     1fe <PR_BOOTABLE+0x17e>
 1f6:	00 00                	add    %al,(%eax)
 1f8:	00 00                	add    %al,(%eax)
 1fa:	00 04 cc             	add    %al,(%esp,%ecx,8)
 1fd:	02 e5                	add    %ch,%ah
 1ff:	02 02                	add    (%edx),%al
 201:	91                   	xchg   %eax,%ecx
 202:	04 04                	add    $0x4,%al
 204:	e5 02                	in     $0x2,%eax
 206:	e6 02                	out    %al,$0x2
 208:	02 74 08 00          	add    0x0(%eax,%ecx,1),%dh
 20c:	00 00                	add    %al,(%eax)
 20e:	00 00                	add    %al,(%eax)
 210:	04 f6                	add    $0xf6,%al
 212:	01 95 02 02 91 00    	add    %edx,0x910202(%ebp)
 218:	04 95                	add    $0x95,%al
 21a:	02 c2                	add    %dl,%al
 21c:	02 01                	add    (%ecx),%al
 21e:	50                   	push   %eax
 21f:	00 01                	add    %al,(%ecx)
 221:	00 00                	add    %al,(%eax)
 223:	00 00                	add    %al,(%eax)
 225:	00 00                	add    %al,(%eax)
 227:	00 04 95 02 97 02 02 	add    %al,0x2029702(,%edx,4)
 22e:	30 9f 04 97 02 b7    	xor    %bl,-0x48fd68fc(%edi)
 234:	02 01                	add    (%ecx),%al
 236:	51                   	push   %ecx
 237:	04 b7                	add    $0xb7,%al
 239:	02 ba 02 01 52 04    	add    0x4520102(%edx),%bh
 23f:	ba 02 cb 02 01       	mov    $0x102cb02,%edx
 244:	51                   	push   %ecx
 245:	00 00                	add    %al,(%eax)
 247:	00 04 82             	add    %al,(%edx,%eax,4)
 24a:	02 c5                	add    %ch,%al
 24c:	02 01                	add    (%ecx),%al
 24e:	56                   	push   %esi
 24f:	00 04 00             	add    %al,(%eax,%eax,1)
 252:	00 00                	add    %al,(%eax)
 254:	00 01                	add    %al,(%ecx)
 256:	01 00                	add    %eax,(%eax)
 258:	04 c5                	add    $0xc5,%al
 25a:	01 d7                	add    %edx,%edi
 25c:	01 02                	add    %eax,(%edx)
 25e:	30 9f 04 d7 01 eb    	xor    %bl,-0x14fe28fc(%edi)
 264:	01 01                	add    %eax,(%ecx)
 266:	53                   	push   %ebx
 267:	04 eb                	add    $0xeb,%al
 269:	01 ee                	add    %ebp,%esi
 26b:	01 03                	add    %eax,(%ebx)
 26d:	73 7f                	jae    2ee <PR_BOOTABLE+0x26e>
 26f:	9f                   	lahf
 270:	04 ee                	add    $0xee,%al
 272:	01 f4                	add    %esi,%esp
 274:	01 01                	add    %eax,(%ecx)
 276:	53                   	push   %ebx
 277:	00 00                	add    %al,(%eax)
 279:	00 00                	add    %al,(%eax)
 27b:	00 00                	add    %al,(%eax)
 27d:	00 04 d7             	add    %al,(%edi,%edx,8)
 280:	01 ef                	add    %ebp,%edi
 282:	01 01                	add    %eax,(%ecx)
 284:	50                   	push   %eax
 285:	04 ef                	add    $0xef,%al
 287:	01 f1                	add    %esi,%ecx
 289:	01 03                	add    %eax,(%ebx)
 28b:	70 01                	jo     28e <PR_BOOTABLE+0x20e>
 28d:	9f                   	lahf
 28e:	04 f1                	add    $0xf1,%al
 290:	01 f6                	add    %esi,%esi
 292:	01 01                	add    %eax,(%ecx)
 294:	50                   	push   %eax
 295:	00 00                	add    %al,(%eax)
 297:	00 00                	add    %al,(%eax)
 299:	00 00                	add    %al,(%eax)
 29b:	00 04 e1             	add    %al,(%ecx,%eiz,8)
 29e:	01 e4                	add    %esp,%esp
 2a0:	01 01                	add    %eax,(%ecx)
 2a2:	52                   	push   %edx
 2a3:	04 e4                	add    $0xe4,%al
 2a5:	01 e7                	add    %esp,%edi
 2a7:	01 05 71 00 73 00    	add    %eax,0x730071
 2ad:	22 04 e7             	and    (%edi,%eiz,8),%al
 2b0:	01 f1                	add    %esi,%ecx
 2b2:	01 02                	add    %eax,(%edx)
 2b4:	91                   	xchg   %eax,%ecx
 2b5:	73 00                	jae    2b7 <PR_BOOTABLE+0x237>
 2b7:	00 00                	add    %al,(%eax)
 2b9:	00 00                	add    %al,(%eax)
 2bb:	00 00                	add    %al,(%eax)
 2bd:	00 00                	add    %al,(%eax)
 2bf:	04 b2                	add    $0xb2,%al
 2c1:	01 ba 01 02 91 00    	add    %edi,0x910201(%edx)
 2c7:	04 ba                	add    $0xba,%al
 2c9:	01 c1                	add    %eax,%ecx
 2cb:	01 07                	add    %eax,(%edi)
 2cd:	91                   	xchg   %eax,%ecx
 2ce:	00 06                	add    %al,(%esi)
 2d0:	70 00                	jo     2d2 <PR_BOOTABLE+0x252>
 2d2:	22 9f 04 c1 01 c3    	and    -0x3cfe3efc(%edi),%bl
 2d8:	01 09                	add    %ecx,(%ecx)
 2da:	91                   	xchg   %eax,%ecx
 2db:	00 06                	add    %al,(%esi)
 2dd:	70 00                	jo     2df <PR_BOOTABLE+0x25f>
 2df:	22 31                	and    (%ecx),%dh
 2e1:	1c 9f                	sbb    $0x9f,%al
 2e3:	04 c3                	add    $0xc3,%al
 2e5:	01 c5                	add    %eax,%ebp
 2e7:	01 07                	add    %eax,(%edi)
 2e9:	91                   	xchg   %eax,%ecx
 2ea:	00 06                	add    %al,(%esi)
 2ec:	70 00                	jo     2ee <PR_BOOTABLE+0x26e>
 2ee:	22 9f 00 03 00 00    	and    0x300(%edi),%bl
 2f4:	00 04 b2             	add    %al,(%edx,%esi,4)
 2f7:	01 ba 01 02 30 9f    	add    %edi,-0x60cffdff(%edx)
 2fd:	04 ba                	add    $0xba,%al
 2ff:	01 c5                	add    %eax,%ebp
 301:	01 01                	add    %eax,(%ecx)
 303:	50                   	push   %eax
 304:	00 00                	add    %al,(%eax)
 306:	00 04 80             	add    %al,(%eax,%eax,4)
 309:	03 99 03 02 91 00    	add    0x910203(%ecx),%ebx
 30f:	00 00                	add    %al,(%eax)
 311:	00 00                	add    %al,(%eax)
 313:	00 04 1b             	add    %al,(%ebx,%ebx,1)
 316:	4b                   	dec    %ebx
 317:	02 91 04 04 4b 4c    	add    0x4c4b0404(%ecx),%dl
 31d:	02 74 08 00          	add    0x0(%eax,%ecx,1),%dh
 321:	00 00                	add    %al,(%eax)
 323:	00 00                	add    %al,(%eax)
 325:	04 1b                	add    $0x1b,%al
 327:	4b                   	dec    %ebx
 328:	02 91 08 04 4b 4c    	add    0x4c4b0408(%ecx),%dl
 32e:	02 74 0c 00          	add    0x0(%esp,%ecx,1),%dh
 332:	00 00                	add    %al,(%eax)
 334:	00 01                	add    %al,(%ecx)
 336:	01 00                	add    %eax,(%eax)
 338:	00 00                	add    %al,(%eax)
 33a:	00 00                	add    %al,(%eax)
 33c:	00 00                	add    %al,(%eax)
 33e:	00 00                	add    %al,(%eax)
 340:	04 1b                	add    $0x1b,%al
 342:	28 02                	sub    %al,(%edx)
 344:	91                   	xchg   %eax,%ecx
 345:	0c 04                	or     $0x4,%al
 347:	28 35 0a 91 0c 06    	sub    %dh,0x60c910a
 34d:	71 00                	jno    34f <PR_BOOTABLE+0x2cf>
 34f:	22 73 00             	and    0x0(%ebx),%dh
 352:	1c 9f                	sbb    $0x9f,%al
 354:	04 35                	add    $0x35,%al
 356:	3b 0c 91             	cmp    (%ecx,%edx,4),%ecx
 359:	0c 06                	or     $0x6,%al
 35b:	71 00                	jno    35d <PR_BOOTABLE+0x2dd>
 35d:	22 73 00             	and    0x0(%ebx),%dh
 360:	1c 23                	sbb    $0x23,%al
 362:	01 9f 04 3b 3f 0d    	add    %ebx,0xd3f3b04(%edi)
 368:	91                   	xchg   %eax,%ecx
 369:	0c 06                	or     $0x6,%al
 36b:	74 00                	je     36d <PR_BOOTABLE+0x2ed>
 36d:	06                   	push   %es
 36e:	22 73 00             	and    0x0(%ebx),%dh
 371:	1c 23                	sbb    $0x23,%al
 373:	01 9f 04 3f 48 0a    	add    %ebx,0xa483f04(%edi)
 379:	91                   	xchg   %eax,%ecx
 37a:	0c 06                	or     $0x6,%al
 37c:	71 00                	jno    37e <PR_BOOTABLE+0x2fe>
 37e:	22 73 00             	and    0x0(%ebx),%dh
 381:	1c 9f                	sbb    $0x9f,%al
 383:	04 48                	add    $0x48,%al
 385:	4b                   	dec    %ebx
 386:	12 91 0c 06 91 00    	adc    0x91060c(%ecx),%dl
 38c:	06                   	push   %es
 38d:	08 50 1e             	or     %dl,0x1e(%eax)
 390:	1c 71                	sbb    $0x71,%al
 392:	00 22                	add    %ah,(%edx)
 394:	91                   	xchg   %eax,%ecx
 395:	04 06                	add    $0x6,%al
 397:	1c 9f                	sbb    $0x9f,%al
 399:	04 4b                	add    $0x4b,%al
 39b:	4c                   	dec    %esp
 39c:	12 74 10 06          	adc    0x6(%eax,%edx,1),%dh
 3a0:	91                   	xchg   %eax,%ecx
 3a1:	00 06                	add    %al,(%esi)
 3a3:	08 50 1e             	or     %dl,0x1e(%eax)
 3a6:	1c 71                	sbb    $0x71,%al
 3a8:	00 22                	add    %ah,(%edx)
 3aa:	74 08                	je     3b4 <PR_BOOTABLE+0x334>
 3ac:	06                   	push   %es
 3ad:	1c 9f                	sbb    $0x9f,%al
 3af:	00 00                	add    %al,(%eax)
 3b1:	00 00                	add    %al,(%eax)
 3b3:	01 01                	add    %eax,(%ecx)
 3b5:	00 00                	add    %al,(%eax)
 3b7:	00 04 26             	add    %al,(%esi,%eiz,1)
 3ba:	28 01                	sub    %al,(%ecx)
 3bc:	53                   	push   %ebx
 3bd:	04 28                	add    $0x28,%al
 3bf:	35 01 51 04 35       	xor    $0x35045101,%eax
 3c4:	3b 03                	cmp    (%ebx),%eax
 3c6:	71 01                	jno    3c9 <PR_BOOTABLE+0x349>
 3c8:	9f                   	lahf
 3c9:	04 3b                	add    $0x3b,%al
 3cb:	4c                   	dec    %esp
 3cc:	01 51 00             	add    %edx,0x0(%ecx)
 3cf:	00 00                	add    %al,(%eax)
 3d1:	04 11                	add    $0x11,%al
 3d3:	1b 01                	sbb    (%ecx),%eax
 3d5:	50                   	push   %eax
 3d6:	00 32                	add    %dh,(%edx)
 3d8:	01 00                	add    %eax,(%eax)
 3da:	00 05 00 04 00 00    	add    %al,0x400
 3e0:	00 00                	add    %al,(%eax)
 3e2:	00 00                	add    %al,(%eax)
 3e4:	00 00                	add    %al,(%eax)
 3e6:	00 00                	add    %al,(%eax)
 3e8:	01 00                	add    %eax,(%eax)
 3ea:	00 00                	add    %al,(%eax)
 3ec:	00 00                	add    %al,(%eax)
 3ee:	00 04 83             	add    %al,(%ebx,%eax,4)
 3f1:	01 8e 01 01 56 04    	add    %ecx,0x4560101(%esi)
 3f7:	8e 01                	mov    (%ecx),%es
 3f9:	9d                   	popf
 3fa:	01 06                	add    %eax,(%esi)
 3fc:	76 00                	jbe    3fe <PR_BOOTABLE+0x37e>
 3fe:	73 00                	jae    400 <PR_BOOTABLE+0x380>
 400:	22 9f 04 9d 01 a2    	and    -0x5dfe62fc(%edi),%bl
 406:	01 08                	add    %ecx,(%eax)
 408:	76 00                	jbe    40a <PR_BOOTABLE+0x38a>
 40a:	73 00                	jae    40c <PR_BOOTABLE+0x38c>
 40c:	22 48 1c             	and    0x1c(%eax),%cl
 40f:	9f                   	lahf
 410:	04 a5                	add    $0xa5,%al
 412:	01 d3                	add    %edx,%ebx
 414:	01 06                	add    %eax,(%esi)
 416:	76 00                	jbe    418 <PR_BOOTABLE+0x398>
 418:	73 00                	jae    41a <PR_BOOTABLE+0x39a>
 41a:	22 9f 04 d3 01 d4    	and    -0x2bfe2cfc(%edi),%bl
 420:	01 0a                	add    %ecx,(%edx)
 422:	76 00                	jbe    424 <PR_BOOTABLE+0x3a4>
 424:	03 cc                	add    %esp,%ecx
 426:	92                   	xchg   %eax,%edx
 427:	00 00                	add    %al,(%eax)
 429:	06                   	push   %es
 42a:	22 9f 04 d4 01 d6    	and    -0x29fe2bfc(%edi),%bl
 430:	01 0b                	add    %ecx,(%ebx)
 432:	91                   	xchg   %eax,%ecx
 433:	00 06                	add    %al,(%esi)
 435:	03 cc                	add    %esp,%ecx
 437:	92                   	xchg   %eax,%edx
 438:	00 00                	add    %al,(%eax)
 43a:	06                   	push   %es
 43b:	22 9f 00 01 00 00    	and    0x100(%edi),%bl
 441:	00 00                	add    %al,(%eax)
 443:	02 02                	add    (%edx),%al
 445:	00 00                	add    %al,(%eax)
 447:	00 04 83             	add    %al,(%ebx,%eax,4)
 44a:	01 8e 01 02 30 9f    	add    %ecx,-0x60cffdff(%esi)
 450:	04 8e                	add    $0x8e,%al
 452:	01 9d 01 01 53 04    	add    %ebx,0x4530101(%ebp)
 458:	9d                   	popf
 459:	01 a2 01 03 73 68    	add    %esp,0x68730301(%edx)
 45f:	9f                   	lahf
 460:	04 a2                	add    $0xa2,%al
 462:	01 d3                	add    %edx,%ebx
 464:	01 01                	add    %eax,(%ecx)
 466:	53                   	push   %ebx
 467:	04 d3                	add    $0xd3,%al
 469:	01 d6                	add    %edx,%esi
 46b:	01 05 03 cc 92 00    	add    %eax,0x92cc03
 471:	00 00                	add    %al,(%eax)
 473:	00 00                	add    %al,(%eax)
 475:	00 01                	add    %al,(%ecx)
 477:	01 00                	add    %eax,(%eax)
 479:	04 47                	add    $0x47,%al
 47b:	54                   	push   %esp
 47c:	01 53 04             	add    %edx,0x4(%ebx)
 47f:	54                   	push   %esp
 480:	62 03                	bound  %eax,(%ebx)
 482:	73 60                	jae    4e4 <PR_BOOTABLE+0x464>
 484:	9f                   	lahf
 485:	04 62                	add    $0x62,%al
 487:	70 01                	jo     48a <PR_BOOTABLE+0x40a>
 489:	53                   	push   %ebx
 48a:	00 00                	add    %al,(%eax)
 48c:	00 04 4c             	add    %al,(%esp,%ecx,2)
 48f:	71 01                	jno    492 <PR_BOOTABLE+0x412>
 491:	56                   	push   %esi
 492:	00 00                	add    %al,(%eax)
 494:	00 04 d6             	add    %al,(%esi,%edx,8)
 497:	01 d8                	add    %ebx,%eax
 499:	02 02                	add    (%edx),%al
 49b:	91                   	xchg   %eax,%ecx
 49c:	00 00                	add    %al,(%eax)
 49e:	00 00                	add    %al,(%eax)
 4a0:	00 00                	add    %al,(%eax)
 4a2:	04 d6                	add    $0xd6,%al
 4a4:	01 de                	add    %ebx,%esi
 4a6:	02 02                	add    (%edx),%al
 4a8:	91                   	xchg   %eax,%ecx
 4a9:	04 04                	add    $0x4,%al
 4ab:	de 02                	fiadds (%edx)
 4ad:	e3 02                	jecxz  4b1 <PR_BOOTABLE+0x431>
 4af:	02 74 08 00          	add    0x0(%eax,%ecx,1),%dh
 4b3:	00 00                	add    %al,(%eax)
 4b5:	00 00                	add    %al,(%eax)
 4b7:	04 d6                	add    $0xd6,%al
 4b9:	01 de                	add    %ebx,%esi
 4bb:	02 02                	add    (%edx),%al
 4bd:	91                   	xchg   %eax,%ecx
 4be:	08 04 de             	or     %al,(%esi,%ebx,8)
 4c1:	02 e3                	add    %bl,%ah
 4c3:	02 02                	add    (%edx),%al
 4c5:	74 0c                	je     4d3 <PR_BOOTABLE+0x453>
 4c7:	00 03                	add    %al,(%ebx)
 4c9:	00 00                	add    %al,(%eax)
 4cb:	00 04 f2             	add    %al,(%edx,%esi,8)
 4ce:	01 f6                	add    %esi,%esi
 4d0:	01 02                	add    %eax,(%edx)
 4d2:	30 9f 04 f6 01 9f    	xor    %bl,-0x60fe09fc(%edi)
 4d8:	02 01                	add    (%ecx),%al
 4da:	50                   	push   %eax
 4db:	00 02                	add    %al,(%edx)
 4dd:	01 01                	add    %eax,(%ecx)
 4df:	00 00                	add    %al,(%eax)
 4e1:	00 04 f2             	add    %al,(%edx,%esi,8)
 4e4:	01 8c 02 02 30 9f 04 	add    %ecx,0x49f3002(%edx,%eax,1)
 4eb:	8c 02                	mov    %es,(%edx)
 4ed:	8e 02                	mov    (%edx),%es
 4ef:	01 56 04             	add    %edx,0x4(%esi)
 4f2:	8e 02                	mov    (%edx),%es
 4f4:	a1 02 02 30 9f       	mov    0x9f300202,%eax
 4f9:	00 00                	add    %al,(%eax)
 4fb:	00 00                	add    %al,(%eax)
 4fd:	00 04 be             	add    %al,(%esi,%edi,4)
 500:	02 c2                	add    %dl,%al
 502:	02 01                	add    (%ecx),%al
 504:	50                   	push   %eax
 505:	04 c2                	add    $0xc2,%al
 507:	02 dc                	add    %ah,%bl
 509:	02 01                	add    (%ecx),%al
 50b:	53                   	push   %ebx
 50c:	00                   	.byte 0

Disassembly of section .debug_rnglists:

00000000 <.debug_rnglists>:
   0:	43                   	inc    %ebx
   1:	00 00                	add    %al,(%eax)
   3:	00 05 00 04 00 00    	add    %al,0x400
   9:	00 00                	add    %al,(%eax)
   b:	00 04 c2             	add    %al,(%edx,%eax,8)
   e:	03 c2                	add    %edx,%eax
  10:	03 04 c4             	add    (%esp,%eax,8),%eax
  13:	03 c9                	add    %ecx,%ecx
  15:	03 04 cc             	add    (%esp,%ecx,8),%eax
  18:	03 cd                	add    %ebp,%ecx
  1a:	03 00                	add    (%eax),%eax
  1c:	04 cd                	add    $0xcd,%al
  1e:	03 cd                	add    %ebp,%ecx
  20:	03 04 cf             	add    (%edi,%ecx,8),%eax
  23:	03 d4                	add    %esp,%edx
  25:	03 04 d7             	add    (%edi,%edx,8),%eax
  28:	03 d8                	add    %eax,%ebx
  2a:	03 00                	add    (%eax),%eax
  2c:	04 d8                	add    $0xd8,%al
  2e:	03 d8                	add    %eax,%ebx
  30:	03 04 db             	add    (%ebx,%ebx,8),%eax
  33:	03 e0                	add    %eax,%esp
  35:	03 04 e4             	add    (%esp,%eiz,8),%eax
  38:	03 e5                	add    %ebp,%esp
  3a:	03 00                	add    (%eax),%eax
  3c:	04 ed                	add    $0xed,%al
  3e:	03 f2                	add    %edx,%esi
  40:	03 04 f2             	add    (%edx,%esi,8),%eax
  43:	03 f3                	add    %ebx,%esi
  45:	03 00                	add    (%eax),%eax
