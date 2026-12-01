#include <stdio.h>
#include <stdlib.h>	
#include <time.h> //For srand.

double dot_product(double elements, double a[], double b[]){
	double temp;
	for(int i=0; i!=elements ;i++){
	temp+=a[i]*b[i];
	}
	return temp;
}

int main(){
	double elements=0;
	char choice;
	double dot_c=0;
	elements=2<<20;
	double *a=malloc(elements * sizeof(double));
	double *b=malloc(elements * sizeof(double));
	
	//Put value in here
	a[0]=5; a[1]=2; a[2]=4;
	b[0]=4; b[1]=1; b[2]=7;
	
	printf("Done Loading randoms, put C to call C and A to call Assembly calling\n");
	scanf("%c", &choice);
	
	if(choice=='C'){
		dot_c=dot_product(elements, a,b);
	}
	else{
		//dot_c=
	}
	
	printf("Dot Product: %.2lf", dot_c);
	return 0;
}
