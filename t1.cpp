#include <cstddef>
#include <emmintrin.h>
#include <x86intrin.h> 
#include <cstdio> 

constexpr size_t count {100'000'000};
constexpr size_t inner_loop_iter {16};
extern "C" {
	void measure_add_throughput(size_t count);
	void measure_add_latency(size_t count);
};
int main(){
	unsigned int dummy{0};
	measure_add_latency(10000000);

	//===================== MEasure latency =======================
	_mm_lfence(); // lfence for serilization 
	unsigned long long start_cycles = __rdtscp(&dummy);
	_mm_lfence(); 

	measure_add_throughput(count);
	_mm_lfence(); // lfence for serilization 
	unsigned long long end_cycles = __rdtscp(&dummy);
	_mm_lfence();
	unsigned long long elapsed = end_cycles - start_cycles;
	double felapsed = static_cast<double>(elapsed); 
	printf("%lu iteratiosn , %llu cycles , %4.2f cycles/iteration\n", count ,elapsed , (felapsed / static_cast<double>(count* inner_loop_iter)) );
}
