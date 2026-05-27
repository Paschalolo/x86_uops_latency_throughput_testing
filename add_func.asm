; Name : Paschal insturction latency testing 

SECTION .text 
	global measure_add_throughput
	global measure_add_latency


;  =========================
; void measure_add_latency(size_t count) count in rdi 
measure_add_latency: 
	xor rax , rax 
.loop : 
	add rax , 1 
	add rax , 1 
	add rax , 1 
	add rax , 1


	add rax , 1 
	add rax , 1 
	add rax , 1 
	add rax , 1 

	add rax , 1 
	add rax , 1 
	add rax , 1 
	add rax , 1 

	
	add rax , 1 
	add rax , 1 
	add rax , 1 
	add rax , 1

	dec rdi 
	jnz .loop 
	ret 
; measure_add_throughput(size_t count)
measure_add_throughput: 
	xor rax, rax 
	xor rbx , rbx 
	xor rdx , rdx 
	xor rbp , rbp 

.loop : 
	add rax , 1 
	add rbx , 1 
	add rdx , 1 
	add rbp , 1


	add rax , 1 
	add rbx , 1 
	add rdx , 1 
	add rbp , 1


	add rax , 1 
	add rbx , 1 
	add rdx , 1 
	add rbp , 1


	add rax , 1 
	add rbx , 1 
	add rdx , 1 
	add rbp , 1


	dec rdi 
	jnz .loop 
	ret
