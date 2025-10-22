 .data
 .org 0x200
vectorA: .word32 0,1,2,3,4,5,6,7 ; char vectorA[] = {0,1,2, ……}
vectorB: .word32 1,1,1,1,1,1,1,1 ; char vectorB[] = {1,1,1,...}
vectorSum: .space 8 ; char vectorSum[] = {}
 .code
 .org 0x0
MAIN: daddi r1,r0,32 ; i = 32
DOWHILE: daddi r1,r1,-4 ; { i = i - 4
 lw r2,vectorA(r1) ; r2 = vectorA[i]
 lw r3,vectorB(r1) ; r3 = vectorB [i]
 dadd r4,r2,r3 ; r4 = vectorA[i] +
	       ; vectorB[i]
 sb r4,vectorSum(r1) ; vectorSum [i] = r4
 bnez r1,DOWHILE ; } do while (i > 0)
 halt