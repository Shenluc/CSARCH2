#define __USE_MINGW_ANSI_STDIO 1 //My computer apparently doesn't allow ZU????? I mean comment it out, it if it interferes with yours.
#include <stdio.h>
#include <stdlib.h>	
#include <time.h> //For srand.

double dot_product(size_t elements, double a[], double b[]){
	double temp=0;
	for(size_t i=0; i!=elements ;i++){
		
	temp+=a[i]*b[i];
	
	}
	return temp;
}

//Imagine size_t as some huge ass integer
void fill(size_t elements, double a[], double b[]){
	//Specs said double precision float for Dot Product AND Vectors.
	double reduce_max=1600.00; //RAND_MAX shuold be below 30 to make the multiplication not too large. Change it if you want.
	for(size_t i=0; i!=elements ;i++){
		
	a[i]=rand() / reduce_max;
	b[i]=rand() / reduce_max; 
	
	}
}

int main(){
	srand(time(0)); //Seed random
	size_t elements=0; //Big huge unsigned integer.
	char choice;
	double dot=0;
	double Dot_time=0;
	double Fill_time=0;
	//2^20, 2^24, 2^29 respectfully.
	//Change to 2<<19, 2<<23, 2<<28 during Video Demo respectively. 
	elements=2<<28; 
	double *a=malloc(elements * sizeof(double));
	double *b=malloc(elements * sizeof(double));
	
	time_t start, end; 
	
	//Put value in here
	start=time(NULL);
	fill(elements, a, b);
	end=time(NULL);
	Fill_time=difftime(end,start);
	
	//This is to pause the thing to separate the timing.
	printf("Done Loading randoms, put C to call C and A to call Assembly calling\n");
	scanf("%c", &choice);
	
	if(choice=='C'){
		start=time(NULL);
		dot=dot_product(elements, a,b);
		end=time(NULL);
		Dot_time=difftime(end,start);
	}
	else{
		//dot_asm=...
	}
	
	printf("\nTime to Fill: %.2lf\n", Fill_time);
	printf("Elements Filled: %zu\n", elements);
	printf("\nTime to Dot Product: %.2lf\n", Dot_time);
	printf("Dot Product: %.2lf", dot);
	return 0;
}
