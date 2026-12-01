#include <stdio.h>
#include <stdlib.h>	
#define elements 3 

double dot_product(double a[], double b[]){
	double temp;
	for(int i=0; i!=elements ;i++){
	temp+=a[i]*b[i];
	}
	return temp;
}

int main(){
	double a[]=malloc(elements * sizeof(double));
	double b[]=malloc(elements * sizeof(double));
	
	double dot_c=dot_product(a,b);
	//double dot_asm=
	
	printf("Dot Product: %.2lf", dot);
	return 0;
}