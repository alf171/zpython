.text
.global main
# origin: user
main:
	pushq %rbp
	movq %rsp, %rbp
	subq $144, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
main_L0:
	movq $42, %rdi
	callq srand
	movq $8, %rdi
	movq %rdi, -104(%rbp)
	movq $784, %rdi
	movq $64, %rsi
	callq _mnist__xavier_normal
	movq %rax, %r12
	movq $1, %r13
	movq $64, %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rsi
	movl %r13d, 0(%rsi)
	movl %ebx, 8(%rsi)
	movq $0, %rdi
	cvtsi2ssq %rdi, %xmm0
	movq %rsi, %rdi
	movq %xmm0, %xmm1
	callq _tensor__Tensor__fill__f32
	movq %rax, %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -136(%rbp)
	movq -136(%rbp), %rdi
	movq %r12, %rsi
	movq %rbx, %rdx
	callq _linear__Linear____init____f32
	movq $64, %rdi
	movq $10, %rsi
	callq _mnist__xavier_normal
	movq %rax, %r14
	movq $1, %r15
	movq $10, %r13
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rsi
	movl %r15d, 0(%rsi)
	movl %r13d, 8(%rsi)
	movq $0, %rdi
	cvtsi2ssq %rdi, %xmm0
	movq %rsi, %rdi
	movq %xmm0, %xmm1
	callq _tensor__Tensor__fill__f32
	movq %rax, %r13
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -128(%rbp)
	movq -128(%rbp), %rdi
	movq %r14, %rsi
	movq %r13, %rdx
	callq _linear__Linear____init____f32
	movq $0, %rdi
	callq arena_malloc
	movq %rax, %rdi
	callq _softmax__Softmax____init____f32
	movq $40, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq $4, %rdi
	movq %rdi, 0(%r15)
	movq %r12, %rsi
	movq $8, %rdi
	movq %rsi, (%r15,%rdi)
	movq %rbx, %rsi
	movq $16, %rdi
	movq %rsi, (%r15,%rdi)
	movq %r14, %rsi
	movq $24, %rdi
	movq %rsi, (%r15,%rdi)
	movq $32, %rdi
	movq %r13, (%r15,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r15, %rsi
	callq _list__list____init____class_3_f32
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -112(%rbp)
	movq -112(%rbp), %rdi
	movq %rbx, %rsi
	movl $1008981770, %r11d
	movd %r11d, %xmm2
	callq _sgd__SGD____init____f32
	movq $6407, %rsi
	movq -104(%rbp), %rdi
	pushq %rax
	movq %rsi, %rax
	cqto
	idivq %rdi
	movq %rax, %rdi
	popq %rax
	movq %rdi, -120(%rbp)
	movq $43, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $35, %rdi
	movq %rdi, 0(%r12)
	movq $8, %rsi
	movq $100, %rdi
	movb %dil, (%r12,%rsi)
	movq $9, %rsi
	movq $97, %rdi
	movb %dil, (%r12,%rsi)
	movq $10, %rsi
	movq $116, %rdi
	movb %dil, (%r12,%rsi)
	movq $11, %rsi
	movq $97, %rdi
	movb %dil, (%r12,%rsi)
	movq $12, %rsi
	movq $47, %rdi
	movb %dil, (%r12,%rsi)
	movq $13, %rsi
	movq $109, %rdi
	movb %dil, (%r12,%rsi)
	movq $14, %rsi
	movq $110, %rdi
	movb %dil, (%r12,%rsi)
	movq $15, %rsi
	movq $105, %rdi
	movb %dil, (%r12,%rsi)
	movq $16, %rsi
	movq $115, %rdi
	movb %dil, (%r12,%rsi)
	movq $17, %rsi
	movq $116, %rdi
	movb %dil, (%r12,%rsi)
	movq $18, %rsi
	movq $47, %rdi
	movb %dil, (%r12,%rsi)
	movq $19, %rsi
	movq $116, %rdi
	movb %dil, (%r12,%rsi)
	movq $20, %rsi
	movq $114, %rdi
	movb %dil, (%r12,%rsi)
	movq $21, %rsi
	movq $97, %rdi
	movb %dil, (%r12,%rsi)
	movq $22, %rsi
	movq $105, %rdi
	movb %dil, (%r12,%rsi)
	movq $23, %rsi
	movq $110, %rdi
	movb %dil, (%r12,%rsi)
	movq $24, %rsi
	movq $45, %rdi
	movb %dil, (%r12,%rsi)
	movq $25, %rsi
	movq $105, %rdi
	movb %dil, (%r12,%rsi)
	movq $26, %rsi
	movq $109, %rdi
	movb %dil, (%r12,%rsi)
	movq $27, %rsi
	movq $97, %rdi
	movb %dil, (%r12,%rsi)
	movq $28, %rsi
	movq $103, %rdi
	movb %dil, (%r12,%rsi)
	movq $29, %rsi
	movq $101, %rdi
	movb %dil, (%r12,%rsi)
	movq $30, %rsi
	movq $115, %rdi
	movb %dil, (%r12,%rsi)
	movq $31, %rsi
	movq $45, %rdi
	movb %dil, (%r12,%rsi)
	movq $32, %rsi
	movq $105, %rdi
	movb %dil, (%r12,%rsi)
	movq $33, %rsi
	movq $100, %rdi
	movb %dil, (%r12,%rsi)
	movq $34, %rsi
	movq $120, %rdi
	movb %dil, (%r12,%rsi)
	movq $35, %rsi
	movq $51, %rdi
	movb %dil, (%r12,%rsi)
	movq $36, %rsi
	movq $45, %rdi
	movb %dil, (%r12,%rsi)
	movq $37, %rsi
	movq $117, %rdi
	movb %dil, (%r12,%rsi)
	movq $38, %rsi
	movq $98, %rdi
	movb %dil, (%r12,%rsi)
	movq $39, %rsi
	movq $121, %rdi
	movb %dil, (%r12,%rsi)
	movq $40, %rsi
	movq $116, %rdi
	movb %dil, (%r12,%rsi)
	movq $41, %rsi
	movq $101, %rdi
	movb %dil, (%r12,%rsi)
	movq $42, %rsi
	movq $0, %rdi
	movb %dil, (%r12,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r12, %rsi
	callq _str__str____init__
	movq $43, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $35, %rdi
	movq %rdi, 0(%r12)
	movq $8, %rsi
	movq $100, %rdi
	movb %dil, (%r12,%rsi)
	movq $9, %rsi
	movq $97, %rdi
	movb %dil, (%r12,%rsi)
	movq $10, %rsi
	movq $116, %rdi
	movb %dil, (%r12,%rsi)
	movq $11, %rsi
	movq $97, %rdi
	movb %dil, (%r12,%rsi)
	movq $12, %rsi
	movq $47, %rdi
	movb %dil, (%r12,%rsi)
	movq $13, %rsi
	movq $109, %rdi
	movb %dil, (%r12,%rsi)
	movq $14, %rsi
	movq $110, %rdi
	movb %dil, (%r12,%rsi)
	movq $15, %rsi
	movq $105, %rdi
	movb %dil, (%r12,%rsi)
	movq $16, %rsi
	movq $115, %rdi
	movb %dil, (%r12,%rsi)
	movq $17, %rsi
	movq $116, %rdi
	movb %dil, (%r12,%rsi)
	movq $18, %rsi
	movq $47, %rdi
	movb %dil, (%r12,%rsi)
	movq $19, %rsi
	movq $116, %rdi
	movb %dil, (%r12,%rsi)
	movq $20, %rsi
	movq $114, %rdi
	movb %dil, (%r12,%rsi)
	movq $21, %rsi
	movq $97, %rdi
	movb %dil, (%r12,%rsi)
	movq $22, %rsi
	movq $105, %rdi
	movb %dil, (%r12,%rsi)
	movq $23, %rsi
	movq $110, %rdi
	movb %dil, (%r12,%rsi)
	movq $24, %rsi
	movq $45, %rdi
	movb %dil, (%r12,%rsi)
	movq $25, %rsi
	movq $108, %rdi
	movb %dil, (%r12,%rsi)
	movq $26, %rsi
	movq $97, %rdi
	movb %dil, (%r12,%rsi)
	movq $27, %rsi
	movq $98, %rdi
	movb %dil, (%r12,%rsi)
	movq $28, %rsi
	movq $101, %rdi
	movb %dil, (%r12,%rsi)
	movq $29, %rsi
	movq $108, %rdi
	movb %dil, (%r12,%rsi)
	movq $30, %rsi
	movq $115, %rdi
	movb %dil, (%r12,%rsi)
	movq $31, %rsi
	movq $45, %rdi
	movb %dil, (%r12,%rsi)
	movq $32, %rsi
	movq $105, %rdi
	movb %dil, (%r12,%rsi)
	movq $33, %rsi
	movq $100, %rdi
	movb %dil, (%r12,%rsi)
	movq $34, %rsi
	movq $120, %rdi
	movb %dil, (%r12,%rsi)
	movq $35, %rsi
	movq $49, %rdi
	movb %dil, (%r12,%rsi)
	movq $36, %rsi
	movq $45, %rdi
	movb %dil, (%r12,%rsi)
	movq $37, %rsi
	movq $117, %rdi
	movb %dil, (%r12,%rsi)
	movq $38, %rsi
	movq $98, %rdi
	movb %dil, (%r12,%rsi)
	movq $39, %rsi
	movq $121, %rdi
	movb %dil, (%r12,%rsi)
	movq $40, %rsi
	movq $116, %rdi
	movb %dil, (%r12,%rsi)
	movq $41, %rsi
	movq $101, %rdi
	movb %dil, (%r12,%rsi)
	movq $42, %rsi
	movq $0, %rdi
	movb %dil, (%r12,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r13, %rdi
	movq %r12, %rsi
	callq _str__str____init__
	movq $68, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -72(%rbp)
	movq -72(%rbp), %rdi
	movq %rbx, %rsi
	movq %r13, %rdx
	movq $8, %rcx
	callq _mnist__MNIST____init__
	movq $1, %r12
	movq $1, %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rsi
	movl %r12d, 0(%rsi)
	movl %ebx, 8(%rsi)
	movq $1, %rdi
	cvtsi2ssq %rdi, %xmm1
	movq -104(%rbp), %rdi
	cvtsi2ssl %edi, %xmm0
	subq $4, %rsp
	movss %xmm0, (%rsp)
	movss %xmm1, %xmm0
	divss (%rsp), %xmm0
	addq $4, %rsp
	movq %rsi, %rdi
	movq %xmm0, %xmm1
	callq _tensor__Tensor__fill__f32
	movq %rax, %rdi
	movq %rdi, -96(%rbp)
	movq $60000, %rsi
	movq -104(%rbp), %rdi
	pushq %rax
	movq %rsi, %rax
	cqto
	idivq %rdi
	movq %rax, %rsi
	popq %rax
	movq $0, %rdi
	movq %rdi, -88(%rbp)
	movq %rsi, -80(%rbp)
	movq $0, %rbx
	movq $0, %rdi
	movq %rdi, -8(%rbp)
	jmp main_L1
main_L1:
	movq -8(%rbp), %rsi
	movq -80(%rbp), %rdi
	cmpq %rdi, %rsi
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne main_L2
	jmp main_L3
main_L2:
	movq -8(%rbp), %rsi
	movq -88(%rbp), %rdi
	addq %rsi, %rdi
	movq %rdi, -48(%rbp)
	movq -72(%rbp), %rdi
	callq _mnist__MNIST__next
	movq %rax, %rsi
	movq $0, %rdi
	movq (%rdi,%rsi), %r12
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, -64(%rbp)
	movq -112(%rbp), %rdi
	callq _sgd__SGD__zero_grad__f32
	movq -136(%rbp), %rdi
	movq %r12, %rsi
	callq _linear__Linear__forward__f32
	movq %rax, %rdi
	callq _tensor__Tensor__relu__f32
	movq %rax, %rsi
	movq -128(%rbp), %rdi
	callq _linear__Linear__forward__f32
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq $1, %rdi
	movl %edi, %esi
	movq -16(%rbp), %rdi
	callq _tensor__Tensor__argmax__f32
	movq %rax, %rdi
	movq %rdi, -56(%rbp)
	movq $1, %rdi
	movl %edi, %esi
	movq -64(%rbp), %rdi
	callq _tensor__Tensor__argmax__f32
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq $0, %rdi
	movq %rdi, -40(%rbp)
	movq -104(%rbp), %rdi
	movq %rdi, -24(%rbp)
	movq $0, %r12
	jmp main_L4
main_L3:
	movq -72(%rbp), %rdi
	callq _mnist__MNIST__close
	callq gpu_unpin_all
	callq arena_free
	movq $0, %rax
	jmp main_epilogue
main_L4:
	movq -24(%rbp), %rdi
	cmpq %rdi, %r12
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne main_L5
	jmp main_L6
main_L5:
	movq -40(%rbp), %rdi
	movq %rdi, %r14
	addq %r12, %r14
	movq $0, %r13
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rsi
	movl %r14d, 0(%rsi)
	movq %r13, 8(%rsi)
	movq -56(%rbp), %rdi
	callq _tensor__Tensor____getitem____i32
	movq %rax, %r13
	movq $0, %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rsi
	movl %r14d, 0(%rsi)
	movq %r15, 8(%rsi)
	movq -32(%rbp), %rdi
	callq _tensor__Tensor____getitem____i32
	movq %rax, %rdi
	cmpq %rdi, %r13
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne main_L7
	jmp main_L8
main_L6:
	movq $1, %rsi
	movq -48(%rbp), %rdi
	addq %rdi, %rsi
	movq -120(%rbp), %rdi
	pushq %rax
	pushq %rdx
	movq %rdi, %r11
	movq %rsi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne main_L10
	jmp main_L11
main_L7:
	movq $1, %rdi
	addq %rdi, %rbx
	jmp main_L9
main_L8:
	jmp main_L9
main_L9:
	movq $1, %rdi
	addq %rdi, %r12
	jmp main_L4
main_L10:
	movq $1, %rsi
	movq -48(%rbp), %rdi
	movq %rdi, %rcx
	addq %rsi, %rcx
	movq -104(%rbp), %rsi
	movq -120(%rbp), %rdi
	movq %rdi, %rdx
	imulq %rsi, %rdx
	movq %rcx, %rdi
	movq %rbx, %rsi
	callq _mnist__print_accuracy
	movq $0, %rbx
	jmp main_L12
main_L11:
	jmp main_L12
main_L12:
	movq -16(%rbp), %rdi
	movq -64(%rbp), %rsi
	callq _tensor__Tensor____sub____f32
	movq %rax, %rdi
	movq %rdi, %rsi
	callq _tensor__Tensor____mul____f32
	movq %rax, %rdi
	movq $1, %rsi
	callq _tensor__Tensor__sum__f32
	movq %rax, %rdi
	movq $0, %rsi
	callq _tensor__Tensor__sum__f32
	movq %rax, %rdi
	movq -96(%rbp), %rsi
	callq _tensor__Tensor__backward__f32
	movq -112(%rbp), %rdi
	callq _sgd__SGD__step__f32
	movq $1, %rsi
	movq -8(%rbp), %rdi
	addq %rsi, %rdi
	movq %rdi, -8(%rbp)
	jmp main_L1
main_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $144, %rsp
	popq %rbp
	retq
# origin: runtime
_tokenizer__Tokenizer____init__:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tokenizer__Tokenizer____init___L0:
	movq %rdi, %r12
	movq %rsi, %r13
	movq $4, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r13, %rsi
	callq _file__File____init__
	movq $9, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $1, %rdi
	movq %rdi, 0(%r13)
	movq $8, %rsi
	movq $0, %rdi
	movb %dil, (%r13,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq %r14, %rdi
	movq %r13, %rsi
	callq _str__str____init__
	movq %r14, 0(%r12)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $0, %rdi
	movq %rdi, 0(%r14)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r13, %rdi
	movq %r14, %rsi
	callq _list__list____init____i32
	movq %r13, 8(%r12)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $0, %rdi
	movq %rdi, 0(%r13)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $0, %rdi
	movq %rdi, 0(%r14)
	movq $28, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq %r15, %rdi
	movq %r13, %rsi
	movq %r14, %rdx
	callq _dict__dict____init____i64__i32_i32
	movq %r15, 16(%r12)
	movq %rbx, %rdi
	callq _file__File__close
	jmp _tokenizer__Tokenizer____init___epilogue
_tokenizer__Tokenizer____init___epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_tokenizer__Tokenizer__tokenize:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tokenizer__Tokenizer__tokenize_L0:
_tokenizer__Tokenizer__tokenize_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_uop__Uop___visit:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_uop__Uop___visit_L0:
	movq %rdi, %r15
	movq %rsi, %r14
	movq %rdx, %r13
	movq %r14, %rdi
	movq %r15, %rsi
	callq _dict__dict____contains____class_2_bool
	movq %rax, %rdi
	cmpq $0, %rdi
	jne _uop__Uop___visit_L1
	jmp _uop__Uop___visit_L2
_uop__Uop___visit_L1:
	jmp _uop__Uop___visit_epilogue
_uop__Uop___visit_L2:
	jmp _uop__Uop___visit_L3
_uop__Uop___visit_L3:
	movq 0(%r15), %r12
	movslq 8(%r12), %rdi
	movq %rdi, -8(%rbp)
	movq $0, %rbx
	jmp _uop__Uop___visit_L4
_uop__Uop___visit_L4:
	movq -8(%rbp), %rdi
	cmpq %rdi, %rbx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _uop__Uop___visit_L5
	jmp _uop__Uop___visit_L6
_uop__Uop___visit_L5:
	movq 0(%r12), %rdx
	movq $8, %rdi
	movq %rbx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rdx), %rdi
	movq %r14, %rsi
	movq %r13, %rdx
	callq _uop__Uop___visit
	movq $1, %rdi
	addq %rdi, %rbx
	jmp _uop__Uop___visit_L4
_uop__Uop___visit_L6:
	movq %r14, %rdi
	movq %r15, %rsi
	movq $1, %rdx
	callq _dict__dict____setitem____class_2_bool
	movq %r13, %rdi
	movq %r15, %rsi
	callq _list__list__append__class_2
	jmp _uop__Uop___visit_epilogue
_uop__Uop___visit_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_tensor__Tensor__randn:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tensor__Tensor__randn_L0:
	callq _data__TensorData__randn
	movq %rax, %rdi
	callq _uop__Uop__from_data__f32
	movq %rax, %rdi
	callq _tensor__Tensor___init__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _tensor__Tensor__randn_epilogue
_tensor__Tensor__randn_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__randn:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__randn_L0:
	movq %rdi, %rbx
	movq $0, %rdi
	movslq (%rdi,%rbx), %rsi
	movq $8, %rdi
	movslq (%rdi,%rbx), %rdi
	movq %rsi, %r13
	imulq %rdi, %r13
	movq $4, %rdi
	movq %r13, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r13, 0(%r12)
	movq $0, %rdi
	movq %rdi, -8(%rbp)
	movq $0, %r14
	jmp _data__TensorData__randn_L1
_data__TensorData__randn_L1:
	cmpq %r13, %r14
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _data__TensorData__randn_L2
	jmp _data__TensorData__randn_L3
_data__TensorData__randn_L2:
	movq -8(%rbp), %rdi
	movq %rdi, %r15
	addq %r14, %r15
	callq _random__randn
	movq $4, %rdi
	movq %r15, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movss %xmm0, (%r12,%rdi)
	movq $1, %rdi
	addq %rdi, %r14
	jmp _data__TensorData__randn_L1
_data__TensorData__randn_L3:
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r13, %rdi
	movq %r12, %rsi
	movq %rbx, %rdx
	callq _data__TensorData____init____f32
	movq %r13, %rax
	jmp _data__TensorData__randn_epilogue
_data__TensorData__randn_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_random__uniform:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_random__uniform_L0:
	callq rand
	movq %rax, %rdi
	cvtsi2sdl %edi, %xmm1
	movabsq $4607182418800017408, %r11
	movq %r11, %xmm0
	addsd %xmm0, %xmm1
	movabsq $4746794007248502784, %r11
	movq %r11, %xmm0
	subq $8, %rsp
	movsd %xmm0, (%rsp)
	movsd %xmm1, %xmm0
	divsd (%rsp), %xmm0
	addq $8, %rsp
	jmp _random__uniform_epilogue
_random__uniform_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_random__randn:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_random__randn_L0:
	callq _random__uniform
	movq %xmm0, -8(%rbp)
	callq _random__uniform
	movq %xmm0, -32(%rbp)
	movabsq $4611686018427387904, %r11
	movq %r11, %xmm0
	 movq %xmm0, %xmm0
	movabsq $0x8000000000000000, %r11
	movq %r11, %xmm15
	 xorpd %xmm15, %xmm0
	movq %xmm0, -16(%rbp)
	movq -8(%rbp), %xmm0
	callq log
	movsd %xmm0, %xmm1
	movq -16(%rbp), %xmm0
	mulsd %xmm1, %xmm0
	 movq %xmm0, %xmm0
	sqrtsd %xmm0, %xmm0
	movq %xmm0, -24(%rbp)
	movabsq $4618760256179416344, %r11
	movq %r11, %xmm1
	movq -32(%rbp), %xmm0
	mulsd %xmm1, %xmm0
	callq cos
	movsd %xmm0, %xmm1
	movq -24(%rbp), %xmm0
	mulsd %xmm1, %xmm0
	cvtsd2ss %xmm0, %xmm0
	jmp _random__randn_epilogue
_random__randn_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_schedule__same_shape:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_schedule__same_shape_L0:
	movq %rdi, %r9
	movq %rsi, %r8
	movq 24(%r9), %rsi
	movq $0, %rdi
	movslq (%rdi,%rsi), %rdx
	movq 24(%r8), %rsi
	movq $0, %rdi
	movslq (%rdi,%rsi), %rdi
	cmpq %rdi, %rdx
	sete %r11b
	movzbq %r11b, %rcx
	movq 24(%r9), %rsi
	movq $8, %rdi
	movslq (%rdi,%rsi), %rdx
	movq 24(%r8), %rsi
	movq $8, %rdi
	movslq (%rdi,%rsi), %rdi
	cmpq %rdi, %rdx
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rcx
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	movq %rdi, %rax
	jmp _schedule__same_shape_epilogue
_schedule__same_shape_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_module__Module____init__:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_module__Module____init___L0:
	jmp _module__Module____init___epilogue
_module__Module____init___epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_rms_norm__RmsNorm____init__:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_rms_norm__RmsNorm____init___L0:
	movq %rdi, %rdx
	movq %rsi, %rdi
	movq %xmm2, %xmm0
	movq %rdi, 0(%rdx)
	movss %xmm0, 8(%rdx)
	jmp _rms_norm__RmsNorm____init___epilogue
_rms_norm__RmsNorm____init___epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_rms_norm__RmsNorm__forward:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_rms_norm__RmsNorm__forward_L0:
	movq %rdi, -8(%rbp)
	movq %rsi, %r12
	movq 0(%r12), %rdi
	movq 24(%rdi), %rsi
	movq $0, %rdi
	movslq (%rdi,%rsi), %rbx
	movq $8, %rdi
	movslq (%rdi,%rsi), %r13
	movq %r12, %rdi
	movq %r12, %rsi
	callq _tensor__Tensor____mul____f32
	movq %rax, %rdi
	movq $1, %rsi
	callq _tensor__Tensor__sum__f32
	movq %rax, %r14
	movq $1, %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %ebx, 0(%rdi)
	movl %r15d, 8(%rdi)
	cvtsi2ssl %r13d, %xmm0
	movq %xmm0, %xmm1
	callq _tensor__Tensor__fill__f32
	movq %rax, %rsi
	movq %r14, %rdi
	callq _tensor__Tensor____truediv____f32
	movq %rax, %r14
	movq $1, %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rsi
	movl %ebx, 0(%rsi)
	movl %r15d, 8(%rsi)
	movq -8(%rbp), %rdi
	movss 8(%rdi), %xmm0
	movq %rsi, %rdi
	movq %xmm0, %xmm1
	callq _tensor__Tensor__fill__f32
	movq %rax, %rsi
	movq %r14, %rdi
	callq _tensor__Tensor____add____f32
	movq %rax, %rdi
	callq _tensor__Tensor__sqrt__f32
	movq %rax, %r14
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rsi
	movl %ebx, 0(%rsi)
	movl %r13d, 8(%rsi)
	movq %r14, %rdi
	callq _tensor__Tensor__broadcast_to__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _tensor__Tensor____truediv____f32
	movq %rax, %r12
	movq -8(%rbp), %rdi
	movq 0(%rdi), %r14
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rsi
	movl %ebx, 0(%rsi)
	movl %r13d, 8(%rsi)
	movq %r14, %rdi
	callq _tensor__Tensor__broadcast_to__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _tensor__Tensor____mul____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _rms_norm__RmsNorm__forward_epilogue
_rms_norm__RmsNorm__forward_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_mnist__be32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_mnist__be32_L0:
	movq %rdi, %rax
	movq %rsi, %r10
	movq $0, %r9
	movq $4, %r8
	movq $0, %rdx
	movq $0, %rcx
	jmp _mnist__be32_L1
_mnist__be32_L1:
	cmpq %r8, %rcx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _mnist__be32_L2
	jmp _mnist__be32_L3
_mnist__be32_L2:
	movq %r9, %rsi
	addq %rcx, %rsi
	movq $256, %rdi
	imulq %rdi, %rdx
	addq %r10, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movzbq (%rdi,%rax), %rdi
	movzbq %dil, %rdi
	addq %rdi, %rdx
	movq $1, %rdi
	addq %rdi, %rcx
	jmp _mnist__be32_L1
_mnist__be32_L3:
	movq %rdx, %rax
	jmp _mnist__be32_epilogue
_mnist__be32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_mnist__MNIST____init__:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_mnist__MNIST____init___L0:
	movq %rdi, %rbx
	movq %rsi, %r14
	movq %rdx, %r13
	movq %rcx, %rdi
	movq %rdi, -16(%rbp)
	movq $4, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r14, %rsi
	callq _file__File____init__
	movq %r12, 40(%rbx)
	movq $4, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r13, %rsi
	callq _file__File____init__
	movq %r12, 48(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq $16, %rsi
	movq -8(%rbp), %rdi
	movq %rsi, 0(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $8, %rdi
	movq %rdi, 0(%r12)
	movq 40(%rbx), %rdi
	movq -8(%rbp), %rsi
	callq _file__File__readinto__char
	movq 48(%rbx), %rdi
	movq %r12, %rsi
	callq _file__File__readinto__char
	movq -8(%rbp), %rdi
	movq $0, %rsi
	callq _mnist__be32
	movq %rax, %rsi
	movq $2051, %rdi
	cmpq %rdi, %rsi
	setne %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _mnist__MNIST____init___L1
	jmp _mnist__MNIST____init___L2
_mnist__MNIST____init___L1:
	movq $14, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $6, %rdi
	movq %rdi, 0(%r13)
	movq $8, %rsi
	movq $69, %rdi
	movb %dil, (%r13,%rsi)
	movq $9, %rsi
	movq $82, %rdi
	movb %dil, (%r13,%rsi)
	movq $10, %rsi
	movq $82, %rdi
	movb %dil, (%r13,%rsi)
	movq $11, %rsi
	movq $79, %rdi
	movb %dil, (%r13,%rsi)
	movq $12, %rsi
	movq $82, %rdi
	movb %dil, (%r13,%rsi)
	movq $13, %rsi
	movq $0, %rdi
	movb %dil, (%r13,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq %r14, %rdi
	movq %r13, %rsi
	callq _str__str____init__
	movq $10, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $2, %rdi
	movq %rdi, 0(%r13)
	movq $8, %rsi
	movq $10, %rdi
	movb %dil, (%r13,%rsi)
	movq $9, %rsi
	movq $0, %rdi
	movb %dil, (%r13,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq %r15, %rdi
	movq %r13, %rsi
	callq _str__str____init__
	movq %r14, %rdi
	movq %r15, %rsi
	callq _str__str____print__
	jmp _mnist__MNIST____init___L3
_mnist__MNIST____init___L2:
	jmp _mnist__MNIST____init___L3
_mnist__MNIST____init___L3:
	movq %r12, %rdi
	movq $0, %rsi
	callq _mnist__be32
	movq %rax, %rsi
	movq $2049, %rdi
	cmpq %rdi, %rsi
	setne %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _mnist__MNIST____init___L4
	jmp _mnist__MNIST____init___L5
_mnist__MNIST____init___L4:
	movq $14, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $6, %rdi
	movq %rdi, 0(%r12)
	movq $8, %rsi
	movq $69, %rdi
	movb %dil, (%r12,%rsi)
	movq $9, %rsi
	movq $82, %rdi
	movb %dil, (%r12,%rsi)
	movq $10, %rsi
	movq $82, %rdi
	movb %dil, (%r12,%rsi)
	movq $11, %rsi
	movq $79, %rdi
	movb %dil, (%r12,%rsi)
	movq $12, %rsi
	movq $82, %rdi
	movb %dil, (%r12,%rsi)
	movq $13, %rsi
	movq $0, %rdi
	movb %dil, (%r12,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r13, %rdi
	movq %r12, %rsi
	callq _str__str____init__
	movq $10, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $2, %rdi
	movq %rdi, 0(%r12)
	movq $8, %rsi
	movq $10, %rdi
	movb %dil, (%r12,%rsi)
	movq $9, %rsi
	movq $0, %rdi
	movb %dil, (%r12,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq %r14, %rdi
	movq %r12, %rsi
	callq _str__str____init__
	movq %r13, %rdi
	movq %r14, %rsi
	callq _str__str____print__
	jmp _mnist__MNIST____init___L6
_mnist__MNIST____init___L5:
	jmp _mnist__MNIST____init___L6
_mnist__MNIST____init___L6:
	movq -8(%rbp), %rdi
	movq $4, %rsi
	callq _mnist__be32
	movq %rax, %rdi
	movq %rdi, 56(%rbx)
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq -16(%rbp), %rdi
	movl %edi, 64(%rbx)
	movq $784, %rsi
	movq -16(%rbp), %rdi
	movq %rsi, %r12
	imulq %rdi, %r12
	movq $8, %rdi
	addq %r12, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %r12, 0(%rdi)
	movq %rdi, 8(%rbx)
	movq $8, %rsi
	movq -16(%rbp), %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rsi
	movq -16(%rbp), %rdi
	movq %rdi, 0(%rsi)
	movq %rsi, 16(%rbx)
	movq $784, %rsi
	movslq 64(%rbx), %rdi
	movq %rsi, %r12
	imulq %rdi, %r12
	movq $4, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r12, 0(%r13)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r13, %rsi
	callq _buffer__Buffer____init____f32
	movq %r12, 24(%rbx)
	movq $10, %rsi
	movslq 64(%rbx), %rdi
	movq %rsi, %r12
	imulq %rdi, %r12
	movq $4, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r12, 0(%r13)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r13, %rsi
	callq _buffer__Buffer____init____f32
	movq %r12, 32(%rbx)
	jmp _mnist__MNIST____init___epilogue
_mnist__MNIST____init___epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_mnist__MNIST__next:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_mnist__MNIST__next_L0:
	movq %rdi, %rbx
	movq 40(%rbx), %rdi
	movq 8(%rbx), %rsi
	callq _file__File__readinto__char
	movq 48(%rbx), %rdi
	movq 16(%rbx), %rsi
	callq _file__File__readinto__char
	movq 24(%rbx), %rdi
	callq _buffer__Buffer__cpu_write__f32
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq 32(%rbx), %rdi
	callq _buffer__Buffer__cpu_write__f32
	movq %rax, %r12
	movq $784, %rsi
	movslq 64(%rbx), %rdi
	movq %rsi, %r8
	imulq %rdi, %r8
	movq $0, %rcx
	movq $0, %rdx
	jmp _mnist__MNIST__next_L1
_mnist__MNIST__next_L1:
	cmpq %r8, %rdx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _mnist__MNIST__next_L2
	jmp _mnist__MNIST__next_L3
_mnist__MNIST__next_L2:
	movq %rcx, %r9
	addq %rdx, %r9
	movq 8(%rbx), %rsi
	movq $8, %rdi
	addq %r9, %rdi
	movzbq (%rdi,%rsi), %rdi
	movzbq %dil, %r11
	cvtsi2ssq %r11, %xmm1
	movq $255, %rdi
	cvtsi2ssq %rdi, %xmm0
	subq $4, %rsp
	movss %xmm0, (%rsp)
	movss %xmm1, %xmm0
	divss (%rsp), %xmm0
	addq $4, %rsp
	movq $4, %rdi
	movq %r9, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rdi, %rsi
	movq -8(%rbp), %rdi
	movss %xmm0, (%rdi,%rsi)
	movq $1, %rdi
	addq %rdi, %rdx
	jmp _mnist__MNIST__next_L1
_mnist__MNIST__next_L3:
	movq $10, %rsi
	movslq 64(%rbx), %rdi
	movq %rsi, %r8
	imulq %rdi, %r8
	movq $0, %rcx
	movq $0, %rdx
	jmp _mnist__MNIST__next_L4
_mnist__MNIST__next_L4:
	cmpq %r8, %rdx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _mnist__MNIST__next_L5
	jmp _mnist__MNIST__next_L6
_mnist__MNIST__next_L5:
	movq %rcx, %rsi
	addq %rdx, %rsi
	movq $0, %rdi
	cvtsi2ssq %rdi, %xmm0
	movq $4, %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movss %xmm0, (%r12,%rdi)
	movq $1, %rdi
	addq %rdi, %rdx
	jmp _mnist__MNIST__next_L4
_mnist__MNIST__next_L6:
	movslq 64(%rbx), %r8
	movq $0, %rcx
	movq $0, %rdx
	jmp _mnist__MNIST__next_L7
_mnist__MNIST__next_L7:
	cmpq %r8, %rdx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _mnist__MNIST__next_L8
	jmp _mnist__MNIST__next_L9
_mnist__MNIST__next_L8:
	movq %rcx, %rax
	addq %rdx, %rax
	movq $1, %rdi
	cvtsi2ssq %rdi, %xmm0
	movq $10, %rdi
	movq %rax, %r9
	imulq %rdi, %r9
	movq 16(%rbx), %rsi
	movq $8, %rdi
	addq %rax, %rdi
	movzbq (%rdi,%rsi), %rdi
	movzbl %dil, %edi
	movq %r9, %rsi
	addq %rdi, %rsi
	movq $4, %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movss %xmm0, (%r12,%rdi)
	movq $1, %rdi
	addq %rdi, %rdx
	jmp _mnist__MNIST__next_L7
_mnist__MNIST__next_L9:
	movq 0(%rbx), %rsi
	movslq 64(%rbx), %rdi
	addq %rsi, %rdi
	movq %rdi, 0(%rbx)
	movslq 64(%rbx), %r15
	movq $784, %r13
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r14
	movl %r15d, 0(%r14)
	movl %r13d, 8(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r13, %rdi
	movq -8(%rbp), %rsi
	movq %r14, %rdx
	callq _tensor__Tensor____init____f32
	movslq 64(%rbx), %r15
	movq $10, %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r14
	movl %r15d, 0(%r14)
	movl %ebx, 8(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r12, %rsi
	movq %r14, %rdx
	callq _tensor__Tensor____init____f32
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %r13, 0(%rdi)
	movq %rbx, 8(%rdi)
	movq %rdi, %rax
	jmp _mnist__MNIST__next_epilogue
_mnist__MNIST__next_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_mnist__MNIST__close:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_mnist__MNIST__close_L0:
	movq %rdi, %rbx
	movq 40(%rbx), %rdi
	callq _file__File__close
	movq 48(%rbx), %rdi
	callq _file__File__close
	jmp _mnist__MNIST__close_epilogue
_mnist__MNIST__close_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_concat__string_concat:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_concat__string_concat_L0:
	movq %rdi, %r12
	movq %rsi, %rbx
	movq $9, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $1, %rdi
	movq %rdi, 0(%r13)
	movq $8, %rsi
	movq $0, %rdi
	movb %dil, (%r13,%rsi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq %r14, %rdi
	movq %r13, %rsi
	callq _list__list____init____char
	movq 0(%r12), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rsi, %rdx
	subq %rdi, %rdx
	movq 0(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rdi, %r11
	movq %rsi, %rdi
	subq %r11, %rdi
	movq %rdx, %rsi
	addq %rdi, %rsi
	movq $1, %rdi
	subq %rdi, %rsi
	movq %r14, %rdi
	callq _list__list____mul____char
	movq %rax, %rdx
	movq 0(%r12), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rdi, %r11
	movq %rsi, %rdi
	subq %r11, %rdi
	movq $1, %rsi
	movq %rdi, %r9
	subq %rsi, %r9
	movq $0, %r8
	movq $0, %rcx
	jmp _concat__string_concat_L1
_concat__string_concat_L1:
	cmpq %r9, %rcx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _concat__string_concat_L2
	jmp _concat__string_concat_L3
_concat__string_concat_L2:
	movq %r8, %r10
	addq %rcx, %r10
	movq 0(%r12), %rsi
	movq $8, %rdi
	addq %r10, %rdi
	movzbq (%rdi,%rsi), %rax
	movq 0(%rdx), %rsi
	movq $8, %rdi
	addq %r10, %rdi
	movb %al, (%rsi,%rdi)
	movq $1, %rdi
	addq %rdi, %rcx
	jmp _concat__string_concat_L1
_concat__string_concat_L3:
	movq 0(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rsi, %r8
	subq %rdi, %r8
	movq $0, %r9
	movq $0, %rcx
	jmp _concat__string_concat_L4
_concat__string_concat_L4:
	cmpq %r8, %rcx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _concat__string_concat_L5
	jmp _concat__string_concat_L6
_concat__string_concat_L5:
	movq %r9, %r10
	addq %rcx, %r10
	movq 0(%rbx), %rsi
	movq $8, %rdi
	addq %r10, %rdi
	movzbq (%rdi,%rsi), %rax
	movq 0(%r12), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rdi, %r11
	movq %rsi, %rdi
	subq %r11, %rdi
	movq %r10, %rsi
	addq %rdi, %rsi
	movq $1, %rdi
	movq %rsi, %r10
	subq %rdi, %r10
	movq 0(%rdx), %rsi
	movq $8, %rdi
	addq %r10, %rdi
	movb %al, (%rsi,%rdi)
	movq $1, %rdi
	addq %rdi, %rcx
	jmp _concat__string_concat_L4
_concat__string_concat_L6:
	movq %rdx, %rax
	jmp _concat__string_concat_epilogue
_concat__string_concat_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_print___print_int_helper:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_print___print_int_helper_L0:
	movq %rdi, %r12
	movq $10, %rdi
	movq $48, %rbx
	pushq %rax
	movq %r12, %rax
	cqto
	idivq %rdi
	movq %rax, %rsi
	popq %rax
	movq $0, %rdi
	cmpq %rdi, %rsi
	setne %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _print___print_int_helper_L1
	jmp _print___print_int_helper_L2
_print___print_int_helper_L1:
	movq %rsi, %rdi
	callq _print___print_int_helper
	jmp _print___print_int_helper_L3
_print___print_int_helper_L2:
	jmp _print___print_int_helper_L3
_print___print_int_helper_L3:
	movq $10, %rdi
	pushq %rax
	pushq %rdx
	movq %rdi, %r11
	movq %r12, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rdi
	addq %rbx, %rdi
	movzbq %dil, %rbx
	movq $9, %rdi
	callq arena_malloc
	movq %rax, %rsi
	movq $1, %rdi
	movq %rdi, 0(%rsi)
	movq $8, %rdi
	movb %bl, (%rsi,%rdi)
	movq $8, %rdi
	addq %rdi, %rsi
	movq $1, %rdi
	movq $1, %rdx
	callq write
	jmp _print___print_int_helper_epilogue
_print___print_int_helper_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_print__print_int:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_print__print_int_L0:
	movq %rdi, %r13
	movq %rsi, %r12
	movq $0, %rdi
	cmpq %rdi, %r13
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _print__print_int_L1
	jmp _print__print_int_L2
_print__print_int_L1:
	movq $10, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $2, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rsi
	movq $45, %rdi
	movb %dil, (%rbx,%rsi)
	movq $9, %rsi
	movq $0, %rdi
	movb %dil, (%rbx,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq %r14, %rdi
	movq %rbx, %rsi
	callq _str__str____init__
	movq %r14, %rdi
	movq $1, %rsi
	movq $1, %rdx
	callq _str__str____write__
	 movq %r13, %r13
	negq %r13
	jmp _print__print_int_L3
_print__print_int_L2:
	jmp _print__print_int_L3
_print__print_int_L3:
	movq %r13, %rdi
	callq _print___print_int_helper
	movq 0(%r12), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rdi, %r11
	movq %rsi, %rdi
	subq %r11, %rdi
	movq $0, %rsi
	cmpq %rsi, %rdi
	setg %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _print__print_int_L4
	jmp _print__print_int_L5
_print__print_int_L4:
	movq 0(%r12), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rsi, %rdx
	subq %rdi, %rdx
	movq %r12, %rdi
	movq $1, %rsi
	callq _str__str____write__
	jmp _print__print_int_L6
_print__print_int_L5:
	jmp _print__print_int_L6
_print__print_int_L6:
	jmp _print__print_int_epilogue
_print__print_int_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_print__print_bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_print__print_bool_L0:
	movq %rdi, %r14
	movq %rsi, %r13
	movq $13, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $5, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rsi
	movq $84, %rdi
	movb %dil, (%rbx,%rsi)
	movq $9, %rsi
	movq $114, %rdi
	movb %dil, (%rbx,%rsi)
	movq $10, %rsi
	movq $117, %rdi
	movb %dil, (%rbx,%rsi)
	movq $11, %rsi
	movq $101, %rdi
	movb %dil, (%rbx,%rsi)
	movq $12, %rsi
	movq $0, %rdi
	movb %dil, (%rbx,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %rbx, %rsi
	callq _str__str____init__
	movq $14, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $6, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rsi
	movq $70, %rdi
	movb %dil, (%rbx,%rsi)
	movq $9, %rsi
	movq $97, %rdi
	movb %dil, (%rbx,%rsi)
	movq $10, %rsi
	movq $108, %rdi
	movb %dil, (%rbx,%rsi)
	movq $11, %rsi
	movq $115, %rdi
	movb %dil, (%rbx,%rsi)
	movq $12, %rsi
	movq $101, %rdi
	movb %dil, (%rbx,%rsi)
	movq $13, %rsi
	movq $0, %rdi
	movb %dil, (%rbx,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq %r15, %rdi
	movq %rbx, %rsi
	callq _str__str____init__
	cmpq $0, %r14
	movq %r12, %r11
	movq %r15, %rdi
	cmovne %r11, %rdi
	cmpq $0, %r14
movq $4, %r11
movq $5, %rdx
	cmovne %r11, %rdx
	movq $1, %rsi
	callq _str__str____write__
	movq 0(%r13), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rdi, %r11
	movq %rsi, %rdi
	subq %r11, %rdi
	movq $0, %rsi
	cmpq %rsi, %rdi
	setg %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _print__print_bool_L1
	jmp _print__print_bool_L2
_print__print_bool_L1:
	movq 0(%r13), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rsi, %rdx
	subq %rdi, %rdx
	movq %r13, %rdi
	movq $1, %rsi
	callq _str__str____write__
	jmp _print__print_bool_L3
_print__print_bool_L2:
	jmp _print__print_bool_L3
_print__print_bool_L3:
	jmp _print__print_bool_epilogue
_print__print_bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_print__print_string:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_print__print_string_L0:
	movq %rdi, %rcx
	movq %rsi, %rbx
	movq 0(%rcx), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rsi, %rdx
	subq %rdi, %rdx
	movq %rcx, %rdi
	movq $1, %rsi
	callq _str__str____write__
	movq 0(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rdi, %r11
	movq %rsi, %rdi
	subq %r11, %rdi
	movq $0, %rsi
	cmpq %rsi, %rdi
	setg %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _print__print_string_L1
	jmp _print__print_string_L2
_print__print_string_L1:
	movq 0(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rsi, %rdx
	subq %rdi, %rdx
	movq %rbx, %rdi
	movq $1, %rsi
	callq _str__str____write__
	jmp _print__print_string_L3
_print__print_string_L2:
	jmp _print__print_string_L3
_print__print_string_L3:
	jmp _print__print_string_epilogue
_print__print_string_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_print__print_int_array:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_print__print_int_array_L0:
	movq %rdi, -8(%rbp)
	movq %rsi, %rdi
	movq %rdi, -32(%rbp)
	movq $10, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $2, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rsi
	movq $91, %rdi
	movb %dil, (%rbx,%rsi)
	movq $9, %rsi
	movq $0, %rdi
	movb %dil, (%rbx,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %rbx, %rsi
	callq _str__str____init__
	movq $9, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $1, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rsi
	movq $0, %rdi
	movb %dil, (%rbx,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r13, %rdi
	movq %rbx, %rsi
	callq _str__str____init__
	movq %r12, %rdi
	movq %r13, %rsi
	callq _print__print_string
	movq -8(%rbp), %rdi
	movslq 0(%rdi), %rsi
	movq $0, %rdi
	movq %rdi, -24(%rbp)
	movq %rsi, -16(%rbp)
	movq $0, %rbx
	jmp _print__print_int_array_L1
_print__print_int_array_L1:
	movq -16(%rbp), %rdi
	cmpq %rdi, %rbx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _print__print_int_array_L2
	jmp _print__print_int_array_L3
_print__print_int_array_L2:
	movq -24(%rbp), %rdi
	movq %rdi, %r12
	addq %rbx, %r12
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rdi, %rsi
	movq -8(%rbp), %rdi
	movq (%rsi,%rdi), %r14
	movq $9, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $1, %rdi
	movq %rdi, 0(%r13)
	movq $8, %rsi
	movq $0, %rdi
	movb %dil, (%r13,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq %r15, %rdi
	movq %r13, %rsi
	callq _str__str____init__
	movq %r14, %rdi
	movq %r15, %rsi
	callq _print__print_int
	movq -8(%rbp), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rdi, %r11
	movq %rsi, %rdi
	subq %r11, %rdi
	cmpq %rdi, %r12
	setne %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _print__print_int_array_L4
	jmp _print__print_int_array_L5
_print__print_int_array_L3:
	movq $10, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $2, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rsi
	movq $93, %rdi
	movb %dil, (%rbx,%rsi)
	movq $9, %rsi
	movq $0, %rdi
	movb %dil, (%rbx,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %rbx, %rsi
	callq _str__str____init__
	movq %r12, %rdi
	movq -32(%rbp), %rsi
	callq _print__print_string
	jmp _print__print_int_array_epilogue
_print__print_int_array_L4:
	movq $11, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $3, %rdi
	movq %rdi, 0(%r12)
	movq $8, %rsi
	movq $44, %rdi
	movb %dil, (%r12,%rsi)
	movq $9, %rsi
	movq $32, %rdi
	movb %dil, (%r12,%rsi)
	movq $10, %rsi
	movq $0, %rdi
	movb %dil, (%r12,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r13, %rdi
	movq %r12, %rsi
	callq _str__str____init__
	movq $9, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $1, %rdi
	movq %rdi, 0(%r12)
	movq $8, %rsi
	movq $0, %rdi
	movb %dil, (%r12,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq %r14, %rdi
	movq %r12, %rsi
	callq _str__str____init__
	movq %r13, %rdi
	movq %r14, %rsi
	callq _print__print_string
	jmp _print__print_int_array_L6
_print__print_int_array_L5:
	jmp _print__print_int_array_L6
_print__print_int_array_L6:
	movq $1, %rdi
	addq %rbx, %rdi
	movq %rdi, %rbx
	jmp _print__print_int_array_L1
_print__print_int_array_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_print__print_float:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_print__print_float_L0:
	movq %xmm0, -8(%rbp)
	movq %rsi, %r13
	movabsq $0, %r11
	movq %r11, %xmm1
	movq -8(%rbp), %xmm0
	ucomisd %xmm1, %xmm0
	setb %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _print__print_float_L1
	jmp _print__print_float_L2
_print__print_float_L1:
	movq $10, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $2, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rsi
	movq $45, %rdi
	movb %dil, (%rbx,%rsi)
	movq $9, %rsi
	movq $0, %rdi
	movb %dil, (%rbx,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %rbx, %rsi
	callq _str__str____init__
	movq %r12, %rdi
	movq $1, %rsi
	movq $1, %rdx
	callq _str__str____write__
	movq -8(%rbp), %xmm0
	 movq %xmm0, %xmm0
	movabsq $0x8000000000000000, %r11
	movq %r11, %xmm15
	 xorpd %xmm15, %xmm0
	movq %xmm0, -16(%rbp)
	jmp _print__print_float_L3
_print__print_float_L2:
	movq -8(%rbp), %xmm0
	movq %xmm0, -16(%rbp)
	jmp _print__print_float_L3
_print__print_float_L3:
	movq -16(%rbp), %xmm0
	cvttsd2siq %xmm0, %r12
	movq %r12, %rdi
	callq _print___print_int_helper
	movq $10, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $2, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rsi
	movq $46, %rdi
	movb %dil, (%rbx,%rsi)
	movq $9, %rsi
	movq $0, %rdi
	movb %dil, (%rbx,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq %r14, %rdi
	movq %rbx, %rsi
	callq _str__str____init__
	movq %r14, %rdi
	movq $1, %rsi
	movq $1, %rdx
	callq _str__str____write__
	cvtsi2sdq %r12, %xmm1
	movq -16(%rbp), %xmm0
	movsd %xmm1, %xmm15
	movsd %xmm0, %xmm1
	subsd %xmm15, %xmm1
	movq $0, %rdi
	movq $5, %r14
	movq $0, %r12
	jmp _print__print_float_L4
_print__print_float_L4:
	cmpq %r14, %r12
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _print__print_float_L5
	jmp _print__print_float_L6
_print__print_float_L5:
	movabsq $4621819117588971520, %r11
	movq %r11, %xmm0
	mulsd %xmm1, %xmm0
	movq %xmm0, -24(%rbp)
	movq -24(%rbp), %xmm0
	cvttsd2siq %xmm0, %rbx
	movq %rbx, %rdi
	callq _print___print_int_helper
	cvtsi2sdq %rbx, %xmm1
	movq -24(%rbp), %xmm0
	movsd %xmm1, %xmm15
	movsd %xmm0, %xmm1
	subsd %xmm15, %xmm1
	movq $1, %rdi
	addq %rdi, %r12
	jmp _print__print_float_L4
_print__print_float_L6:
	movq 0(%r13), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rdi, %r11
	movq %rsi, %rdi
	subq %r11, %rdi
	movq $0, %rsi
	cmpq %rsi, %rdi
	setg %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _print__print_float_L7
	jmp _print__print_float_L8
_print__print_float_L7:
	movq 0(%r13), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rsi, %rdx
	subq %rdi, %rdx
	movq %r13, %rdi
	movq $1, %rsi
	callq _str__str____write__
	jmp _print__print_float_L9
_print__print_float_L8:
	jmp _print__print_float_L9
_print__print_float_L9:
	jmp _print__print_float_epilogue
_print__print_float_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_print__print_none:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_print__print_none_L0:
	movq %rsi, %r12
	movq $13, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $5, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rsi
	movq $78, %rdi
	movb %dil, (%rbx,%rsi)
	movq $9, %rsi
	movq $111, %rdi
	movb %dil, (%rbx,%rsi)
	movq $10, %rsi
	movq $110, %rdi
	movb %dil, (%rbx,%rsi)
	movq $11, %rsi
	movq $101, %rdi
	movb %dil, (%rbx,%rsi)
	movq $12, %rsi
	movq $0, %rdi
	movb %dil, (%rbx,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r13, %rdi
	movq %rbx, %rsi
	callq _str__str____init__
	movq %r13, %rdi
	movq %r12, %rsi
	callq _print__print_string
	jmp _print__print_none_epilogue
_print__print_none_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_json__Json____init__:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_json__Json____init___L0:
	jmp _json__Json____init___epilogue
_json__Json____init___epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_json__Json__loads:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_json__Json__loads_L0:
	movq %rdi, %r13
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $0, %rdi
	movq %rdi, 0(%r12)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $0, %rdi
	movq %rdi, 0(%r14)
	movq $28, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r12, %rsi
	movq %r14, %rdx
	callq _dict__dict____init____class_20_union_class_15_class_20class_15_class_20class_20_class_20
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r13, %rsi
	callq _json___Parser____init__
	movq %r12, %rdi
	movq $123, %rsi
	callq _json___Parser___take
	movq %rax, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _json__Json__loads_L1
	jmp _json__Json__loads_L2
_json__Json__loads_L1:
	movq %rbx, %rax
	jmp _json__Json__loads_epilogue
_json__Json__loads_L2:
	jmp _json__Json__loads_L3
_json__Json__loads_L3:
	jmp _json__Json__loads_L4
_json__Json__loads_L4:
	movq %r12, %rdi
	movq $125, %rsi
	callq _json___Parser___take
	movq %rax, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _json__Json__loads_L5
	jmp _json__Json__loads_L6
_json__Json__loads_L5:
	movq %r12, %rdi
	callq _json___Parser___key
	movq %rax, %r13
	movq %r12, %rdi
	movq $123, %rsi
	callq _json___Parser___take
	movq %rax, %rdi
	cmpq $0, %rdi
	jne _json__Json__loads_L7
	jmp _json__Json__loads_L8
_json__Json__loads_L6:
	movq 16(%r12), %rdi
	cmpq $0, %rdi
	jne _json__Json__loads_L13
	jmp _json__Json__loads_L14
_json__Json__loads_L7:
	movq %r12, %rdi
	callq _json___Parser___nested_object
	movq %rax, %rdx
	movq %rbx, %rdi
	movq %r13, %rsi
	callq _dict__dict____setitem____class_20_union_class_15_class_20class_15_class_20class_20_class_20
	jmp _json__Json__loads_L9
_json__Json__loads_L8:
	movq %r12, %rdi
	callq _json___Parser___value
	movq %rax, %rdx
	movq %rbx, %rdi
	movq %r13, %rsi
	callq _dict__dict____setitem____class_20_union_class_15_class_20class_15_class_20class_20_class_20
	jmp _json__Json__loads_L9
_json__Json__loads_L9:
	movq %r12, %rdi
	movq $44, %rsi
	callq _json___Parser___take
	movq %rax, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _json__Json__loads_L10
	jmp _json__Json__loads_L11
_json__Json__loads_L10:
	movq %r12, %rdi
	movq $125, %rsi
	callq _json___Parser___take
	movq %rbx, %rax
	jmp _json__Json__loads_epilogue
_json__Json__loads_L11:
	jmp _json__Json__loads_L12
_json__Json__loads_L12:
	jmp _json__Json__loads_L4
_json__Json__loads_L13:
	movq %rbx, %rax
	jmp _json__Json__loads_epilogue
_json__Json__loads_L14:
	jmp _json__Json__loads_L15
_json__Json__loads_L15:
	movq $9, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $1, %rdi
	movq %rdi, 0(%r12)
	movq $8, %rsi
	movq $0, %rdi
	movb %dil, (%r12,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r12, %rsi
	callq _str__str____init__
	movq %rbx, %rax
	jmp _json__Json__loads_epilogue
_json__Json__loads_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_json___Parser____init__:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_json___Parser____init___L0:
	movq %rdi, %rdx
	movq %rsi, %rdi
	movq %rdi, 0(%rdx)
	movq $0, %rdi
	movq %rdi, 8(%rdx)
	movq $1, %rdi
	movq %rdi, 16(%rdx)
	jmp _json___Parser____init___epilogue
_json___Parser____init___epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_json___Parser___take:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_json___Parser___take_L0:
	movq %rdi, %rdx
	movq %rsi, %rcx
	jmp _json___Parser___take_L1
_json___Parser___take_L1:
	movq 8(%rdx), %r8
	movq 0(%rdx), %rdi
	movq 0(%rdi), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rdi, %r11
	movq %rsi, %rdi
	subq %r11, %rdi
	cmpq %rdi, %r8
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _json___Parser___take_L2
	jmp _json___Parser___take_L3
_json___Parser___take_L2:
	movq 0(%rdx), %rdi
	movq 8(%rdx), %r8
	movq 0(%rdi), %rsi
	movq $8, %rdi
	addq %r8, %rdi
	movzbq (%rdi,%rsi), %rsi
	movq $32, %rdi
	cmpq %rdi, %rsi
	setne %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _json___Parser___take_L4
	jmp _json___Parser___take_L5
_json___Parser___take_L3:
	movq $0, %rax
	jmp _json___Parser___take_epilogue
_json___Parser___take_L4:
	cmpq %rcx, %rsi
	setne %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _json___Parser___take_L7
	jmp _json___Parser___take_L8
_json___Parser___take_L5:
	jmp _json___Parser___take_L6
_json___Parser___take_L6:
	movq 8(%rdx), %rsi
	movq $1, %rdi
	addq %rsi, %rdi
	movq %rdi, 8(%rdx)
	jmp _json___Parser___take_L1
_json___Parser___take_L7:
	movq $0, %rax
	jmp _json___Parser___take_epilogue
_json___Parser___take_L8:
	jmp _json___Parser___take_L9
_json___Parser___take_L9:
	movq 8(%rdx), %rsi
	movq $1, %rdi
	addq %rsi, %rdi
	movq %rdi, 8(%rdx)
	movq $1, %rax
	jmp _json___Parser___take_epilogue
_json___Parser___take_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_json___Parser___key:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_json___Parser___key_L0:
	movq %rdi, %r13
	movq $34, %r12
	movq %r13, %rdi
	movq $34, %rsi
	callq _json___Parser___take
	movq %rax, %rdi
	cmpq $0, %rdi
	jne _json___Parser___key_L1
	jmp _json___Parser___key_L2
_json___Parser___key_L1:
	movq 8(%r13), %rbx
	jmp _json___Parser___key_L4
_json___Parser___key_L2:
	jmp _json___Parser___key_L3
_json___Parser___key_L3:
	movq $0, %rdi
	movq %rdi, 16(%r13)
	movq $9, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $1, %rdi
	movq %rdi, 0(%r12)
	movq $8, %rsi
	movq $0, %rdi
	movb %dil, (%r12,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r12, %rsi
	callq _str__str____init__
	movq %rbx, %rax
	jmp _json___Parser___key_epilogue
_json___Parser___key_L4:
	movq 8(%r13), %rdx
	movq 0(%r13), %rdi
	movq 0(%rdi), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rdi, %r11
	movq %rsi, %rdi
	subq %r11, %rdi
	cmpq %rdi, %rdx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _json___Parser___key_L5
	jmp _json___Parser___key_L6
_json___Parser___key_L5:
	movq 0(%r13), %rdi
	movq 8(%r13), %rdx
	movq 0(%rdi), %rsi
	movq $8, %rdi
	addq %rdx, %rdi
	movzbq (%rdi,%rsi), %rdi
	cmpq %r12, %rdi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _json___Parser___key_L7
	jmp _json___Parser___key_L8
_json___Parser___key_L6:
	jmp _json___Parser___key_L3
_json___Parser___key_L7:
	movq 8(%r13), %r12
	movq 8(%r13), %rsi
	movq $1, %rdi
	addq %rsi, %rdi
	movq %rdi, 8(%r13)
	movq %r13, %rdi
	movq $58, %rsi
	callq _json___Parser___take
	movq %rax, %rdi
	cmpq $0, %rdi
	jne _json___Parser___key_L10
	jmp _json___Parser___key_L11
_json___Parser___key_L8:
	jmp _json___Parser___key_L9
_json___Parser___key_L9:
	movq 8(%r13), %rsi
	movq $1, %rdi
	addq %rsi, %rdi
	movq %rdi, 8(%r13)
	jmp _json___Parser___key_L4
_json___Parser___key_L10:
	movq %r13, %rdi
	movq %rbx, %rsi
	movq %r12, %rdx
	callq _json___Parser___slice
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _json___Parser___key_epilogue
_json___Parser___key_L11:
	jmp _json___Parser___key_L12
_json___Parser___key_L12:
	movq $0, %rdi
	movq %rdi, 16(%r13)
	movq $9, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $1, %rdi
	movq %rdi, 0(%r12)
	movq $8, %rsi
	movq $0, %rdi
	movb %dil, (%r12,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r12, %rsi
	callq _str__str____init__
	movq %rbx, %rax
	jmp _json___Parser___key_epilogue
_json___Parser___key_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_json___Parser___value:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_json___Parser___value_L0:
	movq %rdi, %r8
	movq 8(%r8), %rcx
	movq $44, %r9
	movq $125, %rdx
	jmp _json___Parser___value_L1
_json___Parser___value_L1:
	movq 8(%r8), %rax
	movq 0(%r8), %rdi
	movq 0(%rdi), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rdi, %r11
	movq %rsi, %rdi
	subq %r11, %rdi
	cmpq %rdi, %rax
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _json___Parser___value_L2
	jmp _json___Parser___value_L3
_json___Parser___value_L2:
	movq 0(%r8), %rdi
	movq 8(%r8), %rax
	movq 0(%rdi), %rsi
	movq $8, %rdi
	addq %rax, %rdi
	movzbq (%rdi,%rsi), %rdi
	cmpq %r9, %rdi
	setne %r11b
	movzbq %r11b, %rsi
	cmpq %rdx, %rdi
	setne %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rsi
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _json___Parser___value_L4
	jmp _json___Parser___value_L5
_json___Parser___value_L3:
	movq $0, %rdi
	movq %rdi, 16(%r8)
	movq $9, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $1, %rdi
	movq %rdi, 0(%r12)
	movq $8, %rsi
	movq $0, %rdi
	movb %dil, (%r12,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r12, %rsi
	callq _str__str____init__
	movq %rbx, %rax
	jmp _json___Parser___value_epilogue
_json___Parser___value_L4:
	movq 8(%r8), %rsi
	movq $1, %rdi
	addq %rsi, %rdi
	movq %rdi, 8(%r8)
	jmp _json___Parser___value_L6
_json___Parser___value_L5:
	movq 8(%r8), %rdx
	movq %r8, %rdi
	movq %rcx, %rsi
	callq _json___Parser___slice
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _json___Parser___value_epilogue
_json___Parser___value_L6:
	jmp _json___Parser___value_L1
_json___Parser___value_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_json___Parser___slice:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_json___Parser___slice_L0:
	movq %rdi, %r14
	movq %rsi, %r13
	movq %rdx, %rdi
	movq %rdi, %r12
	subq %r13, %r12
	movq $1, %rdi
	movq %r12, %r15
	addq %rdi, %r15
	movq $8, %rdi
	addq %r15, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %r15, 0(%rbx)
	movq $0, %rcx
	movq %r12, %r8
	movq $0, %rdx
	jmp _json___Parser___slice_L1
_json___Parser___slice_L1:
	cmpq %r8, %rdx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _json___Parser___slice_L2
	jmp _json___Parser___slice_L3
_json___Parser___slice_L2:
	movq %rcx, %r9
	addq %rdx, %r9
	movq 0(%r14), %rdi
	movq %r13, %rax
	addq %r9, %rax
	movq 0(%rdi), %rsi
	movq $8, %rdi
	addq %rax, %rdi
	movzbq (%rdi,%rsi), %rsi
	movq $8, %rdi
	addq %r9, %rdi
	movb %sil, (%rbx,%rdi)
	movq $1, %rdi
	addq %rdi, %rdx
	jmp _json___Parser___slice_L1
_json___Parser___slice_L3:
	movq $0, %rdi
	movzbq %dil, %rsi
	movq $8, %rdi
	addq %r12, %rdi
	movb %sil, (%rbx,%rdi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %rbx, %rsi
	callq _str__str____init__
	movq %r12, %rax
	jmp _json___Parser___slice_epilogue
_json___Parser___slice_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_json___Parser___nested_object:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_json___Parser___nested_object_L0:
	movq %rdi, %rbx
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $0, %rdi
	movq %rdi, 0(%r13)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $0, %rdi
	movq %rdi, 0(%r14)
	movq $28, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r13, %rsi
	movq %r14, %rdx
	callq _dict__dict____init____class_20_class_15_class_20class_20
	jmp _json___Parser___nested_object_L1
_json___Parser___nested_object_L1:
	movq %rbx, %rdi
	movq $125, %rsi
	callq _json___Parser___take
	movq %rax, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _json___Parser___nested_object_L2
	jmp _json___Parser___nested_object_L3
_json___Parser___nested_object_L2:
	movq %rbx, %rdi
	callq _json___Parser___key
	movq %rax, %r13
	movq %rbx, %rdi
	movq $123, %rsi
	callq _json___Parser___take
	movq %rax, %rdi
	cmpq $0, %rdi
	jne _json___Parser___nested_object_L4
	jmp _json___Parser___nested_object_L5
_json___Parser___nested_object_L3:
	movq %r12, %rax
	jmp _json___Parser___nested_object_epilogue
_json___Parser___nested_object_L4:
	movq %rbx, %rdi
	callq _json___Parser___leaf_object
	movq %rax, %rdx
	movq %r12, %rdi
	movq %r13, %rsi
	callq _dict__dict____setitem____class_20_class_15_class_20class_20
	jmp _json___Parser___nested_object_L6
_json___Parser___nested_object_L5:
	jmp _json___Parser___nested_object_L6
_json___Parser___nested_object_L6:
	movq %rbx, %rdi
	movq $44, %rsi
	callq _json___Parser___take
	movq %rax, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _json___Parser___nested_object_L7
	jmp _json___Parser___nested_object_L8
_json___Parser___nested_object_L7:
	movq %rbx, %rdi
	movq $125, %rsi
	callq _json___Parser___take
	movq %r12, %rax
	jmp _json___Parser___nested_object_epilogue
_json___Parser___nested_object_L8:
	jmp _json___Parser___nested_object_L9
_json___Parser___nested_object_L9:
	jmp _json___Parser___nested_object_L1
_json___Parser___nested_object_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_json___Parser___leaf_object:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_json___Parser___leaf_object_L0:
	movq %rdi, %rbx
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $0, %rdi
	movq %rdi, 0(%r13)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $0, %rdi
	movq %rdi, 0(%r14)
	movq $28, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r13, %rsi
	movq %r14, %rdx
	callq _dict__dict____init____class_20_class_20
	jmp _json___Parser___leaf_object_L1
_json___Parser___leaf_object_L1:
	movq %rbx, %rdi
	movq $125, %rsi
	callq _json___Parser___take
	movq %rax, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _json___Parser___leaf_object_L2
	jmp _json___Parser___leaf_object_L3
_json___Parser___leaf_object_L2:
	movq %rbx, %rdi
	callq _json___Parser___key
	movq %rax, %r13
	movq %rbx, %rdi
	callq _json___Parser___value
	movq %rax, %rdx
	movq %r12, %rdi
	movq %r13, %rsi
	callq _dict__dict____setitem____class_20_class_20
	movq %rbx, %rdi
	movq $44, %rsi
	callq _json___Parser___take
	movq %rax, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _json___Parser___leaf_object_L4
	jmp _json___Parser___leaf_object_L5
_json___Parser___leaf_object_L3:
	movq %r12, %rax
	jmp _json___Parser___leaf_object_epilogue
_json___Parser___leaf_object_L4:
	movq %rbx, %rdi
	movq $125, %rsi
	callq _json___Parser___take
	movq %r12, %rax
	jmp _json___Parser___leaf_object_epilogue
_json___Parser___leaf_object_L5:
	jmp _json___Parser___leaf_object_L6
_json___Parser___leaf_object_L6:
	jmp _json___Parser___leaf_object_L1
_json___Parser___leaf_object_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_file__File____init__:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_file__File____init___L0:
	movq %rdi, %rbx
	movq %rsi, %r8
	movq $100, %rdi
	 movq %rdi, %rdi
	negq %rdi
	movl %edi, %esi
	movq $0, %rdi
	movl %edi, %edx
	movq $0, %rdi
	movl %edi, %ecx
	movq %r8, %rdi
	callq _str__str____openat__
	movq %rax, %rdi
	movl %edi, 0(%rbx)
	jmp _file__File____init___epilogue
_file__File____init___epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_file__File__close:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_file__File__close_L0:
	movq %rdi, %rbx
	movslq 0(%rbx), %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	setge %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _file__File__close_L1
	jmp _file__File__close_L2
_file__File__close_L1:
	movslq 0(%rbx), %rdi
	callq close
	movq $1, %rdi
	 movq %rdi, %rdi
	negq %rdi
	movq %rdi, 0(%rbx)
	jmp _file__File__close_L3
_file__File__close_L2:
	jmp _file__File__close_L3
_file__File__close_L3:
	jmp _file__File__close_epilogue
_file__File__close_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_str__str____init__:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_str__str____init___L0:
	movq %rdi, %rdx
	movq %rsi, %rdi
	movq %rdi, 0(%rdx)
	jmp _str__str____init___epilogue
_str__str____init___epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_str__str____eq__:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_str__str____eq___L0:
	movq %rdi, %r9
	movq %rsi, %rax
	movq 0(%r9), %rdi
	movslq 0(%rdi), %rsi
	movq 0(%rax), %rdi
	movslq 0(%rdi), %rdi
	cmpq %rdi, %rsi
	setne %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _str__str____eq___L1
	jmp _str__str____eq___L2
_str__str____eq___L1:
	movq $0, %rax
	jmp _str__str____eq___epilogue
_str__str____eq___L2:
	jmp _str__str____eq___L3
_str__str____eq___L3:
	movq 0(%r9), %rdi
	movslq 0(%rdi), %r8
	movq $0, %rcx
	movq $0, %rdx
	jmp _str__str____eq___L4
_str__str____eq___L4:
	cmpq %r8, %rdx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _str__str____eq___L5
	jmp _str__str____eq___L6
_str__str____eq___L5:
	movq %rcx, %rbx
	addq %rdx, %rbx
	movq 0(%r9), %rsi
	movq $8, %rdi
	addq %rbx, %rdi
	movzbq (%rdi,%rsi), %r10
	movq 0(%rax), %rsi
	movq $8, %rdi
	addq %rbx, %rdi
	movzbq (%rdi,%rsi), %rdi
	cmpq %rdi, %r10
	setne %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _str__str____eq___L7
	jmp _str__str____eq___L8
_str__str____eq___L6:
	movq $1, %rax
	jmp _str__str____eq___epilogue
_str__str____eq___L7:
	movq $0, %rax
	jmp _str__str____eq___epilogue
_str__str____eq___L8:
	jmp _str__str____eq___L9
_str__str____eq___L9:
	movq $1, %rdi
	addq %rdi, %rdx
	jmp _str__str____eq___L4
_str__str____eq___epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_str__str____hash__:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_str__str____hash___L0:
	movq %rdi, %rdx
	movq 0(%rdx), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rsi, %r9
	subq %rdi, %r9
	movq $0, %r8
	movq 0(%rdx), %rdx
	movq $0, %rsi
	movq $0, %rcx
	jmp _str__str____hash___L1
_str__str____hash___L1:
	cmpq %r9, %rcx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _str__str____hash___L2
	jmp _str__str____hash___L3
_str__str____hash___L2:
	movq %r8, %rax
	addq %rcx, %rax
	movq $31, %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rax, %rdi
	movzbq (%rdi,%rdx), %rdi
	movzbq %dil, %rdi
	addq %rdi, %rsi
	movq $2147483647, %rdi
	pushq %rax
	pushq %rdx
	movq %rdi, %r11
	movq %rsi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rsi
	movq $1, %rdi
	addq %rdi, %rcx
	jmp _str__str____hash___L1
_str__str____hash___L3:
	movq %rsi, %rax
	jmp _str__str____hash___epilogue
_str__str____hash___epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_str__str____write__:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_str__str____write___L0:
	movq %rsi, %rcx
	movq 0(%rdi), %rsi
	movq $8, %rdi
	addq %rdi, %rsi
	movq %rcx, %rdi
	callq write
	jmp _str__str____write___epilogue
_str__str____write___epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_str__str____openat__:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_str__str____openat___L0:
	movq %rsi, %r8
	movq 0(%rdi), %rsi
	movq $8, %rdi
	addq %rdi, %rsi
	movq %r8, %rdi
	callq openat
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _str__str____openat___epilogue
_str__str____openat___epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_str__str____print__:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_str__str____print___L0:
	movq %rdi, %rcx
	movq %rsi, %rbx
	movq 0(%rcx), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rsi, %rdx
	subq %rdi, %rdx
	movq %rcx, %rdi
	movq $1, %rsi
	callq _str__str____write__
	movq 0(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rsi, %rdx
	subq %rdi, %rdx
	movq %rbx, %rdi
	movq $1, %rsi
	callq _str__str____write__
	jmp _str__str____print___epilogue
_str__str____print___epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_str__str____add__:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_str__str____add___L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -8(%rbp)
	movq 0(%r15), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rsi, %r14
	subq %rdi, %r14
	movq -8(%rbp), %rdi
	movq 0(%rdi), %rdi
	movslq 0(%rdi), %rsi
	movq $1, %rdi
	movq %rdi, %r11
	movq %rsi, %rdi
	subq %r11, %rdi
	movq %rdi, %r13
	movq %r14, %rsi
	addq %rdi, %rsi
	movq $1, %rdi
	movq %rsi, %r12
	addq %rdi, %r12
	movq $8, %rdi
	addq %r12, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %r12, %rdi
	movq %rdi, 0(%rbx)
	movq $0, %rcx
	movq %r14, %r8
	movq $0, %rdx
	jmp _str__str____add___L1
_str__str____add___L1:
	cmpq %r8, %rdx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _str__str____add___L2
	jmp _str__str____add___L3
_str__str____add___L2:
	movq %rcx, %r9
	addq %rdx, %r9
	movq 0(%r15), %rsi
	movq $8, %rdi
	addq %r9, %rdi
	movzbq (%rdi,%rsi), %rsi
	movq $8, %rdi
	addq %r9, %rdi
	movb %sil, (%rbx,%rdi)
	movq $1, %rdi
	addq %rdi, %rdx
	jmp _str__str____add___L1
_str__str____add___L3:
	movq $0, %rcx
	movq %r13, %r8
	movq $0, %rdx
	jmp _str__str____add___L4
_str__str____add___L4:
	cmpq %r8, %rdx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _str__str____add___L5
	jmp _str__str____add___L6
_str__str____add___L5:
	movq %rcx, %rax
	addq %rdx, %rax
	movq -8(%rbp), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	addq %rax, %rdi
	movzbq (%rdi,%rsi), %r9
	movq %r14, %rsi
	addq %rax, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movb %r9b, (%rbx,%rdi)
	movq $1, %rdi
	addq %rdi, %rdx
	jmp _str__str____add___L4
_str__str____add___L6:
	movq $0, %rdx
	movq %r14, %rsi
	addq %r13, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movb %dl, (%rbx,%rdi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %rbx, %rsi
	callq _str__str____init__
	movq %r12, %rax
	jmp _str__str____add___epilogue
_str__str____add___epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_str__str____atoi__:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_str__str____atoi___L0:
	movq 0(%rdi), %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq atoi
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _str__str____atoi___epilogue
_str__str____atoi___epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: user
_mnist__xavier_normal:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_mnist__xavier_normal_L0:
	movq %rdi, %r13
	movq %rsi, %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movl %ebx, 0(%r12)
	movl %r13d, 8(%r12)
	movabsq $4611686018427387904, %r11
	movq %r11, %xmm1
	movq %r13, %rdi
	addq %rbx, %rdi
	cvtsi2sdl %edi, %xmm0
	subq $8, %rsp
	movsd %xmm0, (%rsp)
	movsd %xmm1, %xmm0
	divsd (%rsp), %xmm0
	addq $8, %rsp
	 movq %xmm0, %xmm0
	sqrtsd %xmm0, %xmm0
	cvtsd2ss %xmm0, %xmm0
	movq %xmm0, -8(%rbp)
	movq %r12, %rdi
	callq _tensor__Tensor__randn
	movq %rax, %rbx
	movq %r12, %rdi
	movq -8(%rbp), %xmm0
	movq %xmm0, %xmm1
	callq _tensor__Tensor__fill__f32
	movq %rax, %rsi
	movq %rbx, %rdi
	callq _tensor__Tensor____mul____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _mnist__xavier_normal_epilogue
_mnist__xavier_normal_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: user
_mnist__print_accuracy:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_mnist__print_accuracy_L0:
	movq %rdi, %rbx
	movq %rsi, %r12
	movq %rdx, %rdi
	movq %rdi, -8(%rbp)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $8, %rdi
	movq %rdi, 0(%r13)
	movq $8, %rsi
	movq $91, %rdi
	movb %dil, (%r13,%rsi)
	movq $9, %rsi
	movq $115, %rdi
	movb %dil, (%r13,%rsi)
	movq $10, %rsi
	movq $116, %rdi
	movb %dil, (%r13,%rsi)
	movq $11, %rsi
	movq $101, %rdi
	movb %dil, (%r13,%rsi)
	movq $12, %rsi
	movq $112, %rdi
	movb %dil, (%r13,%rsi)
	movq $13, %rsi
	movq $58, %rdi
	movb %dil, (%r13,%rsi)
	movq $14, %rsi
	movq $32, %rdi
	movb %dil, (%r13,%rsi)
	movq $15, %rsi
	movq $0, %rdi
	movb %dil, (%r13,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq %r14, %rdi
	movq %r13, %rsi
	callq _str__str____init__
	movq $9, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $1, %rdi
	movq %rdi, 0(%r13)
	movq $8, %rsi
	movq $0, %rdi
	movb %dil, (%r13,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq %r15, %rdi
	movq %r13, %rsi
	callq _str__str____init__
	movq %r14, %rdi
	movq %r15, %rsi
	callq _str__str____print__
	movq $9, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $1, %rdi
	movq %rdi, 0(%r13)
	movq $8, %rsi
	movq $0, %rdi
	movb %dil, (%r13,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq %r14, %rdi
	movq %r13, %rsi
	callq _str__str____init__
	movslq %ebx, %rdi
	movq %r14, %rsi
	callq _print__print_int
	movq $23, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $15, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rsi
	movq $93, %rdi
	movb %dil, (%rbx,%rsi)
	movq $9, %rsi
	movq $32, %rdi
	movb %dil, (%rbx,%rsi)
	movq $10, %rsi
	movq $97, %rdi
	movb %dil, (%rbx,%rsi)
	movq $11, %rsi
	movq $99, %rdi
	movb %dil, (%rbx,%rsi)
	movq $12, %rsi
	movq $99, %rdi
	movb %dil, (%rbx,%rsi)
	movq $13, %rsi
	movq $117, %rdi
	movb %dil, (%rbx,%rsi)
	movq $14, %rsi
	movq $114, %rdi
	movb %dil, (%rbx,%rsi)
	movq $15, %rsi
	movq $97, %rdi
	movb %dil, (%rbx,%rsi)
	movq $16, %rsi
	movq $99, %rdi
	movb %dil, (%rbx,%rsi)
	movq $17, %rsi
	movq $121, %rdi
	movb %dil, (%rbx,%rsi)
	movq $18, %rsi
	movq $32, %rdi
	movb %dil, (%rbx,%rsi)
	movq $19, %rsi
	movq $111, %rdi
	movb %dil, (%rbx,%rsi)
	movq $20, %rsi
	movq $102, %rdi
	movb %dil, (%rbx,%rsi)
	movq $21, %rsi
	movq $32, %rdi
	movb %dil, (%rbx,%rsi)
	movq $22, %rsi
	movq $0, %rdi
	movb %dil, (%rbx,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r13, %rdi
	movq %rbx, %rsi
	callq _str__str____init__
	movq $9, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $1, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rsi
	movq $0, %rdi
	movb %dil, (%rbx,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq %r14, %rdi
	movq %rbx, %rsi
	callq _str__str____init__
	movq %r13, %rdi
	movq %r14, %rsi
	callq _str__str____print__
	movabsq $4636737291354636288, %r11
	movq %r11, %xmm1
	cvtsi2sdl %r12d, %xmm0
	mulsd %xmm0, %xmm1
	movq -8(%rbp), %rdi
	cvtsi2sdl %edi, %xmm0
	subq $8, %rsp
	movsd %xmm0, (%rsp)
	movsd %xmm1, %xmm0
	divsd (%rsp), %xmm0
	addq $8, %rsp
	movq %xmm0, -16(%rbp)
	movq $9, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $1, %rdi
	movq %rdi, 0(%r12)
	movq $8, %rsi
	movq $0, %rdi
	movb %dil, (%r12,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r12, %rsi
	callq _str__str____init__
	movq -16(%rbp), %xmm0
	movq %rbx, %rsi
	callq _print__print_float
	movq $10, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $2, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rsi
	movq $37, %rdi
	movb %dil, (%rbx,%rsi)
	movq $9, %rsi
	movq $0, %rdi
	movb %dil, (%rbx,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %rbx, %rsi
	callq _str__str____init__
	movq $10, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $2, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rsi
	movq $10, %rdi
	movb %dil, (%rbx,%rsi)
	movq $9, %rsi
	movq $0, %rdi
	movb %dil, (%rbx,%rsi)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r13, %rdi
	movq %rbx, %rsi
	callq _str__str____init__
	movq %r12, %rdi
	movq %r13, %rsi
	callq _str__str____print__
	jmp _mnist__print_accuracy_epilogue
_mnist__print_accuracy_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_tensor__Tensor__fill__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tensor__Tensor__fill__f32_L0:
	movq %xmm1, %xmm0
	movq %xmm0, %xmm1
	callq _uop__Uop__fill__f32
	movq %rax, %rdi
	callq _tensor__Tensor___init__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _tensor__Tensor__fill__f32_epilogue
_tensor__Tensor__fill__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_linear__Linear____init____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_linear__Linear____init____f32_L0:
	movq %rdi, %rcx
	movq %rdx, %rdi
	movq %rsi, 0(%rcx)
	movq %rdi, 8(%rcx)
	jmp _linear__Linear____init____f32_epilogue
_linear__Linear____init____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_softmax__Softmax____init____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_softmax__Softmax____init____f32_L0:
	jmp _softmax__Softmax____init____f32_epilogue
_softmax__Softmax____init____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list____init____class_3_f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list____init____class_3_f32_L0:
	movq %rdi, %rdx
	movq %rsi, %rdi
	movq %rdi, 0(%rdx)
	movslq 0(%rdi), %rdi
	movl %edi, 8(%rdx)
	jmp _list__list____init____class_3_f32_epilogue
_list__list____init____class_3_f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_sgd__SGD____init____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_sgd__SGD____init____f32_L0:
	movq %rdi, %r14
	movq %rsi, %r13
	movq %xmm2, %xmm0
	movq %xmm0, -8(%rbp)
	movq %r13, 0(%r14)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $0, %rdi
	movq %rdi, 0(%r12)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r12, %rsi
	callq _list__list____init____class_3_f32
	movq %rbx, 8(%r14)
	movslq 8(%r13), %r12
	movq $0, %rbx
	jmp _sgd__SGD____init____f32_L1
_sgd__SGD____init____f32_L1:
	cmpq %r12, %rbx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _sgd__SGD____init____f32_L2
	jmp _sgd__SGD____init____f32_L3
_sgd__SGD____init____f32_L2:
	movq 0(%r13), %rdx
	movq $8, %rdi
	movq %rbx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rdx), %rdi
	movq 8(%r14), %r15
	movq 0(%rdi), %rdi
	movq 24(%rdi), %rdi
	movq -8(%rbp), %xmm0
	movq %xmm0, %xmm1
	callq _tensor__Tensor__fill__f32
	movq %rax, %rsi
	movq %r15, %rdi
	callq _list__list__append__class_3_f32
	movq $1, %rdi
	addq %rdi, %rbx
	jmp _sgd__SGD____init____f32_L1
_sgd__SGD____init____f32_L3:
	jmp _sgd__SGD____init____f32_epilogue
_sgd__SGD____init____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_sgd__SGD__zero_grad__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_sgd__SGD__zero_grad__f32_L0:
	movq 0(%rdi), %r9
	movslq 8(%r9), %r8
	movq $0, %rcx
	jmp _sgd__SGD__zero_grad__f32_L1
_sgd__SGD__zero_grad__f32_L1:
	cmpq %r8, %rcx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _sgd__SGD__zero_grad__f32_L2
	jmp _sgd__SGD__zero_grad__f32_L3
_sgd__SGD__zero_grad__f32_L2:
	movq 0(%r9), %rdx
	movq $8, %rdi
	movq %rcx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rdx), %rsi
	movq $0, %rdi
	movq %rdi, 8(%rsi)
	movq $1, %rdi
	addq %rdi, %rcx
	jmp _sgd__SGD__zero_grad__f32_L1
_sgd__SGD__zero_grad__f32_L3:
	jmp _sgd__SGD__zero_grad__f32_epilogue
_sgd__SGD__zero_grad__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_linear__Linear__forward__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_linear__Linear__forward__f32_L0:
	movq %rdi, %r14
	movq %rsi, %r13
	movq 0(%r14), %rdi
	callq _tensor__Tensor__transpose__f32
	movq %rax, %rsi
	movq %r13, %rdi
	callq _tensor__Tensor____matmul____f32
	movq %rax, %rbx
	movq 8(%r14), %r12
	movq 0(%r13), %rdi
	movq 24(%rdi), %rsi
	movq $0, %rdi
	movslq (%rdi,%rsi), %r13
	movq 8(%r14), %rdi
	movq 0(%rdi), %rdi
	movq 24(%rdi), %rsi
	movq $8, %rdi
	movslq (%rdi,%rsi), %r14
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rsi
	movl %r13d, 0(%rsi)
	movl %r14d, 8(%rsi)
	movq %r12, %rdi
	callq _tensor__Tensor__broadcast_to__f32
	movq %rax, %rsi
	movq %rbx, %rdi
	callq _tensor__Tensor____add____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _linear__Linear__forward__f32_epilogue
_linear__Linear__forward__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_tensor__Tensor__relu__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tensor__Tensor__relu__f32_L0:
	movq %rdi, %r12
	movq 0(%r12), %rdi
	movq 24(%rdi), %rdi
	movl $0, %r11d
	movd %r11d, %xmm1
	callq _tensor__Tensor__fill__f32
	movq %rax, %rbx
	movq %r12, %rdi
	movq %rbx, %rsi
	callq _tensor__Tensor____gt____f32
	movq %rax, %rdi
	movq %r12, %rsi
	movq %rbx, %rdx
	callq _tensor__Tensor__where__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _tensor__Tensor__relu__f32_epilogue
_tensor__Tensor__relu__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_tensor__Tensor__argmax__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tensor__Tensor__argmax__f32_L0:
	movq %rsi, %rbx
	movq 0(%rdi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rdi
	movq %rbx, %rsi
	callq _data__TensorData__argmax__f32
	movq %rax, %rdi
	callq _uop__Uop__from_data__i32
	movq %rax, %rdi
	callq _tensor__Tensor___init__i32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _tensor__Tensor__argmax__f32_epilogue
_tensor__Tensor__argmax__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_tensor__Tensor____getitem____i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tensor__Tensor____getitem____i32_L0:
	movq %rsi, %r12
	movq 0(%rdi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %rbx
	movq 0(%rbx), %rdi
	callq gpu_wait
	movq $0, %rdi
	movslq (%rdi,%r12), %rcx
	movq $8, %rdi
	movslq (%rdi,%r12), %rdx
	movslq 16(%rbx), %rsi
	movslq 20(%rbx), %rdi
	imulq %rcx, %rsi
	imulq %rdx, %rdi
	addq %rdi, %rsi
	movq 0(%rbx), %rdx
	movq $4, %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movslq (%rdi,%rdx), %rdi
	movq %rdi, %rax
	jmp _tensor__Tensor____getitem____i32_epilogue
_tensor__Tensor____getitem____i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_tensor__Tensor__sum__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tensor__Tensor__sum__f32_L0:
	movq 0(%rdi), %rdi
	callq _uop__Uop__sum__f32
	movq %rax, %rdi
	callq _tensor__Tensor___init__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _tensor__Tensor__sum__f32_epilogue
_tensor__Tensor__sum__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_tensor__Tensor__backward__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $64, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tensor__Tensor__backward__f32_L0:
	movq %rdi, %r12
	movq %rsi, %rbx
	movq 0(%r12), %rdi
	callq _uop__Uop__toposort__f32
	movq %rax, %rdi
	movq %rdi, -48(%rbp)
	movq 0(%r12), %r13
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $1, %rdi
	movq %rdi, 0(%r12)
	movq $8, %rdi
	movq %r13, (%r12,%rdi)
	movq 0(%rbx), %r13
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $1, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rdi
	movq %r13, (%rbx,%rdi)
	movq $28, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movq %r12, %rsi
	movq %rbx, %rdx
	callq _dict__dict____init____class_2_f32_class_2_f32
	movq -48(%rbp), %rdi
	movslq 8(%rdi), %rsi
	jmp _tensor__Tensor__backward__f32_L1
_tensor__Tensor__backward__f32_L1:
	movq $0, %rdi
	cmpq %rdi, %rsi
	setg %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _tensor__Tensor__backward__f32_L2
	jmp _tensor__Tensor__backward__f32_L3
_tensor__Tensor__backward__f32_L2:
	movq $1, %rdi
	movq %rdi, %r11
	movq %rsi, %rdi
	subq %r11, %rdi
	movq %rdi, -40(%rbp)
	movq -48(%rbp), %rdi
	movq 0(%rdi), %rdx
	movq $8, %rsi
	movq -40(%rbp), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rdx), %rsi
	movq %rsi, -16(%rbp)
	movq -8(%rbp), %rdi
	callq _dict__dict____contains____class_2_f32_class_2_f32
	movq %rax, %rdi
	cmpq $0, %rdi
	jne _tensor__Tensor__backward__f32_L4
	jmp _tensor__Tensor__backward__f32_L5
_tensor__Tensor__backward__f32_L3:
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $0, %rdi
	movq %rdi, 0(%r12)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r12, %rsi
	callq _list__list____init____class_3_f32
	movq -48(%rbp), %rdi
	movslq 8(%rdi), %rdi
	movq %rdi, -24(%rbp)
	movq $0, %r13
	jmp _tensor__Tensor__backward__f32_L16
_tensor__Tensor__backward__f32_L4:
	movq -8(%rbp), %rdi
	movq -16(%rbp), %rsi
	callq _dict__dict____getitem____class_2_f32_class_2_f32
	movq %rax, %rsi
	movq -16(%rbp), %rdi
	callq _backward__grad_rule__f32
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq -32(%rbp), %rdi
	movslq 8(%rdi), %rsi
	movq $0, %rdi
	movq %rdi, -64(%rbp)
	movq %rsi, -56(%rbp)
	movq $0, %rbx
	jmp _tensor__Tensor__backward__f32_L7
_tensor__Tensor__backward__f32_L5:
	jmp _tensor__Tensor__backward__f32_L6
_tensor__Tensor__backward__f32_L6:
	movq -40(%rbp), %rsi
	jmp _tensor__Tensor__backward__f32_L1
_tensor__Tensor__backward__f32_L7:
	movq -56(%rbp), %rdi
	cmpq %rdi, %rbx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _tensor__Tensor__backward__f32_L8
	jmp _tensor__Tensor__backward__f32_L9
_tensor__Tensor__backward__f32_L8:
	movq -64(%rbp), %rdi
	movq %rdi, %rcx
	addq %rbx, %rcx
	movq -32(%rbp), %rdi
	movq 0(%rdi), %rdx
	movq $8, %rdi
	movq %rcx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rdx), %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	setne %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _tensor__Tensor__backward__f32_L10
	jmp _tensor__Tensor__backward__f32_L11
_tensor__Tensor__backward__f32_L9:
	jmp _tensor__Tensor__backward__f32_L6
_tensor__Tensor__backward__f32_L10:
	movq %rsi, %r13
	movq -16(%rbp), %rdi
	movq 0(%rdi), %rdi
	movq 0(%rdi), %rdx
	movq $8, %rdi
	movq %rcx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rdx), %rsi
	movq %rsi, %r12
	movq -8(%rbp), %rdi
	callq _dict__dict____contains____class_2_f32_class_2_f32
	movq %rax, %rdi
	cmpq $0, %rdi
	jne _tensor__Tensor__backward__f32_L13
	jmp _tensor__Tensor__backward__f32_L14
_tensor__Tensor__backward__f32_L11:
	jmp _tensor__Tensor__backward__f32_L12
_tensor__Tensor__backward__f32_L12:
	movq $1, %rdi
	addq %rbx, %rdi
	movq %rdi, %rbx
	jmp _tensor__Tensor__backward__f32_L7
_tensor__Tensor__backward__f32_L13:
	movq -8(%rbp), %rdi
	movq %r12, %rsi
	callq _dict__dict____getitem____class_2_f32_class_2_f32
	movq %rax, %r15
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $2, %rdi
	movq %rdi, 0(%r14)
	movq $8, %rdi
	movq %r15, (%r14,%rdi)
	movq %r13, %rsi
	movq $16, %rdi
	movq %rsi, (%r14,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq %r15, %rdi
	movq %r14, %rsi
	callq _list__list____init____class_2
	movq 24(%r12), %r14
	movq $44, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r13, %rdi
	movq %r15, %rsi
	movq $2, %rdx
	movq %r14, %rcx
	movq $0, %r8
	callq _uop__Uop____init____f32
	movq -8(%rbp), %rdi
	movq %r12, %rsi
	movq %r13, %rdx
	callq _dict__dict____setitem____class_2_f32_class_2_f32
	jmp _tensor__Tensor__backward__f32_L15
_tensor__Tensor__backward__f32_L14:
	movq -8(%rbp), %rdi
	movq %r12, %rsi
	movq %r13, %rdx
	callq _dict__dict____setitem____class_2_f32_class_2_f32
	jmp _tensor__Tensor__backward__f32_L15
_tensor__Tensor__backward__f32_L15:
	jmp _tensor__Tensor__backward__f32_L12
_tensor__Tensor__backward__f32_L16:
	movq -24(%rbp), %rdi
	cmpq %rdi, %r13
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _tensor__Tensor__backward__f32_L17
	jmp _tensor__Tensor__backward__f32_L18
_tensor__Tensor__backward__f32_L17:
	movq -48(%rbp), %rdi
	movq 0(%rdi), %rdx
	movq $8, %rdi
	movq %r13, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rdx), %rdi
	movq 36(%rdi), %r15
	movslq 8(%r15), %r14
	movq $0, %r12
	jmp _tensor__Tensor__backward__f32_L19
_tensor__Tensor__backward__f32_L18:
	movslq 8(%rbx), %r14
	movq $0, %r13
	jmp _tensor__Tensor__backward__f32_L22
_tensor__Tensor__backward__f32_L19:
	cmpq %r14, %r12
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _tensor__Tensor__backward__f32_L20
	jmp _tensor__Tensor__backward__f32_L21
_tensor__Tensor__backward__f32_L20:
	movq 0(%r15), %rdx
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rdx), %rsi
	movq %rbx, %rdi
	callq _list__list__append__class_3_f32
	movq $1, %rdi
	addq %rdi, %r12
	jmp _tensor__Tensor__backward__f32_L19
_tensor__Tensor__backward__f32_L21:
	movq $1, %rdi
	addq %rdi, %r13
	jmp _tensor__Tensor__backward__f32_L16
_tensor__Tensor__backward__f32_L22:
	cmpq %r14, %r13
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _tensor__Tensor__backward__f32_L23
	jmp _tensor__Tensor__backward__f32_L24
_tensor__Tensor__backward__f32_L23:
	movq 0(%rbx), %rdx
	movq $8, %rdi
	movq %r13, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rdx), %r12
	movq 0(%r12), %rsi
	movq -8(%rbp), %rdi
	callq _dict__dict____contains____class_2_f32_class_2_f32
	movq %rax, %rdi
	cmpq $0, %rdi
	jne _tensor__Tensor__backward__f32_L25
	jmp _tensor__Tensor__backward__f32_L26
_tensor__Tensor__backward__f32_L24:
	jmp _tensor__Tensor__backward__f32_epilogue
_tensor__Tensor__backward__f32_L25:
	movq 0(%r12), %rsi
	movq -8(%rbp), %rdi
	callq _dict__dict____getitem____class_2_f32_class_2_f32
	movq %rax, %rdi
	callq _tensor__Tensor___init__f32
	movq %rax, %rdi
	movq %rdi, 8(%r12)
	jmp _tensor__Tensor__backward__f32_L27
_tensor__Tensor__backward__f32_L26:
	jmp _tensor__Tensor__backward__f32_L27
_tensor__Tensor__backward__f32_L27:
	movq $1, %rdi
	addq %rdi, %r13
	jmp _tensor__Tensor__backward__f32_L22
_tensor__Tensor__backward__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $64, %rsp
	popq %rbp
	retq
# origin: runtime
_sgd__SGD__step__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_sgd__SGD__step__f32_L0:
	movq %rdi, -16(%rbp)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movq %rbx, %rsi
	callq _list__list____init_____i32_class_4_f32
	movq -16(%rbp), %rdi
	movq 0(%rdi), %rdi
	movslq 8(%rdi), %r12
	movq $0, %r13
	movq $0, %rbx
	jmp _sgd__SGD__step__f32_L1
_sgd__SGD__step__f32_L1:
	cmpq %r12, %rbx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _sgd__SGD__step__f32_L2
	jmp _sgd__SGD__step__f32_L3
_sgd__SGD__step__f32_L2:
	movq %r13, %r14
	addq %rbx, %r14
	movq -16(%rbp), %rdi
	movq 0(%rdi), %rdi
	movq 0(%rdi), %rdx
	movq $8, %rdi
	movq %r14, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rdx), %rdi
	movq 8(%rdi), %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	setne %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _sgd__SGD__step__f32_L4
	jmp _sgd__SGD__step__f32_L5
_sgd__SGD__step__f32_L3:
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r15
	movq $0, %r14
	jmp _sgd__SGD__step__f32_L7
_sgd__SGD__step__f32_L4:
	movq 0(%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rsi
	movl %r14d, 0(%rsi)
	movq %r15, 8(%rsi)
	movq -8(%rbp), %rdi
	callq _list__list__append___i32_class_4_f32
	jmp _sgd__SGD__step__f32_L6
_sgd__SGD__step__f32_L5:
	jmp _sgd__SGD__step__f32_L6
_sgd__SGD__step__f32_L6:
	movq $1, %rdi
	addq %rdi, %rbx
	jmp _sgd__SGD__step__f32_L1
_sgd__SGD__step__f32_L7:
	cmpq %r15, %r14
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _sgd__SGD__step__f32_L8
	jmp _sgd__SGD__step__f32_L9
_sgd__SGD__step__f32_L8:
	movq -8(%rbp), %rdi
	movq 0(%rdi), %rdx
	movq $8, %rdi
	movq %r14, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rdx), %r13
	movq $0, %rdi
	movslq (%rdi,%r13), %r12
	movq -16(%rbp), %rdi
	movq 0(%rdi), %rdi
	movq 0(%rdi), %rdx
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rdx), %rdi
	movq 0(%rdi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rbx
	movq -16(%rbp), %rdi
	movq 8(%rdi), %rdi
	movq 0(%rdi), %rdx
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rdx), %rdi
	movq 0(%rdi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq $8, %rdi
	movq (%rdi,%r13), %rdx
	movq %rbx, %rdi
	callq _data__TensorData__sub_mul_inplace__f32
	movq $1, %rdi
	addq %rdi, %r14
	jmp _sgd__SGD__step__f32_L7
_sgd__SGD__step__f32_L9:
	jmp _sgd__SGD__step__f32_epilogue
_sgd__SGD__step__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list____init____i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list____init____i32_L0:
	movq %rdi, %rdx
	movq %rsi, %rdi
	movq %rdi, 0(%rdx)
	movslq 0(%rdi), %rdi
	movl %edi, 8(%rdx)
	jmp _list__list____init____i32_epilogue
_list__list____init____i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict____init____i64__i32_i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict____init____i64__i32_i32_L0:
	movq %rdi, %r15
	movq %rsi, %r14
	movq %rdx, %rdi
	movq %rdi, -8(%rbp)
	movslq 0(%r14), %rsi
	movq $2, %rdi
	imulq %rdi, %rsi
	movq $1, %rdi
	movq %rsi, %rbx
	addq %rdi, %rbx
	movq $8, %rdi
	movq %rbx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rbx, 0(%rdi)
	movq %rdi, 0(%r15)
	movq $8, %rdi
	movq %rbx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rbx, 0(%rdi)
	movq %rdi, 8(%r15)
	movq $8, %rdi
	addq %rbx, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rbx, 0(%rdi)
	movq %rdi, 16(%r15)
	movq $0, %rdi
	movl %edi, 24(%r15)
	movq $0, %r9
	movq $0, %r8
	jmp _dict__dict____init____i64__i32_i32_L1
_dict__dict____init____i64__i32_i32_L1:
	cmpq %rbx, %r8
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict____init____i64__i32_i32_L2
	jmp _dict__dict____init____i64__i32_i32_L3
_dict__dict____init____i64__i32_i32_L2:
	movq %r9, %rcx
	addq %r8, %rcx
	movq $0, %rdx
	movq 16(%r15), %rsi
	movq $8, %rdi
	addq %rcx, %rdi
	movb %dl, (%rsi,%rdi)
	movq $1, %rdi
	addq %rdi, %r8
	jmp _dict__dict____init____i64__i32_i32_L1
_dict__dict____init____i64__i32_i32_L3:
	movslq 0(%r14), %rdi
	movq $0, %r13
	movq %rdi, %r12
	movq $0, %rbx
	jmp _dict__dict____init____i64__i32_i32_L4
_dict__dict____init____i64__i32_i32_L4:
	cmpq %r12, %rbx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict____init____i64__i32_i32_L5
	jmp _dict__dict____init____i64__i32_i32_L6
_dict__dict____init____i64__i32_i32_L5:
	movq %r13, %rcx
	addq %rbx, %rcx
	movq $8, %rdi
	movq %rcx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rdi, %rsi
	movq -8(%rbp), %rdi
	movq (%rsi,%rdi), %rdx
	movq $8, %rdi
	movq %rcx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%r14), %rsi
	movq %r15, %rdi
	callq _dict__dict____setitem____i64__i32_i32
	movq $1, %rdi
	addq %rbx, %rdi
	movq %rdi, %rbx
	jmp _dict__dict____init____i64__i32_i32_L4
_dict__dict____init____i64__i32_i32_L6:
	jmp _dict__dict____init____i64__i32_i32_epilogue
_dict__dict____init____i64__i32_i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict____setitem____class_2_bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict____setitem____class_2_bool_L0:
	movq %rdi, %rbx
	movq %rsi, %r13
	movq %rdx, %r12
	movslq 24(%rbx), %rsi
	movq $1, %rdi
	addq %rdi, %rsi
	movq $10, %rdi
	movq %rsi, %rdx
	imulq %rdi, %rdx
	movq 8(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $7, %rdi
	imulq %rsi, %rdi
	cmpq %rdi, %rdx
	setge %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict____setitem____class_2_bool_L1
	jmp _dict__dict____setitem____class_2_bool_L2
_dict__dict____setitem____class_2_bool_L1:
	movq %rbx, %rdi
	callq _dict__dict___grow__class_2_bool
	jmp _dict__dict____setitem____class_2_bool_L3
_dict__dict____setitem____class_2_bool_L2:
	jmp _dict__dict____setitem____class_2_bool_L3
_dict__dict____setitem____class_2_bool_L3:
	movq %rbx, %rdi
	movq %r13, %rsi
	callq _dict__dict___get__class_2_bool
	movq %rax, %rcx
	movq 0(%rbx), %rdx
	movq $8, %rdi
	movq %rcx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %r13, (%rdx,%rdi)
	movq 8(%rbx), %rsi
	movq $8, %rdi
	addq %rcx, %rdi
	movb %r12b, (%rsi,%rdi)
	movq $1, %rdx
	movq 16(%rbx), %rsi
	movq $8, %rdi
	addq %rcx, %rdi
	movb %dl, (%rsi,%rdi)
	movslq 24(%rbx), %rsi
	movq $1, %rdi
	addq %rsi, %rdi
	movl %edi, 24(%rbx)
	jmp _dict__dict____setitem____class_2_bool_epilogue
_dict__dict____setitem____class_2_bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list__append__class_2:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list__append__class_2_L0:
	movq %rdi, %r12
	movq %rsi, %rbx
	movslq 8(%r12), %rsi
	movq 0(%r12), %rdi
	movslq 0(%rdi), %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _list__list__append__class_2_L1
	jmp _list__list__append__class_2_L2
_list__list__append__class_2_L1:
	movq %r12, %rdi
	callq _list__list___grow__class_2
	jmp _list__list__append__class_2_L3
_list__list__append__class_2_L2:
	jmp _list__list__append__class_2_L3
_list__list__append__class_2_L3:
	movslq 8(%r12), %rsi
	movq 0(%r12), %rdx
	movq $8, %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %rbx, (%rdx,%rdi)
	movslq 8(%r12), %rsi
	movq $1, %rdi
	addq %rsi, %rdi
	movl %edi, 8(%r12)
	jmp _list__list__append__class_2_epilogue
_list__list__append__class_2_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_uop__Uop__from_data__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_uop__Uop__from_data__f32_L0:
	movq %rdi, %r13
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq %r14, %rdi
	movq %rbx, %rsi
	callq _list__list____init____class_2_f32
	movslq 8(%r13), %r15
	movslq 12(%r13), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movl %r15d, 0(%r12)
	movl %ebx, 8(%r12)
	movq $44, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r14, %rsi
	movq $0, %rdx
	movq %r12, %rcx
	movq $0, %r8
	callq _uop__Uop____init____f32
	movq 8(%rbx), %rdi
	movq %r13, %rsi
	callq _list__list__append__class_4_f32
	movq %rbx, %rax
	jmp _uop__Uop__from_data__f32_epilogue
_uop__Uop__from_data__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_tensor__Tensor___init__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tensor__Tensor___init__f32_L0:
	movq %rdi, %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %r12, 0(%rbx)
	movq 36(%r12), %rdi
	movq %rbx, %rsi
	callq _list__list__append__class_3_f32
	movq $0, %rdi
	movq %rdi, 8(%rbx)
	movq %rbx, %rax
	jmp _tensor__Tensor___init__f32_epilogue
_tensor__Tensor___init__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____init____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____init____f32_L0:
	movq %rdi, %rcx
	movq %rsi, %rdi
	movq %rdx, %rsi
	movq %rdi, 0(%rcx)
	movq $0, %rdi
	movslq (%rdi,%rsi), %rdi
	movl %edi, 8(%rcx)
	movq $8, %rdi
	movslq (%rdi,%rsi), %rdi
	movl %edi, 12(%rcx)
	movq $8, %rdi
	movslq (%rdi,%rsi), %rdi
	movl %edi, 16(%rcx)
	movq $1, %rdi
	movl %edi, 20(%rcx)
	jmp _data__TensorData____init____f32_epilogue
_data__TensorData____init____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_tensor__Tensor__sqrt__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tensor__Tensor__sqrt__f32_L0:
	movq %rdi, %r12
	movq 0(%r12), %r13
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $1, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rdi
	movq %r13, (%rbx,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r13, %rdi
	movq %rbx, %rsi
	callq _list__list____init____class_2
	movq 0(%r12), %rdi
	movq 24(%rdi), %r12
	movq $44, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r13, %rsi
	movq $11, %rdx
	movq %r12, %rcx
	movq $0, %r8
	callq _uop__Uop____init____f32
	movq %rbx, %rdi
	callq _tensor__Tensor___init__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _tensor__Tensor__sqrt__f32_epilogue
_tensor__Tensor__sqrt__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_tensor__Tensor__broadcast_to__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tensor__Tensor__broadcast_to__f32_L0:
	movq 0(%rdi), %rdi
	callq _uop__Uop__broadcast_to__f32
	movq %rax, %rdi
	callq _tensor__Tensor___init__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _tensor__Tensor__broadcast_to__f32_epilogue
_tensor__Tensor__broadcast_to__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_file__File__readinto__char:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_file__File__readinto__char_L0:
	movslq 0(%rdi), %rcx
	movslq 0(%rsi), %rdi
	movslq %edi, %rdx
	movq $8, %rdi
	addq %rdi, %rsi
	movq %rcx, %rdi
	callq read
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _file__File__readinto__char_epilogue
_file__File__readinto__char_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_buffer__Buffer____init____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_buffer__Buffer____init____f32_L0:
	movq %rdi, %rdx
	movq %rsi, %rdi
	movq %rdi, 0(%rdx)
	jmp _buffer__Buffer____init____f32_epilogue
_buffer__Buffer____init____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_buffer__Buffer__cpu_write__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_buffer__Buffer__cpu_write__f32_L0:
	movq %rdi, %rbx
	movq 0(%rbx), %rdi
	callq gpu_wait
	movq 0(%rbx), %rdi
	movq %rdi, %rax
	jmp _buffer__Buffer__cpu_write__f32_epilogue
_buffer__Buffer__cpu_write__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_tensor__Tensor____init____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tensor__Tensor____init____f32_L0:
	movq %rdi, %rbx
	movq %rsi, %r14
	movq %rdx, %r13
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r14, %rsi
	movq %r13, %rdx
	callq _data__TensorData____init____f32
	movq %r12, %rdi
	callq _uop__Uop__from_data__f32
	movq %rax, %rdi
	movq %rdi, 0(%rbx)
	movq 0(%rbx), %rdi
	movq 36(%rdi), %rdi
	movq %rbx, %rsi
	callq _list__list__append__class_3_f32
	movq $0, %rdi
	movq %rdi, 8(%rbx)
	jmp _tensor__Tensor____init____f32_epilogue
_tensor__Tensor____init____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list____init____char:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list____init____char_L0:
	movq %rdi, %rdx
	movq %rsi, %rdi
	movq %rdi, 0(%rdx)
	movslq 0(%rdi), %rdi
	movl %edi, 8(%rdx)
	jmp _list__list____init____char_epilogue
_list__list____init____char_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict____init____class_20_union_class_15_class_20class_15_class_20class_20_class_20:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict____init____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L0:
	movq %rdi, %r15
	movq %rsi, %r14
	movq %rdx, %rdi
	movq %rdi, -8(%rbp)
	movslq 0(%r14), %rsi
	movq $2, %rdi
	imulq %rdi, %rsi
	movq $1, %rdi
	movq %rsi, %rbx
	addq %rdi, %rbx
	movq $8, %rdi
	movq %rbx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rbx, 0(%rdi)
	movq %rdi, 0(%r15)
	movq $8, %rdi
	movq %rbx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rbx, 0(%rdi)
	movq %rdi, 8(%r15)
	movq $8, %rdi
	addq %rbx, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rbx, 0(%rdi)
	movq %rdi, 16(%r15)
	movq $0, %rdi
	movl %edi, 24(%r15)
	movq $0, %r9
	movq $0, %r8
	jmp _dict__dict____init____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L1
_dict__dict____init____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L1:
	cmpq %rbx, %r8
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict____init____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L2
	jmp _dict__dict____init____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L3
_dict__dict____init____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L2:
	movq %r9, %rcx
	addq %r8, %rcx
	movq $0, %rdx
	movq 16(%r15), %rsi
	movq $8, %rdi
	addq %rcx, %rdi
	movb %dl, (%rsi,%rdi)
	movq $1, %rdi
	addq %rdi, %r8
	jmp _dict__dict____init____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L1
_dict__dict____init____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L3:
	movslq 0(%r14), %rdi
	movq $0, %r13
	movq %rdi, %r12
	movq $0, %rbx
	jmp _dict__dict____init____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L4
_dict__dict____init____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L4:
	cmpq %r12, %rbx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict____init____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L5
	jmp _dict__dict____init____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L6
_dict__dict____init____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L5:
	movq %r13, %rcx
	addq %rbx, %rcx
	movq $8, %rdi
	movq %rcx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rdi, %rsi
	movq -8(%rbp), %rdi
	movq (%rsi,%rdi), %rdx
	movq $8, %rdi
	movq %rcx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%r14), %rsi
	movq %r15, %rdi
	callq _dict__dict____setitem____class_20_union_class_15_class_20class_15_class_20class_20_class_20
	movq $1, %rdi
	addq %rbx, %rdi
	movq %rdi, %rbx
	jmp _dict__dict____init____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L4
_dict__dict____init____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L6:
	jmp _dict__dict____init____class_20_union_class_15_class_20class_15_class_20class_20_class_20_epilogue
_dict__dict____init____class_20_union_class_15_class_20class_15_class_20class_20_class_20_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict____setitem____class_20_union_class_15_class_20class_15_class_20class_20_class_20:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict____setitem____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L0:
	movq %rdi, %rbx
	movq %rsi, %r13
	movq %rdx, %r12
	movslq 24(%rbx), %rsi
	movq $1, %rdi
	addq %rdi, %rsi
	movq $10, %rdi
	movq %rsi, %rdx
	imulq %rdi, %rdx
	movq 8(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $7, %rdi
	imulq %rsi, %rdi
	cmpq %rdi, %rdx
	setge %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict____setitem____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L1
	jmp _dict__dict____setitem____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L2
_dict__dict____setitem____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L1:
	movq %rbx, %rdi
	callq _dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20
	jmp _dict__dict____setitem____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L3
_dict__dict____setitem____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L2:
	jmp _dict__dict____setitem____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L3
_dict__dict____setitem____class_20_union_class_15_class_20class_15_class_20class_20_class_20_L3:
	movq %rbx, %rdi
	movq %r13, %rsi
	callq _dict__dict___get__class_20_union_class_15_class_20class_15_class_20class_20_class_20
	movq %rax, %rdx
	movq 0(%rbx), %rcx
	movq $8, %rdi
	movq %rdx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %r13, (%rcx,%rdi)
	movq 8(%rbx), %rcx
	movq $8, %rdi
	movq %rdx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %r12, (%rcx,%rdi)
	movq $1, %rcx
	movq 16(%rbx), %rsi
	movq $8, %rdi
	addq %rdx, %rdi
	movb %cl, (%rsi,%rdi)
	movslq 24(%rbx), %rsi
	movq $1, %rdi
	addq %rsi, %rdi
	movl %edi, 24(%rbx)
	jmp _dict__dict____setitem____class_20_union_class_15_class_20class_15_class_20class_20_class_20_epilogue
_dict__dict____setitem____class_20_union_class_15_class_20class_15_class_20class_20_class_20_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict____init____class_20_class_15_class_20class_20:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict____init____class_20_class_15_class_20class_20_L0:
	movq %rdi, %r15
	movq %rsi, %r14
	movq %rdx, %rdi
	movq %rdi, -8(%rbp)
	movslq 0(%r14), %rsi
	movq $2, %rdi
	imulq %rdi, %rsi
	movq $1, %rdi
	movq %rsi, %rbx
	addq %rdi, %rbx
	movq $8, %rdi
	movq %rbx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rbx, 0(%rdi)
	movq %rdi, 0(%r15)
	movq $8, %rdi
	movq %rbx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rbx, 0(%rdi)
	movq %rdi, 8(%r15)
	movq $8, %rdi
	addq %rbx, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rbx, 0(%rdi)
	movq %rdi, 16(%r15)
	movq $0, %rdi
	movl %edi, 24(%r15)
	movq $0, %r9
	movq $0, %r8
	jmp _dict__dict____init____class_20_class_15_class_20class_20_L1
_dict__dict____init____class_20_class_15_class_20class_20_L1:
	cmpq %rbx, %r8
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict____init____class_20_class_15_class_20class_20_L2
	jmp _dict__dict____init____class_20_class_15_class_20class_20_L3
_dict__dict____init____class_20_class_15_class_20class_20_L2:
	movq %r9, %rcx
	addq %r8, %rcx
	movq $0, %rdx
	movq 16(%r15), %rsi
	movq $8, %rdi
	addq %rcx, %rdi
	movb %dl, (%rsi,%rdi)
	movq $1, %rdi
	addq %rdi, %r8
	jmp _dict__dict____init____class_20_class_15_class_20class_20_L1
_dict__dict____init____class_20_class_15_class_20class_20_L3:
	movslq 0(%r14), %rdi
	movq $0, %r13
	movq %rdi, %r12
	movq $0, %rbx
	jmp _dict__dict____init____class_20_class_15_class_20class_20_L4
_dict__dict____init____class_20_class_15_class_20class_20_L4:
	cmpq %r12, %rbx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict____init____class_20_class_15_class_20class_20_L5
	jmp _dict__dict____init____class_20_class_15_class_20class_20_L6
_dict__dict____init____class_20_class_15_class_20class_20_L5:
	movq %r13, %rcx
	addq %rbx, %rcx
	movq $8, %rdi
	movq %rcx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rdi, %rsi
	movq -8(%rbp), %rdi
	movq (%rsi,%rdi), %rdx
	movq $8, %rdi
	movq %rcx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%r14), %rsi
	movq %r15, %rdi
	callq _dict__dict____setitem____class_20_class_15_class_20class_20
	movq $1, %rdi
	addq %rbx, %rdi
	movq %rdi, %rbx
	jmp _dict__dict____init____class_20_class_15_class_20class_20_L4
_dict__dict____init____class_20_class_15_class_20class_20_L6:
	jmp _dict__dict____init____class_20_class_15_class_20class_20_epilogue
_dict__dict____init____class_20_class_15_class_20class_20_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict____setitem____class_20_class_15_class_20class_20:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict____setitem____class_20_class_15_class_20class_20_L0:
	movq %rdi, %rbx
	movq %rsi, %r13
	movq %rdx, %r12
	movslq 24(%rbx), %rsi
	movq $1, %rdi
	addq %rdi, %rsi
	movq $10, %rdi
	movq %rsi, %rdx
	imulq %rdi, %rdx
	movq 8(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $7, %rdi
	imulq %rsi, %rdi
	cmpq %rdi, %rdx
	setge %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict____setitem____class_20_class_15_class_20class_20_L1
	jmp _dict__dict____setitem____class_20_class_15_class_20class_20_L2
_dict__dict____setitem____class_20_class_15_class_20class_20_L1:
	movq %rbx, %rdi
	callq _dict__dict___grow__class_20_class_15_class_20class_20
	jmp _dict__dict____setitem____class_20_class_15_class_20class_20_L3
_dict__dict____setitem____class_20_class_15_class_20class_20_L2:
	jmp _dict__dict____setitem____class_20_class_15_class_20class_20_L3
_dict__dict____setitem____class_20_class_15_class_20class_20_L3:
	movq %rbx, %rdi
	movq %r13, %rsi
	callq _dict__dict___get__class_20_class_15_class_20class_20
	movq %rax, %rdx
	movq 0(%rbx), %rcx
	movq $8, %rdi
	movq %rdx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %r13, (%rcx,%rdi)
	movq 8(%rbx), %rcx
	movq $8, %rdi
	movq %rdx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %r12, (%rcx,%rdi)
	movq $1, %rcx
	movq 16(%rbx), %rsi
	movq $8, %rdi
	addq %rdx, %rdi
	movb %cl, (%rsi,%rdi)
	movslq 24(%rbx), %rsi
	movq $1, %rdi
	addq %rsi, %rdi
	movl %edi, 24(%rbx)
	jmp _dict__dict____setitem____class_20_class_15_class_20class_20_epilogue
_dict__dict____setitem____class_20_class_15_class_20class_20_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict____init____class_20_class_20:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict____init____class_20_class_20_L0:
	movq %rdi, %r15
	movq %rsi, %r14
	movq %rdx, %rdi
	movq %rdi, -8(%rbp)
	movslq 0(%r14), %rsi
	movq $2, %rdi
	imulq %rdi, %rsi
	movq $1, %rdi
	movq %rsi, %rbx
	addq %rdi, %rbx
	movq $8, %rdi
	movq %rbx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rbx, 0(%rdi)
	movq %rdi, 0(%r15)
	movq $8, %rdi
	movq %rbx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rbx, 0(%rdi)
	movq %rdi, 8(%r15)
	movq $8, %rdi
	addq %rbx, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rbx, 0(%rdi)
	movq %rdi, 16(%r15)
	movq $0, %rdi
	movl %edi, 24(%r15)
	movq $0, %r9
	movq $0, %r8
	jmp _dict__dict____init____class_20_class_20_L1
_dict__dict____init____class_20_class_20_L1:
	cmpq %rbx, %r8
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict____init____class_20_class_20_L2
	jmp _dict__dict____init____class_20_class_20_L3
_dict__dict____init____class_20_class_20_L2:
	movq %r9, %rcx
	addq %r8, %rcx
	movq $0, %rdx
	movq 16(%r15), %rsi
	movq $8, %rdi
	addq %rcx, %rdi
	movb %dl, (%rsi,%rdi)
	movq $1, %rdi
	addq %rdi, %r8
	jmp _dict__dict____init____class_20_class_20_L1
_dict__dict____init____class_20_class_20_L3:
	movslq 0(%r14), %rdi
	movq $0, %r13
	movq %rdi, %r12
	movq $0, %rbx
	jmp _dict__dict____init____class_20_class_20_L4
_dict__dict____init____class_20_class_20_L4:
	cmpq %r12, %rbx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict____init____class_20_class_20_L5
	jmp _dict__dict____init____class_20_class_20_L6
_dict__dict____init____class_20_class_20_L5:
	movq %r13, %rcx
	addq %rbx, %rcx
	movq $8, %rdi
	movq %rcx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rdi, %rsi
	movq -8(%rbp), %rdi
	movq (%rsi,%rdi), %rdx
	movq $8, %rdi
	movq %rcx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%r14), %rsi
	movq %r15, %rdi
	callq _dict__dict____setitem____class_20_class_20
	movq $1, %rdi
	addq %rbx, %rdi
	movq %rdi, %rbx
	jmp _dict__dict____init____class_20_class_20_L4
_dict__dict____init____class_20_class_20_L6:
	jmp _dict__dict____init____class_20_class_20_epilogue
_dict__dict____init____class_20_class_20_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict____setitem____class_20_class_20:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict____setitem____class_20_class_20_L0:
	movq %rdi, %rbx
	movq %rsi, %r13
	movq %rdx, %r12
	movslq 24(%rbx), %rsi
	movq $1, %rdi
	addq %rdi, %rsi
	movq $10, %rdi
	movq %rsi, %rdx
	imulq %rdi, %rdx
	movq 8(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $7, %rdi
	imulq %rsi, %rdi
	cmpq %rdi, %rdx
	setge %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict____setitem____class_20_class_20_L1
	jmp _dict__dict____setitem____class_20_class_20_L2
_dict__dict____setitem____class_20_class_20_L1:
	movq %rbx, %rdi
	callq _dict__dict___grow__class_20_class_20
	jmp _dict__dict____setitem____class_20_class_20_L3
_dict__dict____setitem____class_20_class_20_L2:
	jmp _dict__dict____setitem____class_20_class_20_L3
_dict__dict____setitem____class_20_class_20_L3:
	movq %rbx, %rdi
	movq %r13, %rsi
	callq _dict__dict___get__class_20_class_20
	movq %rax, %rdx
	movq 0(%rbx), %rcx
	movq $8, %rdi
	movq %rdx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %r13, (%rcx,%rdi)
	movq 8(%rbx), %rcx
	movq $8, %rdi
	movq %rdx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %r12, (%rcx,%rdi)
	movq $1, %rcx
	movq 16(%rbx), %rsi
	movq $8, %rdi
	addq %rdx, %rdi
	movb %cl, (%rsi,%rdi)
	movslq 24(%rbx), %rsi
	movq $1, %rdi
	addq %rsi, %rdi
	movl %edi, 24(%rbx)
	jmp _dict__dict____setitem____class_20_class_20_epilogue
_dict__dict____setitem____class_20_class_20_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_uop__Uop__fill__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_uop__Uop__fill__f32_L0:
	movq %xmm1, %xmm0
	movq %xmm0, %xmm1
	callq _data__TensorData__fill__f32
	movq %rax, %rdi
	callq _uop__Uop__from_data__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _uop__Uop__fill__f32_epilogue
_uop__Uop__fill__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list__append__class_3_f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list__append__class_3_f32_L0:
	movq %rdi, %r12
	movq %rsi, %rbx
	movslq 8(%r12), %rsi
	movq 0(%r12), %rdi
	movslq 0(%rdi), %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _list__list__append__class_3_f32_L1
	jmp _list__list__append__class_3_f32_L2
_list__list__append__class_3_f32_L1:
	movq %r12, %rdi
	callq _list__list___grow__class_3_f32
	jmp _list__list__append__class_3_f32_L3
_list__list__append__class_3_f32_L2:
	jmp _list__list__append__class_3_f32_L3
_list__list__append__class_3_f32_L3:
	movslq 8(%r12), %rsi
	movq 0(%r12), %rdx
	movq $8, %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %rbx, (%rdx,%rdi)
	movslq 8(%r12), %rsi
	movq $1, %rdi
	addq %rsi, %rdi
	movl %edi, 8(%r12)
	jmp _list__list__append__class_3_f32_epilogue
_list__list__append__class_3_f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_tensor__Tensor__transpose__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tensor__Tensor__transpose__f32_L0:
	movq 0(%rdi), %rdi
	callq _uop__Uop__transpose__f32
	movq %rax, %rdi
	callq _tensor__Tensor___init__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _tensor__Tensor__transpose__f32_epilogue
_tensor__Tensor__transpose__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_tensor__Tensor__where__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tensor__Tensor__where__f32_L0:
	movq 0(%rdi), %rdi
	movq 0(%rsi), %rsi
	movq 0(%rdx), %rdx
	callq _uop__Uop__where__f32
	movq %rax, %rdi
	callq _tensor__Tensor___init__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _tensor__Tensor__where__f32_epilogue
_tensor__Tensor__where__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_eval__evaluate__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_eval__evaluate__f32_L0:
	movq %rdi, %r12
	movq 8(%r12), %rdi
	movslq 8(%rdi), %rdi
	movq $0, %rsi
	cmpq %rsi, %rdi
	setg %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate__f32_L1
	jmp _eval__evaluate__f32_L2
_eval__evaluate__f32_L1:
	movq 8(%r12), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, %rax
	jmp _eval__evaluate__f32_epilogue
_eval__evaluate__f32_L2:
	jmp _eval__evaluate__f32_L3
_eval__evaluate__f32_L3:
	movq %r12, %rdi
	callq _schedule__schedule__f32
	movq %rax, %rdi
	callq _eval__execute__f32
	movq %rax, %rbx
	movq 8(%r12), %rdi
	movq %rbx, %rsi
	callq _list__list__append__class_4_f32
	movq %rbx, %rax
	jmp _eval__evaluate__f32_epilogue
_eval__evaluate__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__argmax__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__argmax__f32_L0:
	movq %rdi, %rbx
	movq $0, %r14
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _data__TensorData__argmax__f32_L1
	jmp _data__TensorData__argmax__f32_L2
_data__TensorData__argmax__f32_L1:
	movq $1, %r13
	movslq 12(%rbx), %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movq %r14, %rsi
	callq _data__TensorData__fill__i32
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq -32(%rbp), %rdi
	movq 0(%rdi), %r13
	movslq 12(%rbx), %r15
	movq $1, %r14
	movq $1, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -16(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -16(%rbp), %rdi
	movq %r12, 16(%rdi)
	movq $4, %rsi
	movq 0(%r13), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $0, %rdi
	movq %rdi, 0(%r12)
	movq $4, %rdi
	movq %rdi, 8(%r12)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %r12, 16(%r14)
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r13, 0(%r12)
	movq %r15, 8(%r12)
	movq $0, %rdi
	movq %rdi, 16(%r12)
	movq %rbx, 24(%r12)
	movq $24, %rdi
	movq %rdi, 32(%r12)
	movq %r14, 40(%r12)
	movq $216, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $97, %rdi
	movb %dil, 80(%rcx)
	movq $114, %rdi
	movb %dil, 88(%rcx)
	movq $103, %rdi
	movb %dil, 96(%rcx)
	movq $109, %rdi
	movb %dil, 104(%rcx)
	movq $97, %rdi
	movb %dil, 112(%rcx)
	movq $120, %rdi
	movb %dil, 120(%rcx)
	movq $95, %rdi
	movb %dil, 128(%rcx)
	movq $99, %rdi
	movb %dil, 136(%rcx)
	movq $111, %rdi
	movb %dil, 144(%rcx)
	movq $108, %rdi
	movb %dil, 152(%rcx)
	movq $115, %rdi
	movb %dil, 160(%rcx)
	movq $95, %rdi
	movb %dil, 168(%rcx)
	movq $95, %rdi
	movb %dil, 176(%rcx)
	movq $102, %rdi
	movb %dil, 184(%rcx)
	movq $51, %rdi
	movb %dil, 192(%rcx)
	movq $50, %rdi
	movb %dil, 200(%rcx)
	movq $0, %rdi
	movb %dil, 208(%rcx)
	movq %r12, %rdi
	movq $2, %rsi
	movq -16(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -32(%rbp), %rdi
	jmp _data__TensorData__argmax__f32_L3
_data__TensorData__argmax__f32_L2:
	movslq 8(%rbx), %r13
	movq $1, %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movq %r14, %rsi
	callq _data__TensorData__fill__i32
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -24(%rbp), %rdi
	movq 0(%rdi), %r13
	movslq 8(%rbx), %r15
	movq $1, %r14
	movq $1, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -8(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %r12, 16(%rdi)
	movq $4, %rsi
	movq 0(%r13), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $0, %rdi
	movq %rdi, 0(%r12)
	movq $4, %rdi
	movq %rdi, 8(%r12)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %r12, 16(%r14)
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r13, 0(%r12)
	movq %r15, 8(%r12)
	movq $0, %rdi
	movq %rdi, 16(%r12)
	movq %rbx, 24(%r12)
	movq $24, %rdi
	movq %rdi, 32(%r12)
	movq %r14, 40(%r12)
	movq $216, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $97, %rdi
	movb %dil, 80(%rcx)
	movq $114, %rdi
	movb %dil, 88(%rcx)
	movq $103, %rdi
	movb %dil, 96(%rcx)
	movq $109, %rdi
	movb %dil, 104(%rcx)
	movq $97, %rdi
	movb %dil, 112(%rcx)
	movq $120, %rdi
	movb %dil, 120(%rcx)
	movq $95, %rdi
	movb %dil, 128(%rcx)
	movq $114, %rdi
	movb %dil, 136(%rcx)
	movq $111, %rdi
	movb %dil, 144(%rcx)
	movq $119, %rdi
	movb %dil, 152(%rcx)
	movq $115, %rdi
	movb %dil, 160(%rcx)
	movq $95, %rdi
	movb %dil, 168(%rcx)
	movq $95, %rdi
	movb %dil, 176(%rcx)
	movq $102, %rdi
	movb %dil, 184(%rcx)
	movq $51, %rdi
	movb %dil, 192(%rcx)
	movq $50, %rdi
	movb %dil, 200(%rcx)
	movq $0, %rdi
	movb %dil, 208(%rcx)
	movq %r12, %rdi
	movq $2, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	jmp _data__TensorData__argmax__f32_L3
_data__TensorData__argmax__f32_L3:
	movq %rdi, %rax
	jmp _data__TensorData__argmax__f32_epilogue
_data__TensorData__argmax__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_uop__Uop__from_data__i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_uop__Uop__from_data__i32_L0:
	movq %rdi, %r13
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq %r14, %rdi
	movq %rbx, %rsi
	callq _list__list____init____class_2_i32
	movslq 8(%r13), %r15
	movslq 12(%r13), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movl %r15d, 0(%r12)
	movl %ebx, 8(%r12)
	movq $44, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r14, %rsi
	movq $0, %rdx
	movq %r12, %rcx
	movq $0, %r8
	callq _uop__Uop____init____i32
	movq 8(%rbx), %rdi
	movq %r13, %rsi
	callq _list__list__append__class_4_i32
	movq %rbx, %rax
	jmp _uop__Uop__from_data__i32_epilogue
_uop__Uop__from_data__i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_tensor__Tensor___init__i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tensor__Tensor___init__i32_L0:
	movq %rdi, %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %r12, 0(%rbx)
	movq 36(%r12), %rdi
	movq %rbx, %rsi
	callq _list__list__append__class_3_i32
	movq $0, %rdi
	movq %rdi, 8(%rbx)
	movq %rbx, %rax
	jmp _tensor__Tensor___init__i32_epilogue
_tensor__Tensor___init__i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_eval__evaluate__i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_eval__evaluate__i32_L0:
	movq %rdi, %r12
	movq 8(%r12), %rdi
	movslq 8(%rdi), %rdi
	movq $0, %rsi
	cmpq %rsi, %rdi
	setg %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate__i32_L1
	jmp _eval__evaluate__i32_L2
_eval__evaluate__i32_L1:
	movq 8(%r12), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, %rax
	jmp _eval__evaluate__i32_epilogue
_eval__evaluate__i32_L2:
	jmp _eval__evaluate__i32_L3
_eval__evaluate__i32_L3:
	movq %r12, %rdi
	callq _schedule__schedule__i32
	movq %rax, %rdi
	callq _eval__execute__i32
	movq %rax, %rbx
	movq 8(%r12), %rdi
	movq %rbx, %rsi
	callq _list__list__append__class_4_i32
	movq %rbx, %rax
	jmp _eval__evaluate__i32_epilogue
_eval__evaluate__i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_uop__Uop__sum__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_uop__Uop__sum__f32_L0:
	movq %rdi, %rbx
	movq %rsi, %rdi
	movq %rdi, -8(%rbp)
	movq $1, %rsi
	movq -8(%rbp), %rdi
	cmpq %rsi, %rdi
	sete %r11b
	movzbq %r11b, %r13
	movq 24(%rbx), %rsi
	movq $0, %rdi
	movslq (%rdi,%rsi), %r15
	movq $1, %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r14
	movl %r15d, 0(%r14)
	movq %r12, 8(%r14)
	movq $1, %r12
	movq 24(%rbx), %rsi
	movq $8, %rdi
	movslq (%rdi,%rsi), %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %r12, 0(%rdi)
	movl %r15d, 8(%rdi)
	cmpq $0, %r13
	movq %r14, %r11
	movq %rdi, %r13
	cmovne %r11, %r13
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $1, %rdi
	movq %rdi, 0(%r12)
	movq %rbx, %rsi
	movq $8, %rdi
	movq %rsi, (%r12,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq %r14, %rdi
	movq %r12, %rsi
	callq _list__list____init____class_2
	movq $44, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r14, %rsi
	movq $12, %rdx
	movq %r13, %rcx
	movq -8(%rbp), %r8
	callq _uop__Uop____init____f32
	movq %rbx, %rax
	jmp _uop__Uop__sum__f32_epilogue
_uop__Uop__sum__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_uop__Uop__toposort__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_uop__Uop__toposort__f32_L0:
	movq %rdi, %r12
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $0, %rdi
	movq %rdi, 0(%r13)
	movq $28, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq %r14, %rdi
	movq %rbx, %rsi
	movq %r13, %rdx
	callq _dict__dict____init____class_2_bool
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $0, %rdi
	movq %rdi, 0(%r13)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r13, %rsi
	callq _list__list____init____class_2
	movq %r12, %rdi
	movq %r14, %rsi
	movq %rbx, %rdx
	callq _uop__Uop___visit
	movq %rbx, %rax
	jmp _uop__Uop__toposort__f32_epilogue
_uop__Uop__toposort__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict____init____class_2_f32_class_2_f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict____init____class_2_f32_class_2_f32_L0:
	movq %rdi, %r15
	movq %rsi, %r14
	movq %rdx, %rdi
	movq %rdi, -8(%rbp)
	movslq 0(%r14), %rsi
	movq $2, %rdi
	imulq %rdi, %rsi
	movq $1, %rdi
	movq %rsi, %rbx
	addq %rdi, %rbx
	movq $8, %rdi
	movq %rbx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rbx, 0(%rdi)
	movq %rdi, 0(%r15)
	movq $8, %rdi
	movq %rbx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rbx, 0(%rdi)
	movq %rdi, 8(%r15)
	movq $8, %rdi
	addq %rbx, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rbx, 0(%rdi)
	movq %rdi, 16(%r15)
	movq $0, %rdi
	movl %edi, 24(%r15)
	movq $0, %r9
	movq $0, %r8
	jmp _dict__dict____init____class_2_f32_class_2_f32_L1
_dict__dict____init____class_2_f32_class_2_f32_L1:
	cmpq %rbx, %r8
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict____init____class_2_f32_class_2_f32_L2
	jmp _dict__dict____init____class_2_f32_class_2_f32_L3
_dict__dict____init____class_2_f32_class_2_f32_L2:
	movq %r9, %rcx
	addq %r8, %rcx
	movq $0, %rdx
	movq 16(%r15), %rsi
	movq $8, %rdi
	addq %rcx, %rdi
	movb %dl, (%rsi,%rdi)
	movq $1, %rdi
	addq %rdi, %r8
	jmp _dict__dict____init____class_2_f32_class_2_f32_L1
_dict__dict____init____class_2_f32_class_2_f32_L3:
	movslq 0(%r14), %rdi
	movq $0, %r13
	movq %rdi, %r12
	movq $0, %rbx
	jmp _dict__dict____init____class_2_f32_class_2_f32_L4
_dict__dict____init____class_2_f32_class_2_f32_L4:
	cmpq %r12, %rbx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict____init____class_2_f32_class_2_f32_L5
	jmp _dict__dict____init____class_2_f32_class_2_f32_L6
_dict__dict____init____class_2_f32_class_2_f32_L5:
	movq %r13, %rcx
	addq %rbx, %rcx
	movq $8, %rdi
	movq %rcx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rdi, %rsi
	movq -8(%rbp), %rdi
	movq (%rsi,%rdi), %rdx
	movq $8, %rdi
	movq %rcx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%r14), %rsi
	movq %r15, %rdi
	callq _dict__dict____setitem____class_2_f32_class_2_f32
	movq $1, %rdi
	addq %rbx, %rdi
	movq %rdi, %rbx
	jmp _dict__dict____init____class_2_f32_class_2_f32_L4
_dict__dict____init____class_2_f32_class_2_f32_L6:
	jmp _dict__dict____init____class_2_f32_class_2_f32_epilogue
_dict__dict____init____class_2_f32_class_2_f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict____getitem____class_2_f32_class_2_f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict____getitem____class_2_f32_class_2_f32_L0:
	movq %rdi, %rbx
	movq %rbx, %rdi
	callq _dict__dict___get__class_2_f32_class_2_f32
	movq %rax, %rsi
	movq 8(%rbx), %rdx
	movq $8, %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rdx), %rdi
	movq %rdi, %rax
	jmp _dict__dict____getitem____class_2_f32_class_2_f32_epilogue
_dict__dict____getitem____class_2_f32_class_2_f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_backward__grad_rule__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_backward__grad_rule__f32_L0:
	movq %rdi, %r12
	movq %rsi, %rbx
	movq 16(%r12), %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _backward__grad_rule__f32_L1
	jmp _backward__grad_rule__f32_L2
_backward__grad_rule__f32_L1:
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $0, %rdi
	movq %rdi, 0(%r12)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r12, %rsi
	callq _list__list____init____union_class_2_f32_none
	movq %rbx, %rax
	jmp _backward__grad_rule__f32_epilogue
_backward__grad_rule__f32_L2:
	movq 16(%r12), %rsi
	movq $2, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _backward__grad_rule__f32_L4
	jmp _backward__grad_rule__f32_L5
_backward__grad_rule__f32_L3:
_backward__grad_rule__f32_L4:
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $2, %rdi
	movq %rdi, 0(%r12)
	movq %rbx, %rsi
	movq $8, %rdi
	movq %rsi, (%r12,%rdi)
	movq %rbx, %rsi
	movq $16, %rdi
	movq %rsi, (%r12,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r12, %rsi
	callq _list__list____init____union_class_2_f32_none
	movq %rbx, %rax
	jmp _backward__grad_rule__f32_epilogue
_backward__grad_rule__f32_L5:
	movq 16(%r12), %rsi
	movq $3, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _backward__grad_rule__f32_L7
	jmp _backward__grad_rule__f32_L8
_backward__grad_rule__f32_L6:
	jmp _backward__grad_rule__f32_L3
_backward__grad_rule__f32_L7:
	movq %rbx, %rdi
	callq _uop__Uop____neg____f32
	movq %rax, %r13
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $2, %rdi
	movq %rdi, 0(%r12)
	movq %rbx, %rsi
	movq $8, %rdi
	movq %rsi, (%r12,%rdi)
	movq $16, %rdi
	movq %r13, (%r12,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r12, %rsi
	callq _list__list____init____union_class_2_f32_none
	movq %rbx, %rax
	jmp _backward__grad_rule__f32_epilogue
_backward__grad_rule__f32_L8:
	movq 16(%r12), %rsi
	movq $4, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _backward__grad_rule__f32_L10
	jmp _backward__grad_rule__f32_L11
_backward__grad_rule__f32_L9:
	jmp _backward__grad_rule__f32_L6
_backward__grad_rule__f32_L10:
	movq 0(%r12), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %r14
	movq 0(%r12), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rsi
	movq %rbx, %rdi
	callq _uop__Uop____mul____f32
	movq %rax, %r13
	movq %rbx, %rdi
	movq %r14, %rsi
	callq _uop__Uop____mul____f32
	movq %rax, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $2, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rdi
	movq %r13, (%rbx,%rdi)
	movq $16, %rdi
	movq %r12, (%rbx,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %rbx, %rsi
	callq _list__list____init____union_class_2_f32_none
	movq %r12, %rax
	jmp _backward__grad_rule__f32_epilogue
_backward__grad_rule__f32_L11:
	movq 16(%r12), %rsi
	movq $5, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _backward__grad_rule__f32_L13
	jmp _backward__grad_rule__f32_L14
_backward__grad_rule__f32_L12:
	jmp _backward__grad_rule__f32_L9
_backward__grad_rule__f32_L13:
	movq 0(%r12), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %r14
	movq 0(%r12), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %r15
	movq 24(%r15), %rdi
	movl $1073741824, %r11d
	movd %r11d, %xmm1
	callq _uop__Uop__fill__f32
	movq %rax, %r12
	movq %rbx, %rdi
	movq %r15, %rsi
	callq _uop__Uop____truediv____f32
	movq %rax, %r13
	movq %rbx, %rdi
	movq %r14, %rsi
	callq _uop__Uop____mul____f32
	movq %rax, %rdi
	callq _uop__Uop____neg____f32
	movq %rax, %rbx
	movq %r15, %rdi
	movq %r12, %rsi
	callq _uop__Uop____pow____f32
	movq %rax, %rsi
	movq %rbx, %rdi
	callq _uop__Uop____truediv____f32
	movq %rax, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $2, %rdi
	movq %rdi, 0(%rbx)
	movq %r13, %rsi
	movq $8, %rdi
	movq %rsi, (%rbx,%rdi)
	movq $16, %rdi
	movq %r12, (%rbx,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %rbx, %rsi
	callq _list__list____init____union_class_2_f32_none
	movq %r12, %rax
	jmp _backward__grad_rule__f32_epilogue
_backward__grad_rule__f32_L14:
	movq 16(%r12), %rsi
	movq $6, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _backward__grad_rule__f32_L16
	jmp _backward__grad_rule__f32_L17
_backward__grad_rule__f32_L15:
	jmp _backward__grad_rule__f32_L12
_backward__grad_rule__f32_L16:
	movq 0(%r12), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %r14
	movq 0(%r12), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _uop__Uop__transpose__f32
	movq %rax, %rsi
	movq %rbx, %rdi
	callq _uop__Uop____matmul____f32
	movq %rax, %r13
	movq %r14, %rdi
	callq _uop__Uop__transpose__f32
	movq %rax, %rdi
	movq %rbx, %rsi
	callq _uop__Uop____matmul____f32
	movq %rax, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $2, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rdi
	movq %r13, (%rbx,%rdi)
	movq $16, %rdi
	movq %r12, (%rbx,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %rbx, %rsi
	callq _list__list____init____union_class_2_f32_none
	movq %r12, %rax
	jmp _backward__grad_rule__f32_epilogue
_backward__grad_rule__f32_L17:
	movq 16(%r12), %rsi
	movq $7, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _backward__grad_rule__f32_L19
	jmp _backward__grad_rule__f32_L20
_backward__grad_rule__f32_L18:
	jmp _backward__grad_rule__f32_L15
_backward__grad_rule__f32_L19:
	movq 0(%r12), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %r14
	movq 0(%r12), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _uop__Uop__transpose__f32
	movq %rax, %rsi
	movq %rbx, %rdi
	callq _uop__Uop__tile_matmul__f32
	movq %rax, %r13
	movq %r14, %rdi
	callq _uop__Uop__transpose__f32
	movq %rax, %rdi
	movq %rbx, %rsi
	callq _uop__Uop__tile_matmul__f32
	movq %rax, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $2, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rdi
	movq %r13, (%rbx,%rdi)
	movq $16, %rdi
	movq %r12, (%rbx,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %rbx, %rsi
	callq _list__list____init____union_class_2_f32_none
	movq %r12, %rax
	jmp _backward__grad_rule__f32_epilogue
_backward__grad_rule__f32_L20:
	movq 16(%r12), %rsi
	movq $18, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _backward__grad_rule__f32_L22
	jmp _backward__grad_rule__f32_L23
_backward__grad_rule__f32_L21:
	jmp _backward__grad_rule__f32_L18
_backward__grad_rule__f32_L22:
	movq 0(%r12), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %r14
	movq 24(%r12), %rdi
	movl $0, %r11d
	movd %r11d, %xmm1
	callq _uop__Uop__fill__f32
	movq %rax, %r12
	movq %r14, %rdi
	movq %rbx, %rsi
	movq %r12, %rdx
	callq _uop__Uop__where__f32
	movq %rax, %r13
	movq %r14, %rdi
	movq %r12, %rsi
	movq %rbx, %rdx
	callq _uop__Uop__where__f32
	movq %rax, %r12
	movq $32, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $3, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rsi
	movq $0, %rdi
	movq %rdi, (%rbx,%rsi)
	movq $16, %rdi
	movq %r13, (%rbx,%rdi)
	movq $24, %rdi
	movq %r12, (%rbx,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %rbx, %rsi
	callq _list__list____init____union_class_2_f32_none
	movq %r12, %rax
	jmp _backward__grad_rule__f32_epilogue
_backward__grad_rule__f32_L23:
	movq 16(%r12), %rsi
	movq $19, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _backward__grad_rule__f32_L25
	jmp _backward__grad_rule__f32_L26
_backward__grad_rule__f32_L24:
	jmp _backward__grad_rule__f32_L21
_backward__grad_rule__f32_L25:
	jmp _backward__grad_rule__f32_L27
_backward__grad_rule__f32_L26:
	movq 16(%r12), %rsi
	movq $10, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _backward__grad_rule__f32_L28
	jmp _backward__grad_rule__f32_L29
_backward__grad_rule__f32_L27:
	jmp _backward__grad_rule__f32_L24
_backward__grad_rule__f32_L28:
	movq %rbx, %rdi
	movq %r12, %rsi
	callq _uop__Uop____mul____f32
	movq %rax, %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $1, %rdi
	movq %rdi, 0(%r12)
	movq $8, %rdi
	movq %rbx, (%r12,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r12, %rsi
	callq _list__list____init____union_class_2_f32_none
	movq %rbx, %rax
	jmp _backward__grad_rule__f32_epilogue
_backward__grad_rule__f32_L29:
	movq 16(%r12), %rsi
	movq $12, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _backward__grad_rule__f32_L31
	jmp _backward__grad_rule__f32_L32
_backward__grad_rule__f32_L30:
	jmp _backward__grad_rule__f32_L27
_backward__grad_rule__f32_L31:
	movq 0(%r12), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	movq 24(%rdi), %rsi
	movq %rbx, %rdi
	callq _uop__Uop__broadcast_to__f32
	movq %rax, %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $1, %rdi
	movq %rdi, 0(%r12)
	movq $8, %rdi
	movq %rbx, (%r12,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r12, %rsi
	callq _list__list____init____union_class_2_f32_none
	movq %rbx, %rax
	jmp _backward__grad_rule__f32_epilogue
_backward__grad_rule__f32_L32:
	movq 16(%r12), %rsi
	movq $13, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _backward__grad_rule__f32_L34
	jmp _backward__grad_rule__f32_L35
_backward__grad_rule__f32_L33:
	jmp _backward__grad_rule__f32_L30
_backward__grad_rule__f32_L34:
	jmp _backward__grad_rule__f32_L36
_backward__grad_rule__f32_L35:
	movq 16(%r12), %rsi
	movq $16, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _backward__grad_rule__f32_L37
	jmp _backward__grad_rule__f32_L38
_backward__grad_rule__f32_L36:
	jmp _backward__grad_rule__f32_L33
_backward__grad_rule__f32_L37:
	movq 0(%r12), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %r13
	movq 24(%r13), %rsi
	movq $0, %rdi
	movslq (%rdi,%rsi), %rsi
	movq $1, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdx
	movq 24(%r12), %rsi
	movq $0, %rdi
	movslq (%rdi,%rsi), %rsi
	movq $1, %rdi
	cmpq %rdi, %rsi
	setne %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _backward__grad_rule__f32_L40
	jmp _backward__grad_rule__f32_L41
_backward__grad_rule__f32_L38:
	movq 16(%r12), %rsi
	movq $17, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _backward__grad_rule__f32_L46
	jmp _backward__grad_rule__f32_L47
_backward__grad_rule__f32_L39:
	jmp _backward__grad_rule__f32_L36
_backward__grad_rule__f32_L40:
	movq %rbx, %rdi
	movq $0, %rsi
	callq _uop__Uop__sum__f32
	movq %rax, %rbx
	jmp _backward__grad_rule__f32_L42
_backward__grad_rule__f32_L41:
	jmp _backward__grad_rule__f32_L42
_backward__grad_rule__f32_L42:
	movq 24(%r13), %rsi
	movq $8, %rdi
	movslq (%rdi,%rsi), %rsi
	movq $1, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdx
	movq 24(%r12), %rsi
	movq $8, %rdi
	movslq (%rdi,%rsi), %rsi
	movq $1, %rdi
	cmpq %rdi, %rsi
	setne %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _backward__grad_rule__f32_L43
	jmp _backward__grad_rule__f32_L44
_backward__grad_rule__f32_L43:
	movq %rbx, %rdi
	movq $1, %rsi
	callq _uop__Uop__sum__f32
	movq %rax, %rbx
	jmp _backward__grad_rule__f32_L45
_backward__grad_rule__f32_L44:
	jmp _backward__grad_rule__f32_L45
_backward__grad_rule__f32_L45:
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $1, %rdi
	movq %rdi, 0(%r12)
	movq $8, %rdi
	movq %rbx, (%r12,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r12, %rsi
	callq _list__list____init____union_class_2_f32_none
	movq %rbx, %rax
	jmp _backward__grad_rule__f32_epilogue
_backward__grad_rule__f32_L46:
	movq %rbx, %rdi
	callq _uop__Uop__transpose__f32
	movq %rax, %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $1, %rdi
	movq %rdi, 0(%r12)
	movq $8, %rdi
	movq %rbx, (%r12,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r12, %rsi
	callq _list__list____init____union_class_2_f32_none
	movq %rbx, %rax
	jmp _backward__grad_rule__f32_epilogue
_backward__grad_rule__f32_L47:
	jmp _backward__grad_rule__f32_L48
_backward__grad_rule__f32_L48:
	jmp _backward__grad_rule__f32_L39
_backward__grad_rule__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list____init____class_2:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list____init____class_2_L0:
	movq %rdi, %rdx
	movq %rsi, %rdi
	movq %rdi, 0(%rdx)
	movslq 0(%rdi), %rdi
	movl %edi, 8(%rdx)
	jmp _list__list____init____class_2_epilogue
_list__list____init____class_2_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_uop__Uop____init____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_uop__Uop____init____f32_L0:
	movq %rdi, %rbx
	movq %rdx, %r13
	movq %rcx, %r12
	movq %r8, %rdi
	movq %rdi, -8(%rbp)
	movq %rsi, 0(%rbx)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $0, %rdi
	movq %rdi, 0(%r14)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq %r15, %rdi
	movq %r14, %rsi
	callq _list__list____init____class_4_f32
	movq %r15, 8(%rbx)
	movq %r13, 16(%rbx)
	movq %r12, 24(%rbx)
	movq -8(%rbp), %rdi
	movl %edi, 32(%rbx)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $0, %rdi
	movq %rdi, 0(%r13)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r13, %rsi
	callq _list__list____init____class_3_f32
	movq %r12, 36(%rbx)
	jmp _uop__Uop____init____f32_epilogue
_uop__Uop____init____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict____setitem____class_2_f32_class_2_f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict____setitem____class_2_f32_class_2_f32_L0:
	movq %rdi, %rbx
	movq %rsi, %r13
	movq %rdx, %r12
	movslq 24(%rbx), %rsi
	movq $1, %rdi
	addq %rdi, %rsi
	movq $10, %rdi
	movq %rsi, %rdx
	imulq %rdi, %rdx
	movq 8(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $7, %rdi
	imulq %rsi, %rdi
	cmpq %rdi, %rdx
	setge %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict____setitem____class_2_f32_class_2_f32_L1
	jmp _dict__dict____setitem____class_2_f32_class_2_f32_L2
_dict__dict____setitem____class_2_f32_class_2_f32_L1:
	movq %rbx, %rdi
	callq _dict__dict___grow__class_2_f32_class_2_f32
	jmp _dict__dict____setitem____class_2_f32_class_2_f32_L3
_dict__dict____setitem____class_2_f32_class_2_f32_L2:
	jmp _dict__dict____setitem____class_2_f32_class_2_f32_L3
_dict__dict____setitem____class_2_f32_class_2_f32_L3:
	movq %rbx, %rdi
	movq %r13, %rsi
	callq _dict__dict___get__class_2_f32_class_2_f32
	movq %rax, %rdx
	movq 0(%rbx), %rcx
	movq $8, %rdi
	movq %rdx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %r13, (%rcx,%rdi)
	movq 8(%rbx), %rcx
	movq $8, %rdi
	movq %rdx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %r12, (%rcx,%rdi)
	movq $1, %rcx
	movq 16(%rbx), %rsi
	movq $8, %rdi
	addq %rdx, %rdi
	movb %cl, (%rsi,%rdi)
	movslq 24(%rbx), %rsi
	movq $1, %rdi
	addq %rsi, %rdi
	movl %edi, 24(%rbx)
	jmp _dict__dict____setitem____class_2_f32_class_2_f32_epilogue
_dict__dict____setitem____class_2_f32_class_2_f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list____init_____i32_class_4_f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list____init_____i32_class_4_f32_L0:
	movq %rdi, %rdx
	movq %rsi, %rdi
	movq %rdi, 0(%rdx)
	movslq 0(%rdi), %rdi
	movl %edi, 8(%rdx)
	jmp _list__list____init_____i32_class_4_f32_epilogue
_list__list____init_____i32_class_4_f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list__append___i32_class_4_f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list__append___i32_class_4_f32_L0:
	movq %rdi, %r12
	movq %rsi, %rbx
	movslq 8(%r12), %rsi
	movq 0(%r12), %rdi
	movslq 0(%rdi), %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _list__list__append___i32_class_4_f32_L1
	jmp _list__list__append___i32_class_4_f32_L2
_list__list__append___i32_class_4_f32_L1:
	movq %r12, %rdi
	callq _list__list___grow___i32_class_4_f32
	jmp _list__list__append___i32_class_4_f32_L3
_list__list__append___i32_class_4_f32_L2:
	jmp _list__list__append___i32_class_4_f32_L3
_list__list__append___i32_class_4_f32_L3:
	movslq 8(%r12), %rsi
	movq 0(%r12), %rdx
	movq $8, %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %rbx, (%rdx,%rdi)
	movslq 8(%r12), %rsi
	movq $1, %rdi
	addq %rsi, %rdi
	movl %edi, 8(%r12)
	jmp _list__list__append___i32_class_4_f32_epilogue
_list__list__append___i32_class_4_f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__sub_mul_inplace__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__sub_mul_inplace__f32_L0:
	movq %rdi, -8(%rbp)
	movq %rsi, %rdi
	movq %rdi, -24(%rbp)
	movq %rdx, %rdi
	movq %rdi, -32(%rbp)
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %r13
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -16(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -16(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq $24, %rdi
	movq %rdi, 0(%r15)
	movq $1, %rdi
	movq %rdi, 8(%r15)
	movq %rbx, 16(%r15)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $96, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -8(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r15, 16(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r14, 40(%rbx)
	movq -24(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r13, 64(%rbx)
	movq -32(%rbp), %rdi
	movq %rdi, 72(%rbx)
	movq $24, %rdi
	movq %rdi, 80(%rbx)
	movq %r12, 88(%rbx)
	movq $184, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $115, %rdi
	movb %dil, 80(%rcx)
	movq $117, %rdi
	movb %dil, 88(%rcx)
	movq $98, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $109, %rdi
	movb %dil, 112(%rcx)
	movq $117, %rdi
	movb %dil, 120(%rcx)
	movq $108, %rdi
	movb %dil, 128(%rcx)
	movq $95, %rdi
	movb %dil, 136(%rcx)
	movq $95, %rdi
	movb %dil, 144(%rcx)
	movq $102, %rdi
	movb %dil, 152(%rcx)
	movq $51, %rdi
	movb %dil, 160(%rcx)
	movq $50, %rdi
	movb %dil, 168(%rcx)
	movq $0, %rdi
	movb %dil, 176(%rcx)
	movq %rbx, %rdi
	movq $4, %rsi
	movq -16(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	jmp _data__TensorData__sub_mul_inplace__f32_epilogue
_data__TensorData__sub_mul_inplace__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict____setitem____i64__i32_i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict____setitem____i64__i32_i32_L0:
	movq %rdi, %rbx
	movq %rsi, %r13
	movq %rdx, %r12
	movslq 24(%rbx), %rsi
	movq $1, %rdi
	addq %rdi, %rsi
	movq $10, %rdi
	movq %rsi, %rdx
	imulq %rdi, %rdx
	movq 8(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $7, %rdi
	imulq %rsi, %rdi
	cmpq %rdi, %rdx
	setge %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict____setitem____i64__i32_i32_L1
	jmp _dict__dict____setitem____i64__i32_i32_L2
_dict__dict____setitem____i64__i32_i32_L1:
	movq %rbx, %rdi
	callq _dict__dict___grow__i64__i32_i32
	jmp _dict__dict____setitem____i64__i32_i32_L3
_dict__dict____setitem____i64__i32_i32_L2:
	jmp _dict__dict____setitem____i64__i32_i32_L3
_dict__dict____setitem____i64__i32_i32_L3:
	movq %rbx, %rdi
	movq %r13, %rsi
	callq _dict__dict___get__i64__i32_i32
	movq %rax, %rdx
	movq 0(%rbx), %rcx
	movq $8, %rdi
	movq %rdx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %r13, (%rcx,%rdi)
	movq 8(%rbx), %rcx
	movq $8, %rdi
	movq %rdx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %r12, (%rcx,%rdi)
	movq $1, %rcx
	movq 16(%rbx), %rsi
	movq $8, %rdi
	addq %rdx, %rdi
	movb %cl, (%rsi,%rdi)
	movslq 24(%rbx), %rsi
	movq $1, %rdi
	addq %rsi, %rdi
	movl %edi, 24(%rbx)
	jmp _dict__dict____setitem____i64__i32_i32_epilogue
_dict__dict____setitem____i64__i32_i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict___grow__class_2_bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict___grow__class_2_bool_L0:
	movq %rdi, %r15
	movq 0(%r15), %r14
	movq 8(%r15), %rdi
	movq %rdi, -16(%rbp)
	movq 16(%r15), %rdi
	movq %rdi, -8(%rbp)
	movslq 0(%r14), %rbx
	movq $2, %rdi
	movq %rbx, %rsi
	imulq %rdi, %rsi
	movq $1, %rdi
	movq %rsi, %r12
	addq %rdi, %r12
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %r12, 0(%rdi)
	movq %rdi, 0(%r15)
	movq $8, %rdi
	addq %r12, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %r12, 0(%rdi)
	movq %rdi, 8(%r15)
	movq $8, %rdi
	addq %r12, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %r12, 0(%rdi)
	movq %rdi, 16(%r15)
	movq $0, %rdi
	movq %rdi, 24(%r15)
	movq $0, %r9
	movq $0, %r8
	jmp _dict__dict___grow__class_2_bool_L1
_dict__dict___grow__class_2_bool_L1:
	cmpq %r12, %r8
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict___grow__class_2_bool_L2
	jmp _dict__dict___grow__class_2_bool_L3
_dict__dict___grow__class_2_bool_L2:
	movq %r9, %rcx
	addq %r8, %rcx
	movq $0, %rdx
	movq 16(%r15), %rsi
	movq $8, %rdi
	addq %rcx, %rdi
	movb %dl, (%rsi,%rdi)
	movq $1, %rdi
	addq %rdi, %r8
	jmp _dict__dict___grow__class_2_bool_L1
_dict__dict___grow__class_2_bool_L3:
	movq $0, %r13
	movq %rbx, %r12
	movq $0, %rbx
	jmp _dict__dict___grow__class_2_bool_L4
_dict__dict___grow__class_2_bool_L4:
	cmpq %r12, %rbx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict___grow__class_2_bool_L5
	jmp _dict__dict___grow__class_2_bool_L6
_dict__dict___grow__class_2_bool_L5:
	movq %r13, %rdx
	addq %rbx, %rdx
	movq $8, %rdi
	movq %rdx, %rsi
	addq %rdi, %rsi
	movq -8(%rbp), %rdi
	movzbq (%rsi,%rdi), %rdi
	cmpq $0, %rdi
	jne _dict__dict___grow__class_2_bool_L7
	jmp _dict__dict___grow__class_2_bool_L8
_dict__dict___grow__class_2_bool_L6:
	jmp _dict__dict___grow__class_2_bool_epilogue
_dict__dict___grow__class_2_bool_L7:
	movq $8, %rdi
	movq %rdx, %rsi
	addq %rdi, %rsi
	movq -16(%rbp), %rdi
	movzbq (%rsi,%rdi), %rcx
	movq $8, %rdi
	movq %rdx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%r14), %rsi
	movq %r15, %rdi
	movq %rcx, %rdx
	callq _dict__dict____setitem____class_2_bool
	jmp _dict__dict___grow__class_2_bool_L9
_dict__dict___grow__class_2_bool_L8:
	jmp _dict__dict___grow__class_2_bool_L9
_dict__dict___grow__class_2_bool_L9:
	movq $1, %rdi
	addq %rbx, %rdi
	movq %rdi, %rbx
	jmp _dict__dict___grow__class_2_bool_L4
_dict__dict___grow__class_2_bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict___get__class_2_bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict___get__class_2_bool_L0:
	movq %rdi, %rcx
	movq %rsi, %r8
	movq 8(%rcx), %rdi
	movslq 0(%rdi), %rdx
	pushq %rax
	pushq %rdx
	movq %rdx, %r11
	movq %r8, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %r9
	jmp _dict__dict___get__class_2_bool_L1
_dict__dict___get__class_2_bool_L1:
	movq 16(%rcx), %rsi
	movq $8, %rdi
	addq %r9, %rdi
	movzbq (%rdi,%rsi), %rdi
	cmpq $0, %rdi
	jne _dict__dict___get__class_2_bool_L2
	jmp _dict__dict___get__class_2_bool_L3
_dict__dict___get__class_2_bool_L2:
	movq 0(%rcx), %rax
	movq $8, %rdi
	movq %r9, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rax), %rdi
	cmpq %r8, %rdi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict___get__class_2_bool_L4
	jmp _dict__dict___get__class_2_bool_L5
_dict__dict___get__class_2_bool_L3:
	movq %r9, %rax
	jmp _dict__dict___get__class_2_bool_epilogue
_dict__dict___get__class_2_bool_L4:
	movq %r9, %rax
	jmp _dict__dict___get__class_2_bool_epilogue
_dict__dict___get__class_2_bool_L5:
	jmp _dict__dict___get__class_2_bool_L6
_dict__dict___get__class_2_bool_L6:
	movq $1, %rdi
	addq %r9, %rdi
	pushq %rax
	pushq %rdx
	movq %rdx, %r11
	movq %rdi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %r9
	jmp _dict__dict___get__class_2_bool_L1
_dict__dict___get__class_2_bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list___grow__class_2:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list___grow__class_2_L0:
	movq %rdi, %rbx
	movq 0(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $8, %rdi
	cmpq %rdi, %rsi
	setl %r11b
	movzbq %r11b, %rdx
	movq 0(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $2, %rdi
	imulq %rsi, %rdi
	cmpq $0, %rdx
movq $8, %r11
	movq %rdi, %r12
	cmovne %r11, %r12
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %r8
	movq %r12, 0(%r8)
	movslq 8(%rbx), %r9
	movq $0, %rcx
	movq $0, %rdx
	jmp _list__list___grow__class_2_L1
_list__list___grow__class_2_L1:
	cmpq %r9, %rdx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _list__list___grow__class_2_L2
	jmp _list__list___grow__class_2_L3
_list__list___grow__class_2_L2:
	movq %rcx, %r10
	addq %rdx, %r10
	movq 0(%rbx), %rax
	movq $8, %rdi
	movq %r10, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rax), %rax
	movq $8, %rdi
	movq %r10, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %rax, (%r8,%rdi)
	movq $1, %rdi
	addq %rdi, %rdx
	jmp _list__list___grow__class_2_L1
_list__list___grow__class_2_L3:
	movq %r8, 0(%rbx)
	jmp _list__list___grow__class_2_epilogue
_list__list___grow__class_2_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list____init____class_2_f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list____init____class_2_f32_L0:
	movq %rdi, %rdx
	movq %rsi, %rdi
	movq %rdi, 0(%rdx)
	movslq 0(%rdi), %rdi
	movl %edi, 8(%rdx)
	jmp _list__list____init____class_2_f32_epilogue
_list__list____init____class_2_f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list__append__class_4_f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list__append__class_4_f32_L0:
	movq %rdi, %r12
	movq %rsi, %rbx
	movslq 8(%r12), %rsi
	movq 0(%r12), %rdi
	movslq 0(%rdi), %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _list__list__append__class_4_f32_L1
	jmp _list__list__append__class_4_f32_L2
_list__list__append__class_4_f32_L1:
	movq %r12, %rdi
	callq _list__list___grow__class_4_f32
	jmp _list__list__append__class_4_f32_L3
_list__list__append__class_4_f32_L2:
	jmp _list__list__append__class_4_f32_L3
_list__list__append__class_4_f32_L3:
	movslq 8(%r12), %rsi
	movq 0(%r12), %rdx
	movq $8, %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %rbx, (%rdx,%rdi)
	movslq 8(%r12), %rsi
	movq $1, %rdi
	addq %rsi, %rdi
	movl %edi, 8(%r12)
	jmp _list__list__append__class_4_f32_epilogue
_list__list__append__class_4_f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_uop__Uop__broadcast_to__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_uop__Uop__broadcast_to__f32_L0:
	movq %rdi, %r12
	movq %rsi, %r13
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $1, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rdi
	movq %r12, (%rbx,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %rbx, %rsi
	callq _list__list____init____class_2
	movq $44, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r12, %rsi
	movq $16, %rdx
	movq %r13, %rcx
	movq $0, %r8
	callq _uop__Uop____init____f32
	movq %rbx, %rax
	jmp _uop__Uop__broadcast_to__f32_epilogue
_uop__Uop__broadcast_to__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L0:
	movq %rdi, %r15
	movq 0(%r15), %r14
	movq 8(%r15), %rdi
	movq %rdi, -16(%rbp)
	movq 16(%r15), %rdi
	movq %rdi, -8(%rbp)
	movslq 0(%r14), %rbx
	movq $2, %rdi
	movq %rbx, %rsi
	imulq %rdi, %rsi
	movq $1, %rdi
	movq %rsi, %r12
	addq %rdi, %r12
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %r12, 0(%rdi)
	movq %rdi, 0(%r15)
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %r12, 0(%rdi)
	movq %rdi, 8(%r15)
	movq $8, %rdi
	addq %r12, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %r12, 0(%rdi)
	movq %rdi, 16(%r15)
	movq $0, %rdi
	movq %rdi, 24(%r15)
	movq $0, %r9
	movq $0, %r8
	jmp _dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L1
_dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L1:
	cmpq %r12, %r8
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L2
	jmp _dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L3
_dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L2:
	movq %r9, %rcx
	addq %r8, %rcx
	movq $0, %rdx
	movq 16(%r15), %rsi
	movq $8, %rdi
	addq %rcx, %rdi
	movb %dl, (%rsi,%rdi)
	movq $1, %rdi
	addq %rdi, %r8
	jmp _dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L1
_dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L3:
	movq $0, %r13
	movq %rbx, %r12
	movq $0, %rbx
	jmp _dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L4
_dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L4:
	cmpq %r12, %rbx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L5
	jmp _dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L6
_dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L5:
	movq %r13, %rdx
	addq %rbx, %rdx
	movq $8, %rdi
	movq %rdx, %rsi
	addq %rdi, %rsi
	movq -8(%rbp), %rdi
	movzbq (%rsi,%rdi), %rdi
	cmpq $0, %rdi
	jne _dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L7
	jmp _dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L8
_dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L6:
	jmp _dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_epilogue
_dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L7:
	movq $8, %rdi
	movq %rdx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rdi, %rsi
	movq -16(%rbp), %rdi
	movq (%rsi,%rdi), %rcx
	movq $8, %rdi
	movq %rdx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%r14), %rsi
	movq %r15, %rdi
	movq %rcx, %rdx
	callq _dict__dict____setitem____class_20_union_class_15_class_20class_15_class_20class_20_class_20
	jmp _dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L9
_dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L8:
	jmp _dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L9
_dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L9:
	movq $1, %rdi
	addq %rbx, %rdi
	movq %rdi, %rbx
	jmp _dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L4
_dict__dict___grow__class_20_union_class_15_class_20class_15_class_20class_20_class_20_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict___get__class_20_union_class_15_class_20class_15_class_20class_20_class_20:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict___get__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L0:
	movq %rdi, %r14
	movq %rsi, %r13
	movq 8(%r14), %rdi
	movslq 0(%rdi), %r12
	movq %r13, %rdi
	callq _str__str____hash__
	movq %rax, %rdi
	pushq %rax
	pushq %rdx
	movq %r12, %r11
	movq %rdi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rbx
	jmp _dict__dict___get__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L1
_dict__dict___get__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L1:
	movq 16(%r14), %rsi
	movq $8, %rdi
	addq %rbx, %rdi
	movzbq (%rdi,%rsi), %rdi
	cmpq $0, %rdi
	jne _dict__dict___get__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L2
	jmp _dict__dict___get__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L3
_dict__dict___get__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L2:
	movq 0(%r14), %rdx
	movq $8, %rdi
	movq %rbx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rdx), %rdi
	movq %r13, %rsi
	callq _str__str____eq__
	movq %rax, %rdi
	cmpq $0, %rdi
	jne _dict__dict___get__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L4
	jmp _dict__dict___get__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L5
_dict__dict___get__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L3:
	movq %rbx, %rax
	jmp _dict__dict___get__class_20_union_class_15_class_20class_15_class_20class_20_class_20_epilogue
_dict__dict___get__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L4:
	movq %rbx, %rax
	jmp _dict__dict___get__class_20_union_class_15_class_20class_15_class_20class_20_class_20_epilogue
_dict__dict___get__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L5:
	jmp _dict__dict___get__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L6
_dict__dict___get__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L6:
	movq $1, %rdi
	addq %rbx, %rdi
	pushq %rax
	pushq %rdx
	movq %r12, %r11
	movq %rdi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rbx
	jmp _dict__dict___get__class_20_union_class_15_class_20class_15_class_20class_20_class_20_L1
_dict__dict___get__class_20_union_class_15_class_20class_15_class_20class_20_class_20_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict___grow__class_20_class_15_class_20class_20:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict___grow__class_20_class_15_class_20class_20_L0:
	movq %rdi, %r15
	movq 0(%r15), %r14
	movq 8(%r15), %rdi
	movq %rdi, -8(%rbp)
	movq 16(%r15), %rdi
	movq %rdi, -16(%rbp)
	movslq 0(%r14), %rbx
	movq $2, %rdi
	movq %rbx, %rsi
	imulq %rdi, %rsi
	movq $1, %rdi
	movq %rsi, %r12
	addq %rdi, %r12
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %r12, 0(%rdi)
	movq %rdi, 0(%r15)
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %r12, 0(%rdi)
	movq %rdi, 8(%r15)
	movq $8, %rdi
	addq %r12, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %r12, 0(%rdi)
	movq %rdi, 16(%r15)
	movq $0, %rdi
	movq %rdi, 24(%r15)
	movq $0, %r9
	movq $0, %r8
	jmp _dict__dict___grow__class_20_class_15_class_20class_20_L1
_dict__dict___grow__class_20_class_15_class_20class_20_L1:
	cmpq %r12, %r8
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict___grow__class_20_class_15_class_20class_20_L2
	jmp _dict__dict___grow__class_20_class_15_class_20class_20_L3
_dict__dict___grow__class_20_class_15_class_20class_20_L2:
	movq %r9, %rcx
	addq %r8, %rcx
	movq $0, %rdx
	movq 16(%r15), %rsi
	movq $8, %rdi
	addq %rcx, %rdi
	movb %dl, (%rsi,%rdi)
	movq $1, %rdi
	addq %rdi, %r8
	jmp _dict__dict___grow__class_20_class_15_class_20class_20_L1
_dict__dict___grow__class_20_class_15_class_20class_20_L3:
	movq $0, %r13
	movq %rbx, %r12
	movq $0, %rbx
	jmp _dict__dict___grow__class_20_class_15_class_20class_20_L4
_dict__dict___grow__class_20_class_15_class_20class_20_L4:
	cmpq %r12, %rbx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict___grow__class_20_class_15_class_20class_20_L5
	jmp _dict__dict___grow__class_20_class_15_class_20class_20_L6
_dict__dict___grow__class_20_class_15_class_20class_20_L5:
	movq %r13, %rdx
	addq %rbx, %rdx
	movq $8, %rdi
	movq %rdx, %rsi
	addq %rdi, %rsi
	movq -16(%rbp), %rdi
	movzbq (%rsi,%rdi), %rdi
	cmpq $0, %rdi
	jne _dict__dict___grow__class_20_class_15_class_20class_20_L7
	jmp _dict__dict___grow__class_20_class_15_class_20class_20_L8
_dict__dict___grow__class_20_class_15_class_20class_20_L6:
	jmp _dict__dict___grow__class_20_class_15_class_20class_20_epilogue
_dict__dict___grow__class_20_class_15_class_20class_20_L7:
	movq $8, %rdi
	movq %rdx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rdi, %rsi
	movq -8(%rbp), %rdi
	movq (%rsi,%rdi), %rcx
	movq $8, %rdi
	movq %rdx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%r14), %rsi
	movq %r15, %rdi
	movq %rcx, %rdx
	callq _dict__dict____setitem____class_20_class_15_class_20class_20
	jmp _dict__dict___grow__class_20_class_15_class_20class_20_L9
_dict__dict___grow__class_20_class_15_class_20class_20_L8:
	jmp _dict__dict___grow__class_20_class_15_class_20class_20_L9
_dict__dict___grow__class_20_class_15_class_20class_20_L9:
	movq $1, %rdi
	addq %rbx, %rdi
	movq %rdi, %rbx
	jmp _dict__dict___grow__class_20_class_15_class_20class_20_L4
_dict__dict___grow__class_20_class_15_class_20class_20_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict___get__class_20_class_15_class_20class_20:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict___get__class_20_class_15_class_20class_20_L0:
	movq %rdi, %r14
	movq %rsi, %r13
	movq 8(%r14), %rdi
	movslq 0(%rdi), %r12
	movq %r13, %rdi
	callq _str__str____hash__
	movq %rax, %rdi
	pushq %rax
	pushq %rdx
	movq %r12, %r11
	movq %rdi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rbx
	jmp _dict__dict___get__class_20_class_15_class_20class_20_L1
_dict__dict___get__class_20_class_15_class_20class_20_L1:
	movq 16(%r14), %rsi
	movq $8, %rdi
	addq %rbx, %rdi
	movzbq (%rdi,%rsi), %rdi
	cmpq $0, %rdi
	jne _dict__dict___get__class_20_class_15_class_20class_20_L2
	jmp _dict__dict___get__class_20_class_15_class_20class_20_L3
_dict__dict___get__class_20_class_15_class_20class_20_L2:
	movq 0(%r14), %rdx
	movq $8, %rdi
	movq %rbx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rdx), %rdi
	movq %r13, %rsi
	callq _str__str____eq__
	movq %rax, %rdi
	cmpq $0, %rdi
	jne _dict__dict___get__class_20_class_15_class_20class_20_L4
	jmp _dict__dict___get__class_20_class_15_class_20class_20_L5
_dict__dict___get__class_20_class_15_class_20class_20_L3:
	movq %rbx, %rax
	jmp _dict__dict___get__class_20_class_15_class_20class_20_epilogue
_dict__dict___get__class_20_class_15_class_20class_20_L4:
	movq %rbx, %rax
	jmp _dict__dict___get__class_20_class_15_class_20class_20_epilogue
_dict__dict___get__class_20_class_15_class_20class_20_L5:
	jmp _dict__dict___get__class_20_class_15_class_20class_20_L6
_dict__dict___get__class_20_class_15_class_20class_20_L6:
	movq $1, %rdi
	addq %rbx, %rdi
	pushq %rax
	pushq %rdx
	movq %r12, %r11
	movq %rdi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rbx
	jmp _dict__dict___get__class_20_class_15_class_20class_20_L1
_dict__dict___get__class_20_class_15_class_20class_20_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict___grow__class_20_class_20:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict___grow__class_20_class_20_L0:
	movq %rdi, %r15
	movq 0(%r15), %r14
	movq 8(%r15), %rdi
	movq %rdi, -16(%rbp)
	movq 16(%r15), %rdi
	movq %rdi, -8(%rbp)
	movslq 0(%r14), %rbx
	movq $2, %rdi
	movq %rbx, %rsi
	imulq %rdi, %rsi
	movq $1, %rdi
	movq %rsi, %r12
	addq %rdi, %r12
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %r12, 0(%rdi)
	movq %rdi, 0(%r15)
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %r12, 0(%rdi)
	movq %rdi, 8(%r15)
	movq $8, %rdi
	addq %r12, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %r12, 0(%rdi)
	movq %rdi, 16(%r15)
	movq $0, %rdi
	movq %rdi, 24(%r15)
	movq $0, %r9
	movq $0, %r8
	jmp _dict__dict___grow__class_20_class_20_L1
_dict__dict___grow__class_20_class_20_L1:
	cmpq %r12, %r8
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict___grow__class_20_class_20_L2
	jmp _dict__dict___grow__class_20_class_20_L3
_dict__dict___grow__class_20_class_20_L2:
	movq %r9, %rcx
	addq %r8, %rcx
	movq $0, %rdx
	movq 16(%r15), %rsi
	movq $8, %rdi
	addq %rcx, %rdi
	movb %dl, (%rsi,%rdi)
	movq $1, %rdi
	addq %rdi, %r8
	jmp _dict__dict___grow__class_20_class_20_L1
_dict__dict___grow__class_20_class_20_L3:
	movq $0, %r13
	movq %rbx, %r12
	movq $0, %rbx
	jmp _dict__dict___grow__class_20_class_20_L4
_dict__dict___grow__class_20_class_20_L4:
	cmpq %r12, %rbx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict___grow__class_20_class_20_L5
	jmp _dict__dict___grow__class_20_class_20_L6
_dict__dict___grow__class_20_class_20_L5:
	movq %r13, %rdx
	addq %rbx, %rdx
	movq $8, %rdi
	movq %rdx, %rsi
	addq %rdi, %rsi
	movq -8(%rbp), %rdi
	movzbq (%rsi,%rdi), %rdi
	cmpq $0, %rdi
	jne _dict__dict___grow__class_20_class_20_L7
	jmp _dict__dict___grow__class_20_class_20_L8
_dict__dict___grow__class_20_class_20_L6:
	jmp _dict__dict___grow__class_20_class_20_epilogue
_dict__dict___grow__class_20_class_20_L7:
	movq $8, %rdi
	movq %rdx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rdi, %rsi
	movq -16(%rbp), %rdi
	movq (%rsi,%rdi), %rcx
	movq $8, %rdi
	movq %rdx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%r14), %rsi
	movq %r15, %rdi
	movq %rcx, %rdx
	callq _dict__dict____setitem____class_20_class_20
	jmp _dict__dict___grow__class_20_class_20_L9
_dict__dict___grow__class_20_class_20_L8:
	jmp _dict__dict___grow__class_20_class_20_L9
_dict__dict___grow__class_20_class_20_L9:
	movq $1, %rdi
	addq %rbx, %rdi
	movq %rdi, %rbx
	jmp _dict__dict___grow__class_20_class_20_L4
_dict__dict___grow__class_20_class_20_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict___get__class_20_class_20:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict___get__class_20_class_20_L0:
	movq %rdi, %r14
	movq %rsi, %r13
	movq 8(%r14), %rdi
	movslq 0(%rdi), %r12
	movq %r13, %rdi
	callq _str__str____hash__
	movq %rax, %rdi
	pushq %rax
	pushq %rdx
	movq %r12, %r11
	movq %rdi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rbx
	jmp _dict__dict___get__class_20_class_20_L1
_dict__dict___get__class_20_class_20_L1:
	movq 16(%r14), %rsi
	movq $8, %rdi
	addq %rbx, %rdi
	movzbq (%rdi,%rsi), %rdi
	cmpq $0, %rdi
	jne _dict__dict___get__class_20_class_20_L2
	jmp _dict__dict___get__class_20_class_20_L3
_dict__dict___get__class_20_class_20_L2:
	movq 0(%r14), %rdx
	movq $8, %rdi
	movq %rbx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rdx), %rdi
	movq %r13, %rsi
	callq _str__str____eq__
	movq %rax, %rdi
	cmpq $0, %rdi
	jne _dict__dict___get__class_20_class_20_L4
	jmp _dict__dict___get__class_20_class_20_L5
_dict__dict___get__class_20_class_20_L3:
	movq %rbx, %rax
	jmp _dict__dict___get__class_20_class_20_epilogue
_dict__dict___get__class_20_class_20_L4:
	movq %rbx, %rax
	jmp _dict__dict___get__class_20_class_20_epilogue
_dict__dict___get__class_20_class_20_L5:
	jmp _dict__dict___get__class_20_class_20_L6
_dict__dict___get__class_20_class_20_L6:
	movq $1, %rdi
	addq %rbx, %rdi
	pushq %rax
	pushq %rdx
	movq %r12, %r11
	movq %rdi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rbx
	jmp _dict__dict___get__class_20_class_20_L1
_dict__dict___get__class_20_class_20_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__fill__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__fill__f32_L0:
	movq %rdi, %rbx
	movq %xmm1, %xmm0
	movq %xmm0, -8(%rbp)
	movq $0, %rdi
	movslq (%rdi,%rbx), %rsi
	movq $8, %rdi
	movslq (%rdi,%rbx), %rdi
	movq %rsi, %r13
	imulq %rdi, %r13
	movq $4, %rdi
	movq %r13, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r13, 0(%r12)
	movq $0, %rcx
	movq $0, %rdx
	jmp _data__TensorData__fill__f32_L1
_data__TensorData__fill__f32_L1:
	cmpq %r13, %rdx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _data__TensorData__fill__f32_L2
	jmp _data__TensorData__fill__f32_L3
_data__TensorData__fill__f32_L2:
	movq %rcx, %rsi
	addq %rdx, %rsi
	movq $4, %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq -8(%rbp), %xmm0
	movss %xmm0, (%r12,%rdi)
	movq $1, %rdi
	addq %rdi, %rdx
	jmp _data__TensorData__fill__f32_L1
_data__TensorData__fill__f32_L3:
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r13, %rdi
	movq %r12, %rsi
	movq %rbx, %rdx
	callq _data__TensorData____init____f32
	movq %r13, %rax
	jmp _data__TensorData__fill__f32_epilogue
_data__TensorData__fill__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list___grow__class_3_f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list___grow__class_3_f32_L0:
	movq %rdi, %rbx
	movq 0(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $8, %rdi
	cmpq %rdi, %rsi
	setl %r11b
	movzbq %r11b, %rdx
	movq 0(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $2, %rdi
	imulq %rsi, %rdi
	cmpq $0, %rdx
movq $8, %r11
	movq %rdi, %r12
	cmovne %r11, %r12
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %r8
	movq %r12, 0(%r8)
	movslq 8(%rbx), %r9
	movq $0, %rcx
	movq $0, %rdx
	jmp _list__list___grow__class_3_f32_L1
_list__list___grow__class_3_f32_L1:
	cmpq %r9, %rdx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _list__list___grow__class_3_f32_L2
	jmp _list__list___grow__class_3_f32_L3
_list__list___grow__class_3_f32_L2:
	movq %rcx, %r10
	addq %rdx, %r10
	movq 0(%rbx), %rax
	movq $8, %rdi
	movq %r10, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rax), %rax
	movq $8, %rdi
	movq %r10, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %rax, (%r8,%rdi)
	movq $1, %rdi
	addq %rdi, %rdx
	jmp _list__list___grow__class_3_f32_L1
_list__list___grow__class_3_f32_L3:
	movq %r8, 0(%rbx)
	jmp _list__list___grow__class_3_f32_epilogue
_list__list___grow__class_3_f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_uop__Uop__transpose__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_uop__Uop__transpose__f32_L0:
	movq %rdi, %rbx
	movq 24(%rbx), %rsi
	movq $8, %rdi
	movslq (%rdi,%rsi), %r14
	movq 24(%rbx), %rsi
	movq $0, %rdi
	movslq (%rdi,%rsi), %r13
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movl %r14d, 0(%r12)
	movl %r13d, 8(%r12)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $1, %rdi
	movq %rdi, 0(%r13)
	movq $8, %rdi
	movq %rbx, (%r13,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq %r14, %rdi
	movq %r13, %rsi
	callq _list__list____init____class_2
	movq $44, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r14, %rsi
	movq $17, %rdx
	movq %r12, %rcx
	movq $0, %r8
	callq _uop__Uop____init____f32
	movq %rbx, %rax
	jmp _uop__Uop__transpose__f32_epilogue
_uop__Uop__transpose__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_uop__Uop__where__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_uop__Uop__where__f32_L0:
	movq %rdi, %r14
	movq %rsi, %r13
	movq %rdx, %r12
	movq $32, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $3, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rdi
	movq %r14, (%rbx,%rdi)
	movq $16, %rdi
	movq %r13, (%rbx,%rdi)
	movq $24, %rdi
	movq %r12, (%rbx,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq %r14, %rdi
	movq %rbx, %rsi
	callq _list__list____init____class_2
	movq 24(%r13), %r12
	movq $44, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r14, %rsi
	movq $18, %rdx
	movq %r12, %rcx
	movq $0, %r8
	callq _uop__Uop____init____f32
	movq %rbx, %rax
	jmp _uop__Uop__where__f32_epilogue
_uop__Uop__where__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_schedule__schedule__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_schedule__schedule__f32_L0:
	movq %rdi, %r15
	movq 16(%r15), %rsi
	movq $3, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__f32_L1
	jmp _schedule__schedule__f32_L2
_schedule__schedule__f32_L1:
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, -16(%rbp)
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, %r14
	movq 16(%r14), %rsi
	movq $4, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdx
	movq 8(%r14), %rdi
	movslq 8(%rdi), %rdi
	movq $0, %rsi
	cmpq %rsi, %rdi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__f32_L4
	jmp _schedule__schedule__f32_L5
_schedule__schedule__f32_L2:
	jmp _schedule__schedule__f32_L3
_schedule__schedule__f32_L3:
	movq 16(%r15), %rsi
	movq $18, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__f32_L10
	jmp _schedule__schedule__f32_L11
_schedule__schedule__f32_L4:
	movq 0(%r14), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %r12
	movq 0(%r14), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rbx
	movq %r15, %rdi
	movq -16(%rbp), %rsi
	callq _schedule__same_shape
	movq %rax, %r13
	movq %r15, %rdi
	movq %r14, %rsi
	callq _schedule__same_shape
	movq %rax, %rdi
	cmpq $0, %r13
	movq %rdi, %r11
movq $0, %r13
	cmovne %r11, %r13
	movq %r15, %rdi
	movq %r12, %rsi
	callq _schedule__same_shape
	movq %rax, %rdi
	cmpq $0, %r13
	movq %rdi, %r11
movq $0, %r13
	cmovne %r11, %r13
	movq %r15, %rdi
	movq %rbx, %rsi
	callq _schedule__same_shape
	movq %rax, %rdi
	cmpq $0, %r13
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__f32_L7
	jmp _schedule__schedule__f32_L8
_schedule__schedule__f32_L5:
	jmp _schedule__schedule__f32_L6
_schedule__schedule__f32_L6:
	jmp _schedule__schedule__f32_L3
_schedule__schedule__f32_L7:
	movq $32, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $3, %rdi
	movq %rdi, 0(%r13)
	movq -16(%rbp), %rsi
	movq $8, %rdi
	movq %rsi, (%r13,%rdi)
	movq %r12, %rsi
	movq $16, %rdi
	movq %rsi, (%r13,%rdi)
	movq %rbx, %rsi
	movq $24, %rdi
	movq %rsi, (%r13,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r13, %rsi
	callq _list__list____init____class_2
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r15, %rsi
	movq $1, %rdx
	movq %r12, %rcx
	callq _schedule__KernelPlan____init____f32
	movq %rbx, %rax
	jmp _schedule__schedule__f32_epilogue
_schedule__schedule__f32_L8:
	jmp _schedule__schedule__f32_L9
_schedule__schedule__f32_L9:
	jmp _schedule__schedule__f32_L6
_schedule__schedule__f32_L10:
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rcx
	movq 16(%rcx), %rsi
	movq $19, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdx
	movq 8(%rcx), %rdi
	movslq 8(%rdi), %rdi
	movq $0, %rsi
	cmpq %rsi, %rdi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__f32_L13
	jmp _schedule__schedule__f32_L14
_schedule__schedule__f32_L11:
	jmp _schedule__schedule__f32_L12
_schedule__schedule__f32_L12:
	movq 16(%r15), %rsi
	movq $2, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__f32_L16
	jmp _schedule__schedule__f32_L17
_schedule__schedule__f32_L13:
	movq 0(%rcx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, -8(%rbp)
	movq 0(%rcx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %r14
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %r13
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $24, %rdi
	movq (%rdi,%rsi), %rbx
	movq $40, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $4, %rdi
	movq %rdi, 0(%r12)
	movq -8(%rbp), %rsi
	movq $8, %rdi
	movq %rsi, (%r12,%rdi)
	movq $16, %rdi
	movq %r14, (%r12,%rdi)
	movq $24, %rdi
	movq %r13, (%r12,%rdi)
	movq $32, %rdi
	movq %rbx, (%r12,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r13, %rdi
	movq %r12, %rsi
	callq _list__list____init____class_2
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r15, %rsi
	movq $2, %rdx
	movq %r13, %rcx
	callq _schedule__KernelPlan____init____f32
	movq %rbx, %rax
	jmp _schedule__schedule__f32_epilogue
_schedule__schedule__f32_L14:
	jmp _schedule__schedule__f32_L15
_schedule__schedule__f32_L15:
	jmp _schedule__schedule__f32_L12
_schedule__schedule__f32_L16:
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rbx
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, %r13
	movq 16(%rbx), %rsi
	movq $6, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdx
	movq 8(%rbx), %rdi
	movslq 8(%rdi), %rdi
	movq $0, %rsi
	cmpq %rsi, %rdi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__f32_L19
	jmp _schedule__schedule__f32_L20
_schedule__schedule__f32_L17:
	jmp _schedule__schedule__f32_L18
_schedule__schedule__f32_L18:
	movq 16(%r15), %rsi
	movq $6, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__f32_L28
	jmp _schedule__schedule__f32_L29
_schedule__schedule__f32_L19:
	movq %r15, %rdi
	movq %rbx, %rsi
	callq _schedule__same_shape
	movq %rax, %r12
	movq %rbx, %rdi
	movq %r13, %rsi
	callq _schedule__same_shape
	movq %rax, %rdi
	cmpq $0, %r12
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__f32_L22
	jmp _schedule__schedule__f32_L23
_schedule__schedule__f32_L20:
	jmp _schedule__schedule__f32_L21
_schedule__schedule__f32_L21:
	jmp _schedule__schedule__f32_L18
_schedule__schedule__f32_L22:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, %rbx
	movq 24(%r15), %rsi
	movq $0, %rdi
	movslq (%rdi,%rsi), %rsi
	movq $8, %rdi
	pushq %rax
	pushq %rdx
	movq %rdi, %r11
	movq %rsi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdx
	movq 24(%r15), %rsi
	movq $8, %rdi
	movslq (%rdi,%rsi), %rsi
	movq $8, %rdi
	pushq %rax
	pushq %rdx
	movq %rdi, %r11
	movq %rsi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdx
	cmovne %r11, %rdx
	movq 24(%rbx), %rsi
	movq $0, %rdi
	movslq (%rdi,%rsi), %rsi
	movq $8, %rdi
	pushq %rax
	pushq %rdx
	movq %rdi, %r11
	movq %rsi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__f32_L25
	jmp _schedule__schedule__f32_L26
_schedule__schedule__f32_L23:
	jmp _schedule__schedule__f32_L24
_schedule__schedule__f32_L24:
	jmp _schedule__schedule__f32_L21
_schedule__schedule__f32_L25:
	movq $32, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $3, %rdi
	movq %rdi, 0(%r14)
	movq %r12, %rsi
	movq $8, %rdi
	movq %rsi, (%r14,%rdi)
	movq %rbx, %rsi
	movq $16, %rdi
	movq %rsi, (%r14,%rdi)
	movq %r13, %rsi
	movq $24, %rdi
	movq %rsi, (%r14,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r14, %rsi
	callq _list__list____init____class_2
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r15, %rsi
	movq $5, %rdx
	movq %r12, %rcx
	callq _schedule__KernelPlan____init____f32
	movq %rbx, %rax
	jmp _schedule__schedule__f32_epilogue
_schedule__schedule__f32_L26:
	jmp _schedule__schedule__f32_L27
_schedule__schedule__f32_L27:
	movq $32, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $3, %rdi
	movq %rdi, 0(%r14)
	movq %r12, %rsi
	movq $8, %rdi
	movq %rsi, (%r14,%rdi)
	movq %rbx, %rsi
	movq $16, %rdi
	movq %rsi, (%r14,%rdi)
	movq %r13, %rsi
	movq $24, %rdi
	movq %rsi, (%r14,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r14, %rsi
	callq _list__list____init____class_2
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r15, %rsi
	movq $3, %rdx
	movq %r12, %rcx
	callq _schedule__KernelPlan____init____f32
	movq %rbx, %rax
	jmp _schedule__schedule__f32_epilogue
_schedule__schedule__f32_L28:
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %r12
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rbx
	movq 24(%r15), %rsi
	movq $0, %rdi
	movslq (%rdi,%rsi), %rsi
	movq $8, %rdi
	pushq %rax
	pushq %rdx
	movq %rdi, %r11
	movq %rsi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdx
	movq 24(%r15), %rsi
	movq $8, %rdi
	movslq (%rdi,%rsi), %rsi
	movq $8, %rdi
	pushq %rax
	pushq %rdx
	movq %rdi, %r11
	movq %rsi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdx
	cmovne %r11, %rdx
	movq 24(%rbx), %rsi
	movq $0, %rdi
	movslq (%rdi,%rsi), %rsi
	movq $8, %rdi
	pushq %rax
	pushq %rdx
	movq %rdi, %r11
	movq %rsi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__f32_L31
	jmp _schedule__schedule__f32_L32
_schedule__schedule__f32_L29:
	jmp _schedule__schedule__f32_L30
_schedule__schedule__f32_L30:
	movq 0(%r15), %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r15, %rsi
	movq $0, %rdx
	movq %r12, %rcx
	callq _schedule__KernelPlan____init____f32
	movq %rbx, %rax
	jmp _schedule__schedule__f32_epilogue
_schedule__schedule__f32_L31:
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $2, %rdi
	movq %rdi, 0(%r13)
	movq $8, %rdi
	movq %r12, (%r13,%rdi)
	movq $16, %rdi
	movq %rbx, (%r13,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r13, %rsi
	callq _list__list____init____class_2
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r15, %rsi
	movq $4, %rdx
	movq %r12, %rcx
	callq _schedule__KernelPlan____init____f32
	movq %rbx, %rax
	jmp _schedule__schedule__f32_epilogue
_schedule__schedule__f32_L32:
	jmp _schedule__schedule__f32_L33
_schedule__schedule__f32_L33:
	jmp _schedule__schedule__f32_L30
_schedule__schedule__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_eval__execute__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_eval__execute__f32_L0:
	movq %rdi, %rbx
	movq 8(%rbx), %rsi
	movq $1, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__execute__f32_L1
	jmp _eval__execute__f32_L2
_eval__execute__f32_L1:
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r13
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $24, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rdx
	movq %r12, %rdi
	movq %r13, %rsi
	callq _data__TensorData__sub_mul__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__execute__f32_epilogue
_eval__execute__f32_L2:
	jmp _eval__execute__f32_L3
_eval__execute__f32_L3:
	movq 8(%rbx), %rsi
	movq $2, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__execute__f32_L4
	jmp _eval__execute__f32_L5
_eval__execute__f32_L4:
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r13
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $24, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r14
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $32, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rcx
	movq %r12, %rdi
	movq %r13, %rsi
	movq %r14, %rdx
	callq _data__TensorData__where_gt__f32_f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__execute__f32_epilogue
_eval__execute__f32_L5:
	jmp _eval__execute__f32_L6
_eval__execute__f32_L6:
	movq 8(%rbx), %rsi
	movq $3, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__execute__f32_L7
	jmp _eval__execute__f32_L8
_eval__execute__f32_L7:
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r13
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $24, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rdx
	movq %r12, %rdi
	movq %r13, %rsi
	callq _data__TensorData__add_matmul__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__execute__f32_epilogue
_eval__execute__f32_L8:
	jmp _eval__execute__f32_L9
_eval__execute__f32_L9:
	movq 8(%rbx), %rsi
	movq $5, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__execute__f32_L10
	jmp _eval__execute__f32_L11
_eval__execute__f32_L10:
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r13
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $24, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rdx
	movq %r12, %rdi
	movq %r13, %rsi
	callq _data__TensorData__add_tile_matmul__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__execute__f32_epilogue
_eval__execute__f32_L11:
	jmp _eval__execute__f32_L12
_eval__execute__f32_L12:
	movq 8(%rbx), %rsi
	movq $4, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__execute__f32_L13
	jmp _eval__execute__f32_L14
_eval__execute__f32_L13:
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData__tile_matmul__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__execute__f32_epilogue
_eval__execute__f32_L14:
	jmp _eval__execute__f32_L15
_eval__execute__f32_L15:
	movq 0(%rbx), %rdi
	callq _eval__evaluate_uncached__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__execute__f32_epilogue
_eval__execute__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__fill__i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__fill__i32_L0:
	movq %rdi, %r12
	movq %rsi, %rbx
	movq $0, %rdi
	movslq (%rdi,%r12), %rsi
	movq $8, %rdi
	movslq (%rdi,%r12), %rdi
	movq %rsi, %r14
	imulq %rdi, %r14
	movq $4, %rdi
	movq %r14, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r14, 0(%r13)
	movq $0, %rcx
	movq $0, %rdx
	jmp _data__TensorData__fill__i32_L1
_data__TensorData__fill__i32_L1:
	cmpq %r14, %rdx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _data__TensorData__fill__i32_L2
	jmp _data__TensorData__fill__i32_L3
_data__TensorData__fill__i32_L2:
	movq %rcx, %rsi
	addq %rdx, %rsi
	movq $4, %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movl %ebx, (%r13,%rdi)
	movq $1, %rdi
	addq %rdi, %rdx
	jmp _data__TensorData__fill__i32_L1
_data__TensorData__fill__i32_L3:
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r13, %rsi
	movq %r12, %rdx
	callq _data__TensorData____init____i32
	movq %rbx, %rax
	jmp _data__TensorData__fill__i32_epilogue
_data__TensorData__fill__i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list____init____class_2_i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list____init____class_2_i32_L0:
	movq %rdi, %rdx
	movq %rsi, %rdi
	movq %rdi, 0(%rdx)
	movslq 0(%rdi), %rdi
	movl %edi, 8(%rdx)
	jmp _list__list____init____class_2_i32_epilogue
_list__list____init____class_2_i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_uop__Uop____init____i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_uop__Uop____init____i32_L0:
	movq %rdi, %rbx
	movq %rdx, %r13
	movq %rcx, %rdi
	movq %rdi, -8(%rbp)
	movq %r8, %r12
	movq %rsi, 0(%rbx)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $0, %rdi
	movq %rdi, 0(%r14)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq %r15, %rdi
	movq %r14, %rsi
	callq _list__list____init____class_4_i32
	movq %r15, 8(%rbx)
	movq %r13, 16(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 24(%rbx)
	movl %r12d, 32(%rbx)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $0, %rdi
	movq %rdi, 0(%r13)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r13, %rsi
	callq _list__list____init____class_3_i32
	movq %r12, 36(%rbx)
	jmp _uop__Uop____init____i32_epilogue
_uop__Uop____init____i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list__append__class_4_i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list__append__class_4_i32_L0:
	movq %rdi, %r12
	movq %rsi, %rbx
	movslq 8(%r12), %rsi
	movq 0(%r12), %rdi
	movslq 0(%rdi), %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _list__list__append__class_4_i32_L1
	jmp _list__list__append__class_4_i32_L2
_list__list__append__class_4_i32_L1:
	movq %r12, %rdi
	callq _list__list___grow__class_4_i32
	jmp _list__list__append__class_4_i32_L3
_list__list__append__class_4_i32_L2:
	jmp _list__list__append__class_4_i32_L3
_list__list__append__class_4_i32_L3:
	movslq 8(%r12), %rsi
	movq 0(%r12), %rdx
	movq $8, %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %rbx, (%rdx,%rdi)
	movslq 8(%r12), %rsi
	movq $1, %rdi
	addq %rsi, %rdi
	movl %edi, 8(%r12)
	jmp _list__list__append__class_4_i32_epilogue
_list__list__append__class_4_i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list__append__class_3_i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list__append__class_3_i32_L0:
	movq %rdi, %r12
	movq %rsi, %rbx
	movslq 8(%r12), %rsi
	movq 0(%r12), %rdi
	movslq 0(%rdi), %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _list__list__append__class_3_i32_L1
	jmp _list__list__append__class_3_i32_L2
_list__list__append__class_3_i32_L1:
	movq %r12, %rdi
	callq _list__list___grow__class_3_i32
	jmp _list__list__append__class_3_i32_L3
_list__list__append__class_3_i32_L2:
	jmp _list__list__append__class_3_i32_L3
_list__list__append__class_3_i32_L3:
	movslq 8(%r12), %rsi
	movq 0(%r12), %rdx
	movq $8, %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %rbx, (%rdx,%rdi)
	movslq 8(%r12), %rsi
	movq $1, %rdi
	addq %rsi, %rdi
	movl %edi, 8(%r12)
	jmp _list__list__append__class_3_i32_epilogue
_list__list__append__class_3_i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_schedule__schedule__i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_schedule__schedule__i32_L0:
	movq %rdi, %r15
	movq 16(%r15), %rsi
	movq $3, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__i32_L1
	jmp _schedule__schedule__i32_L2
_schedule__schedule__i32_L1:
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, -16(%rbp)
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, %r14
	movq 16(%r14), %rsi
	movq $4, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdx
	movq 8(%r14), %rdi
	movslq 8(%rdi), %rdi
	movq $0, %rsi
	cmpq %rsi, %rdi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__i32_L4
	jmp _schedule__schedule__i32_L5
_schedule__schedule__i32_L2:
	jmp _schedule__schedule__i32_L3
_schedule__schedule__i32_L3:
	movq 16(%r15), %rsi
	movq $18, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__i32_L10
	jmp _schedule__schedule__i32_L11
_schedule__schedule__i32_L4:
	movq 0(%r14), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %r12
	movq 0(%r14), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rbx
	movq %r15, %rdi
	movq -16(%rbp), %rsi
	callq _schedule__same_shape
	movq %rax, %r13
	movq %r15, %rdi
	movq %r14, %rsi
	callq _schedule__same_shape
	movq %rax, %rdi
	cmpq $0, %r13
	movq %rdi, %r11
movq $0, %r13
	cmovne %r11, %r13
	movq %r15, %rdi
	movq %r12, %rsi
	callq _schedule__same_shape
	movq %rax, %rdi
	cmpq $0, %r13
	movq %rdi, %r11
movq $0, %r13
	cmovne %r11, %r13
	movq %r15, %rdi
	movq %rbx, %rsi
	callq _schedule__same_shape
	movq %rax, %rdi
	cmpq $0, %r13
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__i32_L7
	jmp _schedule__schedule__i32_L8
_schedule__schedule__i32_L5:
	jmp _schedule__schedule__i32_L6
_schedule__schedule__i32_L6:
	jmp _schedule__schedule__i32_L3
_schedule__schedule__i32_L7:
	movq $32, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $3, %rdi
	movq %rdi, 0(%r13)
	movq -16(%rbp), %rsi
	movq $8, %rdi
	movq %rsi, (%r13,%rdi)
	movq %r12, %rsi
	movq $16, %rdi
	movq %rsi, (%r13,%rdi)
	movq %rbx, %rsi
	movq $24, %rdi
	movq %rsi, (%r13,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r13, %rsi
	callq _list__list____init____class_2
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r15, %rsi
	movq $1, %rdx
	movq %r12, %rcx
	callq _schedule__KernelPlan____init____i32
	movq %rbx, %rax
	jmp _schedule__schedule__i32_epilogue
_schedule__schedule__i32_L8:
	jmp _schedule__schedule__i32_L9
_schedule__schedule__i32_L9:
	jmp _schedule__schedule__i32_L6
_schedule__schedule__i32_L10:
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rcx
	movq 16(%rcx), %rsi
	movq $19, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdx
	movq 8(%rcx), %rdi
	movslq 8(%rdi), %rdi
	movq $0, %rsi
	cmpq %rsi, %rdi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__i32_L13
	jmp _schedule__schedule__i32_L14
_schedule__schedule__i32_L11:
	jmp _schedule__schedule__i32_L12
_schedule__schedule__i32_L12:
	movq 16(%r15), %rsi
	movq $2, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__i32_L16
	jmp _schedule__schedule__i32_L17
_schedule__schedule__i32_L13:
	movq 0(%rcx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, -8(%rbp)
	movq 0(%rcx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %r14
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %r13
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $24, %rdi
	movq (%rdi,%rsi), %rbx
	movq $40, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $4, %rdi
	movq %rdi, 0(%r12)
	movq -8(%rbp), %rsi
	movq $8, %rdi
	movq %rsi, (%r12,%rdi)
	movq $16, %rdi
	movq %r14, (%r12,%rdi)
	movq $24, %rdi
	movq %r13, (%r12,%rdi)
	movq $32, %rdi
	movq %rbx, (%r12,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r13, %rdi
	movq %r12, %rsi
	callq _list__list____init____class_2
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r15, %rsi
	movq $2, %rdx
	movq %r13, %rcx
	callq _schedule__KernelPlan____init____i32
	movq %rbx, %rax
	jmp _schedule__schedule__i32_epilogue
_schedule__schedule__i32_L14:
	jmp _schedule__schedule__i32_L15
_schedule__schedule__i32_L15:
	jmp _schedule__schedule__i32_L12
_schedule__schedule__i32_L16:
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rbx
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, %r13
	movq 16(%rbx), %rsi
	movq $6, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdx
	movq 8(%rbx), %rdi
	movslq 8(%rdi), %rdi
	movq $0, %rsi
	cmpq %rsi, %rdi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__i32_L19
	jmp _schedule__schedule__i32_L20
_schedule__schedule__i32_L17:
	jmp _schedule__schedule__i32_L18
_schedule__schedule__i32_L18:
	movq 16(%r15), %rsi
	movq $6, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__i32_L28
	jmp _schedule__schedule__i32_L29
_schedule__schedule__i32_L19:
	movq %r15, %rdi
	movq %rbx, %rsi
	callq _schedule__same_shape
	movq %rax, %r12
	movq %rbx, %rdi
	movq %r13, %rsi
	callq _schedule__same_shape
	movq %rax, %rdi
	cmpq $0, %r12
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__i32_L22
	jmp _schedule__schedule__i32_L23
_schedule__schedule__i32_L20:
	jmp _schedule__schedule__i32_L21
_schedule__schedule__i32_L21:
	jmp _schedule__schedule__i32_L18
_schedule__schedule__i32_L22:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, %rbx
	movq 24(%r15), %rsi
	movq $0, %rdi
	movslq (%rdi,%rsi), %rsi
	movq $8, %rdi
	pushq %rax
	pushq %rdx
	movq %rdi, %r11
	movq %rsi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdx
	movq 24(%r15), %rsi
	movq $8, %rdi
	movslq (%rdi,%rsi), %rsi
	movq $8, %rdi
	pushq %rax
	pushq %rdx
	movq %rdi, %r11
	movq %rsi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdx
	cmovne %r11, %rdx
	movq 24(%rbx), %rsi
	movq $0, %rdi
	movslq (%rdi,%rsi), %rsi
	movq $8, %rdi
	pushq %rax
	pushq %rdx
	movq %rdi, %r11
	movq %rsi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__i32_L25
	jmp _schedule__schedule__i32_L26
_schedule__schedule__i32_L23:
	jmp _schedule__schedule__i32_L24
_schedule__schedule__i32_L24:
	jmp _schedule__schedule__i32_L21
_schedule__schedule__i32_L25:
	movq $32, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $3, %rdi
	movq %rdi, 0(%r14)
	movq %r12, %rsi
	movq $8, %rdi
	movq %rsi, (%r14,%rdi)
	movq %rbx, %rsi
	movq $16, %rdi
	movq %rsi, (%r14,%rdi)
	movq %r13, %rsi
	movq $24, %rdi
	movq %rsi, (%r14,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r14, %rsi
	callq _list__list____init____class_2
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r15, %rsi
	movq $5, %rdx
	movq %r12, %rcx
	callq _schedule__KernelPlan____init____i32
	movq %rbx, %rax
	jmp _schedule__schedule__i32_epilogue
_schedule__schedule__i32_L26:
	jmp _schedule__schedule__i32_L27
_schedule__schedule__i32_L27:
	movq $32, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $3, %rdi
	movq %rdi, 0(%r14)
	movq %r12, %rsi
	movq $8, %rdi
	movq %rsi, (%r14,%rdi)
	movq %rbx, %rsi
	movq $16, %rdi
	movq %rsi, (%r14,%rdi)
	movq %r13, %rsi
	movq $24, %rdi
	movq %rsi, (%r14,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r14, %rsi
	callq _list__list____init____class_2
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r15, %rsi
	movq $3, %rdx
	movq %r12, %rcx
	callq _schedule__KernelPlan____init____i32
	movq %rbx, %rax
	jmp _schedule__schedule__i32_epilogue
_schedule__schedule__i32_L28:
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %r12
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rbx
	movq 24(%r15), %rsi
	movq $0, %rdi
	movslq (%rdi,%rsi), %rsi
	movq $8, %rdi
	pushq %rax
	pushq %rdx
	movq %rdi, %r11
	movq %rsi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdx
	movq 24(%r15), %rsi
	movq $8, %rdi
	movslq (%rdi,%rsi), %rsi
	movq $8, %rdi
	pushq %rax
	pushq %rdx
	movq %rdi, %r11
	movq %rsi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdx
	cmovne %r11, %rdx
	movq 24(%rbx), %rsi
	movq $0, %rdi
	movslq (%rdi,%rsi), %rsi
	movq $8, %rdi
	pushq %rax
	pushq %rdx
	movq %rdi, %r11
	movq %rsi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__i32_L31
	jmp _schedule__schedule__i32_L32
_schedule__schedule__i32_L29:
	jmp _schedule__schedule__i32_L30
_schedule__schedule__i32_L30:
	movq 0(%r15), %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r15, %rsi
	movq $0, %rdx
	movq %r12, %rcx
	callq _schedule__KernelPlan____init____i32
	movq %rbx, %rax
	jmp _schedule__schedule__i32_epilogue
_schedule__schedule__i32_L31:
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $2, %rdi
	movq %rdi, 0(%r13)
	movq $8, %rdi
	movq %r12, (%r13,%rdi)
	movq $16, %rdi
	movq %rbx, (%r13,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r13, %rsi
	callq _list__list____init____class_2
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r15, %rsi
	movq $4, %rdx
	movq %r12, %rcx
	callq _schedule__KernelPlan____init____i32
	movq %rbx, %rax
	jmp _schedule__schedule__i32_epilogue
_schedule__schedule__i32_L32:
	jmp _schedule__schedule__i32_L33
_schedule__schedule__i32_L33:
	jmp _schedule__schedule__i32_L30
_schedule__schedule__i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_eval__execute__i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_eval__execute__i32_L0:
	movq %rdi, %rbx
	movq 8(%rbx), %rsi
	movq $1, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__execute__i32_L1
	jmp _eval__execute__i32_L2
_eval__execute__i32_L1:
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %r12
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %r13
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $24, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %rdx
	movq %r12, %rdi
	movq %r13, %rsi
	callq _data__TensorData__sub_mul__i32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__execute__i32_epilogue
_eval__execute__i32_L2:
	jmp _eval__execute__i32_L3
_eval__execute__i32_L3:
	movq 8(%rbx), %rsi
	movq $2, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__execute__i32_L4
	jmp _eval__execute__i32_L5
_eval__execute__i32_L4:
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r13
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $24, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %r14
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $32, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %rcx
	movq %r12, %rdi
	movq %r13, %rsi
	movq %r14, %rdx
	callq _data__TensorData__where_gt__i32_f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__execute__i32_epilogue
_eval__execute__i32_L5:
	jmp _eval__execute__i32_L6
_eval__execute__i32_L6:
	movq 8(%rbx), %rsi
	movq $3, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__execute__i32_L7
	jmp _eval__execute__i32_L8
_eval__execute__i32_L7:
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %r12
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %r13
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $24, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %rdx
	movq %r12, %rdi
	movq %r13, %rsi
	callq _data__TensorData__add_matmul__i32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__execute__i32_epilogue
_eval__execute__i32_L8:
	jmp _eval__execute__i32_L9
_eval__execute__i32_L9:
	movq 8(%rbx), %rsi
	movq $5, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__execute__i32_L10
	jmp _eval__execute__i32_L11
_eval__execute__i32_L10:
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %r12
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %r13
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $24, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %rdx
	movq %r12, %rdi
	movq %r13, %rsi
	callq _data__TensorData__add_tile_matmul__i32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__execute__i32_epilogue
_eval__execute__i32_L11:
	jmp _eval__execute__i32_L12
_eval__execute__i32_L12:
	movq 8(%rbx), %rsi
	movq $4, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__execute__i32_L13
	jmp _eval__execute__i32_L14
_eval__execute__i32_L13:
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %r12
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData__tile_matmul__i32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__execute__i32_epilogue
_eval__execute__i32_L14:
	jmp _eval__execute__i32_L15
_eval__execute__i32_L15:
	movq 0(%rbx), %rdi
	callq _eval__evaluate_uncached__i32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__execute__i32_epilogue
_eval__execute__i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict____init____class_2_bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict____init____class_2_bool_L0:
	movq %rdi, %r15
	movq %rsi, %r14
	movq %rdx, %rdi
	movq %rdi, -8(%rbp)
	movslq 0(%r14), %rsi
	movq $2, %rdi
	imulq %rdi, %rsi
	movq $1, %rdi
	movq %rsi, %rbx
	addq %rdi, %rbx
	movq $8, %rdi
	movq %rbx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rbx, 0(%rdi)
	movq %rdi, 0(%r15)
	movq $8, %rdi
	addq %rbx, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rbx, 0(%rdi)
	movq %rdi, 8(%r15)
	movq $8, %rdi
	addq %rbx, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rbx, 0(%rdi)
	movq %rdi, 16(%r15)
	movq $0, %rdi
	movl %edi, 24(%r15)
	movq $0, %r9
	movq $0, %r8
	jmp _dict__dict____init____class_2_bool_L1
_dict__dict____init____class_2_bool_L1:
	cmpq %rbx, %r8
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict____init____class_2_bool_L2
	jmp _dict__dict____init____class_2_bool_L3
_dict__dict____init____class_2_bool_L2:
	movq %r9, %rcx
	addq %r8, %rcx
	movq $0, %rdx
	movq 16(%r15), %rsi
	movq $8, %rdi
	addq %rcx, %rdi
	movb %dl, (%rsi,%rdi)
	movq $1, %rdi
	addq %rdi, %r8
	jmp _dict__dict____init____class_2_bool_L1
_dict__dict____init____class_2_bool_L3:
	movslq 0(%r14), %rdi
	movq $0, %r13
	movq %rdi, %r12
	movq $0, %rbx
	jmp _dict__dict____init____class_2_bool_L4
_dict__dict____init____class_2_bool_L4:
	cmpq %r12, %rbx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict____init____class_2_bool_L5
	jmp _dict__dict____init____class_2_bool_L6
_dict__dict____init____class_2_bool_L5:
	movq %r13, %rcx
	addq %rbx, %rcx
	movq $8, %rdi
	movq %rcx, %rsi
	addq %rdi, %rsi
	movq -8(%rbp), %rdi
	movzbq (%rsi,%rdi), %rdx
	movq $8, %rdi
	movq %rcx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%r14), %rsi
	movq %r15, %rdi
	callq _dict__dict____setitem____class_2_bool
	movq $1, %rdi
	addq %rbx, %rdi
	movq %rdi, %rbx
	jmp _dict__dict____init____class_2_bool_L4
_dict__dict____init____class_2_bool_L6:
	jmp _dict__dict____init____class_2_bool_epilogue
_dict__dict____init____class_2_bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict___get__class_2_f32_class_2_f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict___get__class_2_f32_class_2_f32_L0:
	movq %rdi, %rcx
	movq %rsi, %r8
	movq 8(%rcx), %rdi
	movslq 0(%rdi), %rdx
	pushq %rax
	pushq %rdx
	movq %rdx, %r11
	movq %r8, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %r9
	jmp _dict__dict___get__class_2_f32_class_2_f32_L1
_dict__dict___get__class_2_f32_class_2_f32_L1:
	movq 16(%rcx), %rsi
	movq $8, %rdi
	addq %r9, %rdi
	movzbq (%rdi,%rsi), %rdi
	cmpq $0, %rdi
	jne _dict__dict___get__class_2_f32_class_2_f32_L2
	jmp _dict__dict___get__class_2_f32_class_2_f32_L3
_dict__dict___get__class_2_f32_class_2_f32_L2:
	movq 0(%rcx), %rax
	movq $8, %rdi
	movq %r9, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rax), %rdi
	cmpq %r8, %rdi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict___get__class_2_f32_class_2_f32_L4
	jmp _dict__dict___get__class_2_f32_class_2_f32_L5
_dict__dict___get__class_2_f32_class_2_f32_L3:
	movq %r9, %rax
	jmp _dict__dict___get__class_2_f32_class_2_f32_epilogue
_dict__dict___get__class_2_f32_class_2_f32_L4:
	movq %r9, %rax
	jmp _dict__dict___get__class_2_f32_class_2_f32_epilogue
_dict__dict___get__class_2_f32_class_2_f32_L5:
	jmp _dict__dict___get__class_2_f32_class_2_f32_L6
_dict__dict___get__class_2_f32_class_2_f32_L6:
	movq $1, %rdi
	addq %r9, %rdi
	pushq %rax
	pushq %rdx
	movq %rdx, %r11
	movq %rdi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %r9
	jmp _dict__dict___get__class_2_f32_class_2_f32_L1
_dict__dict___get__class_2_f32_class_2_f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list____init____union_class_2_f32_none:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list____init____union_class_2_f32_none_L0:
	movq %rdi, %rdx
	movq %rsi, %rdi
	movq %rdi, 0(%rdx)
	movslq 0(%rdi), %rdi
	movl %edi, 8(%rdx)
	jmp _list__list____init____union_class_2_f32_none_epilogue
_list__list____init____union_class_2_f32_none_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_uop__Uop____neg____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_uop__Uop____neg____f32_L0:
	movq %rdi, %rbx
	movl $1065353216, %r11d
	movd %r11d, %xmm0
	 movq %xmm0, %xmm0
	movl $0x80000000, %r11d
	movd %r11d, %xmm15
	 xorps %xmm15, %xmm0
	movq 24(%rbx), %rdi
	movq %xmm0, %xmm1
	callq _uop__Uop__fill__f32
	movq %rax, %rsi
	movq %rbx, %rdi
	callq _uop__Uop____mul____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _uop__Uop____neg____f32_epilogue
_uop__Uop____neg____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_uop__Uop__tile_matmul__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_uop__Uop__tile_matmul__f32_L0:
	movq %rdi, %r13
	movq %rsi, %r12
	movq 24(%r13), %rsi
	movq $0, %rdi
	movslq (%rdi,%rsi), %rbx
	movq 24(%r12), %rsi
	movq $8, %rdi
	movslq (%rdi,%rsi), %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r14
	movl %ebx, 0(%r14)
	movl %r15d, 8(%r14)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $2, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rdi
	movq %r13, (%rbx,%rdi)
	movq $16, %rdi
	movq %r12, (%rbx,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %rbx, %rsi
	callq _list__list____init____class_2
	movq $44, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r12, %rsi
	movq $7, %rdx
	movq %r14, %rcx
	movq $0, %r8
	callq _uop__Uop____init____f32
	movq %rbx, %rax
	jmp _uop__Uop__tile_matmul__f32_epilogue
_uop__Uop__tile_matmul__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list____init____class_4_f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list____init____class_4_f32_L0:
	movq %rdi, %rdx
	movq %rsi, %rdi
	movq %rdi, 0(%rdx)
	movslq 0(%rdi), %rdi
	movl %edi, 8(%rdx)
	jmp _list__list____init____class_4_f32_epilogue
_list__list____init____class_4_f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict___grow__class_2_f32_class_2_f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict___grow__class_2_f32_class_2_f32_L0:
	movq %rdi, %r15
	movq 0(%r15), %r14
	movq 8(%r15), %rdi
	movq %rdi, -8(%rbp)
	movq 16(%r15), %rdi
	movq %rdi, -16(%rbp)
	movslq 0(%r14), %rbx
	movq $2, %rdi
	movq %rbx, %rsi
	imulq %rdi, %rsi
	movq $1, %rdi
	movq %rsi, %r12
	addq %rdi, %r12
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %r12, 0(%rdi)
	movq %rdi, 0(%r15)
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %r12, 0(%rdi)
	movq %rdi, 8(%r15)
	movq $8, %rdi
	addq %r12, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %r12, 0(%rdi)
	movq %rdi, 16(%r15)
	movq $0, %rdi
	movq %rdi, 24(%r15)
	movq $0, %r9
	movq $0, %r8
	jmp _dict__dict___grow__class_2_f32_class_2_f32_L1
_dict__dict___grow__class_2_f32_class_2_f32_L1:
	cmpq %r12, %r8
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict___grow__class_2_f32_class_2_f32_L2
	jmp _dict__dict___grow__class_2_f32_class_2_f32_L3
_dict__dict___grow__class_2_f32_class_2_f32_L2:
	movq %r9, %rcx
	addq %r8, %rcx
	movq $0, %rdx
	movq 16(%r15), %rsi
	movq $8, %rdi
	addq %rcx, %rdi
	movb %dl, (%rsi,%rdi)
	movq $1, %rdi
	addq %rdi, %r8
	jmp _dict__dict___grow__class_2_f32_class_2_f32_L1
_dict__dict___grow__class_2_f32_class_2_f32_L3:
	movq $0, %r13
	movq %rbx, %r12
	movq $0, %rbx
	jmp _dict__dict___grow__class_2_f32_class_2_f32_L4
_dict__dict___grow__class_2_f32_class_2_f32_L4:
	cmpq %r12, %rbx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict___grow__class_2_f32_class_2_f32_L5
	jmp _dict__dict___grow__class_2_f32_class_2_f32_L6
_dict__dict___grow__class_2_f32_class_2_f32_L5:
	movq %r13, %rdx
	addq %rbx, %rdx
	movq $8, %rdi
	movq %rdx, %rsi
	addq %rdi, %rsi
	movq -16(%rbp), %rdi
	movzbq (%rsi,%rdi), %rdi
	cmpq $0, %rdi
	jne _dict__dict___grow__class_2_f32_class_2_f32_L7
	jmp _dict__dict___grow__class_2_f32_class_2_f32_L8
_dict__dict___grow__class_2_f32_class_2_f32_L6:
	jmp _dict__dict___grow__class_2_f32_class_2_f32_epilogue
_dict__dict___grow__class_2_f32_class_2_f32_L7:
	movq $8, %rdi
	movq %rdx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rdi, %rsi
	movq -8(%rbp), %rdi
	movq (%rsi,%rdi), %rcx
	movq $8, %rdi
	movq %rdx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%r14), %rsi
	movq %r15, %rdi
	movq %rcx, %rdx
	callq _dict__dict____setitem____class_2_f32_class_2_f32
	jmp _dict__dict___grow__class_2_f32_class_2_f32_L9
_dict__dict___grow__class_2_f32_class_2_f32_L8:
	jmp _dict__dict___grow__class_2_f32_class_2_f32_L9
_dict__dict___grow__class_2_f32_class_2_f32_L9:
	movq $1, %rdi
	addq %rbx, %rdi
	movq %rdi, %rbx
	jmp _dict__dict___grow__class_2_f32_class_2_f32_L4
_dict__dict___grow__class_2_f32_class_2_f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list___grow___i32_class_4_f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list___grow___i32_class_4_f32_L0:
	movq %rdi, %rbx
	movq 0(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $8, %rdi
	cmpq %rdi, %rsi
	setl %r11b
	movzbq %r11b, %rdx
	movq 0(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $2, %rdi
	imulq %rsi, %rdi
	cmpq $0, %rdx
movq $8, %r11
	movq %rdi, %r12
	cmovne %r11, %r12
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %r8
	movq %r12, 0(%r8)
	movslq 8(%rbx), %r9
	movq $0, %rcx
	movq $0, %rdx
	jmp _list__list___grow___i32_class_4_f32_L1
_list__list___grow___i32_class_4_f32_L1:
	cmpq %r9, %rdx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _list__list___grow___i32_class_4_f32_L2
	jmp _list__list___grow___i32_class_4_f32_L3
_list__list___grow___i32_class_4_f32_L2:
	movq %rcx, %r10
	addq %rdx, %r10
	movq 0(%rbx), %rax
	movq $8, %rdi
	movq %r10, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rax), %rax
	movq $8, %rdi
	movq %r10, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %rax, (%r8,%rdi)
	movq $1, %rdi
	addq %rdi, %rdx
	jmp _list__list___grow___i32_class_4_f32_L1
_list__list___grow___i32_class_4_f32_L3:
	movq %r8, 0(%rbx)
	jmp _list__list___grow___i32_class_4_f32_epilogue
_list__list___grow___i32_class_4_f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict___grow__i64__i32_i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict___grow__i64__i32_i32_L0:
	movq %rdi, %r15
	movq 0(%r15), %r14
	movq 8(%r15), %rdi
	movq %rdi, -8(%rbp)
	movq 16(%r15), %rdi
	movq %rdi, -16(%rbp)
	movslq 0(%r14), %rbx
	movq $2, %rdi
	movq %rbx, %rsi
	imulq %rdi, %rsi
	movq $1, %rdi
	movq %rsi, %r12
	addq %rdi, %r12
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %r12, 0(%rdi)
	movq %rdi, 0(%r15)
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %r12, 0(%rdi)
	movq %rdi, 8(%r15)
	movq $8, %rdi
	addq %r12, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %r12, 0(%rdi)
	movq %rdi, 16(%r15)
	movq $0, %rdi
	movq %rdi, 24(%r15)
	movq $0, %r9
	movq $0, %r8
	jmp _dict__dict___grow__i64__i32_i32_L1
_dict__dict___grow__i64__i32_i32_L1:
	cmpq %r12, %r8
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict___grow__i64__i32_i32_L2
	jmp _dict__dict___grow__i64__i32_i32_L3
_dict__dict___grow__i64__i32_i32_L2:
	movq %r9, %rcx
	addq %r8, %rcx
	movq $0, %rdx
	movq 16(%r15), %rsi
	movq $8, %rdi
	addq %rcx, %rdi
	movb %dl, (%rsi,%rdi)
	movq $1, %rdi
	addq %rdi, %r8
	jmp _dict__dict___grow__i64__i32_i32_L1
_dict__dict___grow__i64__i32_i32_L3:
	movq $0, %r13
	movq %rbx, %r12
	movq $0, %rbx
	jmp _dict__dict___grow__i64__i32_i32_L4
_dict__dict___grow__i64__i32_i32_L4:
	cmpq %r12, %rbx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict___grow__i64__i32_i32_L5
	jmp _dict__dict___grow__i64__i32_i32_L6
_dict__dict___grow__i64__i32_i32_L5:
	movq %r13, %rdx
	addq %rbx, %rdx
	movq $8, %rdi
	movq %rdx, %rsi
	addq %rdi, %rsi
	movq -16(%rbp), %rdi
	movzbq (%rsi,%rdi), %rdi
	cmpq $0, %rdi
	jne _dict__dict___grow__i64__i32_i32_L7
	jmp _dict__dict___grow__i64__i32_i32_L8
_dict__dict___grow__i64__i32_i32_L6:
	jmp _dict__dict___grow__i64__i32_i32_epilogue
_dict__dict___grow__i64__i32_i32_L7:
	movq $8, %rdi
	movq %rdx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rdi, %rsi
	movq -8(%rbp), %rdi
	movq (%rsi,%rdi), %rcx
	movq $8, %rdi
	movq %rdx, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%r14), %rsi
	movq %r15, %rdi
	movq %rcx, %rdx
	callq _dict__dict____setitem____i64__i32_i32
	jmp _dict__dict___grow__i64__i32_i32_L9
_dict__dict___grow__i64__i32_i32_L8:
	jmp _dict__dict___grow__i64__i32_i32_L9
_dict__dict___grow__i64__i32_i32_L9:
	movq $1, %rdi
	addq %rbx, %rdi
	movq %rdi, %rbx
	jmp _dict__dict___grow__i64__i32_i32_L4
_dict__dict___grow__i64__i32_i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict___get__i64__i32_i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict___get__i64__i32_i32_L0:
	movq %rdi, %rcx
	movq %rsi, %r8
	movq 8(%rcx), %rdi
	movslq 0(%rdi), %rdx
	pushq %rax
	pushq %rdx
	movq %rdx, %r11
	movq %r8, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %r9
	jmp _dict__dict___get__i64__i32_i32_L1
_dict__dict___get__i64__i32_i32_L1:
	movq 16(%rcx), %rsi
	movq $8, %rdi
	addq %r9, %rdi
	movzbq (%rdi,%rsi), %rdi
	cmpq $0, %rdi
	jne _dict__dict___get__i64__i32_i32_L2
	jmp _dict__dict___get__i64__i32_i32_L3
_dict__dict___get__i64__i32_i32_L2:
	movq 0(%rcx), %rax
	movq $8, %rdi
	movq %r9, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rax), %rdi
	cmpq %r8, %rdi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _dict__dict___get__i64__i32_i32_L4
	jmp _dict__dict___get__i64__i32_i32_L5
_dict__dict___get__i64__i32_i32_L3:
	movq %r9, %rax
	jmp _dict__dict___get__i64__i32_i32_epilogue
_dict__dict___get__i64__i32_i32_L4:
	movq %r9, %rax
	jmp _dict__dict___get__i64__i32_i32_epilogue
_dict__dict___get__i64__i32_i32_L5:
	jmp _dict__dict___get__i64__i32_i32_L6
_dict__dict___get__i64__i32_i32_L6:
	movq $1, %rdi
	addq %r9, %rdi
	pushq %rax
	pushq %rdx
	movq %rdx, %r11
	movq %rdi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %r9
	jmp _dict__dict___get__i64__i32_i32_L1
_dict__dict___get__i64__i32_i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list___grow__class_4_f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list___grow__class_4_f32_L0:
	movq %rdi, %rbx
	movq 0(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $8, %rdi
	cmpq %rdi, %rsi
	setl %r11b
	movzbq %r11b, %rdx
	movq 0(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $2, %rdi
	imulq %rsi, %rdi
	cmpq $0, %rdx
movq $8, %r11
	movq %rdi, %r12
	cmovne %r11, %r12
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %r8
	movq %r12, 0(%r8)
	movslq 8(%rbx), %r9
	movq $0, %rcx
	movq $0, %rdx
	jmp _list__list___grow__class_4_f32_L1
_list__list___grow__class_4_f32_L1:
	cmpq %r9, %rdx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _list__list___grow__class_4_f32_L2
	jmp _list__list___grow__class_4_f32_L3
_list__list___grow__class_4_f32_L2:
	movq %rcx, %r10
	addq %rdx, %r10
	movq 0(%rbx), %rax
	movq $8, %rdi
	movq %r10, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rax), %rax
	movq $8, %rdi
	movq %r10, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %rax, (%r8,%rdi)
	movq $1, %rdi
	addq %rdi, %rdx
	jmp _list__list___grow__class_4_f32_L1
_list__list___grow__class_4_f32_L3:
	movq %r8, 0(%rbx)
	jmp _list__list___grow__class_4_f32_epilogue
_list__list___grow__class_4_f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_schedule__KernelPlan____init____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_schedule__KernelPlan____init____f32_L0:
	movq %rdi, %r9
	movq %rsi, %r8
	movq %rdx, %rsi
	movq %rcx, %rdi
	movq %r8, 0(%r9)
	movq %rsi, 8(%r9)
	movq %rdi, 16(%r9)
	jmp _schedule__KernelPlan____init____f32_epilogue
_schedule__KernelPlan____init____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__sub_mul__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__sub_mul__f32_L0:
	movq %rdi, -8(%rbp)
	movq %rsi, %rdi
	movq %rdi, -24(%rbp)
	movq %rdx, %rdi
	movq %rdi, -40(%rbp)
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movl $0, %r11d
	movd %r11d, %xmm1
	callq _data__TensorData__empty__f32
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %r13
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -16(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -16(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq $24, %rdi
	movq %rdi, 0(%r15)
	movq $1, %rdi
	movq %rdi, 8(%r15)
	movq %rbx, 16(%r15)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $96, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -32(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r15, 16(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r14, 40(%rbx)
	movq -24(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r13, 64(%rbx)
	movq -40(%rbp), %rdi
	movq %rdi, 72(%rbx)
	movq $24, %rdi
	movq %rdi, 80(%rbx)
	movq %r12, 88(%rbx)
	movq $184, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $115, %rdi
	movb %dil, 80(%rcx)
	movq $117, %rdi
	movb %dil, 88(%rcx)
	movq $98, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $109, %rdi
	movb %dil, 112(%rcx)
	movq $117, %rdi
	movb %dil, 120(%rcx)
	movq $108, %rdi
	movb %dil, 128(%rcx)
	movq $95, %rdi
	movb %dil, 136(%rcx)
	movq $95, %rdi
	movb %dil, 144(%rcx)
	movq $102, %rdi
	movb %dil, 152(%rcx)
	movq $51, %rdi
	movb %dil, 160(%rcx)
	movq $50, %rdi
	movb %dil, 168(%rcx)
	movq $0, %rdi
	movb %dil, 176(%rcx)
	movq %rbx, %rdi
	movq $4, %rsi
	movq -16(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -32(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__sub_mul__f32_epilogue
_data__TensorData__sub_mul__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $48, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__where_gt__f32_f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $64, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__where_gt__f32_f32_L0:
	movq %rdi, -16(%rbp)
	movq %rsi, %rdi
	movq %rdi, -40(%rbp)
	movq %rdx, %rdi
	movq %rdi, -24(%rbp)
	movq %rcx, %rdi
	movq %rdi, -56(%rbp)
	movq -24(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq -24(%rbp), %rdi
	movslq 12(%rdi), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movl $0, %r11d
	movd %r11d, %xmm1
	callq _data__TensorData__empty__f32
	movq %rax, %rdi
	movq %rdi, -48(%rbp)
	movq -16(%rbp), %rdi
	movslq 8(%rdi), %r13
	movq -16(%rbp), %rdi
	movslq 12(%rdi), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq -32(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -32(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -32(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq $24, %rsi
	movq -8(%rbp), %rdi
	movq %rsi, 0(%rdi)
	movq $1, %rsi
	movq -8(%rbp), %rdi
	movq %rsi, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq $24, %rdi
	movq %rdi, 0(%r15)
	movq $1, %rdi
	movq %rdi, 8(%r15)
	movq %rbx, 16(%r15)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $120, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -48(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 16(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r15, 40(%rbx)
	movq -40(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r14, 64(%rbx)
	movq -24(%rbp), %rdi
	movq %rdi, 72(%rbx)
	movq $24, %rdi
	movq %rdi, 80(%rbx)
	movq %r13, 88(%rbx)
	movq -56(%rbp), %rdi
	movq %rdi, 96(%rbx)
	movq $24, %rdi
	movq %rdi, 104(%rbx)
	movq %r12, 112(%rbx)
	movq $224, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $119, %rdi
	movb %dil, 80(%rcx)
	movq $104, %rdi
	movb %dil, 88(%rcx)
	movq $101, %rdi
	movb %dil, 96(%rcx)
	movq $114, %rdi
	movb %dil, 104(%rcx)
	movq $101, %rdi
	movb %dil, 112(%rcx)
	movq $95, %rdi
	movb %dil, 120(%rcx)
	movq $103, %rdi
	movb %dil, 128(%rcx)
	movq $116, %rdi
	movb %dil, 136(%rcx)
	movq $95, %rdi
	movb %dil, 144(%rcx)
	movq $95, %rdi
	movb %dil, 152(%rcx)
	movq $102, %rdi
	movb %dil, 160(%rcx)
	movq $51, %rdi
	movb %dil, 168(%rcx)
	movq $50, %rdi
	movb %dil, 176(%rcx)
	movq $95, %rdi
	movb %dil, 184(%rcx)
	movq $102, %rdi
	movb %dil, 192(%rcx)
	movq $51, %rdi
	movb %dil, 200(%rcx)
	movq $50, %rdi
	movb %dil, 208(%rcx)
	movq $0, %rdi
	movb %dil, 216(%rcx)
	movq %rbx, %rdi
	movq $5, %rsi
	movq -32(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -48(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__where_gt__f32_f32_epilogue
_data__TensorData__where_gt__f32_f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $64, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__add_matmul__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__add_matmul__f32_L0:
	movq %rdi, -8(%rbp)
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movq %rdx, %rdi
	movq %rdi, -32(%rbp)
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq -16(%rbp), %rdi
	movslq 12(%rdi), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movl $0, %r11d
	movd %r11d, %xmm1
	callq _data__TensorData__empty__f32
	movq %rax, %rdi
	movq %rdi, -40(%rbp)
	movq -16(%rbp), %rdi
	movslq 12(%rdi), %r13
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -24(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -24(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -24(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq $24, %rdi
	movq %rdi, 0(%r15)
	movq $1, %rdi
	movq %rdi, 8(%r15)
	movq %rbx, 16(%r15)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $96, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -40(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r15, 16(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r14, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r13, 64(%rbx)
	movq -32(%rbp), %rdi
	movq %rdi, 72(%rbx)
	movq $24, %rdi
	movq %rdi, 80(%rbx)
	movq %r12, 88(%rbx)
	movq $208, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $97, %rdi
	movb %dil, 80(%rcx)
	movq $100, %rdi
	movb %dil, 88(%rcx)
	movq $100, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $109, %rdi
	movb %dil, 112(%rcx)
	movq $97, %rdi
	movb %dil, 120(%rcx)
	movq $116, %rdi
	movb %dil, 128(%rcx)
	movq $109, %rdi
	movb %dil, 136(%rcx)
	movq $117, %rdi
	movb %dil, 144(%rcx)
	movq $108, %rdi
	movb %dil, 152(%rcx)
	movq $95, %rdi
	movb %dil, 160(%rcx)
	movq $95, %rdi
	movb %dil, 168(%rcx)
	movq $102, %rdi
	movb %dil, 176(%rcx)
	movq $51, %rdi
	movb %dil, 184(%rcx)
	movq $50, %rdi
	movb %dil, 192(%rcx)
	movq $0, %rdi
	movb %dil, 200(%rcx)
	movq %rbx, %rdi
	movq $4, %rsi
	movq -24(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -40(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__add_matmul__f32_epilogue
_data__TensorData__add_matmul__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $48, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__add_tile_matmul__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__add_tile_matmul__f32_L0:
	movq %rdi, -8(%rbp)
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movq %rdx, %rdi
	movq %rdi, -48(%rbp)
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq -16(%rbp), %rdi
	movslq 12(%rdi), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movl $0, %r11d
	movd %r11d, %xmm1
	callq _data__TensorData__empty__f32
	movq %rax, %rdi
	movq %rdi, -40(%rbp)
	movq -16(%rbp), %rdi
	movslq 12(%rdi), %r13
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq -32(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -32(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -32(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $8, %r13
	movq $8, %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -24(%rbp), %rdi
	movq %r13, 0(%rdi)
	movq -24(%rbp), %rdi
	movq %r12, 8(%rdi)
	movq -24(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq $24, %rdi
	movq %rdi, 0(%r15)
	movq $1, %rdi
	movq %rdi, 8(%r15)
	movq %rbx, 16(%r15)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $96, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -40(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r15, 16(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r14, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r13, 64(%rbx)
	movq -48(%rbp), %rdi
	movq %rdi, 72(%rbx)
	movq $24, %rdi
	movq %rdi, 80(%rbx)
	movq %r12, 88(%rbx)
	movq $208, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $97, %rdi
	movb %dil, 80(%rcx)
	movq $100, %rdi
	movb %dil, 88(%rcx)
	movq $100, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $116, %rdi
	movb %dil, 112(%rcx)
	movq $105, %rdi
	movb %dil, 120(%rcx)
	movq $108, %rdi
	movb %dil, 128(%rcx)
	movq $101, %rdi
	movb %dil, 136(%rcx)
	movq $95, %rdi
	movb %dil, 144(%rcx)
	movq $109, %rdi
	movb %dil, 152(%rcx)
	movq $97, %rdi
	movb %dil, 160(%rcx)
	movq $116, %rdi
	movb %dil, 168(%rcx)
	movq $109, %rdi
	movb %dil, 176(%rcx)
	movq $117, %rdi
	movb %dil, 184(%rcx)
	movq $108, %rdi
	movb %dil, 192(%rcx)
	movq $0, %rdi
	movb %dil, 200(%rcx)
	movq %rbx, %rdi
	movq $4, %rsi
	movq -32(%rbp), %rdx
	movq -24(%rbp), %r8
	callq gpu_enqueue
	movq -40(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__add_tile_matmul__f32_epilogue
_data__TensorData__add_tile_matmul__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $48, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__tile_matmul__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__tile_matmul__f32_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -8(%rbp)
	movslq 8(%r15), %r12
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movl $0, %r11d
	movd %r11d, %xmm1
	callq _data__TensorData__empty__f32
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %r13
	movslq 8(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -24(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -24(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -24(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $8, %r13
	movq $8, %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movq %r13, 0(%rdi)
	movq -16(%rbp), %rdi
	movq %r12, 8(%rdi)
	movq -16(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -32(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $176, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $116, %rdi
	movb %dil, 80(%rcx)
	movq $105, %rdi
	movb %dil, 88(%rcx)
	movq $108, %rdi
	movb %dil, 96(%rcx)
	movq $101, %rdi
	movb %dil, 104(%rcx)
	movq $95, %rdi
	movb %dil, 112(%rcx)
	movq $109, %rdi
	movb %dil, 120(%rcx)
	movq $97, %rdi
	movb %dil, 128(%rcx)
	movq $116, %rdi
	movb %dil, 136(%rcx)
	movq $109, %rdi
	movb %dil, 144(%rcx)
	movq $117, %rdi
	movb %dil, 152(%rcx)
	movq $108, %rdi
	movb %dil, 160(%rcx)
	movq $0, %rdi
	movb %dil, 168(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -24(%rbp), %rdx
	movq -16(%rbp), %r8
	callq gpu_enqueue
	movq -32(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__tile_matmul__f32_epilogue
_data__TensorData__tile_matmul__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_eval__evaluate_uncached__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_eval__evaluate_uncached__f32_L0:
	movq %rdi, %rbx
	movq 16(%rbx), %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__f32_L1
	jmp _eval__evaluate_uncached__f32_L2
_eval__evaluate_uncached__f32_L1:
	movq 8(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__f32_epilogue
_eval__evaluate_uncached__f32_L2:
	movq 16(%rbx), %rsi
	movq $2, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__f32_L4
	jmp _eval__evaluate_uncached__f32_L5
_eval__evaluate_uncached__f32_L3:
_eval__evaluate_uncached__f32_L4:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____add____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__f32_epilogue
_eval__evaluate_uncached__f32_L5:
	movq 16(%rbx), %rsi
	movq $3, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__f32_L7
	jmp _eval__evaluate_uncached__f32_L8
_eval__evaluate_uncached__f32_L6:
	jmp _eval__evaluate_uncached__f32_L3
_eval__evaluate_uncached__f32_L7:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____sub____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__f32_epilogue
_eval__evaluate_uncached__f32_L8:
	movq 16(%rbx), %rsi
	movq $4, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__f32_L10
	jmp _eval__evaluate_uncached__f32_L11
_eval__evaluate_uncached__f32_L9:
	jmp _eval__evaluate_uncached__f32_L6
_eval__evaluate_uncached__f32_L10:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____mul____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__f32_epilogue
_eval__evaluate_uncached__f32_L11:
	movq 16(%rbx), %rsi
	movq $5, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__f32_L13
	jmp _eval__evaluate_uncached__f32_L14
_eval__evaluate_uncached__f32_L12:
	jmp _eval__evaluate_uncached__f32_L9
_eval__evaluate_uncached__f32_L13:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____truediv____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__f32_epilogue
_eval__evaluate_uncached__f32_L14:
	movq 16(%rbx), %rsi
	movq $6, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__f32_L16
	jmp _eval__evaluate_uncached__f32_L17
_eval__evaluate_uncached__f32_L15:
	jmp _eval__evaluate_uncached__f32_L12
_eval__evaluate_uncached__f32_L16:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____matmul____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__f32_epilogue
_eval__evaluate_uncached__f32_L17:
	movq 16(%rbx), %rsi
	movq $7, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__f32_L19
	jmp _eval__evaluate_uncached__f32_L20
_eval__evaluate_uncached__f32_L18:
	jmp _eval__evaluate_uncached__f32_L15
_eval__evaluate_uncached__f32_L19:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData__tile_matmul__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__f32_epilogue
_eval__evaluate_uncached__f32_L20:
	movq 16(%rbx), %rsi
	movq $18, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__f32_L22
	jmp _eval__evaluate_uncached__f32_L23
_eval__evaluate_uncached__f32_L21:
	jmp _eval__evaluate_uncached__f32_L18
_eval__evaluate_uncached__f32_L22:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r13
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $24, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rdx
	movq %r12, %rdi
	movq %r13, %rsi
	callq _data__TensorData__where__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__f32_epilogue
_eval__evaluate_uncached__f32_L23:
	movq 16(%rbx), %rsi
	movq $19, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__f32_L25
	jmp _eval__evaluate_uncached__f32_L26
_eval__evaluate_uncached__f32_L24:
	jmp _eval__evaluate_uncached__f32_L21
_eval__evaluate_uncached__f32_L25:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____gt____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__f32_epilogue
_eval__evaluate_uncached__f32_L26:
	movq 16(%rbx), %rsi
	movq $20, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__f32_L28
	jmp _eval__evaluate_uncached__f32_L29
_eval__evaluate_uncached__f32_L27:
	jmp _eval__evaluate_uncached__f32_L24
_eval__evaluate_uncached__f32_L28:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____ge____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__f32_epilogue
_eval__evaluate_uncached__f32_L29:
	movq 16(%rbx), %rsi
	movq $21, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__f32_L31
	jmp _eval__evaluate_uncached__f32_L32
_eval__evaluate_uncached__f32_L30:
	jmp _eval__evaluate_uncached__f32_L27
_eval__evaluate_uncached__f32_L31:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____lt____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__f32_epilogue
_eval__evaluate_uncached__f32_L32:
	movq 16(%rbx), %rsi
	movq $22, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__f32_L34
	jmp _eval__evaluate_uncached__f32_L35
_eval__evaluate_uncached__f32_L33:
	jmp _eval__evaluate_uncached__f32_L30
_eval__evaluate_uncached__f32_L34:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____le____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__f32_epilogue
_eval__evaluate_uncached__f32_L35:
	movq 16(%rbx), %rsi
	movq $23, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__f32_L37
	jmp _eval__evaluate_uncached__f32_L38
_eval__evaluate_uncached__f32_L36:
	jmp _eval__evaluate_uncached__f32_L33
_eval__evaluate_uncached__f32_L37:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____eq____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__f32_epilogue
_eval__evaluate_uncached__f32_L38:
	movq 16(%rbx), %rsi
	movq $24, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__f32_L40
	jmp _eval__evaluate_uncached__f32_L41
_eval__evaluate_uncached__f32_L39:
	jmp _eval__evaluate_uncached__f32_L36
_eval__evaluate_uncached__f32_L40:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____ne____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__f32_epilogue
_eval__evaluate_uncached__f32_L41:
	movq 16(%rbx), %rsi
	movq $10, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__f32_L43
	jmp _eval__evaluate_uncached__f32_L44
_eval__evaluate_uncached__f32_L42:
	jmp _eval__evaluate_uncached__f32_L39
_eval__evaluate_uncached__f32_L43:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rdi
	callq _data__TensorData__exp__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__f32_epilogue
_eval__evaluate_uncached__f32_L44:
	movq 16(%rbx), %rsi
	movq $11, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__f32_L46
	jmp _eval__evaluate_uncached__f32_L47
_eval__evaluate_uncached__f32_L45:
	jmp _eval__evaluate_uncached__f32_L42
_eval__evaluate_uncached__f32_L46:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rdi
	callq _data__TensorData__sqrt__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__f32_epilogue
_eval__evaluate_uncached__f32_L47:
	movq 16(%rbx), %rsi
	movq $12, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__f32_L49
	jmp _eval__evaluate_uncached__f32_L50
_eval__evaluate_uncached__f32_L48:
	jmp _eval__evaluate_uncached__f32_L45
_eval__evaluate_uncached__f32_L49:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rdi
	movslq 32(%rbx), %rsi
	callq _data__TensorData__sum__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__f32_epilogue
_eval__evaluate_uncached__f32_L50:
	movq 16(%rbx), %rsi
	movq $13, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__f32_L52
	jmp _eval__evaluate_uncached__f32_L53
_eval__evaluate_uncached__f32_L51:
	jmp _eval__evaluate_uncached__f32_L48
_eval__evaluate_uncached__f32_L52:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rdi
	movslq 32(%rbx), %rsi
	callq _data__TensorData__max__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__f32_epilogue
_eval__evaluate_uncached__f32_L53:
	movq 16(%rbx), %rsi
	movq $14, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__f32_L55
	jmp _eval__evaluate_uncached__f32_L56
_eval__evaluate_uncached__f32_L54:
	jmp _eval__evaluate_uncached__f32_L51
_eval__evaluate_uncached__f32_L55:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rdi
	movslq 32(%rbx), %rsi
	callq _data__TensorData__argmax__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__f32_epilogue
_eval__evaluate_uncached__f32_L56:
	movq 16(%rbx), %rsi
	movq $16, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__f32_L58
	jmp _eval__evaluate_uncached__f32_L59
_eval__evaluate_uncached__f32_L57:
	jmp _eval__evaluate_uncached__f32_L54
_eval__evaluate_uncached__f32_L58:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rdi
	movq 24(%rbx), %rsi
	callq _data__TensorData__broadcast_to__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__f32_epilogue
_eval__evaluate_uncached__f32_L59:
	movq 16(%rbx), %rsi
	movq $17, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__f32_L61
	jmp _eval__evaluate_uncached__f32_L62
_eval__evaluate_uncached__f32_L60:
	jmp _eval__evaluate_uncached__f32_L57
_eval__evaluate_uncached__f32_L61:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rdi
	callq _data__TensorData__transpose__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__f32_epilogue
_eval__evaluate_uncached__f32_L62:
	jmp _eval__evaluate_uncached__f32_L63
_eval__evaluate_uncached__f32_L63:
	jmp _eval__evaluate_uncached__f32_L60
_eval__evaluate_uncached__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____init____i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____init____i32_L0:
	movq %rdi, %rcx
	movq %rsi, %rdi
	movq %rdx, %rsi
	movq %rdi, 0(%rcx)
	movq $0, %rdi
	movslq (%rdi,%rsi), %rdi
	movl %edi, 8(%rcx)
	movq $8, %rdi
	movslq (%rdi,%rsi), %rdi
	movl %edi, 12(%rcx)
	movq $8, %rdi
	movslq (%rdi,%rsi), %rdi
	movl %edi, 16(%rcx)
	movq $1, %rdi
	movl %edi, 20(%rcx)
	jmp _data__TensorData____init____i32_epilogue
_data__TensorData____init____i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list____init____class_4_i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list____init____class_4_i32_L0:
	movq %rdi, %rdx
	movq %rsi, %rdi
	movq %rdi, 0(%rdx)
	movslq 0(%rdi), %rdi
	movl %edi, 8(%rdx)
	jmp _list__list____init____class_4_i32_epilogue
_list__list____init____class_4_i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list____init____class_3_i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list____init____class_3_i32_L0:
	movq %rdi, %rdx
	movq %rsi, %rdi
	movq %rdi, 0(%rdx)
	movslq 0(%rdi), %rdi
	movl %edi, 8(%rdx)
	jmp _list__list____init____class_3_i32_epilogue
_list__list____init____class_3_i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list___grow__class_4_i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list___grow__class_4_i32_L0:
	movq %rdi, %rbx
	movq 0(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $8, %rdi
	cmpq %rdi, %rsi
	setl %r11b
	movzbq %r11b, %rdx
	movq 0(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $2, %rdi
	imulq %rsi, %rdi
	cmpq $0, %rdx
movq $8, %r11
	movq %rdi, %r12
	cmovne %r11, %r12
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %r8
	movq %r12, 0(%r8)
	movslq 8(%rbx), %r9
	movq $0, %rcx
	movq $0, %rdx
	jmp _list__list___grow__class_4_i32_L1
_list__list___grow__class_4_i32_L1:
	cmpq %r9, %rdx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _list__list___grow__class_4_i32_L2
	jmp _list__list___grow__class_4_i32_L3
_list__list___grow__class_4_i32_L2:
	movq %rcx, %r10
	addq %rdx, %r10
	movq 0(%rbx), %rax
	movq $8, %rdi
	movq %r10, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rax), %rax
	movq $8, %rdi
	movq %r10, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %rax, (%r8,%rdi)
	movq $1, %rdi
	addq %rdi, %rdx
	jmp _list__list___grow__class_4_i32_L1
_list__list___grow__class_4_i32_L3:
	movq %r8, 0(%rbx)
	jmp _list__list___grow__class_4_i32_epilogue
_list__list___grow__class_4_i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list___grow__class_3_i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list___grow__class_3_i32_L0:
	movq %rdi, %rbx
	movq 0(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $8, %rdi
	cmpq %rdi, %rsi
	setl %r11b
	movzbq %r11b, %rdx
	movq 0(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $2, %rdi
	imulq %rsi, %rdi
	cmpq $0, %rdx
movq $8, %r11
	movq %rdi, %r12
	cmovne %r11, %r12
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %r8
	movq %r12, 0(%r8)
	movslq 8(%rbx), %r9
	movq $0, %rcx
	movq $0, %rdx
	jmp _list__list___grow__class_3_i32_L1
_list__list___grow__class_3_i32_L1:
	cmpq %r9, %rdx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _list__list___grow__class_3_i32_L2
	jmp _list__list___grow__class_3_i32_L3
_list__list___grow__class_3_i32_L2:
	movq %rcx, %r10
	addq %rdx, %r10
	movq 0(%rbx), %rax
	movq $8, %rdi
	movq %r10, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rax), %rax
	movq $8, %rdi
	movq %r10, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %rax, (%r8,%rdi)
	movq $1, %rdi
	addq %rdi, %rdx
	jmp _list__list___grow__class_3_i32_L1
_list__list___grow__class_3_i32_L3:
	movq %r8, 0(%rbx)
	jmp _list__list___grow__class_3_i32_epilogue
_list__list___grow__class_3_i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_schedule__KernelPlan____init____i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_schedule__KernelPlan____init____i32_L0:
	movq %rdi, %r9
	movq %rsi, %r8
	movq %rdx, %rsi
	movq %rcx, %rdi
	movq %r8, 0(%r9)
	movq %rsi, 8(%r9)
	movq %rdi, 16(%r9)
	jmp _schedule__KernelPlan____init____i32_epilogue
_schedule__KernelPlan____init____i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__sub_mul__i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__sub_mul__i32_L0:
	movq %rdi, -8(%rbp)
	movq %rsi, %rdi
	movq %rdi, -32(%rbp)
	movq %rdx, %rdi
	movq %rdi, -40(%rbp)
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__i32
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %r13
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -16(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -16(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq $24, %rdi
	movq %rdi, 0(%r15)
	movq $1, %rdi
	movq %rdi, 8(%r15)
	movq %rbx, 16(%r15)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $96, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r15, 16(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r14, 40(%rbx)
	movq -32(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r13, 64(%rbx)
	movq -40(%rbp), %rdi
	movq %rdi, 72(%rbx)
	movq $24, %rdi
	movq %rdi, 80(%rbx)
	movq %r12, 88(%rbx)
	movq $184, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $115, %rdi
	movb %dil, 80(%rcx)
	movq $117, %rdi
	movb %dil, 88(%rcx)
	movq $98, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $109, %rdi
	movb %dil, 112(%rcx)
	movq $117, %rdi
	movb %dil, 120(%rcx)
	movq $108, %rdi
	movb %dil, 128(%rcx)
	movq $95, %rdi
	movb %dil, 136(%rcx)
	movq $95, %rdi
	movb %dil, 144(%rcx)
	movq $105, %rdi
	movb %dil, 152(%rcx)
	movq $51, %rdi
	movb %dil, 160(%rcx)
	movq $50, %rdi
	movb %dil, 168(%rcx)
	movq $0, %rdi
	movb %dil, 176(%rcx)
	movq %rbx, %rdi
	movq $4, %rsi
	movq -16(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__sub_mul__i32_epilogue
_data__TensorData__sub_mul__i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $48, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__where_gt__i32_f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $64, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__where_gt__i32_f32_L0:
	movq %rdi, -16(%rbp)
	movq %rsi, %rdi
	movq %rdi, -40(%rbp)
	movq %rdx, %rdi
	movq %rdi, -24(%rbp)
	movq %rcx, %rdi
	movq %rdi, -56(%rbp)
	movq -24(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq -24(%rbp), %rdi
	movslq 12(%rdi), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__i32
	movq %rax, %rdi
	movq %rdi, -48(%rbp)
	movq -16(%rbp), %rdi
	movslq 8(%rdi), %r13
	movq -16(%rbp), %rdi
	movslq 12(%rdi), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq -32(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -32(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -32(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq $24, %rsi
	movq -8(%rbp), %rdi
	movq %rsi, 0(%rdi)
	movq $1, %rsi
	movq -8(%rbp), %rdi
	movq %rsi, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq $24, %rdi
	movq %rdi, 0(%r15)
	movq $1, %rdi
	movq %rdi, 8(%r15)
	movq %rbx, 16(%r15)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $120, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -48(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 16(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r15, 40(%rbx)
	movq -40(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r14, 64(%rbx)
	movq -24(%rbp), %rdi
	movq %rdi, 72(%rbx)
	movq $24, %rdi
	movq %rdi, 80(%rbx)
	movq %r13, 88(%rbx)
	movq -56(%rbp), %rdi
	movq %rdi, 96(%rbx)
	movq $24, %rdi
	movq %rdi, 104(%rbx)
	movq %r12, 112(%rbx)
	movq $224, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $119, %rdi
	movb %dil, 80(%rcx)
	movq $104, %rdi
	movb %dil, 88(%rcx)
	movq $101, %rdi
	movb %dil, 96(%rcx)
	movq $114, %rdi
	movb %dil, 104(%rcx)
	movq $101, %rdi
	movb %dil, 112(%rcx)
	movq $95, %rdi
	movb %dil, 120(%rcx)
	movq $103, %rdi
	movb %dil, 128(%rcx)
	movq $116, %rdi
	movb %dil, 136(%rcx)
	movq $95, %rdi
	movb %dil, 144(%rcx)
	movq $95, %rdi
	movb %dil, 152(%rcx)
	movq $105, %rdi
	movb %dil, 160(%rcx)
	movq $51, %rdi
	movb %dil, 168(%rcx)
	movq $50, %rdi
	movb %dil, 176(%rcx)
	movq $95, %rdi
	movb %dil, 184(%rcx)
	movq $102, %rdi
	movb %dil, 192(%rcx)
	movq $51, %rdi
	movb %dil, 200(%rcx)
	movq $50, %rdi
	movb %dil, 208(%rcx)
	movq $0, %rdi
	movb %dil, 216(%rcx)
	movq %rbx, %rdi
	movq $5, %rsi
	movq -32(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -48(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__where_gt__i32_f32_epilogue
_data__TensorData__where_gt__i32_f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $64, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__add_matmul__i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__add_matmul__i32_L0:
	movq %rdi, -8(%rbp)
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movq %rdx, %rdi
	movq %rdi, -32(%rbp)
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq -16(%rbp), %rdi
	movslq 12(%rdi), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__i32
	movq %rax, %rdi
	movq %rdi, -40(%rbp)
	movq -16(%rbp), %rdi
	movslq 12(%rdi), %r13
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -24(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -24(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -24(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq $24, %rdi
	movq %rdi, 0(%r15)
	movq $1, %rdi
	movq %rdi, 8(%r15)
	movq %rbx, 16(%r15)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $96, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -40(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r15, 16(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r14, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r13, 64(%rbx)
	movq -32(%rbp), %rdi
	movq %rdi, 72(%rbx)
	movq $24, %rdi
	movq %rdi, 80(%rbx)
	movq %r12, 88(%rbx)
	movq $208, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $97, %rdi
	movb %dil, 80(%rcx)
	movq $100, %rdi
	movb %dil, 88(%rcx)
	movq $100, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $109, %rdi
	movb %dil, 112(%rcx)
	movq $97, %rdi
	movb %dil, 120(%rcx)
	movq $116, %rdi
	movb %dil, 128(%rcx)
	movq $109, %rdi
	movb %dil, 136(%rcx)
	movq $117, %rdi
	movb %dil, 144(%rcx)
	movq $108, %rdi
	movb %dil, 152(%rcx)
	movq $95, %rdi
	movb %dil, 160(%rcx)
	movq $95, %rdi
	movb %dil, 168(%rcx)
	movq $105, %rdi
	movb %dil, 176(%rcx)
	movq $51, %rdi
	movb %dil, 184(%rcx)
	movq $50, %rdi
	movb %dil, 192(%rcx)
	movq $0, %rdi
	movb %dil, 200(%rcx)
	movq %rbx, %rdi
	movq $4, %rsi
	movq -24(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -40(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__add_matmul__i32_epilogue
_data__TensorData__add_matmul__i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $48, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__add_tile_matmul__i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__add_tile_matmul__i32_L0:
	movq %rdi, -8(%rbp)
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movq %rdx, %rdi
	movq %rdi, -48(%rbp)
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq -16(%rbp), %rdi
	movslq 12(%rdi), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__i32
	movq %rax, %rdi
	movq %rdi, -40(%rbp)
	movq -16(%rbp), %rdi
	movslq 12(%rdi), %r13
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq -32(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -32(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -32(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $8, %r13
	movq $8, %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -24(%rbp), %rdi
	movq %r13, 0(%rdi)
	movq -24(%rbp), %rdi
	movq %r12, 8(%rdi)
	movq -24(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq $24, %rdi
	movq %rdi, 0(%r15)
	movq $1, %rdi
	movq %rdi, 8(%r15)
	movq %rbx, 16(%r15)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $96, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -40(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r15, 16(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r14, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r13, 64(%rbx)
	movq -48(%rbp), %rdi
	movq %rdi, 72(%rbx)
	movq $24, %rdi
	movq %rdi, 80(%rbx)
	movq %r12, 88(%rbx)
	movq $208, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $97, %rdi
	movb %dil, 80(%rcx)
	movq $100, %rdi
	movb %dil, 88(%rcx)
	movq $100, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $116, %rdi
	movb %dil, 112(%rcx)
	movq $105, %rdi
	movb %dil, 120(%rcx)
	movq $108, %rdi
	movb %dil, 128(%rcx)
	movq $101, %rdi
	movb %dil, 136(%rcx)
	movq $95, %rdi
	movb %dil, 144(%rcx)
	movq $109, %rdi
	movb %dil, 152(%rcx)
	movq $97, %rdi
	movb %dil, 160(%rcx)
	movq $116, %rdi
	movb %dil, 168(%rcx)
	movq $109, %rdi
	movb %dil, 176(%rcx)
	movq $117, %rdi
	movb %dil, 184(%rcx)
	movq $108, %rdi
	movb %dil, 192(%rcx)
	movq $0, %rdi
	movb %dil, 200(%rcx)
	movq %rbx, %rdi
	movq $4, %rsi
	movq -32(%rbp), %rdx
	movq -24(%rbp), %r8
	callq gpu_enqueue
	movq -40(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__add_tile_matmul__i32_epilogue
_data__TensorData__add_tile_matmul__i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $48, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__tile_matmul__i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__tile_matmul__i32_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -8(%rbp)
	movslq 8(%r15), %r12
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__i32
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %r13
	movslq 8(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -24(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -24(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -24(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $8, %r13
	movq $8, %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movq %r13, 0(%rdi)
	movq -16(%rbp), %rdi
	movq %r12, 8(%rdi)
	movq -16(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -32(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $176, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $116, %rdi
	movb %dil, 80(%rcx)
	movq $105, %rdi
	movb %dil, 88(%rcx)
	movq $108, %rdi
	movb %dil, 96(%rcx)
	movq $101, %rdi
	movb %dil, 104(%rcx)
	movq $95, %rdi
	movb %dil, 112(%rcx)
	movq $109, %rdi
	movb %dil, 120(%rcx)
	movq $97, %rdi
	movb %dil, 128(%rcx)
	movq $116, %rdi
	movb %dil, 136(%rcx)
	movq $109, %rdi
	movb %dil, 144(%rcx)
	movq $117, %rdi
	movb %dil, 152(%rcx)
	movq $108, %rdi
	movb %dil, 160(%rcx)
	movq $0, %rdi
	movb %dil, 168(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -24(%rbp), %rdx
	movq -16(%rbp), %r8
	callq gpu_enqueue
	movq -32(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__tile_matmul__i32_epilogue
_data__TensorData__tile_matmul__i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_eval__evaluate_uncached__i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_eval__evaluate_uncached__i32_L0:
	movq %rdi, %rbx
	movq 16(%rbx), %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__i32_L1
	jmp _eval__evaluate_uncached__i32_L2
_eval__evaluate_uncached__i32_L1:
	movq 8(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__i32_epilogue
_eval__evaluate_uncached__i32_L2:
	movq 16(%rbx), %rsi
	movq $2, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__i32_L4
	jmp _eval__evaluate_uncached__i32_L5
_eval__evaluate_uncached__i32_L3:
_eval__evaluate_uncached__i32_L4:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____add____i32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__i32_epilogue
_eval__evaluate_uncached__i32_L5:
	movq 16(%rbx), %rsi
	movq $3, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__i32_L7
	jmp _eval__evaluate_uncached__i32_L8
_eval__evaluate_uncached__i32_L6:
	jmp _eval__evaluate_uncached__i32_L3
_eval__evaluate_uncached__i32_L7:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____sub____i32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__i32_epilogue
_eval__evaluate_uncached__i32_L8:
	movq 16(%rbx), %rsi
	movq $4, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__i32_L10
	jmp _eval__evaluate_uncached__i32_L11
_eval__evaluate_uncached__i32_L9:
	jmp _eval__evaluate_uncached__i32_L6
_eval__evaluate_uncached__i32_L10:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____mul____i32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__i32_epilogue
_eval__evaluate_uncached__i32_L11:
	movq 16(%rbx), %rsi
	movq $5, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__i32_L13
	jmp _eval__evaluate_uncached__i32_L14
_eval__evaluate_uncached__i32_L12:
	jmp _eval__evaluate_uncached__i32_L9
_eval__evaluate_uncached__i32_L13:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____truediv____i32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__i32_epilogue
_eval__evaluate_uncached__i32_L14:
	movq 16(%rbx), %rsi
	movq $6, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__i32_L16
	jmp _eval__evaluate_uncached__i32_L17
_eval__evaluate_uncached__i32_L15:
	jmp _eval__evaluate_uncached__i32_L12
_eval__evaluate_uncached__i32_L16:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____matmul____i32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__i32_epilogue
_eval__evaluate_uncached__i32_L17:
	movq 16(%rbx), %rsi
	movq $7, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__i32_L19
	jmp _eval__evaluate_uncached__i32_L20
_eval__evaluate_uncached__i32_L18:
	jmp _eval__evaluate_uncached__i32_L15
_eval__evaluate_uncached__i32_L19:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData__tile_matmul__i32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__i32_epilogue
_eval__evaluate_uncached__i32_L20:
	movq 16(%rbx), %rsi
	movq $18, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__i32_L22
	jmp _eval__evaluate_uncached__i32_L23
_eval__evaluate_uncached__i32_L21:
	jmp _eval__evaluate_uncached__i32_L18
_eval__evaluate_uncached__i32_L22:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %r13
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $24, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %rdx
	movq %r12, %rdi
	movq %r13, %rsi
	callq _data__TensorData__where__i32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__i32_epilogue
_eval__evaluate_uncached__i32_L23:
	movq 16(%rbx), %rsi
	movq $19, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__i32_L25
	jmp _eval__evaluate_uncached__i32_L26
_eval__evaluate_uncached__i32_L24:
	jmp _eval__evaluate_uncached__i32_L21
_eval__evaluate_uncached__i32_L25:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____gt____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__i32_epilogue
_eval__evaluate_uncached__i32_L26:
	movq 16(%rbx), %rsi
	movq $20, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__i32_L28
	jmp _eval__evaluate_uncached__i32_L29
_eval__evaluate_uncached__i32_L27:
	jmp _eval__evaluate_uncached__i32_L24
_eval__evaluate_uncached__i32_L28:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____ge____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__i32_epilogue
_eval__evaluate_uncached__i32_L29:
	movq 16(%rbx), %rsi
	movq $21, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__i32_L31
	jmp _eval__evaluate_uncached__i32_L32
_eval__evaluate_uncached__i32_L30:
	jmp _eval__evaluate_uncached__i32_L27
_eval__evaluate_uncached__i32_L31:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____lt____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__i32_epilogue
_eval__evaluate_uncached__i32_L32:
	movq 16(%rbx), %rsi
	movq $22, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__i32_L34
	jmp _eval__evaluate_uncached__i32_L35
_eval__evaluate_uncached__i32_L33:
	jmp _eval__evaluate_uncached__i32_L30
_eval__evaluate_uncached__i32_L34:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____le____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__i32_epilogue
_eval__evaluate_uncached__i32_L35:
	movq 16(%rbx), %rsi
	movq $23, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__i32_L37
	jmp _eval__evaluate_uncached__i32_L38
_eval__evaluate_uncached__i32_L36:
	jmp _eval__evaluate_uncached__i32_L33
_eval__evaluate_uncached__i32_L37:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____eq____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__i32_epilogue
_eval__evaluate_uncached__i32_L38:
	movq 16(%rbx), %rsi
	movq $24, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__i32_L40
	jmp _eval__evaluate_uncached__i32_L41
_eval__evaluate_uncached__i32_L39:
	jmp _eval__evaluate_uncached__i32_L36
_eval__evaluate_uncached__i32_L40:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____ne____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__i32_epilogue
_eval__evaluate_uncached__i32_L41:
	movq 16(%rbx), %rsi
	movq $10, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__i32_L43
	jmp _eval__evaluate_uncached__i32_L44
_eval__evaluate_uncached__i32_L42:
	jmp _eval__evaluate_uncached__i32_L39
_eval__evaluate_uncached__i32_L43:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %rdi
	callq _data__TensorData__exp__i32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__i32_epilogue
_eval__evaluate_uncached__i32_L44:
	movq 16(%rbx), %rsi
	movq $11, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__i32_L46
	jmp _eval__evaluate_uncached__i32_L47
_eval__evaluate_uncached__i32_L45:
	jmp _eval__evaluate_uncached__i32_L42
_eval__evaluate_uncached__i32_L46:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %rdi
	callq _data__TensorData__sqrt__i32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__i32_epilogue
_eval__evaluate_uncached__i32_L47:
	movq 16(%rbx), %rsi
	movq $12, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__i32_L49
	jmp _eval__evaluate_uncached__i32_L50
_eval__evaluate_uncached__i32_L48:
	jmp _eval__evaluate_uncached__i32_L45
_eval__evaluate_uncached__i32_L49:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %rdi
	movslq 32(%rbx), %rsi
	callq _data__TensorData__sum__i32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__i32_epilogue
_eval__evaluate_uncached__i32_L50:
	movq 16(%rbx), %rsi
	movq $13, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__i32_L52
	jmp _eval__evaluate_uncached__i32_L53
_eval__evaluate_uncached__i32_L51:
	jmp _eval__evaluate_uncached__i32_L48
_eval__evaluate_uncached__i32_L52:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %rdi
	movslq 32(%rbx), %rsi
	callq _data__TensorData__max__i32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__i32_epilogue
_eval__evaluate_uncached__i32_L53:
	movq 16(%rbx), %rsi
	movq $14, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__i32_L55
	jmp _eval__evaluate_uncached__i32_L56
_eval__evaluate_uncached__i32_L54:
	jmp _eval__evaluate_uncached__i32_L51
_eval__evaluate_uncached__i32_L55:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %rdi
	movslq 32(%rbx), %rsi
	callq _data__TensorData__argmax__i32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__i32_epilogue
_eval__evaluate_uncached__i32_L56:
	movq 16(%rbx), %rsi
	movq $16, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__i32_L58
	jmp _eval__evaluate_uncached__i32_L59
_eval__evaluate_uncached__i32_L57:
	jmp _eval__evaluate_uncached__i32_L54
_eval__evaluate_uncached__i32_L58:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %rdi
	movq 24(%rbx), %rsi
	callq _data__TensorData__broadcast_to__i32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__i32_epilogue
_eval__evaluate_uncached__i32_L59:
	movq 16(%rbx), %rsi
	movq $17, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__i32_L61
	jmp _eval__evaluate_uncached__i32_L62
_eval__evaluate_uncached__i32_L60:
	jmp _eval__evaluate_uncached__i32_L57
_eval__evaluate_uncached__i32_L61:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__i32
	movq %rax, %rdi
	callq _data__TensorData__transpose__i32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__i32_epilogue
_eval__evaluate_uncached__i32_L62:
	jmp _eval__evaluate_uncached__i32_L63
_eval__evaluate_uncached__i32_L63:
	jmp _eval__evaluate_uncached__i32_L60
_eval__evaluate_uncached__i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__empty__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__empty__f32_L0:
	movq %rdi, %rbx
	movq $0, %rdi
	movslq (%rdi,%rbx), %rsi
	movq $8, %rdi
	movslq (%rdi,%rbx), %rdi
	movq %rsi, %r12
	imulq %rdi, %r12
	movq $4, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r12, 0(%r13)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r13, %rsi
	movq %rbx, %rdx
	callq _data__TensorData____init____f32
	movq %r12, %rax
	jmp _data__TensorData__empty__f32_epilogue
_data__TensorData__empty__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_eval__evaluate__bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_eval__evaluate__bool_L0:
	movq %rdi, %r12
	movq 8(%r12), %rdi
	movslq 8(%rdi), %rdi
	movq $0, %rsi
	cmpq %rsi, %rdi
	setg %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate__bool_L1
	jmp _eval__evaluate__bool_L2
_eval__evaluate__bool_L1:
	movq 8(%r12), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, %rax
	jmp _eval__evaluate__bool_epilogue
_eval__evaluate__bool_L2:
	jmp _eval__evaluate__bool_L3
_eval__evaluate__bool_L3:
	movq %r12, %rdi
	callq _schedule__schedule__bool
	movq %rax, %rdi
	callq _eval__execute__bool
	movq %rax, %rbx
	movq 8(%r12), %rdi
	movq %rbx, %rsi
	callq _list__list__append__class_4_bool
	movq %rbx, %rax
	jmp _eval__evaluate__bool_epilogue
_eval__evaluate__bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__where__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__where__f32_L0:
	movq %rdi, -32(%rbp)
	movq %rsi, %rdi
	movq %rdi, -8(%rbp)
	movq %rdx, %rdi
	movq %rdi, -40(%rbp)
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movl $0, %r11d
	movd %r11d, %xmm1
	callq _data__TensorData__empty__f32
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r13
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -16(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -16(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq $24, %rdi
	movq %rdi, 0(%r15)
	movq $1, %rdi
	movq %rdi, 8(%r15)
	movq %rbx, 16(%r15)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $96, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r15, 16(%rbx)
	movq -32(%rbp), %rdi
	movq %rdi, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r14, 40(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r13, 64(%rbx)
	movq -40(%rbp), %rdi
	movq %rdi, 72(%rbx)
	movq $24, %rdi
	movq %rdi, 80(%rbx)
	movq %r12, 88(%rbx)
	movq $168, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $119, %rdi
	movb %dil, 80(%rcx)
	movq $104, %rdi
	movb %dil, 88(%rcx)
	movq $101, %rdi
	movb %dil, 96(%rcx)
	movq $114, %rdi
	movb %dil, 104(%rcx)
	movq $101, %rdi
	movb %dil, 112(%rcx)
	movq $95, %rdi
	movb %dil, 120(%rcx)
	movq $95, %rdi
	movb %dil, 128(%rcx)
	movq $102, %rdi
	movb %dil, 136(%rcx)
	movq $51, %rdi
	movb %dil, 144(%rcx)
	movq $50, %rdi
	movb %dil, 152(%rcx)
	movq $0, %rdi
	movb %dil, 160(%rcx)
	movq %rbx, %rdi
	movq $4, %rsi
	movq -16(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__where__f32_epilogue
_data__TensorData__where__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $48, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__exp__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__exp__f32_L0:
	movq %rdi, %rbx
	movslq 8(%rbx), %r13
	movslq 12(%rbx), %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movl $0, %r11d
	movd %r11d, %xmm1
	callq _data__TensorData__empty__f32
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movq 0(%rdi), %r13
	movq 0(%rbx), %r12
	movslq 8(%rbx), %rsi
	movslq 12(%rbx), %rdi
	movq %rsi, %r15
	imulq %rdi, %r15
	movq $1, %r14
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -8(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $4, %rsi
	movq 0(%r13), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq $4, %rsi
	movq 0(%r12), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	movq %rsi, %r14
	addq %rdi, %r14
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %r13, 0(%rbx)
	movq %r15, 8(%rbx)
	movq $0, %rdi
	movq %rdi, 16(%rbx)
	movq %r12, 24(%rbx)
	movq %r14, 32(%rbx)
	movq $0, %rdi
	movq %rdi, 40(%rbx)
	movq $152, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $101, %rdi
	movb %dil, 80(%rcx)
	movq $120, %rdi
	movb %dil, 88(%rcx)
	movq $112, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $95, %rdi
	movb %dil, 112(%rcx)
	movq $102, %rdi
	movb %dil, 120(%rcx)
	movq $51, %rdi
	movb %dil, 128(%rcx)
	movq $50, %rdi
	movb %dil, 136(%rcx)
	movq $0, %rdi
	movb %dil, 144(%rcx)
	movq %rbx, %rdi
	movq $2, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -16(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__exp__f32_epilogue
_data__TensorData__exp__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__sqrt__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__sqrt__f32_L0:
	movq %rdi, %rbx
	movslq 8(%rbx), %r13
	movslq 12(%rbx), %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movl $0, %r11d
	movd %r11d, %xmm1
	callq _data__TensorData__empty__f32
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movq 0(%rdi), %r13
	movq 0(%rbx), %r12
	movslq 8(%rbx), %rsi
	movslq 12(%rbx), %rdi
	movq %rsi, %r15
	imulq %rdi, %r15
	movq $1, %r14
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -8(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $4, %rsi
	movq 0(%r13), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq $4, %rsi
	movq 0(%r12), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	movq %rsi, %r14
	addq %rdi, %r14
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %r13, 0(%rbx)
	movq %r15, 8(%rbx)
	movq $0, %rdi
	movq %rdi, 16(%rbx)
	movq %r12, 24(%rbx)
	movq %r14, 32(%rbx)
	movq $0, %rdi
	movq %rdi, 40(%rbx)
	movq $160, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $115, %rdi
	movb %dil, 80(%rcx)
	movq $113, %rdi
	movb %dil, 88(%rcx)
	movq $114, %rdi
	movb %dil, 96(%rcx)
	movq $116, %rdi
	movb %dil, 104(%rcx)
	movq $95, %rdi
	movb %dil, 112(%rcx)
	movq $95, %rdi
	movb %dil, 120(%rcx)
	movq $102, %rdi
	movb %dil, 128(%rcx)
	movq $51, %rdi
	movb %dil, 136(%rcx)
	movq $50, %rdi
	movb %dil, 144(%rcx)
	movq $0, %rdi
	movb %dil, 152(%rcx)
	movq %rbx, %rdi
	movq $2, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -16(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__sqrt__f32_epilogue
_data__TensorData__sqrt__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__sum__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__sum__f32_L0:
	movq %rdi, %rbx
	movl $0, %r11d
	movd %r11d, %xmm0
	movq %xmm0, -40(%rbp)
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _data__TensorData__sum__f32_L1
	jmp _data__TensorData__sum__f32_L2
_data__TensorData__sum__f32_L1:
	movq $1, %r13
	movslq 12(%rbx), %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movq -40(%rbp), %xmm0
	movq %xmm0, %xmm1
	callq _data__TensorData__fill__f32
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq -32(%rbp), %rdi
	movq 0(%rdi), %r13
	movslq 12(%rbx), %r15
	movq $1, %r14
	movq $1, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -8(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %r12, 16(%rdi)
	movq $4, %rsi
	movq 0(%r13), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $0, %rdi
	movq %rdi, 0(%r12)
	movq $4, %rdi
	movq %rdi, 8(%r12)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %r12, 16(%r14)
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r13, 0(%r12)
	movq %r15, 8(%r12)
	movq $0, %rdi
	movq %rdi, 16(%r12)
	movq %rbx, 24(%r12)
	movq $24, %rdi
	movq %rdi, 32(%r12)
	movq %r14, 40(%r12)
	movq $192, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $115, %rdi
	movb %dil, 80(%rcx)
	movq $117, %rdi
	movb %dil, 88(%rcx)
	movq $109, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $99, %rdi
	movb %dil, 112(%rcx)
	movq $111, %rdi
	movb %dil, 120(%rcx)
	movq $108, %rdi
	movb %dil, 128(%rcx)
	movq $115, %rdi
	movb %dil, 136(%rcx)
	movq $95, %rdi
	movb %dil, 144(%rcx)
	movq $95, %rdi
	movb %dil, 152(%rcx)
	movq $102, %rdi
	movb %dil, 160(%rcx)
	movq $51, %rdi
	movb %dil, 168(%rcx)
	movq $50, %rdi
	movb %dil, 176(%rcx)
	movq $0, %rdi
	movb %dil, 184(%rcx)
	movq %r12, %rdi
	movq $2, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -32(%rbp), %rdi
	jmp _data__TensorData__sum__f32_L3
_data__TensorData__sum__f32_L2:
	movslq 8(%rbx), %r13
	movq $1, %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movq -40(%rbp), %xmm0
	movq %xmm0, %xmm1
	callq _data__TensorData__fill__f32
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -24(%rbp), %rdi
	movq 0(%rdi), %r13
	movslq 8(%rbx), %r15
	movq $1, %r14
	movq $1, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -16(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -16(%rbp), %rdi
	movq %r12, 16(%rdi)
	movq $4, %rsi
	movq 0(%r13), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $0, %rdi
	movq %rdi, 0(%r12)
	movq $4, %rdi
	movq %rdi, 8(%r12)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %r12, 16(%r14)
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r13, 0(%r12)
	movq %r15, 8(%r12)
	movq $0, %rdi
	movq %rdi, 16(%r12)
	movq %rbx, 24(%r12)
	movq $24, %rdi
	movq %rdi, 32(%r12)
	movq %r14, 40(%r12)
	movq $192, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $115, %rdi
	movb %dil, 80(%rcx)
	movq $117, %rdi
	movb %dil, 88(%rcx)
	movq $109, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $114, %rdi
	movb %dil, 112(%rcx)
	movq $111, %rdi
	movb %dil, 120(%rcx)
	movq $119, %rdi
	movb %dil, 128(%rcx)
	movq $115, %rdi
	movb %dil, 136(%rcx)
	movq $95, %rdi
	movb %dil, 144(%rcx)
	movq $95, %rdi
	movb %dil, 152(%rcx)
	movq $102, %rdi
	movb %dil, 160(%rcx)
	movq $51, %rdi
	movb %dil, 168(%rcx)
	movq $50, %rdi
	movb %dil, 176(%rcx)
	movq $0, %rdi
	movb %dil, 184(%rcx)
	movq %r12, %rdi
	movq $2, %rsi
	movq -16(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	jmp _data__TensorData__sum__f32_L3
_data__TensorData__sum__f32_L3:
	movq %rdi, %rax
	jmp _data__TensorData__sum__f32_epilogue
_data__TensorData__sum__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $48, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__max__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__max__f32_L0:
	movq %rdi, %rbx
	movl $0, %r11d
	movd %r11d, %xmm0
	movq %xmm0, -40(%rbp)
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _data__TensorData__max__f32_L1
	jmp _data__TensorData__max__f32_L2
_data__TensorData__max__f32_L1:
	movq $1, %r13
	movslq 12(%rbx), %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movq -40(%rbp), %xmm0
	movq %xmm0, %xmm1
	callq _data__TensorData__fill__f32
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -24(%rbp), %rdi
	movq 0(%rdi), %r13
	movslq 12(%rbx), %r15
	movq $1, %r14
	movq $1, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -16(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -16(%rbp), %rdi
	movq %r12, 16(%rdi)
	movq $4, %rsi
	movq 0(%r13), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $0, %rdi
	movq %rdi, 0(%r12)
	movq $4, %rdi
	movq %rdi, 8(%r12)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %r12, 16(%r14)
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r13, 0(%r12)
	movq %r15, 8(%r12)
	movq $0, %rdi
	movq %rdi, 16(%r12)
	movq %rbx, 24(%r12)
	movq $24, %rdi
	movq %rdi, 32(%r12)
	movq %r14, 40(%r12)
	movq $192, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $109, %rdi
	movb %dil, 80(%rcx)
	movq $97, %rdi
	movb %dil, 88(%rcx)
	movq $120, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $99, %rdi
	movb %dil, 112(%rcx)
	movq $111, %rdi
	movb %dil, 120(%rcx)
	movq $108, %rdi
	movb %dil, 128(%rcx)
	movq $115, %rdi
	movb %dil, 136(%rcx)
	movq $95, %rdi
	movb %dil, 144(%rcx)
	movq $95, %rdi
	movb %dil, 152(%rcx)
	movq $102, %rdi
	movb %dil, 160(%rcx)
	movq $51, %rdi
	movb %dil, 168(%rcx)
	movq $50, %rdi
	movb %dil, 176(%rcx)
	movq $0, %rdi
	movb %dil, 184(%rcx)
	movq %r12, %rdi
	movq $2, %rsi
	movq -16(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	jmp _data__TensorData__max__f32_L3
_data__TensorData__max__f32_L2:
	movslq 8(%rbx), %r13
	movq $1, %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movq -40(%rbp), %xmm0
	movq %xmm0, %xmm1
	callq _data__TensorData__fill__f32
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq -32(%rbp), %rdi
	movq 0(%rdi), %r13
	movslq 8(%rbx), %r15
	movq $1, %r14
	movq $1, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -8(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %r12, 16(%rdi)
	movq $4, %rsi
	movq 0(%r13), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $0, %rdi
	movq %rdi, 0(%r12)
	movq $4, %rdi
	movq %rdi, 8(%r12)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %r12, 16(%r14)
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r13, 0(%r12)
	movq %r15, 8(%r12)
	movq $0, %rdi
	movq %rdi, 16(%r12)
	movq %rbx, 24(%r12)
	movq $24, %rdi
	movq %rdi, 32(%r12)
	movq %r14, 40(%r12)
	movq $192, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $109, %rdi
	movb %dil, 80(%rcx)
	movq $97, %rdi
	movb %dil, 88(%rcx)
	movq $120, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $114, %rdi
	movb %dil, 112(%rcx)
	movq $111, %rdi
	movb %dil, 120(%rcx)
	movq $119, %rdi
	movb %dil, 128(%rcx)
	movq $115, %rdi
	movb %dil, 136(%rcx)
	movq $95, %rdi
	movb %dil, 144(%rcx)
	movq $95, %rdi
	movb %dil, 152(%rcx)
	movq $102, %rdi
	movb %dil, 160(%rcx)
	movq $51, %rdi
	movb %dil, 168(%rcx)
	movq $50, %rdi
	movb %dil, 176(%rcx)
	movq $0, %rdi
	movb %dil, 184(%rcx)
	movq %r12, %rdi
	movq $2, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -32(%rbp), %rdi
	jmp _data__TensorData__max__f32_L3
_data__TensorData__max__f32_L3:
	movq %rdi, %rax
	jmp _data__TensorData__max__f32_epilogue
_data__TensorData__max__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $48, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__broadcast_to__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__broadcast_to__f32_L0:
	movq %rdi, %rax
	movq $0, %rdi
	movslq (%rdi,%rsi), %r9
	movq $8, %rdi
	movslq (%rdi,%rsi), %rdx
	movslq 8(%rax), %rsi
	movq $1, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rsi
	movq $1, %rdi
	cmpq %rdi, %r9
	setne %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rsi
	movq %rdi, %r11
movq $0, %rsi
	cmovne %r11, %rsi
	movslq 16(%rax), %rdi
	cmpq $0, %rsi
movq $0, %r11
	movq %rdi, %rcx
	cmovne %r11, %rcx
	movslq 12(%rax), %rsi
	movq $1, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rsi
	movq $1, %rdi
	cmpq %rdi, %rdx
	setne %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rsi
	movq %rdi, %r11
movq $0, %rsi
	cmovne %r11, %rsi
	movslq 20(%rax), %rdi
	cmpq $0, %rsi
movq $0, %r11
	movq %rdi, %r8
	cmovne %r11, %r8
	movq 0(%rax), %rdi
	movq %r9, %rsi
	callq _data__TensorData___view__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _data__TensorData__broadcast_to__f32_epilogue
_data__TensorData__broadcast_to__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__transpose__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__transpose__f32_L0:
	movq %rdi, %r8
	movq 0(%r8), %rdi
	movslq 12(%r8), %rsi
	movslq 8(%r8), %rdx
	movslq 20(%r8), %rcx
	movslq 16(%r8), %r8
	callq _data__TensorData___view__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _data__TensorData__transpose__f32_epilogue
_data__TensorData__transpose__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__empty__i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__empty__i32_L0:
	movq %rdi, %rbx
	movq $0, %rdi
	movslq (%rdi,%rbx), %rsi
	movq $8, %rdi
	movslq (%rdi,%rbx), %rdi
	movq %rsi, %r12
	imulq %rdi, %r12
	movq $4, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r12, 0(%r13)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r13, %rsi
	movq %rbx, %rdx
	callq _data__TensorData____init____i32
	movq %r12, %rax
	jmp _data__TensorData__empty__i32_epilogue
_data__TensorData__empty__i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__where__i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__where__i32_L0:
	movq %rdi, -32(%rbp)
	movq %rsi, %rdi
	movq %rdi, -8(%rbp)
	movq %rdx, %rdi
	movq %rdi, -40(%rbp)
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__i32
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r13
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -16(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -16(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq $24, %rdi
	movq %rdi, 0(%r15)
	movq $1, %rdi
	movq %rdi, 8(%r15)
	movq %rbx, 16(%r15)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $96, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r15, 16(%rbx)
	movq -32(%rbp), %rdi
	movq %rdi, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r14, 40(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r13, 64(%rbx)
	movq -40(%rbp), %rdi
	movq %rdi, 72(%rbx)
	movq $24, %rdi
	movq %rdi, 80(%rbx)
	movq %r12, 88(%rbx)
	movq $168, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $119, %rdi
	movb %dil, 80(%rcx)
	movq $104, %rdi
	movb %dil, 88(%rcx)
	movq $101, %rdi
	movb %dil, 96(%rcx)
	movq $114, %rdi
	movb %dil, 104(%rcx)
	movq $101, %rdi
	movb %dil, 112(%rcx)
	movq $95, %rdi
	movb %dil, 120(%rcx)
	movq $95, %rdi
	movb %dil, 128(%rcx)
	movq $105, %rdi
	movb %dil, 136(%rcx)
	movq $51, %rdi
	movb %dil, 144(%rcx)
	movq $50, %rdi
	movb %dil, 152(%rcx)
	movq $0, %rdi
	movb %dil, 160(%rcx)
	movq %rbx, %rdi
	movq $4, %rsi
	movq -16(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__where__i32_epilogue
_data__TensorData__where__i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $48, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__exp__i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__exp__i32_L0:
	movq %rdi, %rbx
	movslq 8(%rbx), %r13
	movslq 12(%rbx), %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__i32
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movq 0(%rdi), %r13
	movq 0(%rbx), %r12
	movslq 8(%rbx), %rsi
	movslq 12(%rbx), %rdi
	movq %rsi, %r15
	imulq %rdi, %r15
	movq $1, %r14
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -8(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $4, %rsi
	movq 0(%r13), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq $4, %rsi
	movq 0(%r12), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	movq %rsi, %r14
	addq %rdi, %r14
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %r13, 0(%rbx)
	movq %r15, 8(%rbx)
	movq $0, %rdi
	movq %rdi, 16(%rbx)
	movq %r12, 24(%rbx)
	movq %r14, 32(%rbx)
	movq $0, %rdi
	movq %rdi, 40(%rbx)
	movq $152, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $101, %rdi
	movb %dil, 80(%rcx)
	movq $120, %rdi
	movb %dil, 88(%rcx)
	movq $112, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $95, %rdi
	movb %dil, 112(%rcx)
	movq $105, %rdi
	movb %dil, 120(%rcx)
	movq $51, %rdi
	movb %dil, 128(%rcx)
	movq $50, %rdi
	movb %dil, 136(%rcx)
	movq $0, %rdi
	movb %dil, 144(%rcx)
	movq %rbx, %rdi
	movq $2, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -16(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__exp__i32_epilogue
_data__TensorData__exp__i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__sqrt__i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__sqrt__i32_L0:
	movq %rdi, %rbx
	movslq 8(%rbx), %r13
	movslq 12(%rbx), %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__i32
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movq 0(%rdi), %r13
	movq 0(%rbx), %r12
	movslq 8(%rbx), %rsi
	movslq 12(%rbx), %rdi
	movq %rsi, %r15
	imulq %rdi, %r15
	movq $1, %r14
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -8(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $4, %rsi
	movq 0(%r13), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq $4, %rsi
	movq 0(%r12), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	movq %rsi, %r14
	addq %rdi, %r14
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %r13, 0(%rbx)
	movq %r15, 8(%rbx)
	movq $0, %rdi
	movq %rdi, 16(%rbx)
	movq %r12, 24(%rbx)
	movq %r14, 32(%rbx)
	movq $0, %rdi
	movq %rdi, 40(%rbx)
	movq $160, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $115, %rdi
	movb %dil, 80(%rcx)
	movq $113, %rdi
	movb %dil, 88(%rcx)
	movq $114, %rdi
	movb %dil, 96(%rcx)
	movq $116, %rdi
	movb %dil, 104(%rcx)
	movq $95, %rdi
	movb %dil, 112(%rcx)
	movq $95, %rdi
	movb %dil, 120(%rcx)
	movq $105, %rdi
	movb %dil, 128(%rcx)
	movq $51, %rdi
	movb %dil, 136(%rcx)
	movq $50, %rdi
	movb %dil, 144(%rcx)
	movq $0, %rdi
	movb %dil, 152(%rcx)
	movq %rbx, %rdi
	movq $2, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -16(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__sqrt__i32_epilogue
_data__TensorData__sqrt__i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__sum__i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__sum__i32_L0:
	movq %rdi, %rbx
	movq $0, %r14
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _data__TensorData__sum__i32_L1
	jmp _data__TensorData__sum__i32_L2
_data__TensorData__sum__i32_L1:
	movq $1, %r13
	movslq 12(%rbx), %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movq %r14, %rsi
	callq _data__TensorData__fill__i32
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq -32(%rbp), %rdi
	movq 0(%rdi), %r13
	movslq 12(%rbx), %r15
	movq $1, %r14
	movq $1, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -16(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -16(%rbp), %rdi
	movq %r12, 16(%rdi)
	movq $4, %rsi
	movq 0(%r13), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $0, %rdi
	movq %rdi, 0(%r12)
	movq $4, %rdi
	movq %rdi, 8(%r12)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %r12, 16(%r14)
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r13, 0(%r12)
	movq %r15, 8(%r12)
	movq $0, %rdi
	movq %rdi, 16(%r12)
	movq %rbx, 24(%r12)
	movq $24, %rdi
	movq %rdi, 32(%r12)
	movq %r14, 40(%r12)
	movq $192, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $115, %rdi
	movb %dil, 80(%rcx)
	movq $117, %rdi
	movb %dil, 88(%rcx)
	movq $109, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $99, %rdi
	movb %dil, 112(%rcx)
	movq $111, %rdi
	movb %dil, 120(%rcx)
	movq $108, %rdi
	movb %dil, 128(%rcx)
	movq $115, %rdi
	movb %dil, 136(%rcx)
	movq $95, %rdi
	movb %dil, 144(%rcx)
	movq $95, %rdi
	movb %dil, 152(%rcx)
	movq $105, %rdi
	movb %dil, 160(%rcx)
	movq $51, %rdi
	movb %dil, 168(%rcx)
	movq $50, %rdi
	movb %dil, 176(%rcx)
	movq $0, %rdi
	movb %dil, 184(%rcx)
	movq %r12, %rdi
	movq $2, %rsi
	movq -16(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -32(%rbp), %rdi
	jmp _data__TensorData__sum__i32_L3
_data__TensorData__sum__i32_L2:
	movslq 8(%rbx), %r13
	movq $1, %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movq %r14, %rsi
	callq _data__TensorData__fill__i32
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -24(%rbp), %rdi
	movq 0(%rdi), %r13
	movslq 8(%rbx), %r15
	movq $1, %r14
	movq $1, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -8(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %r12, 16(%rdi)
	movq $4, %rsi
	movq 0(%r13), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $0, %rdi
	movq %rdi, 0(%r12)
	movq $4, %rdi
	movq %rdi, 8(%r12)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %r12, 16(%r14)
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r13, 0(%r12)
	movq %r15, 8(%r12)
	movq $0, %rdi
	movq %rdi, 16(%r12)
	movq %rbx, 24(%r12)
	movq $24, %rdi
	movq %rdi, 32(%r12)
	movq %r14, 40(%r12)
	movq $192, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $115, %rdi
	movb %dil, 80(%rcx)
	movq $117, %rdi
	movb %dil, 88(%rcx)
	movq $109, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $114, %rdi
	movb %dil, 112(%rcx)
	movq $111, %rdi
	movb %dil, 120(%rcx)
	movq $119, %rdi
	movb %dil, 128(%rcx)
	movq $115, %rdi
	movb %dil, 136(%rcx)
	movq $95, %rdi
	movb %dil, 144(%rcx)
	movq $95, %rdi
	movb %dil, 152(%rcx)
	movq $105, %rdi
	movb %dil, 160(%rcx)
	movq $51, %rdi
	movb %dil, 168(%rcx)
	movq $50, %rdi
	movb %dil, 176(%rcx)
	movq $0, %rdi
	movb %dil, 184(%rcx)
	movq %r12, %rdi
	movq $2, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	jmp _data__TensorData__sum__i32_L3
_data__TensorData__sum__i32_L3:
	movq %rdi, %rax
	jmp _data__TensorData__sum__i32_epilogue
_data__TensorData__sum__i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__max__i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__max__i32_L0:
	movq %rdi, %rbx
	movq $0, %r14
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _data__TensorData__max__i32_L1
	jmp _data__TensorData__max__i32_L2
_data__TensorData__max__i32_L1:
	movq $1, %r13
	movslq 12(%rbx), %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movq %r14, %rsi
	callq _data__TensorData__fill__i32
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -24(%rbp), %rdi
	movq 0(%rdi), %r13
	movslq 12(%rbx), %r15
	movq $1, %r14
	movq $1, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -8(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %r12, 16(%rdi)
	movq $4, %rsi
	movq 0(%r13), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $0, %rdi
	movq %rdi, 0(%r12)
	movq $4, %rdi
	movq %rdi, 8(%r12)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %r12, 16(%r14)
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r13, 0(%r12)
	movq %r15, 8(%r12)
	movq $0, %rdi
	movq %rdi, 16(%r12)
	movq %rbx, 24(%r12)
	movq $24, %rdi
	movq %rdi, 32(%r12)
	movq %r14, 40(%r12)
	movq $192, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $109, %rdi
	movb %dil, 80(%rcx)
	movq $97, %rdi
	movb %dil, 88(%rcx)
	movq $120, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $99, %rdi
	movb %dil, 112(%rcx)
	movq $111, %rdi
	movb %dil, 120(%rcx)
	movq $108, %rdi
	movb %dil, 128(%rcx)
	movq $115, %rdi
	movb %dil, 136(%rcx)
	movq $95, %rdi
	movb %dil, 144(%rcx)
	movq $95, %rdi
	movb %dil, 152(%rcx)
	movq $105, %rdi
	movb %dil, 160(%rcx)
	movq $51, %rdi
	movb %dil, 168(%rcx)
	movq $50, %rdi
	movb %dil, 176(%rcx)
	movq $0, %rdi
	movb %dil, 184(%rcx)
	movq %r12, %rdi
	movq $2, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	jmp _data__TensorData__max__i32_L3
_data__TensorData__max__i32_L2:
	movslq 8(%rbx), %r13
	movq $1, %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movq %r14, %rsi
	callq _data__TensorData__fill__i32
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq -32(%rbp), %rdi
	movq 0(%rdi), %r13
	movslq 8(%rbx), %r15
	movq $1, %r14
	movq $1, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -16(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -16(%rbp), %rdi
	movq %r12, 16(%rdi)
	movq $4, %rsi
	movq 0(%r13), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $0, %rdi
	movq %rdi, 0(%r12)
	movq $4, %rdi
	movq %rdi, 8(%r12)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %r12, 16(%r14)
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r13, 0(%r12)
	movq %r15, 8(%r12)
	movq $0, %rdi
	movq %rdi, 16(%r12)
	movq %rbx, 24(%r12)
	movq $24, %rdi
	movq %rdi, 32(%r12)
	movq %r14, 40(%r12)
	movq $192, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $109, %rdi
	movb %dil, 80(%rcx)
	movq $97, %rdi
	movb %dil, 88(%rcx)
	movq $120, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $114, %rdi
	movb %dil, 112(%rcx)
	movq $111, %rdi
	movb %dil, 120(%rcx)
	movq $119, %rdi
	movb %dil, 128(%rcx)
	movq $115, %rdi
	movb %dil, 136(%rcx)
	movq $95, %rdi
	movb %dil, 144(%rcx)
	movq $95, %rdi
	movb %dil, 152(%rcx)
	movq $105, %rdi
	movb %dil, 160(%rcx)
	movq $51, %rdi
	movb %dil, 168(%rcx)
	movq $50, %rdi
	movb %dil, 176(%rcx)
	movq $0, %rdi
	movb %dil, 184(%rcx)
	movq %r12, %rdi
	movq $2, %rsi
	movq -16(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -32(%rbp), %rdi
	jmp _data__TensorData__max__i32_L3
_data__TensorData__max__i32_L3:
	movq %rdi, %rax
	jmp _data__TensorData__max__i32_epilogue
_data__TensorData__max__i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__argmax__i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__argmax__i32_L0:
	movq %rdi, %rbx
	movq $0, %r14
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _data__TensorData__argmax__i32_L1
	jmp _data__TensorData__argmax__i32_L2
_data__TensorData__argmax__i32_L1:
	movq $1, %r13
	movslq 12(%rbx), %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movq %r14, %rsi
	callq _data__TensorData__fill__i32
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq -32(%rbp), %rdi
	movq 0(%rdi), %r13
	movslq 12(%rbx), %r15
	movq $1, %r14
	movq $1, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -8(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %r12, 16(%rdi)
	movq $4, %rsi
	movq 0(%r13), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $0, %rdi
	movq %rdi, 0(%r12)
	movq $4, %rdi
	movq %rdi, 8(%r12)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %r12, 16(%r14)
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r13, 0(%r12)
	movq %r15, 8(%r12)
	movq $0, %rdi
	movq %rdi, 16(%r12)
	movq %rbx, 24(%r12)
	movq $24, %rdi
	movq %rdi, 32(%r12)
	movq %r14, 40(%r12)
	movq $216, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $97, %rdi
	movb %dil, 80(%rcx)
	movq $114, %rdi
	movb %dil, 88(%rcx)
	movq $103, %rdi
	movb %dil, 96(%rcx)
	movq $109, %rdi
	movb %dil, 104(%rcx)
	movq $97, %rdi
	movb %dil, 112(%rcx)
	movq $120, %rdi
	movb %dil, 120(%rcx)
	movq $95, %rdi
	movb %dil, 128(%rcx)
	movq $99, %rdi
	movb %dil, 136(%rcx)
	movq $111, %rdi
	movb %dil, 144(%rcx)
	movq $108, %rdi
	movb %dil, 152(%rcx)
	movq $115, %rdi
	movb %dil, 160(%rcx)
	movq $95, %rdi
	movb %dil, 168(%rcx)
	movq $95, %rdi
	movb %dil, 176(%rcx)
	movq $105, %rdi
	movb %dil, 184(%rcx)
	movq $51, %rdi
	movb %dil, 192(%rcx)
	movq $50, %rdi
	movb %dil, 200(%rcx)
	movq $0, %rdi
	movb %dil, 208(%rcx)
	movq %r12, %rdi
	movq $2, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -32(%rbp), %rdi
	jmp _data__TensorData__argmax__i32_L3
_data__TensorData__argmax__i32_L2:
	movslq 8(%rbx), %r13
	movq $1, %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movq %r14, %rsi
	callq _data__TensorData__fill__i32
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -24(%rbp), %rdi
	movq 0(%rdi), %r13
	movslq 8(%rbx), %r15
	movq $1, %r14
	movq $1, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -16(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -16(%rbp), %rdi
	movq %r12, 16(%rdi)
	movq $4, %rsi
	movq 0(%r13), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $0, %rdi
	movq %rdi, 0(%r12)
	movq $4, %rdi
	movq %rdi, 8(%r12)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %r12, 16(%r14)
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r13, 0(%r12)
	movq %r15, 8(%r12)
	movq $0, %rdi
	movq %rdi, 16(%r12)
	movq %rbx, 24(%r12)
	movq $24, %rdi
	movq %rdi, 32(%r12)
	movq %r14, 40(%r12)
	movq $216, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $97, %rdi
	movb %dil, 80(%rcx)
	movq $114, %rdi
	movb %dil, 88(%rcx)
	movq $103, %rdi
	movb %dil, 96(%rcx)
	movq $109, %rdi
	movb %dil, 104(%rcx)
	movq $97, %rdi
	movb %dil, 112(%rcx)
	movq $120, %rdi
	movb %dil, 120(%rcx)
	movq $95, %rdi
	movb %dil, 128(%rcx)
	movq $114, %rdi
	movb %dil, 136(%rcx)
	movq $111, %rdi
	movb %dil, 144(%rcx)
	movq $119, %rdi
	movb %dil, 152(%rcx)
	movq $115, %rdi
	movb %dil, 160(%rcx)
	movq $95, %rdi
	movb %dil, 168(%rcx)
	movq $95, %rdi
	movb %dil, 176(%rcx)
	movq $105, %rdi
	movb %dil, 184(%rcx)
	movq $51, %rdi
	movb %dil, 192(%rcx)
	movq $50, %rdi
	movb %dil, 200(%rcx)
	movq $0, %rdi
	movb %dil, 208(%rcx)
	movq %r12, %rdi
	movq $2, %rsi
	movq -16(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	jmp _data__TensorData__argmax__i32_L3
_data__TensorData__argmax__i32_L3:
	movq %rdi, %rax
	jmp _data__TensorData__argmax__i32_epilogue
_data__TensorData__argmax__i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__broadcast_to__i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__broadcast_to__i32_L0:
	movq %rdi, %rax
	movq $0, %rdi
	movslq (%rdi,%rsi), %r9
	movq $8, %rdi
	movslq (%rdi,%rsi), %rdx
	movslq 8(%rax), %rsi
	movq $1, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rsi
	movq $1, %rdi
	cmpq %rdi, %r9
	setne %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rsi
	movq %rdi, %r11
movq $0, %rsi
	cmovne %r11, %rsi
	movslq 16(%rax), %rdi
	cmpq $0, %rsi
movq $0, %r11
	movq %rdi, %rcx
	cmovne %r11, %rcx
	movslq 12(%rax), %rsi
	movq $1, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rsi
	movq $1, %rdi
	cmpq %rdi, %rdx
	setne %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rsi
	movq %rdi, %r11
movq $0, %rsi
	cmovne %r11, %rsi
	movslq 20(%rax), %rdi
	cmpq $0, %rsi
movq $0, %r11
	movq %rdi, %r8
	cmovne %r11, %r8
	movq 0(%rax), %rdi
	movq %r9, %rsi
	callq _data__TensorData___view__i32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _data__TensorData__broadcast_to__i32_epilogue
_data__TensorData__broadcast_to__i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__transpose__i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__transpose__i32_L0:
	movq %rdi, %r8
	movq 0(%r8), %rdi
	movslq 12(%r8), %rsi
	movslq 8(%r8), %rdx
	movslq 20(%r8), %rcx
	movslq 16(%r8), %r8
	callq _data__TensorData___view__i32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _data__TensorData__transpose__i32_epilogue
_data__TensorData__transpose__i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_schedule__schedule__bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_schedule__schedule__bool_L0:
	movq %rdi, %r15
	movq 16(%r15), %rsi
	movq $3, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__bool_L1
	jmp _schedule__schedule__bool_L2
_schedule__schedule__bool_L1:
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, -16(%rbp)
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, %r14
	movq 16(%r14), %rsi
	movq $4, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdx
	movq 8(%r14), %rdi
	movslq 8(%rdi), %rdi
	movq $0, %rsi
	cmpq %rsi, %rdi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__bool_L4
	jmp _schedule__schedule__bool_L5
_schedule__schedule__bool_L2:
	jmp _schedule__schedule__bool_L3
_schedule__schedule__bool_L3:
	movq 16(%r15), %rsi
	movq $18, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__bool_L10
	jmp _schedule__schedule__bool_L11
_schedule__schedule__bool_L4:
	movq 0(%r14), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %r12
	movq 0(%r14), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rbx
	movq %r15, %rdi
	movq -16(%rbp), %rsi
	callq _schedule__same_shape
	movq %rax, %r13
	movq %r15, %rdi
	movq %r14, %rsi
	callq _schedule__same_shape
	movq %rax, %rdi
	cmpq $0, %r13
	movq %rdi, %r11
movq $0, %r13
	cmovne %r11, %r13
	movq %r15, %rdi
	movq %r12, %rsi
	callq _schedule__same_shape
	movq %rax, %rdi
	cmpq $0, %r13
	movq %rdi, %r11
movq $0, %r13
	cmovne %r11, %r13
	movq %r15, %rdi
	movq %rbx, %rsi
	callq _schedule__same_shape
	movq %rax, %rdi
	cmpq $0, %r13
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__bool_L7
	jmp _schedule__schedule__bool_L8
_schedule__schedule__bool_L5:
	jmp _schedule__schedule__bool_L6
_schedule__schedule__bool_L6:
	jmp _schedule__schedule__bool_L3
_schedule__schedule__bool_L7:
	movq $32, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $3, %rdi
	movq %rdi, 0(%r13)
	movq -16(%rbp), %rsi
	movq $8, %rdi
	movq %rsi, (%r13,%rdi)
	movq %r12, %rsi
	movq $16, %rdi
	movq %rsi, (%r13,%rdi)
	movq %rbx, %rsi
	movq $24, %rdi
	movq %rsi, (%r13,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r13, %rsi
	callq _list__list____init____class_2
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r15, %rsi
	movq $1, %rdx
	movq %r12, %rcx
	callq _schedule__KernelPlan____init____bool
	movq %rbx, %rax
	jmp _schedule__schedule__bool_epilogue
_schedule__schedule__bool_L8:
	jmp _schedule__schedule__bool_L9
_schedule__schedule__bool_L9:
	jmp _schedule__schedule__bool_L6
_schedule__schedule__bool_L10:
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rcx
	movq 16(%rcx), %rsi
	movq $19, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdx
	movq 8(%rcx), %rdi
	movslq 8(%rdi), %rdi
	movq $0, %rsi
	cmpq %rsi, %rdi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__bool_L13
	jmp _schedule__schedule__bool_L14
_schedule__schedule__bool_L11:
	jmp _schedule__schedule__bool_L12
_schedule__schedule__bool_L12:
	movq 16(%r15), %rsi
	movq $2, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__bool_L16
	jmp _schedule__schedule__bool_L17
_schedule__schedule__bool_L13:
	movq 0(%rcx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, -8(%rbp)
	movq 0(%rcx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %r14
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %r13
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $24, %rdi
	movq (%rdi,%rsi), %rbx
	movq $40, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $4, %rdi
	movq %rdi, 0(%r12)
	movq -8(%rbp), %rsi
	movq $8, %rdi
	movq %rsi, (%r12,%rdi)
	movq $16, %rdi
	movq %r14, (%r12,%rdi)
	movq $24, %rdi
	movq %r13, (%r12,%rdi)
	movq $32, %rdi
	movq %rbx, (%r12,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r13, %rdi
	movq %r12, %rsi
	callq _list__list____init____class_2
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r15, %rsi
	movq $2, %rdx
	movq %r13, %rcx
	callq _schedule__KernelPlan____init____bool
	movq %rbx, %rax
	jmp _schedule__schedule__bool_epilogue
_schedule__schedule__bool_L14:
	jmp _schedule__schedule__bool_L15
_schedule__schedule__bool_L15:
	jmp _schedule__schedule__bool_L12
_schedule__schedule__bool_L16:
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rbx
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, %r13
	movq 16(%rbx), %rsi
	movq $6, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdx
	movq 8(%rbx), %rdi
	movslq 8(%rdi), %rdi
	movq $0, %rsi
	cmpq %rsi, %rdi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__bool_L19
	jmp _schedule__schedule__bool_L20
_schedule__schedule__bool_L17:
	jmp _schedule__schedule__bool_L18
_schedule__schedule__bool_L18:
	movq 16(%r15), %rsi
	movq $6, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__bool_L28
	jmp _schedule__schedule__bool_L29
_schedule__schedule__bool_L19:
	movq %r15, %rdi
	movq %rbx, %rsi
	callq _schedule__same_shape
	movq %rax, %r12
	movq %rbx, %rdi
	movq %r13, %rsi
	callq _schedule__same_shape
	movq %rax, %rdi
	cmpq $0, %r12
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__bool_L22
	jmp _schedule__schedule__bool_L23
_schedule__schedule__bool_L20:
	jmp _schedule__schedule__bool_L21
_schedule__schedule__bool_L21:
	jmp _schedule__schedule__bool_L18
_schedule__schedule__bool_L22:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, %rbx
	movq 24(%r15), %rsi
	movq $0, %rdi
	movslq (%rdi,%rsi), %rsi
	movq $8, %rdi
	pushq %rax
	pushq %rdx
	movq %rdi, %r11
	movq %rsi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdx
	movq 24(%r15), %rsi
	movq $8, %rdi
	movslq (%rdi,%rsi), %rsi
	movq $8, %rdi
	pushq %rax
	pushq %rdx
	movq %rdi, %r11
	movq %rsi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdx
	cmovne %r11, %rdx
	movq 24(%rbx), %rsi
	movq $0, %rdi
	movslq (%rdi,%rsi), %rsi
	movq $8, %rdi
	pushq %rax
	pushq %rdx
	movq %rdi, %r11
	movq %rsi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__bool_L25
	jmp _schedule__schedule__bool_L26
_schedule__schedule__bool_L23:
	jmp _schedule__schedule__bool_L24
_schedule__schedule__bool_L24:
	jmp _schedule__schedule__bool_L21
_schedule__schedule__bool_L25:
	movq $32, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $3, %rdi
	movq %rdi, 0(%r14)
	movq %r12, %rsi
	movq $8, %rdi
	movq %rsi, (%r14,%rdi)
	movq %rbx, %rsi
	movq $16, %rdi
	movq %rsi, (%r14,%rdi)
	movq %r13, %rsi
	movq $24, %rdi
	movq %rsi, (%r14,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r14, %rsi
	callq _list__list____init____class_2
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r15, %rsi
	movq $5, %rdx
	movq %r12, %rcx
	callq _schedule__KernelPlan____init____bool
	movq %rbx, %rax
	jmp _schedule__schedule__bool_epilogue
_schedule__schedule__bool_L26:
	jmp _schedule__schedule__bool_L27
_schedule__schedule__bool_L27:
	movq $32, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $3, %rdi
	movq %rdi, 0(%r14)
	movq %r12, %rsi
	movq $8, %rdi
	movq %rsi, (%r14,%rdi)
	movq %rbx, %rsi
	movq $16, %rdi
	movq %rsi, (%r14,%rdi)
	movq %r13, %rsi
	movq $24, %rdi
	movq %rsi, (%r14,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r14, %rsi
	callq _list__list____init____class_2
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r15, %rsi
	movq $3, %rdx
	movq %r12, %rcx
	callq _schedule__KernelPlan____init____bool
	movq %rbx, %rax
	jmp _schedule__schedule__bool_epilogue
_schedule__schedule__bool_L28:
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %r12
	movq 0(%r15), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rbx
	movq 24(%r15), %rsi
	movq $0, %rdi
	movslq (%rdi,%rsi), %rsi
	movq $8, %rdi
	pushq %rax
	pushq %rdx
	movq %rdi, %r11
	movq %rsi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdx
	movq 24(%r15), %rsi
	movq $8, %rdi
	movslq (%rdi,%rsi), %rsi
	movq $8, %rdi
	pushq %rax
	pushq %rdx
	movq %rdi, %r11
	movq %rsi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdx
	cmovne %r11, %rdx
	movq 24(%rbx), %rsi
	movq $0, %rdi
	movslq (%rdi,%rsi), %rsi
	movq $8, %rdi
	pushq %rax
	pushq %rdx
	movq %rdi, %r11
	movq %rsi, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdx
	movq %rdi, %r11
movq $0, %rdi
	cmovne %r11, %rdi
	cmpq $0, %rdi
	jne _schedule__schedule__bool_L31
	jmp _schedule__schedule__bool_L32
_schedule__schedule__bool_L29:
	jmp _schedule__schedule__bool_L30
_schedule__schedule__bool_L30:
	movq 0(%r15), %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r15, %rsi
	movq $0, %rdx
	movq %r12, %rcx
	callq _schedule__KernelPlan____init____bool
	movq %rbx, %rax
	jmp _schedule__schedule__bool_epilogue
_schedule__schedule__bool_L31:
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $2, %rdi
	movq %rdi, 0(%r13)
	movq $8, %rdi
	movq %r12, (%r13,%rdi)
	movq $16, %rdi
	movq %rbx, (%r13,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r13, %rsi
	callq _list__list____init____class_2
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r15, %rsi
	movq $4, %rdx
	movq %r12, %rcx
	callq _schedule__KernelPlan____init____bool
	movq %rbx, %rax
	jmp _schedule__schedule__bool_epilogue
_schedule__schedule__bool_L32:
	jmp _schedule__schedule__bool_L33
_schedule__schedule__bool_L33:
	jmp _schedule__schedule__bool_L30
_schedule__schedule__bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_eval__execute__bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_eval__execute__bool_L0:
	movq %rdi, %rbx
	movq 8(%rbx), %rsi
	movq $1, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__execute__bool_L1
	jmp _eval__execute__bool_L2
_eval__execute__bool_L1:
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %r12
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %r13
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $24, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %rdx
	movq %r12, %rdi
	movq %r13, %rsi
	callq _data__TensorData__sub_mul__bool
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__execute__bool_epilogue
_eval__execute__bool_L2:
	jmp _eval__execute__bool_L3
_eval__execute__bool_L3:
	movq 8(%rbx), %rsi
	movq $2, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__execute__bool_L4
	jmp _eval__execute__bool_L5
_eval__execute__bool_L4:
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r13
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $24, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %r14
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $32, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %rcx
	movq %r12, %rdi
	movq %r13, %rsi
	movq %r14, %rdx
	callq _data__TensorData__where_gt__bool_f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__execute__bool_epilogue
_eval__execute__bool_L5:
	jmp _eval__execute__bool_L6
_eval__execute__bool_L6:
	movq 8(%rbx), %rsi
	movq $3, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__execute__bool_L7
	jmp _eval__execute__bool_L8
_eval__execute__bool_L7:
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %r12
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %r13
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $24, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %rdx
	movq %r12, %rdi
	movq %r13, %rsi
	callq _data__TensorData__add_matmul__bool
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__execute__bool_epilogue
_eval__execute__bool_L8:
	jmp _eval__execute__bool_L9
_eval__execute__bool_L9:
	movq 8(%rbx), %rsi
	movq $5, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__execute__bool_L10
	jmp _eval__execute__bool_L11
_eval__execute__bool_L10:
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %r12
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %r13
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $24, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %rdx
	movq %r12, %rdi
	movq %r13, %rsi
	callq _data__TensorData__add_tile_matmul__bool
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__execute__bool_epilogue
_eval__execute__bool_L11:
	jmp _eval__execute__bool_L12
_eval__execute__bool_L12:
	movq 8(%rbx), %rsi
	movq $4, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__execute__bool_L13
	jmp _eval__execute__bool_L14
_eval__execute__bool_L13:
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %r12
	movq 16(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData__tile_matmul__bool
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__execute__bool_epilogue
_eval__execute__bool_L14:
	jmp _eval__execute__bool_L15
_eval__execute__bool_L15:
	movq 0(%rbx), %rdi
	callq _eval__evaluate_uncached__bool
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__execute__bool_epilogue
_eval__execute__bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list__append__class_4_bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list__append__class_4_bool_L0:
	movq %rdi, %r12
	movq %rsi, %rbx
	movslq 8(%r12), %rsi
	movq 0(%r12), %rdi
	movslq 0(%rdi), %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _list__list__append__class_4_bool_L1
	jmp _list__list__append__class_4_bool_L2
_list__list__append__class_4_bool_L1:
	movq %r12, %rdi
	callq _list__list___grow__class_4_bool
	jmp _list__list__append__class_4_bool_L3
_list__list__append__class_4_bool_L2:
	jmp _list__list__append__class_4_bool_L3
_list__list__append__class_4_bool_L3:
	movslq 8(%r12), %rsi
	movq 0(%r12), %rdx
	movq $8, %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %rbx, (%rdx,%rdi)
	movslq 8(%r12), %rsi
	movq $1, %rdi
	addq %rsi, %rdi
	movl %edi, 8(%r12)
	jmp _list__list__append__class_4_bool_epilogue
_list__list__append__class_4_bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData___view__f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData___view__f32_L0:
	movq %rdi, %r14
	movq %rsi, %r13
	movq %rdx, %r12
	movq %rcx, %rbx
	movq %r8, %rdi
	movq %rdi, -8(%rbp)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r15
	movl %r13d, 0(%r15)
	movl %r12d, 8(%r15)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r14, %rsi
	movq %r15, %rdx
	callq _data__TensorData____init____f32
	movl %ebx, 16(%r12)
	movq -8(%rbp), %rdi
	movl %edi, 20(%r12)
	movq %r12, %rax
	jmp _data__TensorData___view__f32_epilogue
_data__TensorData___view__f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData___view__i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData___view__i32_L0:
	movq %rdi, %r14
	movq %rsi, %r13
	movq %rdx, %r12
	movq %rcx, %rdi
	movq %rdi, -8(%rbp)
	movq %r8, %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r15
	movl %r13d, 0(%r15)
	movl %r12d, 8(%r15)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r14, %rsi
	movq %r15, %rdx
	callq _data__TensorData____init____i32
	movq -8(%rbp), %rdi
	movl %edi, 16(%r12)
	movl %ebx, 20(%r12)
	movq %r12, %rax
	jmp _data__TensorData___view__i32_epilogue
_data__TensorData___view__i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_schedule__KernelPlan____init____bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_schedule__KernelPlan____init____bool_L0:
	movq %rdi, %r9
	movq %rsi, %r8
	movq %rdx, %rsi
	movq %rcx, %rdi
	movq %r8, 0(%r9)
	movq %rsi, 8(%r9)
	movq %rdi, 16(%r9)
	jmp _schedule__KernelPlan____init____bool_epilogue
_schedule__KernelPlan____init____bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__sub_mul__bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__sub_mul__bool_L0:
	movq %rdi, -8(%rbp)
	movq %rsi, %rdi
	movq %rdi, -24(%rbp)
	movq %rdx, %rdi
	movq %rdi, -40(%rbp)
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__bool
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %r13
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -16(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -16(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq $24, %rdi
	movq %rdi, 0(%r15)
	movq $1, %rdi
	movq %rdi, 8(%r15)
	movq %rbx, 16(%r15)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $96, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -32(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r15, 16(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r14, 40(%rbx)
	movq -24(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r13, 64(%rbx)
	movq -40(%rbp), %rdi
	movq %rdi, 72(%rbx)
	movq $24, %rdi
	movq %rdi, 80(%rbx)
	movq %r12, 88(%rbx)
	movq $192, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $115, %rdi
	movb %dil, 80(%rcx)
	movq $117, %rdi
	movb %dil, 88(%rcx)
	movq $98, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $109, %rdi
	movb %dil, 112(%rcx)
	movq $117, %rdi
	movb %dil, 120(%rcx)
	movq $108, %rdi
	movb %dil, 128(%rcx)
	movq $95, %rdi
	movb %dil, 136(%rcx)
	movq $95, %rdi
	movb %dil, 144(%rcx)
	movq $98, %rdi
	movb %dil, 152(%rcx)
	movq $111, %rdi
	movb %dil, 160(%rcx)
	movq $111, %rdi
	movb %dil, 168(%rcx)
	movq $108, %rdi
	movb %dil, 176(%rcx)
	movq $0, %rdi
	movb %dil, 184(%rcx)
	movq %rbx, %rdi
	movq $4, %rsi
	movq -16(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -32(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__sub_mul__bool_epilogue
_data__TensorData__sub_mul__bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $48, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__where_gt__bool_f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $64, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__where_gt__bool_f32_L0:
	movq %rdi, -16(%rbp)
	movq %rsi, %rdi
	movq %rdi, -40(%rbp)
	movq %rdx, %rdi
	movq %rdi, -24(%rbp)
	movq %rcx, %rdi
	movq %rdi, -56(%rbp)
	movq -24(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq -24(%rbp), %rdi
	movslq 12(%rdi), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__bool
	movq %rax, %rdi
	movq %rdi, -48(%rbp)
	movq -16(%rbp), %rdi
	movslq 8(%rdi), %r13
	movq -16(%rbp), %rdi
	movslq 12(%rdi), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq -32(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -32(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -32(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq $24, %rsi
	movq -8(%rbp), %rdi
	movq %rsi, 0(%rdi)
	movq $1, %rsi
	movq -8(%rbp), %rdi
	movq %rsi, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq $24, %rdi
	movq %rdi, 0(%r15)
	movq $1, %rdi
	movq %rdi, 8(%r15)
	movq %rbx, 16(%r15)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $120, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -48(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 16(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r15, 40(%rbx)
	movq -40(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r14, 64(%rbx)
	movq -24(%rbp), %rdi
	movq %rdi, 72(%rbx)
	movq $24, %rdi
	movq %rdi, 80(%rbx)
	movq %r13, 88(%rbx)
	movq -56(%rbp), %rdi
	movq %rdi, 96(%rbx)
	movq $24, %rdi
	movq %rdi, 104(%rbx)
	movq %r12, 112(%rbx)
	movq $232, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $119, %rdi
	movb %dil, 80(%rcx)
	movq $104, %rdi
	movb %dil, 88(%rcx)
	movq $101, %rdi
	movb %dil, 96(%rcx)
	movq $114, %rdi
	movb %dil, 104(%rcx)
	movq $101, %rdi
	movb %dil, 112(%rcx)
	movq $95, %rdi
	movb %dil, 120(%rcx)
	movq $103, %rdi
	movb %dil, 128(%rcx)
	movq $116, %rdi
	movb %dil, 136(%rcx)
	movq $95, %rdi
	movb %dil, 144(%rcx)
	movq $95, %rdi
	movb %dil, 152(%rcx)
	movq $98, %rdi
	movb %dil, 160(%rcx)
	movq $111, %rdi
	movb %dil, 168(%rcx)
	movq $111, %rdi
	movb %dil, 176(%rcx)
	movq $108, %rdi
	movb %dil, 184(%rcx)
	movq $95, %rdi
	movb %dil, 192(%rcx)
	movq $102, %rdi
	movb %dil, 200(%rcx)
	movq $51, %rdi
	movb %dil, 208(%rcx)
	movq $50, %rdi
	movb %dil, 216(%rcx)
	movq $0, %rdi
	movb %dil, 224(%rcx)
	movq %rbx, %rdi
	movq $5, %rsi
	movq -32(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -48(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__where_gt__bool_f32_epilogue
_data__TensorData__where_gt__bool_f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $64, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__add_matmul__bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__add_matmul__bool_L0:
	movq %rdi, -8(%rbp)
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movq %rdx, %rdi
	movq %rdi, -32(%rbp)
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq -16(%rbp), %rdi
	movslq 12(%rdi), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__bool
	movq %rax, %rdi
	movq %rdi, -40(%rbp)
	movq -16(%rbp), %rdi
	movslq 12(%rdi), %r13
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -24(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -24(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -24(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq $24, %rdi
	movq %rdi, 0(%r15)
	movq $1, %rdi
	movq %rdi, 8(%r15)
	movq %rbx, 16(%r15)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $96, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -40(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r15, 16(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r14, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r13, 64(%rbx)
	movq -32(%rbp), %rdi
	movq %rdi, 72(%rbx)
	movq $24, %rdi
	movq %rdi, 80(%rbx)
	movq %r12, 88(%rbx)
	movq $216, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $97, %rdi
	movb %dil, 80(%rcx)
	movq $100, %rdi
	movb %dil, 88(%rcx)
	movq $100, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $109, %rdi
	movb %dil, 112(%rcx)
	movq $97, %rdi
	movb %dil, 120(%rcx)
	movq $116, %rdi
	movb %dil, 128(%rcx)
	movq $109, %rdi
	movb %dil, 136(%rcx)
	movq $117, %rdi
	movb %dil, 144(%rcx)
	movq $108, %rdi
	movb %dil, 152(%rcx)
	movq $95, %rdi
	movb %dil, 160(%rcx)
	movq $95, %rdi
	movb %dil, 168(%rcx)
	movq $98, %rdi
	movb %dil, 176(%rcx)
	movq $111, %rdi
	movb %dil, 184(%rcx)
	movq $111, %rdi
	movb %dil, 192(%rcx)
	movq $108, %rdi
	movb %dil, 200(%rcx)
	movq $0, %rdi
	movb %dil, 208(%rcx)
	movq %rbx, %rdi
	movq $4, %rsi
	movq -24(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -40(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__add_matmul__bool_epilogue
_data__TensorData__add_matmul__bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $48, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__add_tile_matmul__bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__add_tile_matmul__bool_L0:
	movq %rdi, -8(%rbp)
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movq %rdx, %rdi
	movq %rdi, -48(%rbp)
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq -16(%rbp), %rdi
	movslq 12(%rdi), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__bool
	movq %rax, %rdi
	movq %rdi, -40(%rbp)
	movq -16(%rbp), %rdi
	movslq 12(%rdi), %r13
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq -32(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -32(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -32(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $8, %r13
	movq $8, %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -24(%rbp), %rdi
	movq %r13, 0(%rdi)
	movq -24(%rbp), %rdi
	movq %r12, 8(%rdi)
	movq -24(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq $24, %rdi
	movq %rdi, 0(%r15)
	movq $1, %rdi
	movq %rdi, 8(%r15)
	movq %rbx, 16(%r15)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $96, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -40(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r15, 16(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r14, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r13, 64(%rbx)
	movq -48(%rbp), %rdi
	movq %rdi, 72(%rbx)
	movq $24, %rdi
	movq %rdi, 80(%rbx)
	movq %r12, 88(%rbx)
	movq $208, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $97, %rdi
	movb %dil, 80(%rcx)
	movq $100, %rdi
	movb %dil, 88(%rcx)
	movq $100, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $116, %rdi
	movb %dil, 112(%rcx)
	movq $105, %rdi
	movb %dil, 120(%rcx)
	movq $108, %rdi
	movb %dil, 128(%rcx)
	movq $101, %rdi
	movb %dil, 136(%rcx)
	movq $95, %rdi
	movb %dil, 144(%rcx)
	movq $109, %rdi
	movb %dil, 152(%rcx)
	movq $97, %rdi
	movb %dil, 160(%rcx)
	movq $116, %rdi
	movb %dil, 168(%rcx)
	movq $109, %rdi
	movb %dil, 176(%rcx)
	movq $117, %rdi
	movb %dil, 184(%rcx)
	movq $108, %rdi
	movb %dil, 192(%rcx)
	movq $0, %rdi
	movb %dil, 200(%rcx)
	movq %rbx, %rdi
	movq $4, %rsi
	movq -32(%rbp), %rdx
	movq -24(%rbp), %r8
	callq gpu_enqueue
	movq -40(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__add_tile_matmul__bool_epilogue
_data__TensorData__add_tile_matmul__bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $48, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__tile_matmul__bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__tile_matmul__bool_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -8(%rbp)
	movslq 8(%r15), %r12
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__bool
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %r13
	movslq 8(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -24(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -24(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -24(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $8, %r13
	movq $8, %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movq %r13, 0(%rdi)
	movq -16(%rbp), %rdi
	movq %r12, 8(%rdi)
	movq -16(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -32(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $176, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $116, %rdi
	movb %dil, 80(%rcx)
	movq $105, %rdi
	movb %dil, 88(%rcx)
	movq $108, %rdi
	movb %dil, 96(%rcx)
	movq $101, %rdi
	movb %dil, 104(%rcx)
	movq $95, %rdi
	movb %dil, 112(%rcx)
	movq $109, %rdi
	movb %dil, 120(%rcx)
	movq $97, %rdi
	movb %dil, 128(%rcx)
	movq $116, %rdi
	movb %dil, 136(%rcx)
	movq $109, %rdi
	movb %dil, 144(%rcx)
	movq $117, %rdi
	movb %dil, 152(%rcx)
	movq $108, %rdi
	movb %dil, 160(%rcx)
	movq $0, %rdi
	movb %dil, 168(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -24(%rbp), %rdx
	movq -16(%rbp), %r8
	callq gpu_enqueue
	movq -32(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__tile_matmul__bool_epilogue
_data__TensorData__tile_matmul__bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_eval__evaluate_uncached__bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_eval__evaluate_uncached__bool_L0:
	movq %rdi, %rbx
	movq 16(%rbx), %rsi
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__bool_L1
	jmp _eval__evaluate_uncached__bool_L2
_eval__evaluate_uncached__bool_L1:
	movq 8(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__bool_epilogue
_eval__evaluate_uncached__bool_L2:
	movq 16(%rbx), %rsi
	movq $2, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__bool_L4
	jmp _eval__evaluate_uncached__bool_L5
_eval__evaluate_uncached__bool_L3:
_eval__evaluate_uncached__bool_L4:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____add____bool
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__bool_epilogue
_eval__evaluate_uncached__bool_L5:
	movq 16(%rbx), %rsi
	movq $3, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__bool_L7
	jmp _eval__evaluate_uncached__bool_L8
_eval__evaluate_uncached__bool_L6:
	jmp _eval__evaluate_uncached__bool_L3
_eval__evaluate_uncached__bool_L7:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____sub____bool
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__bool_epilogue
_eval__evaluate_uncached__bool_L8:
	movq 16(%rbx), %rsi
	movq $4, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__bool_L10
	jmp _eval__evaluate_uncached__bool_L11
_eval__evaluate_uncached__bool_L9:
	jmp _eval__evaluate_uncached__bool_L6
_eval__evaluate_uncached__bool_L10:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____mul____bool
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__bool_epilogue
_eval__evaluate_uncached__bool_L11:
	movq 16(%rbx), %rsi
	movq $5, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__bool_L13
	jmp _eval__evaluate_uncached__bool_L14
_eval__evaluate_uncached__bool_L12:
	jmp _eval__evaluate_uncached__bool_L9
_eval__evaluate_uncached__bool_L13:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____truediv____bool
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__bool_epilogue
_eval__evaluate_uncached__bool_L14:
	movq 16(%rbx), %rsi
	movq $6, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__bool_L16
	jmp _eval__evaluate_uncached__bool_L17
_eval__evaluate_uncached__bool_L15:
	jmp _eval__evaluate_uncached__bool_L12
_eval__evaluate_uncached__bool_L16:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____matmul____bool
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__bool_epilogue
_eval__evaluate_uncached__bool_L17:
	movq 16(%rbx), %rsi
	movq $7, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__bool_L19
	jmp _eval__evaluate_uncached__bool_L20
_eval__evaluate_uncached__bool_L18:
	jmp _eval__evaluate_uncached__bool_L15
_eval__evaluate_uncached__bool_L19:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData__tile_matmul__bool
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__bool_epilogue
_eval__evaluate_uncached__bool_L20:
	movq 16(%rbx), %rsi
	movq $18, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__bool_L22
	jmp _eval__evaluate_uncached__bool_L23
_eval__evaluate_uncached__bool_L21:
	jmp _eval__evaluate_uncached__bool_L18
_eval__evaluate_uncached__bool_L22:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %r13
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $24, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %rdx
	movq %r12, %rdi
	movq %r13, %rsi
	callq _data__TensorData__where__bool
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__bool_epilogue
_eval__evaluate_uncached__bool_L23:
	movq 16(%rbx), %rsi
	movq $19, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__bool_L25
	jmp _eval__evaluate_uncached__bool_L26
_eval__evaluate_uncached__bool_L24:
	jmp _eval__evaluate_uncached__bool_L21
_eval__evaluate_uncached__bool_L25:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____gt____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__bool_epilogue
_eval__evaluate_uncached__bool_L26:
	movq 16(%rbx), %rsi
	movq $20, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__bool_L28
	jmp _eval__evaluate_uncached__bool_L29
_eval__evaluate_uncached__bool_L27:
	jmp _eval__evaluate_uncached__bool_L24
_eval__evaluate_uncached__bool_L28:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____ge____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__bool_epilogue
_eval__evaluate_uncached__bool_L29:
	movq 16(%rbx), %rsi
	movq $21, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__bool_L31
	jmp _eval__evaluate_uncached__bool_L32
_eval__evaluate_uncached__bool_L30:
	jmp _eval__evaluate_uncached__bool_L27
_eval__evaluate_uncached__bool_L31:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____lt____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__bool_epilogue
_eval__evaluate_uncached__bool_L32:
	movq 16(%rbx), %rsi
	movq $22, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__bool_L34
	jmp _eval__evaluate_uncached__bool_L35
_eval__evaluate_uncached__bool_L33:
	jmp _eval__evaluate_uncached__bool_L30
_eval__evaluate_uncached__bool_L34:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____le____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__bool_epilogue
_eval__evaluate_uncached__bool_L35:
	movq 16(%rbx), %rsi
	movq $23, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__bool_L37
	jmp _eval__evaluate_uncached__bool_L38
_eval__evaluate_uncached__bool_L36:
	jmp _eval__evaluate_uncached__bool_L33
_eval__evaluate_uncached__bool_L37:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____eq____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__bool_epilogue
_eval__evaluate_uncached__bool_L38:
	movq 16(%rbx), %rsi
	movq $24, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__bool_L40
	jmp _eval__evaluate_uncached__bool_L41
_eval__evaluate_uncached__bool_L39:
	jmp _eval__evaluate_uncached__bool_L36
_eval__evaluate_uncached__bool_L40:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %r12
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $16, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__f32
	movq %rax, %rsi
	movq %r12, %rdi
	callq _data__TensorData____ne____f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__bool_epilogue
_eval__evaluate_uncached__bool_L41:
	movq 16(%rbx), %rsi
	movq $10, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__bool_L43
	jmp _eval__evaluate_uncached__bool_L44
_eval__evaluate_uncached__bool_L42:
	jmp _eval__evaluate_uncached__bool_L39
_eval__evaluate_uncached__bool_L43:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %rdi
	callq _data__TensorData__exp__bool
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__bool_epilogue
_eval__evaluate_uncached__bool_L44:
	movq 16(%rbx), %rsi
	movq $11, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__bool_L46
	jmp _eval__evaluate_uncached__bool_L47
_eval__evaluate_uncached__bool_L45:
	jmp _eval__evaluate_uncached__bool_L42
_eval__evaluate_uncached__bool_L46:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %rdi
	callq _data__TensorData__sqrt__bool
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__bool_epilogue
_eval__evaluate_uncached__bool_L47:
	movq 16(%rbx), %rsi
	movq $12, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__bool_L49
	jmp _eval__evaluate_uncached__bool_L50
_eval__evaluate_uncached__bool_L48:
	jmp _eval__evaluate_uncached__bool_L45
_eval__evaluate_uncached__bool_L49:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %rdi
	movslq 32(%rbx), %rsi
	callq _data__TensorData__sum__bool
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__bool_epilogue
_eval__evaluate_uncached__bool_L50:
	movq 16(%rbx), %rsi
	movq $13, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__bool_L52
	jmp _eval__evaluate_uncached__bool_L53
_eval__evaluate_uncached__bool_L51:
	jmp _eval__evaluate_uncached__bool_L48
_eval__evaluate_uncached__bool_L52:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %rdi
	movslq 32(%rbx), %rsi
	callq _data__TensorData__max__bool
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__bool_epilogue
_eval__evaluate_uncached__bool_L53:
	movq 16(%rbx), %rsi
	movq $14, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__bool_L55
	jmp _eval__evaluate_uncached__bool_L56
_eval__evaluate_uncached__bool_L54:
	jmp _eval__evaluate_uncached__bool_L51
_eval__evaluate_uncached__bool_L55:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %rdi
	movslq 32(%rbx), %rsi
	callq _data__TensorData__argmax__bool
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__bool_epilogue
_eval__evaluate_uncached__bool_L56:
	movq 16(%rbx), %rsi
	movq $16, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__bool_L58
	jmp _eval__evaluate_uncached__bool_L59
_eval__evaluate_uncached__bool_L57:
	jmp _eval__evaluate_uncached__bool_L54
_eval__evaluate_uncached__bool_L58:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %rdi
	movq 24(%rbx), %rsi
	callq _data__TensorData__broadcast_to__bool
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__bool_epilogue
_eval__evaluate_uncached__bool_L59:
	movq 16(%rbx), %rsi
	movq $17, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _eval__evaluate_uncached__bool_L61
	jmp _eval__evaluate_uncached__bool_L62
_eval__evaluate_uncached__bool_L60:
	jmp _eval__evaluate_uncached__bool_L57
_eval__evaluate_uncached__bool_L61:
	movq 0(%rbx), %rdi
	movq 0(%rdi), %rsi
	movq $8, %rdi
	movq (%rdi,%rsi), %rdi
	callq _eval__evaluate__bool
	movq %rax, %rdi
	callq _data__TensorData__transpose__bool
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _eval__evaluate_uncached__bool_epilogue
_eval__evaluate_uncached__bool_L62:
	jmp _eval__evaluate_uncached__bool_L63
_eval__evaluate_uncached__bool_L63:
	jmp _eval__evaluate_uncached__bool_L60
_eval__evaluate_uncached__bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list___grow__class_4_bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list___grow__class_4_bool_L0:
	movq %rdi, %rbx
	movq 0(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $8, %rdi
	cmpq %rdi, %rsi
	setl %r11b
	movzbq %r11b, %rdx
	movq 0(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $2, %rdi
	imulq %rsi, %rdi
	cmpq $0, %rdx
movq $8, %r11
	movq %rdi, %r12
	cmovne %r11, %r12
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %r8
	movq %r12, 0(%r8)
	movslq 8(%rbx), %r9
	movq $0, %rcx
	movq $0, %rdx
	jmp _list__list___grow__class_4_bool_L1
_list__list___grow__class_4_bool_L1:
	cmpq %r9, %rdx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _list__list___grow__class_4_bool_L2
	jmp _list__list___grow__class_4_bool_L3
_list__list___grow__class_4_bool_L2:
	movq %rcx, %r10
	addq %rdx, %r10
	movq 0(%rbx), %rax
	movq $8, %rdi
	movq %r10, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rax), %rax
	movq $8, %rdi
	movq %r10, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %rax, (%r8,%rdi)
	movq $1, %rdi
	addq %rdi, %rdx
	jmp _list__list___grow__class_4_bool_L1
_list__list___grow__class_4_bool_L3:
	movq %r8, 0(%rbx)
	jmp _list__list___grow__class_4_bool_epilogue
_list__list___grow__class_4_bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__empty__bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__empty__bool_L0:
	movq %rdi, %rbx
	movq $0, %rdi
	movslq (%rdi,%rbx), %rsi
	movq $8, %rdi
	movslq (%rdi,%rbx), %rdi
	movq %rsi, %r12
	imulq %rdi, %r12
	movq $8, %rdi
	addq %r12, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r12, 0(%r13)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r13, %rsi
	movq %rbx, %rdx
	callq _data__TensorData____init____bool
	movq %r12, %rax
	jmp _data__TensorData__empty__bool_epilogue
_data__TensorData__empty__bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__where__bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__where__bool_L0:
	movq %rdi, -24(%rbp)
	movq %rsi, %rdi
	movq %rdi, -8(%rbp)
	movq %rdx, %rdi
	movq %rdi, -40(%rbp)
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r12
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__bool
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq -8(%rbp), %rdi
	movslq 8(%rdi), %r13
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -16(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -16(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq $24, %rdi
	movq %rdi, 0(%r15)
	movq $1, %rdi
	movq %rdi, 8(%r15)
	movq %rbx, 16(%r15)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $96, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -32(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r15, 16(%rbx)
	movq -24(%rbp), %rdi
	movq %rdi, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r14, 40(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r13, 64(%rbx)
	movq -40(%rbp), %rdi
	movq %rdi, 72(%rbx)
	movq $24, %rdi
	movq %rdi, 80(%rbx)
	movq %r12, 88(%rbx)
	movq $176, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $119, %rdi
	movb %dil, 80(%rcx)
	movq $104, %rdi
	movb %dil, 88(%rcx)
	movq $101, %rdi
	movb %dil, 96(%rcx)
	movq $114, %rdi
	movb %dil, 104(%rcx)
	movq $101, %rdi
	movb %dil, 112(%rcx)
	movq $95, %rdi
	movb %dil, 120(%rcx)
	movq $95, %rdi
	movb %dil, 128(%rcx)
	movq $98, %rdi
	movb %dil, 136(%rcx)
	movq $111, %rdi
	movb %dil, 144(%rcx)
	movq $111, %rdi
	movb %dil, 152(%rcx)
	movq $108, %rdi
	movb %dil, 160(%rcx)
	movq $0, %rdi
	movb %dil, 168(%rcx)
	movq %rbx, %rdi
	movq $4, %rsi
	movq -16(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -32(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__where__bool_epilogue
_data__TensorData__where__bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $48, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__exp__bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__exp__bool_L0:
	movq %rdi, %rbx
	movslq 8(%rbx), %r13
	movslq 12(%rbx), %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__bool
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movq 0(%rdi), %r13
	movq 0(%rbx), %r12
	movslq 8(%rbx), %rsi
	movslq 12(%rbx), %rdi
	movq %rsi, %r15
	imulq %rdi, %r15
	movq $1, %r14
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -8(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq 0(%r13), %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq 0(%r12), %rsi
	movq $8, %rdi
	movq %rsi, %r14
	addq %rdi, %r14
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %r13, 0(%rbx)
	movq %r15, 8(%rbx)
	movq $0, %rdi
	movq %rdi, 16(%rbx)
	movq %r12, 24(%rbx)
	movq %r14, 32(%rbx)
	movq $0, %rdi
	movq %rdi, 40(%rbx)
	movq $160, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $101, %rdi
	movb %dil, 80(%rcx)
	movq $120, %rdi
	movb %dil, 88(%rcx)
	movq $112, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $95, %rdi
	movb %dil, 112(%rcx)
	movq $98, %rdi
	movb %dil, 120(%rcx)
	movq $111, %rdi
	movb %dil, 128(%rcx)
	movq $111, %rdi
	movb %dil, 136(%rcx)
	movq $108, %rdi
	movb %dil, 144(%rcx)
	movq $0, %rdi
	movb %dil, 152(%rcx)
	movq %rbx, %rdi
	movq $2, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -16(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__exp__bool_epilogue
_data__TensorData__exp__bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__sqrt__bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__sqrt__bool_L0:
	movq %rdi, %rbx
	movslq 8(%rbx), %r13
	movslq 12(%rbx), %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__bool
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movq 0(%rdi), %r13
	movq 0(%rbx), %r12
	movslq 8(%rbx), %rsi
	movslq 12(%rbx), %rdi
	movq %rsi, %r15
	imulq %rdi, %r15
	movq $1, %r14
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -8(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq 0(%r13), %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq 0(%r12), %rsi
	movq $8, %rdi
	movq %rsi, %r14
	addq %rdi, %r14
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %r13, 0(%rbx)
	movq %r15, 8(%rbx)
	movq $0, %rdi
	movq %rdi, 16(%rbx)
	movq %r12, 24(%rbx)
	movq %r14, 32(%rbx)
	movq $0, %rdi
	movq %rdi, 40(%rbx)
	movq $168, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $115, %rdi
	movb %dil, 80(%rcx)
	movq $113, %rdi
	movb %dil, 88(%rcx)
	movq $114, %rdi
	movb %dil, 96(%rcx)
	movq $116, %rdi
	movb %dil, 104(%rcx)
	movq $95, %rdi
	movb %dil, 112(%rcx)
	movq $95, %rdi
	movb %dil, 120(%rcx)
	movq $98, %rdi
	movb %dil, 128(%rcx)
	movq $111, %rdi
	movb %dil, 136(%rcx)
	movq $111, %rdi
	movb %dil, 144(%rcx)
	movq $108, %rdi
	movb %dil, 152(%rcx)
	movq $0, %rdi
	movb %dil, 160(%rcx)
	movq %rbx, %rdi
	movq $2, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -16(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData__sqrt__bool_epilogue
_data__TensorData__sqrt__bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__sum__bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__sum__bool_L0:
	movq %rdi, %rbx
	movq $0, %r14
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _data__TensorData__sum__bool_L1
	jmp _data__TensorData__sum__bool_L2
_data__TensorData__sum__bool_L1:
	movq $1, %r13
	movslq 12(%rbx), %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movq %r14, %rsi
	callq _data__TensorData__fill__bool
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq -32(%rbp), %rdi
	movq 0(%rdi), %r13
	movslq 12(%rbx), %r15
	movq $1, %r14
	movq $1, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -16(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -16(%rbp), %rdi
	movq %r12, 16(%rdi)
	movq 0(%r13), %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $0, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %r12, 16(%r14)
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r13, 0(%r12)
	movq %r15, 8(%r12)
	movq $0, %rdi
	movq %rdi, 16(%r12)
	movq %rbx, 24(%r12)
	movq $24, %rdi
	movq %rdi, 32(%r12)
	movq %r14, 40(%r12)
	movq $200, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $115, %rdi
	movb %dil, 80(%rcx)
	movq $117, %rdi
	movb %dil, 88(%rcx)
	movq $109, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $99, %rdi
	movb %dil, 112(%rcx)
	movq $111, %rdi
	movb %dil, 120(%rcx)
	movq $108, %rdi
	movb %dil, 128(%rcx)
	movq $115, %rdi
	movb %dil, 136(%rcx)
	movq $95, %rdi
	movb %dil, 144(%rcx)
	movq $95, %rdi
	movb %dil, 152(%rcx)
	movq $98, %rdi
	movb %dil, 160(%rcx)
	movq $111, %rdi
	movb %dil, 168(%rcx)
	movq $111, %rdi
	movb %dil, 176(%rcx)
	movq $108, %rdi
	movb %dil, 184(%rcx)
	movq $0, %rdi
	movb %dil, 192(%rcx)
	movq %r12, %rdi
	movq $2, %rsi
	movq -16(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -32(%rbp), %rdi
	jmp _data__TensorData__sum__bool_L3
_data__TensorData__sum__bool_L2:
	movslq 8(%rbx), %r13
	movq $1, %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movq %r14, %rsi
	callq _data__TensorData__fill__bool
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -24(%rbp), %rdi
	movq 0(%rdi), %r13
	movslq 8(%rbx), %r15
	movq $1, %r14
	movq $1, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -8(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %r12, 16(%rdi)
	movq 0(%r13), %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $0, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %r12, 16(%r14)
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r13, 0(%r12)
	movq %r15, 8(%r12)
	movq $0, %rdi
	movq %rdi, 16(%r12)
	movq %rbx, 24(%r12)
	movq $24, %rdi
	movq %rdi, 32(%r12)
	movq %r14, 40(%r12)
	movq $200, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $115, %rdi
	movb %dil, 80(%rcx)
	movq $117, %rdi
	movb %dil, 88(%rcx)
	movq $109, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $114, %rdi
	movb %dil, 112(%rcx)
	movq $111, %rdi
	movb %dil, 120(%rcx)
	movq $119, %rdi
	movb %dil, 128(%rcx)
	movq $115, %rdi
	movb %dil, 136(%rcx)
	movq $95, %rdi
	movb %dil, 144(%rcx)
	movq $95, %rdi
	movb %dil, 152(%rcx)
	movq $98, %rdi
	movb %dil, 160(%rcx)
	movq $111, %rdi
	movb %dil, 168(%rcx)
	movq $111, %rdi
	movb %dil, 176(%rcx)
	movq $108, %rdi
	movb %dil, 184(%rcx)
	movq $0, %rdi
	movb %dil, 192(%rcx)
	movq %r12, %rdi
	movq $2, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	jmp _data__TensorData__sum__bool_L3
_data__TensorData__sum__bool_L3:
	movq %rdi, %rax
	jmp _data__TensorData__sum__bool_epilogue
_data__TensorData__sum__bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__max__bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__max__bool_L0:
	movq %rdi, %rbx
	movq $0, %r14
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _data__TensorData__max__bool_L1
	jmp _data__TensorData__max__bool_L2
_data__TensorData__max__bool_L1:
	movq $1, %r13
	movslq 12(%rbx), %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movq %r14, %rsi
	callq _data__TensorData__fill__bool
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -24(%rbp), %rdi
	movq 0(%rdi), %r13
	movslq 12(%rbx), %r15
	movq $1, %r14
	movq $1, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -8(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %r12, 16(%rdi)
	movq 0(%r13), %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $0, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %r12, 16(%r14)
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r13, 0(%r12)
	movq %r15, 8(%r12)
	movq $0, %rdi
	movq %rdi, 16(%r12)
	movq %rbx, 24(%r12)
	movq $24, %rdi
	movq %rdi, 32(%r12)
	movq %r14, 40(%r12)
	movq $200, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $109, %rdi
	movb %dil, 80(%rcx)
	movq $97, %rdi
	movb %dil, 88(%rcx)
	movq $120, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $99, %rdi
	movb %dil, 112(%rcx)
	movq $111, %rdi
	movb %dil, 120(%rcx)
	movq $108, %rdi
	movb %dil, 128(%rcx)
	movq $115, %rdi
	movb %dil, 136(%rcx)
	movq $95, %rdi
	movb %dil, 144(%rcx)
	movq $95, %rdi
	movb %dil, 152(%rcx)
	movq $98, %rdi
	movb %dil, 160(%rcx)
	movq $111, %rdi
	movb %dil, 168(%rcx)
	movq $111, %rdi
	movb %dil, 176(%rcx)
	movq $108, %rdi
	movb %dil, 184(%rcx)
	movq $0, %rdi
	movb %dil, 192(%rcx)
	movq %r12, %rdi
	movq $2, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	jmp _data__TensorData__max__bool_L3
_data__TensorData__max__bool_L2:
	movslq 8(%rbx), %r13
	movq $1, %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movq %r14, %rsi
	callq _data__TensorData__fill__bool
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq -32(%rbp), %rdi
	movq 0(%rdi), %r13
	movslq 8(%rbx), %r15
	movq $1, %r14
	movq $1, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -16(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -16(%rbp), %rdi
	movq %r12, 16(%rdi)
	movq 0(%r13), %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $0, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %r12, 16(%r14)
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r13, 0(%r12)
	movq %r15, 8(%r12)
	movq $0, %rdi
	movq %rdi, 16(%r12)
	movq %rbx, 24(%r12)
	movq $24, %rdi
	movq %rdi, 32(%r12)
	movq %r14, 40(%r12)
	movq $200, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $109, %rdi
	movb %dil, 80(%rcx)
	movq $97, %rdi
	movb %dil, 88(%rcx)
	movq $120, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $114, %rdi
	movb %dil, 112(%rcx)
	movq $111, %rdi
	movb %dil, 120(%rcx)
	movq $119, %rdi
	movb %dil, 128(%rcx)
	movq $115, %rdi
	movb %dil, 136(%rcx)
	movq $95, %rdi
	movb %dil, 144(%rcx)
	movq $95, %rdi
	movb %dil, 152(%rcx)
	movq $98, %rdi
	movb %dil, 160(%rcx)
	movq $111, %rdi
	movb %dil, 168(%rcx)
	movq $111, %rdi
	movb %dil, 176(%rcx)
	movq $108, %rdi
	movb %dil, 184(%rcx)
	movq $0, %rdi
	movb %dil, 192(%rcx)
	movq %r12, %rdi
	movq $2, %rsi
	movq -16(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -32(%rbp), %rdi
	jmp _data__TensorData__max__bool_L3
_data__TensorData__max__bool_L3:
	movq %rdi, %rax
	jmp _data__TensorData__max__bool_epilogue
_data__TensorData__max__bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__argmax__bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__argmax__bool_L0:
	movq %rdi, %rbx
	movq $0, %r14
	movq $0, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _data__TensorData__argmax__bool_L1
	jmp _data__TensorData__argmax__bool_L2
_data__TensorData__argmax__bool_L1:
	movq $1, %r13
	movslq 12(%rbx), %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movq %r14, %rsi
	callq _data__TensorData__fill__i32
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -24(%rbp), %rdi
	movq 0(%rdi), %r13
	movslq 12(%rbx), %r15
	movq $1, %r14
	movq $1, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -16(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -16(%rbp), %rdi
	movq %r12, 16(%rdi)
	movq $4, %rsi
	movq 0(%r13), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $0, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %r12, 16(%r14)
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r13, 0(%r12)
	movq %r15, 8(%r12)
	movq $0, %rdi
	movq %rdi, 16(%r12)
	movq %rbx, 24(%r12)
	movq $24, %rdi
	movq %rdi, 32(%r12)
	movq %r14, 40(%r12)
	movq $224, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $97, %rdi
	movb %dil, 80(%rcx)
	movq $114, %rdi
	movb %dil, 88(%rcx)
	movq $103, %rdi
	movb %dil, 96(%rcx)
	movq $109, %rdi
	movb %dil, 104(%rcx)
	movq $97, %rdi
	movb %dil, 112(%rcx)
	movq $120, %rdi
	movb %dil, 120(%rcx)
	movq $95, %rdi
	movb %dil, 128(%rcx)
	movq $99, %rdi
	movb %dil, 136(%rcx)
	movq $111, %rdi
	movb %dil, 144(%rcx)
	movq $108, %rdi
	movb %dil, 152(%rcx)
	movq $115, %rdi
	movb %dil, 160(%rcx)
	movq $95, %rdi
	movb %dil, 168(%rcx)
	movq $95, %rdi
	movb %dil, 176(%rcx)
	movq $98, %rdi
	movb %dil, 184(%rcx)
	movq $111, %rdi
	movb %dil, 192(%rcx)
	movq $111, %rdi
	movb %dil, 200(%rcx)
	movq $108, %rdi
	movb %dil, 208(%rcx)
	movq $0, %rdi
	movb %dil, 216(%rcx)
	movq %r12, %rdi
	movq $2, %rsi
	movq -16(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	jmp _data__TensorData__argmax__bool_L3
_data__TensorData__argmax__bool_L2:
	movslq 8(%rbx), %r13
	movq $1, %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r13d, 0(%rdi)
	movl %r12d, 8(%rdi)
	movq %r14, %rsi
	callq _data__TensorData__fill__i32
	movq %rax, %rdi
	movq %rdi, -32(%rbp)
	movq -32(%rbp), %rdi
	movq 0(%rdi), %r13
	movslq 8(%rbx), %r15
	movq $1, %r14
	movq $1, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r15d, 0(%rdi)
	movq -8(%rbp), %rdi
	movq %r14, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %r12, 16(%rdi)
	movq $4, %rsi
	movq 0(%r13), %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	movq %rsi, %r15
	addq %rdi, %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $0, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %r12, 16(%r14)
	movq $48, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r13, 0(%r12)
	movq %r15, 8(%r12)
	movq $0, %rdi
	movq %rdi, 16(%r12)
	movq %rbx, 24(%r12)
	movq $24, %rdi
	movq %rdi, 32(%r12)
	movq %r14, 40(%r12)
	movq $224, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $97, %rdi
	movb %dil, 80(%rcx)
	movq $114, %rdi
	movb %dil, 88(%rcx)
	movq $103, %rdi
	movb %dil, 96(%rcx)
	movq $109, %rdi
	movb %dil, 104(%rcx)
	movq $97, %rdi
	movb %dil, 112(%rcx)
	movq $120, %rdi
	movb %dil, 120(%rcx)
	movq $95, %rdi
	movb %dil, 128(%rcx)
	movq $114, %rdi
	movb %dil, 136(%rcx)
	movq $111, %rdi
	movb %dil, 144(%rcx)
	movq $119, %rdi
	movb %dil, 152(%rcx)
	movq $115, %rdi
	movb %dil, 160(%rcx)
	movq $95, %rdi
	movb %dil, 168(%rcx)
	movq $95, %rdi
	movb %dil, 176(%rcx)
	movq $98, %rdi
	movb %dil, 184(%rcx)
	movq $111, %rdi
	movb %dil, 192(%rcx)
	movq $111, %rdi
	movb %dil, 200(%rcx)
	movq $108, %rdi
	movb %dil, 208(%rcx)
	movq $0, %rdi
	movb %dil, 216(%rcx)
	movq %r12, %rdi
	movq $2, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -32(%rbp), %rdi
	jmp _data__TensorData__argmax__bool_L3
_data__TensorData__argmax__bool_L3:
	movq %rdi, %rax
	jmp _data__TensorData__argmax__bool_epilogue
_data__TensorData__argmax__bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__broadcast_to__bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__broadcast_to__bool_L0:
	movq %rdi, %rax
	movq $0, %rdi
	movslq (%rdi,%rsi), %r9
	movq $8, %rdi
	movslq (%rdi,%rsi), %rdx
	movslq 8(%rax), %rsi
	movq $1, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rsi
	movq $1, %rdi
	cmpq %rdi, %r9
	setne %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rsi
	movq %rdi, %r11
movq $0, %rsi
	cmovne %r11, %rsi
	movslq 16(%rax), %rdi
	cmpq $0, %rsi
movq $0, %r11
	movq %rdi, %rcx
	cmovne %r11, %rcx
	movslq 12(%rax), %rsi
	movq $1, %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rsi
	movq $1, %rdi
	cmpq %rdi, %rdx
	setne %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rsi
	movq %rdi, %r11
movq $0, %rsi
	cmovne %r11, %rsi
	movslq 20(%rax), %rdi
	cmpq $0, %rsi
movq $0, %r11
	movq %rdi, %r8
	cmovne %r11, %r8
	movq 0(%rax), %rdi
	movq %r9, %rsi
	callq _data__TensorData___view__bool
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _data__TensorData__broadcast_to__bool_epilogue
_data__TensorData__broadcast_to__bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__transpose__bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__transpose__bool_L0:
	movq %rdi, %r8
	movq 0(%r8), %rdi
	movslq 12(%r8), %rsi
	movslq 8(%r8), %rdx
	movslq 20(%r8), %rcx
	movslq 16(%r8), %r8
	callq _data__TensorData___view__bool
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _data__TensorData__transpose__bool_epilogue
_data__TensorData__transpose__bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____init____bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____init____bool_L0:
	movq %rdi, %rcx
	movq %rsi, %rdi
	movq %rdx, %rsi
	movq %rdi, 0(%rcx)
	movq $0, %rdi
	movslq (%rdi,%rsi), %rdi
	movl %edi, 8(%rcx)
	movq $8, %rdi
	movslq (%rdi,%rsi), %rdi
	movl %edi, 12(%rcx)
	movq $8, %rdi
	movslq (%rdi,%rsi), %rdi
	movl %edi, 16(%rcx)
	movq $1, %rdi
	movl %edi, 20(%rcx)
	jmp _data__TensorData____init____bool_epilogue
_data__TensorData____init____bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData__fill__bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData__fill__bool_L0:
	movq %rdi, %r12
	movq %rsi, %rbx
	movq $0, %rdi
	movslq (%rdi,%r12), %rsi
	movq $8, %rdi
	movslq (%rdi,%r12), %rdi
	movq %rsi, %r14
	imulq %rdi, %r14
	movq $8, %rdi
	addq %r14, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq %r14, 0(%r13)
	movq $0, %rcx
	movq $0, %rdx
	jmp _data__TensorData__fill__bool_L1
_data__TensorData__fill__bool_L1:
	cmpq %r14, %rdx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _data__TensorData__fill__bool_L2
	jmp _data__TensorData__fill__bool_L3
_data__TensorData__fill__bool_L2:
	movq %rcx, %rsi
	addq %rdx, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movb %bl, (%r13,%rdi)
	movq $1, %rdi
	addq %rdi, %rdx
	jmp _data__TensorData__fill__bool_L1
_data__TensorData__fill__bool_L3:
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r13, %rsi
	movq %r12, %rdx
	callq _data__TensorData____init____bool
	movq %rbx, %rax
	jmp _data__TensorData__fill__bool_epilogue
_data__TensorData__fill__bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData___view__bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData___view__bool_L0:
	movq %rdi, %r14
	movq %rsi, %r13
	movq %rdx, %r12
	movq %rcx, %rdi
	movq %rdi, -8(%rbp)
	movq %r8, %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r15
	movl %r13d, 0(%r15)
	movl %r12d, 8(%r15)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r14, %rsi
	movq %r15, %rdx
	callq _data__TensorData____init____bool
	movq -8(%rbp), %rdi
	movl %edi, 16(%r12)
	movl %ebx, 20(%r12)
	movq %r12, %rax
	jmp _data__TensorData___view__bool_epilogue
_data__TensorData___view__bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_tensor__Tensor____sub____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tensor__Tensor____sub____f32_L0:
	movq 0(%rdi), %rdi
	movq 0(%rsi), %rsi
	callq _uop__Uop____sub____f32
	movq %rax, %rdi
	callq _tensor__Tensor___init__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _tensor__Tensor____sub____f32_epilogue
_tensor__Tensor____sub____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_tensor__Tensor____mul____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tensor__Tensor____mul____f32_L0:
	movq 0(%rdi), %rdi
	movq 0(%rsi), %rsi
	callq _uop__Uop____mul____f32
	movq %rax, %rdi
	callq _tensor__Tensor___init__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _tensor__Tensor____mul____f32_epilogue
_tensor__Tensor____mul____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict____contains____class_2_bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict____contains____class_2_bool_L0:
	movq %rdi, %rbx
	movq %rbx, %rdi
	callq _dict__dict___get__class_2_bool
	movq %rax, %rdx
	movq 16(%rbx), %rsi
	movq $8, %rdi
	addq %rdx, %rdi
	movzbq (%rdi,%rsi), %rdi
	movq %rdi, %rax
	jmp _dict__dict____contains____class_2_bool_epilogue
_dict__dict____contains____class_2_bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_tensor__Tensor____truediv____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tensor__Tensor____truediv____f32_L0:
	movq 0(%rdi), %rdi
	movq 0(%rsi), %rsi
	callq _uop__Uop____truediv____f32
	movq %rax, %rdi
	callq _tensor__Tensor___init__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _tensor__Tensor____truediv____f32_epilogue
_tensor__Tensor____truediv____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_tensor__Tensor____add____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tensor__Tensor____add____f32_L0:
	movq 0(%rdi), %rdi
	movq 0(%rsi), %rsi
	callq _uop__Uop____add____f32
	movq %rax, %rdi
	callq _tensor__Tensor___init__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _tensor__Tensor____add____f32_epilogue
_tensor__Tensor____add____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list____mul____char:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list____mul____char_L0:
	movq %rdi, %r12
	movq %rsi, %r14
	movslq 8(%r12), %rdi
	movq %rdi, %r13
	imulq %r14, %r13
	movq $8, %rdi
	addq %r13, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %r13, 0(%rbx)
	movslq 8(%r12), %rdi
	movq %rdi, %r8
	imulq %r14, %r8
	movq $0, %rcx
	movq $0, %rdx
	jmp _list__list____mul____char_L1
_list__list____mul____char_L1:
	cmpq %r8, %rdx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _list__list____mul____char_L2
	jmp _list__list____mul____char_L3
_list__list____mul____char_L2:
	movq %rcx, %rax
	addq %rdx, %rax
	movq 0(%r12), %r9
	movslq 8(%r12), %rdi
	pushq %rax
	pushq %rdx
	movq %rdi, %r11
	movq %rax, %rax
	cqto
	idivq %r11
	movq %rdx, %r11
	popq %rdx
	popq %rax
	movq %r11, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movzbq (%rdi,%r9), %rsi
	movq $8, %rdi
	addq %rax, %rdi
	movb %sil, (%rbx,%rdi)
	movq $1, %rdi
	addq %rdi, %rdx
	jmp _list__list____mul____char_L1
_list__list____mul____char_L3:
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %rbx, %rsi
	callq _list__list____init____char
	movq %r12, %rax
	jmp _list__list____mul____char_epilogue
_list__list____mul____char_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_tensor__Tensor____matmul____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tensor__Tensor____matmul____f32_L0:
	movq 0(%rdi), %rdi
	movq 0(%rsi), %rsi
	callq _uop__Uop____matmul____f32
	movq %rax, %rdi
	callq _tensor__Tensor___init__f32
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _tensor__Tensor____matmul____f32_epilogue
_tensor__Tensor____matmul____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_tensor__Tensor____gt____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tensor__Tensor____gt____f32_L0:
	movq 0(%rdi), %rdi
	movq 0(%rsi), %rsi
	callq _uop__Uop____gt____f32
	movq %rax, %rdi
	callq _tensor__Tensor___init__bool
	movq %rax, %rdi
	movq %rdi, %rax
	jmp _tensor__Tensor____gt____f32_epilogue
_tensor__Tensor____gt____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_dict__dict____contains____class_2_f32_class_2_f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_dict__dict____contains____class_2_f32_class_2_f32_L0:
	movq %rdi, %rbx
	movq %rbx, %rdi
	callq _dict__dict___get__class_2_f32_class_2_f32
	movq %rax, %rdx
	movq 16(%rbx), %rsi
	movq $8, %rdi
	addq %rdx, %rdi
	movzbq (%rdi,%rsi), %rdi
	movq %rdi, %rax
	jmp _dict__dict____contains____class_2_f32_class_2_f32_epilogue
_dict__dict____contains____class_2_f32_class_2_f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_uop__Uop____mul____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_uop__Uop____mul____f32_L0:
	movq %rdi, %r13
	movq %rsi, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $2, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rdi
	movq %r13, (%rbx,%rdi)
	movq $16, %rdi
	movq %r12, (%rbx,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq %r14, %rdi
	movq %rbx, %rsi
	callq _list__list____init____class_2
	movq 24(%r13), %r12
	movq $44, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r14, %rsi
	movq $4, %rdx
	movq %r12, %rcx
	movq $0, %r8
	callq _uop__Uop____init____f32
	movq %rbx, %rax
	jmp _uop__Uop____mul____f32_epilogue
_uop__Uop____mul____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_uop__Uop____truediv____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_uop__Uop____truediv____f32_L0:
	movq %rdi, %r13
	movq %rsi, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $2, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rdi
	movq %r13, (%rbx,%rdi)
	movq $16, %rdi
	movq %r12, (%rbx,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq %r14, %rdi
	movq %rbx, %rsi
	callq _list__list____init____class_2
	movq 24(%r13), %r12
	movq $44, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r14, %rsi
	movq $5, %rdx
	movq %r12, %rcx
	movq $0, %r8
	callq _uop__Uop____init____f32
	movq %rbx, %rax
	jmp _uop__Uop____truediv____f32_epilogue
_uop__Uop____truediv____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_uop__Uop____pow____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_uop__Uop____pow____f32_L0:
	movq %rdi, %r13
	movq %rsi, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $2, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rdi
	movq %r13, (%rbx,%rdi)
	movq $16, %rdi
	movq %r12, (%rbx,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq %r14, %rdi
	movq %rbx, %rsi
	callq _list__list____init____class_2
	movq 24(%r13), %r12
	movq $44, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r14, %rsi
	movq $15, %rdx
	movq %r12, %rcx
	movq $0, %r8
	callq _uop__Uop____init____f32
	movq %rbx, %rax
	jmp _uop__Uop____pow____f32_epilogue
_uop__Uop____pow____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_uop__Uop____matmul____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_uop__Uop____matmul____f32_L0:
	movq %rdi, %r13
	movq %rsi, %r12
	movq 24(%r13), %rsi
	movq $0, %rdi
	movslq (%rdi,%rsi), %rbx
	movq 24(%r12), %rsi
	movq $8, %rdi
	movslq (%rdi,%rsi), %r15
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %r14
	movl %ebx, 0(%r14)
	movl %r15d, 8(%r14)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $2, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rdi
	movq %r13, (%rbx,%rdi)
	movq $16, %rdi
	movq %r12, (%rbx,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %rbx, %rsi
	callq _list__list____init____class_2
	movq $44, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r12, %rsi
	movq $6, %rdx
	movq %r14, %rcx
	movq $0, %r8
	callq _uop__Uop____init____f32
	movq %rbx, %rax
	jmp _uop__Uop____matmul____f32_epilogue
_uop__Uop____matmul____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____add____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____add____f32_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movslq 8(%r15), %r12
	movslq 12(%r15), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movl $0, %r11d
	movd %r11d, %xmm1
	callq _data__TensorData__empty__f32
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movslq 8(%r15), %r13
	movslq 12(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -8(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $152, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $97, %rdi
	movb %dil, 80(%rcx)
	movq $100, %rdi
	movb %dil, 88(%rcx)
	movq $100, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $95, %rdi
	movb %dil, 112(%rcx)
	movq $102, %rdi
	movb %dil, 120(%rcx)
	movq $51, %rdi
	movb %dil, 128(%rcx)
	movq $50, %rdi
	movb %dil, 136(%rcx)
	movq $0, %rdi
	movb %dil, 144(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData____add____f32_epilogue
_data__TensorData____add____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____sub____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____sub____f32_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movslq 8(%r15), %r12
	movslq 12(%r15), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movl $0, %r11d
	movd %r11d, %xmm1
	callq _data__TensorData__empty__f32
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movslq 8(%r15), %r13
	movslq 12(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -8(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $152, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $115, %rdi
	movb %dil, 80(%rcx)
	movq $117, %rdi
	movb %dil, 88(%rcx)
	movq $98, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $95, %rdi
	movb %dil, 112(%rcx)
	movq $102, %rdi
	movb %dil, 120(%rcx)
	movq $51, %rdi
	movb %dil, 128(%rcx)
	movq $50, %rdi
	movb %dil, 136(%rcx)
	movq $0, %rdi
	movb %dil, 144(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData____sub____f32_epilogue
_data__TensorData____sub____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____mul____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____mul____f32_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movslq 8(%r15), %r12
	movslq 12(%r15), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movl $0, %r11d
	movd %r11d, %xmm1
	callq _data__TensorData__empty__f32
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movslq 8(%r15), %r13
	movslq 12(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -8(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $152, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $109, %rdi
	movb %dil, 80(%rcx)
	movq $117, %rdi
	movb %dil, 88(%rcx)
	movq $108, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $95, %rdi
	movb %dil, 112(%rcx)
	movq $102, %rdi
	movb %dil, 120(%rcx)
	movq $51, %rdi
	movb %dil, 128(%rcx)
	movq $50, %rdi
	movb %dil, 136(%rcx)
	movq $0, %rdi
	movb %dil, 144(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData____mul____f32_epilogue
_data__TensorData____mul____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____truediv____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____truediv____f32_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movslq 8(%r15), %r12
	movslq 12(%r15), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movl $0, %r11d
	movd %r11d, %xmm1
	callq _data__TensorData__empty__f32
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movslq 8(%r15), %r13
	movslq 12(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -8(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $152, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $100, %rdi
	movb %dil, 80(%rcx)
	movq $105, %rdi
	movb %dil, 88(%rcx)
	movq $118, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $95, %rdi
	movb %dil, 112(%rcx)
	movq $102, %rdi
	movb %dil, 120(%rcx)
	movq $51, %rdi
	movb %dil, 128(%rcx)
	movq $50, %rdi
	movb %dil, 136(%rcx)
	movq $0, %rdi
	movb %dil, 144(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_launch
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData____truediv____f32_epilogue
_data__TensorData____truediv____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____matmul____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____matmul____f32_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -8(%rbp)
	movslq 8(%r15), %r12
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movl $0, %r11d
	movd %r11d, %xmm1
	callq _data__TensorData__empty__f32
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %r13
	movslq 8(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -16(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -16(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $176, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $109, %rdi
	movb %dil, 80(%rcx)
	movq $97, %rdi
	movb %dil, 88(%rcx)
	movq $116, %rdi
	movb %dil, 96(%rcx)
	movq $109, %rdi
	movb %dil, 104(%rcx)
	movq $117, %rdi
	movb %dil, 112(%rcx)
	movq $108, %rdi
	movb %dil, 120(%rcx)
	movq $95, %rdi
	movb %dil, 128(%rcx)
	movq $95, %rdi
	movb %dil, 136(%rcx)
	movq $102, %rdi
	movb %dil, 144(%rcx)
	movq $51, %rdi
	movb %dil, 152(%rcx)
	movq $50, %rdi
	movb %dil, 160(%rcx)
	movq $0, %rdi
	movb %dil, 168(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -16(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData____matmul____f32_epilogue
_data__TensorData____matmul____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____gt____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____gt____f32_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movslq 8(%r15), %r12
	movslq 12(%r15), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__bool
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movslq 8(%r15), %r13
	movslq 12(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -8(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $144, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $103, %rdi
	movb %dil, 80(%rcx)
	movq $116, %rdi
	movb %dil, 88(%rcx)
	movq $95, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $102, %rdi
	movb %dil, 112(%rcx)
	movq $51, %rdi
	movb %dil, 120(%rcx)
	movq $50, %rdi
	movb %dil, 128(%rcx)
	movq $0, %rdi
	movb %dil, 136(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData____gt____f32_epilogue
_data__TensorData____gt____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____ge____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____ge____f32_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movslq 8(%r15), %r12
	movslq 12(%r15), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__bool
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movslq 8(%r15), %r13
	movslq 12(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -8(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $144, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $103, %rdi
	movb %dil, 80(%rcx)
	movq $101, %rdi
	movb %dil, 88(%rcx)
	movq $95, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $102, %rdi
	movb %dil, 112(%rcx)
	movq $51, %rdi
	movb %dil, 120(%rcx)
	movq $50, %rdi
	movb %dil, 128(%rcx)
	movq $0, %rdi
	movb %dil, 136(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData____ge____f32_epilogue
_data__TensorData____ge____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____lt____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____lt____f32_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movslq 8(%r15), %r12
	movslq 12(%r15), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__bool
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movslq 8(%r15), %r13
	movslq 12(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -8(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $144, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $108, %rdi
	movb %dil, 80(%rcx)
	movq $116, %rdi
	movb %dil, 88(%rcx)
	movq $95, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $102, %rdi
	movb %dil, 112(%rcx)
	movq $51, %rdi
	movb %dil, 120(%rcx)
	movq $50, %rdi
	movb %dil, 128(%rcx)
	movq $0, %rdi
	movb %dil, 136(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData____lt____f32_epilogue
_data__TensorData____lt____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____le____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____le____f32_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movslq 8(%r15), %r12
	movslq 12(%r15), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__bool
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movslq 8(%r15), %r13
	movslq 12(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -8(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $144, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $108, %rdi
	movb %dil, 80(%rcx)
	movq $101, %rdi
	movb %dil, 88(%rcx)
	movq $95, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $102, %rdi
	movb %dil, 112(%rcx)
	movq $51, %rdi
	movb %dil, 120(%rcx)
	movq $50, %rdi
	movb %dil, 128(%rcx)
	movq $0, %rdi
	movb %dil, 136(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData____le____f32_epilogue
_data__TensorData____le____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____eq____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____eq____f32_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movslq 8(%r15), %r12
	movslq 12(%r15), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__bool
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movslq 8(%r15), %r13
	movslq 12(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -8(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $144, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $101, %rdi
	movb %dil, 80(%rcx)
	movq $113, %rdi
	movb %dil, 88(%rcx)
	movq $95, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $102, %rdi
	movb %dil, 112(%rcx)
	movq $51, %rdi
	movb %dil, 120(%rcx)
	movq $50, %rdi
	movb %dil, 128(%rcx)
	movq $0, %rdi
	movb %dil, 136(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData____eq____f32_epilogue
_data__TensorData____eq____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____ne____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____ne____f32_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movslq 8(%r15), %r12
	movslq 12(%r15), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__bool
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movslq 8(%r15), %r13
	movslq 12(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -8(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $144, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $110, %rdi
	movb %dil, 80(%rcx)
	movq $101, %rdi
	movb %dil, 88(%rcx)
	movq $95, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $102, %rdi
	movb %dil, 112(%rcx)
	movq $51, %rdi
	movb %dil, 120(%rcx)
	movq $50, %rdi
	movb %dil, 128(%rcx)
	movq $0, %rdi
	movb %dil, 136(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData____ne____f32_epilogue
_data__TensorData____ne____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____add____i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____add____i32_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movslq 8(%r15), %r12
	movslq 12(%r15), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__i32
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movslq 8(%r15), %r13
	movslq 12(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -8(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $152, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $97, %rdi
	movb %dil, 80(%rcx)
	movq $100, %rdi
	movb %dil, 88(%rcx)
	movq $100, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $95, %rdi
	movb %dil, 112(%rcx)
	movq $105, %rdi
	movb %dil, 120(%rcx)
	movq $51, %rdi
	movb %dil, 128(%rcx)
	movq $50, %rdi
	movb %dil, 136(%rcx)
	movq $0, %rdi
	movb %dil, 144(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData____add____i32_epilogue
_data__TensorData____add____i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____sub____i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____sub____i32_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movslq 8(%r15), %r12
	movslq 12(%r15), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__i32
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movslq 8(%r15), %r13
	movslq 12(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -8(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $152, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $115, %rdi
	movb %dil, 80(%rcx)
	movq $117, %rdi
	movb %dil, 88(%rcx)
	movq $98, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $95, %rdi
	movb %dil, 112(%rcx)
	movq $105, %rdi
	movb %dil, 120(%rcx)
	movq $51, %rdi
	movb %dil, 128(%rcx)
	movq $50, %rdi
	movb %dil, 136(%rcx)
	movq $0, %rdi
	movb %dil, 144(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData____sub____i32_epilogue
_data__TensorData____sub____i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____mul____i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____mul____i32_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movslq 8(%r15), %r12
	movslq 12(%r15), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__i32
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movslq 8(%r15), %r13
	movslq 12(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -8(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $152, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $109, %rdi
	movb %dil, 80(%rcx)
	movq $117, %rdi
	movb %dil, 88(%rcx)
	movq $108, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $95, %rdi
	movb %dil, 112(%rcx)
	movq $105, %rdi
	movb %dil, 120(%rcx)
	movq $51, %rdi
	movb %dil, 128(%rcx)
	movq $50, %rdi
	movb %dil, 136(%rcx)
	movq $0, %rdi
	movb %dil, 144(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData____mul____i32_epilogue
_data__TensorData____mul____i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____truediv____i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____truediv____i32_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movslq 8(%r15), %r12
	movslq 12(%r15), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__i32
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movslq 8(%r15), %r13
	movslq 12(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -8(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $152, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $100, %rdi
	movb %dil, 80(%rcx)
	movq $105, %rdi
	movb %dil, 88(%rcx)
	movq $118, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $95, %rdi
	movb %dil, 112(%rcx)
	movq $105, %rdi
	movb %dil, 120(%rcx)
	movq $51, %rdi
	movb %dil, 128(%rcx)
	movq $50, %rdi
	movb %dil, 136(%rcx)
	movq $0, %rdi
	movb %dil, 144(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_launch
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData____truediv____i32_epilogue
_data__TensorData____truediv____i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____matmul____i32:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____matmul____i32_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -8(%rbp)
	movslq 8(%r15), %r12
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__i32
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %r13
	movslq 8(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -16(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -16(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $4, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $176, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $109, %rdi
	movb %dil, 80(%rcx)
	movq $97, %rdi
	movb %dil, 88(%rcx)
	movq $116, %rdi
	movb %dil, 96(%rcx)
	movq $109, %rdi
	movb %dil, 104(%rcx)
	movq $117, %rdi
	movb %dil, 112(%rcx)
	movq $108, %rdi
	movb %dil, 120(%rcx)
	movq $95, %rdi
	movb %dil, 128(%rcx)
	movq $95, %rdi
	movb %dil, 136(%rcx)
	movq $105, %rdi
	movb %dil, 144(%rcx)
	movq $51, %rdi
	movb %dil, 152(%rcx)
	movq $50, %rdi
	movb %dil, 160(%rcx)
	movq $0, %rdi
	movb %dil, 168(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -16(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData____matmul____i32_epilogue
_data__TensorData____matmul____i32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____add____bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____add____bool_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movslq 8(%r15), %r12
	movslq 12(%r15), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__bool
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movslq 8(%r15), %r13
	movslq 12(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -8(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $160, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $97, %rdi
	movb %dil, 80(%rcx)
	movq $100, %rdi
	movb %dil, 88(%rcx)
	movq $100, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $95, %rdi
	movb %dil, 112(%rcx)
	movq $98, %rdi
	movb %dil, 120(%rcx)
	movq $111, %rdi
	movb %dil, 128(%rcx)
	movq $111, %rdi
	movb %dil, 136(%rcx)
	movq $108, %rdi
	movb %dil, 144(%rcx)
	movq $0, %rdi
	movb %dil, 152(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData____add____bool_epilogue
_data__TensorData____add____bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____sub____bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____sub____bool_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movslq 8(%r15), %r12
	movslq 12(%r15), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__bool
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movslq 8(%r15), %r13
	movslq 12(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -8(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $160, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $115, %rdi
	movb %dil, 80(%rcx)
	movq $117, %rdi
	movb %dil, 88(%rcx)
	movq $98, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $95, %rdi
	movb %dil, 112(%rcx)
	movq $98, %rdi
	movb %dil, 120(%rcx)
	movq $111, %rdi
	movb %dil, 128(%rcx)
	movq $111, %rdi
	movb %dil, 136(%rcx)
	movq $108, %rdi
	movb %dil, 144(%rcx)
	movq $0, %rdi
	movb %dil, 152(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData____sub____bool_epilogue
_data__TensorData____sub____bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____mul____bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____mul____bool_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movslq 8(%r15), %r12
	movslq 12(%r15), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__bool
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movslq 8(%r15), %r13
	movslq 12(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -8(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $160, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $109, %rdi
	movb %dil, 80(%rcx)
	movq $117, %rdi
	movb %dil, 88(%rcx)
	movq $108, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $95, %rdi
	movb %dil, 112(%rcx)
	movq $98, %rdi
	movb %dil, 120(%rcx)
	movq $111, %rdi
	movb %dil, 128(%rcx)
	movq $111, %rdi
	movb %dil, 136(%rcx)
	movq $108, %rdi
	movb %dil, 144(%rcx)
	movq $0, %rdi
	movb %dil, 152(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData____mul____bool_epilogue
_data__TensorData____mul____bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____truediv____bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____truediv____bool_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -16(%rbp)
	movslq 8(%r15), %r12
	movslq 12(%r15), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__bool
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movslq 8(%r15), %r13
	movslq 12(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -8(%rbp)
	movq -8(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -8(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -8(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -16(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $160, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $100, %rdi
	movb %dil, 80(%rcx)
	movq $105, %rdi
	movb %dil, 88(%rcx)
	movq $118, %rdi
	movb %dil, 96(%rcx)
	movq $95, %rdi
	movb %dil, 104(%rcx)
	movq $95, %rdi
	movb %dil, 112(%rcx)
	movq $98, %rdi
	movb %dil, 120(%rcx)
	movq $111, %rdi
	movb %dil, 128(%rcx)
	movq $111, %rdi
	movb %dil, 136(%rcx)
	movq $108, %rdi
	movb %dil, 144(%rcx)
	movq $0, %rdi
	movb %dil, 152(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -8(%rbp), %rdx
	movq $0, %r8
	callq gpu_launch
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData____truediv____bool_epilogue
_data__TensorData____truediv____bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_data__TensorData____matmul____bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_data__TensorData____matmul____bool_L0:
	movq %rdi, %r15
	movq %rsi, %rdi
	movq %rdi, -8(%rbp)
	movslq 8(%r15), %r12
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %rbx
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movl %r12d, 0(%rdi)
	movl %ebx, 8(%rdi)
	movq $0, %rsi
	callq _data__TensorData__empty__bool
	movq %rax, %rdi
	movq %rdi, -24(%rbp)
	movq -8(%rbp), %rdi
	movslq 12(%rdi), %r13
	movslq 8(%r15), %r12
	movq $1, %rbx
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rdi
	movq %rdi, -16(%rbp)
	movq -16(%rbp), %rdi
	movl %r13d, 0(%rdi)
	movq -16(%rbp), %rdi
	movl %r12d, 8(%rdi)
	movq -16(%rbp), %rdi
	movq %rbx, 16(%rdi)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $24, %rdi
	movq %rdi, 0(%r14)
	movq $1, %rdi
	movq %rdi, 8(%r14)
	movq %rbx, 16(%r14)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $24, %rdi
	movq %rdi, 0(%r13)
	movq $1, %rdi
	movq %rdi, 8(%r13)
	movq %rbx, 16(%r13)
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $0, %rdi
	movq %rdi, 0(%rbx)
	movq $1, %rdi
	movq %rdi, 8(%rbx)
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq $24, %rdi
	movq %rdi, 0(%r12)
	movq $1, %rdi
	movq %rdi, 8(%r12)
	movq %rbx, 16(%r12)
	movq $72, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq -24(%rbp), %rdi
	movq %rdi, 0(%rbx)
	movq $24, %rdi
	movq %rdi, 8(%rbx)
	movq %r14, 16(%rbx)
	movq %r15, 24(%rbx)
	movq $24, %rdi
	movq %rdi, 32(%rbx)
	movq %r13, 40(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 48(%rbx)
	movq $24, %rdi
	movq %rdi, 56(%rbx)
	movq %r12, 64(%rbx)
	movq $184, %rdi
	callq arena_malloc
	movq %rax, %rcx
	movq $95, %rdi
	movb %dil, 0(%rcx)
	movq $107, %rdi
	movb %dil, 8(%rcx)
	movq $101, %rdi
	movb %dil, 16(%rcx)
	movq $114, %rdi
	movb %dil, 24(%rcx)
	movq $110, %rdi
	movb %dil, 32(%rcx)
	movq $101, %rdi
	movb %dil, 40(%rcx)
	movq $108, %rdi
	movb %dil, 48(%rcx)
	movq $115, %rdi
	movb %dil, 56(%rcx)
	movq $95, %rdi
	movb %dil, 64(%rcx)
	movq $95, %rdi
	movb %dil, 72(%rcx)
	movq $109, %rdi
	movb %dil, 80(%rcx)
	movq $97, %rdi
	movb %dil, 88(%rcx)
	movq $116, %rdi
	movb %dil, 96(%rcx)
	movq $109, %rdi
	movb %dil, 104(%rcx)
	movq $117, %rdi
	movb %dil, 112(%rcx)
	movq $108, %rdi
	movb %dil, 120(%rcx)
	movq $95, %rdi
	movb %dil, 128(%rcx)
	movq $95, %rdi
	movb %dil, 136(%rcx)
	movq $98, %rdi
	movb %dil, 144(%rcx)
	movq $111, %rdi
	movb %dil, 152(%rcx)
	movq $111, %rdi
	movb %dil, 160(%rcx)
	movq $108, %rdi
	movb %dil, 168(%rcx)
	movq $0, %rdi
	movb %dil, 176(%rcx)
	movq %rbx, %rdi
	movq $3, %rsi
	movq -16(%rbp), %rdx
	movq $0, %r8
	callq gpu_enqueue
	movq -24(%rbp), %rdi
	movq %rdi, %rax
	jmp _data__TensorData____matmul____bool_epilogue
_data__TensorData____matmul____bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $32, %rsp
	popq %rbp
	retq
# origin: runtime
_uop__Uop____sub____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_uop__Uop____sub____f32_L0:
	movq %rdi, %r13
	movq %rsi, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $2, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rdi
	movq %r13, (%rbx,%rdi)
	movq $16, %rdi
	movq %r12, (%rbx,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq %r14, %rdi
	movq %rbx, %rsi
	callq _list__list____init____class_2
	movq 24(%r13), %r12
	movq $44, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r14, %rsi
	movq $3, %rdx
	movq %r12, %rcx
	movq $0, %r8
	callq _uop__Uop____init____f32
	movq %rbx, %rax
	jmp _uop__Uop____sub____f32_epilogue
_uop__Uop____sub____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_uop__Uop____add____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_uop__Uop____add____f32_L0:
	movq %rdi, %r13
	movq %rsi, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $2, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rdi
	movq %r13, (%rbx,%rdi)
	movq $16, %rdi
	movq %r12, (%rbx,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq %r14, %rdi
	movq %rbx, %rsi
	callq _list__list____init____class_2
	movq 24(%r13), %r12
	movq $44, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r14, %rsi
	movq $2, %rdx
	movq %r12, %rcx
	movq $0, %r8
	callq _uop__Uop____init____f32
	movq %rbx, %rax
	jmp _uop__Uop____add____f32_epilogue
_uop__Uop____add____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_uop__Uop____gt____f32:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_uop__Uop____gt____f32_L0:
	movq %rdi, %r13
	movq %rsi, %r12
	movq $24, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq $2, %rdi
	movq %rdi, 0(%rbx)
	movq $8, %rdi
	movq %r13, (%rbx,%rdi)
	movq $16, %rdi
	movq %r12, (%rbx,%rdi)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq %r14, %rdi
	movq %rbx, %rsi
	callq _list__list____init____class_2
	movq 24(%r13), %r12
	movq $44, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %rbx, %rdi
	movq %r14, %rsi
	movq $19, %rdx
	movq %r12, %rcx
	movq $0, %r8
	callq _uop__Uop____init____bool
	movq %rbx, %rax
	jmp _uop__Uop____gt____f32_epilogue
_uop__Uop____gt____f32_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_tensor__Tensor___init__bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_tensor__Tensor___init__bool_L0:
	movq %rdi, %r12
	movq $16, %rdi
	callq arena_malloc
	movq %rax, %rbx
	movq %r12, 0(%rbx)
	movq 36(%r12), %rdi
	movq %rbx, %rsi
	callq _list__list__append__class_3_bool
	movq $0, %rdi
	movq %rdi, 8(%rbx)
	movq %rbx, %rax
	jmp _tensor__Tensor___init__bool_epilogue
_tensor__Tensor___init__bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_uop__Uop____init____bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_uop__Uop____init____bool_L0:
	movq %rdi, %rbx
	movq %rdx, %r13
	movq %rcx, %rdi
	movq %rdi, -8(%rbp)
	movq %r8, %r12
	movq %rsi, 0(%rbx)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r14
	movq $0, %rdi
	movq %rdi, 0(%r14)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r15
	movq %r15, %rdi
	movq %r14, %rsi
	callq _list__list____init____class_4_bool
	movq %r15, 8(%rbx)
	movq %r13, 16(%rbx)
	movq -8(%rbp), %rdi
	movq %rdi, 24(%rbx)
	movl %r12d, 32(%rbx)
	movq $8, %rdi
	callq arena_malloc
	movq %rax, %r13
	movq $0, %rdi
	movq %rdi, 0(%r13)
	movq $12, %rdi
	callq arena_malloc
	movq %rax, %r12
	movq %r12, %rdi
	movq %r13, %rsi
	callq _list__list____init____class_3_bool
	movq %r12, 36(%rbx)
	jmp _uop__Uop____init____bool_epilogue
_uop__Uop____init____bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	addq $16, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list__append__class_3_bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list__append__class_3_bool_L0:
	movq %rdi, %r12
	movq %rsi, %rbx
	movslq 8(%r12), %rsi
	movq 0(%r12), %rdi
	movslq 0(%rdi), %rdi
	cmpq %rdi, %rsi
	sete %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _list__list__append__class_3_bool_L1
	jmp _list__list__append__class_3_bool_L2
_list__list__append__class_3_bool_L1:
	movq %r12, %rdi
	callq _list__list___grow__class_3_bool
	jmp _list__list__append__class_3_bool_L3
_list__list__append__class_3_bool_L2:
	jmp _list__list__append__class_3_bool_L3
_list__list__append__class_3_bool_L3:
	movslq 8(%r12), %rsi
	movq 0(%r12), %rdx
	movq $8, %rdi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %rbx, (%rdx,%rdi)
	movslq 8(%r12), %rsi
	movq $1, %rdi
	addq %rsi, %rdi
	movl %edi, 8(%r12)
	jmp _list__list__append__class_3_bool_epilogue
_list__list__append__class_3_bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list____init____class_4_bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list____init____class_4_bool_L0:
	movq %rdi, %rdx
	movq %rsi, %rdi
	movq %rdi, 0(%rdx)
	movslq 0(%rdi), %rdi
	movl %edi, 8(%rdx)
	jmp _list__list____init____class_4_bool_epilogue
_list__list____init____class_4_bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list____init____class_3_bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list____init____class_3_bool_L0:
	movq %rdi, %rdx
	movq %rsi, %rdi
	movq %rdi, 0(%rdx)
	movslq 0(%rdi), %rdi
	movl %edi, 8(%rdx)
	jmp _list__list____init____class_3_bool_epilogue
_list__list____init____class_3_bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq
# origin: runtime
_list__list___grow__class_3_bool:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
_list__list___grow__class_3_bool_L0:
	movq %rdi, %rbx
	movq 0(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $8, %rdi
	cmpq %rdi, %rsi
	setl %r11b
	movzbq %r11b, %rdx
	movq 0(%rbx), %rdi
	movslq 0(%rdi), %rsi
	movq $2, %rdi
	imulq %rsi, %rdi
	cmpq $0, %rdx
movq $8, %r11
	movq %rdi, %r12
	cmovne %r11, %r12
	movq $8, %rdi
	movq %r12, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	callq arena_malloc
	movq %rax, %r8
	movq %r12, 0(%r8)
	movslq 8(%rbx), %r9
	movq $0, %rcx
	movq $0, %rdx
	jmp _list__list___grow__class_3_bool_L1
_list__list___grow__class_3_bool_L1:
	cmpq %r9, %rdx
	setl %r11b
	movzbq %r11b, %rdi
	cmpq $0, %rdi
	jne _list__list___grow__class_3_bool_L2
	jmp _list__list___grow__class_3_bool_L3
_list__list___grow__class_3_bool_L2:
	movq %rcx, %r10
	addq %rdx, %r10
	movq 0(%rbx), %rax
	movq $8, %rdi
	movq %r10, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq (%rdi,%rax), %rax
	movq $8, %rdi
	movq %r10, %rsi
	imulq %rdi, %rsi
	movq $8, %rdi
	addq %rsi, %rdi
	movq %rax, (%r8,%rdi)
	movq $1, %rdi
	addq %rdi, %rdx
	jmp _list__list___grow__class_3_bool_L1
_list__list___grow__class_3_bool_L3:
	movq %r8, 0(%rbx)
	jmp _list__list___grow__class_3_bool_epilogue
_list__list___grow__class_3_bool_epilogue:
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	addq $8, %rsp
	popq %rbp
	retq

.text
fmt:
	.asciz "%ld\n"
