; Main.asm - generic environment check and blank project framework.
; Replace only the sample declarations/computation/report for your assignment.
INCLUDE Irvine32.inc
INCLUDE COAOutput.inc

.data
    titleText BYTE "COA MASM x86 starter",0
    statusLabel BYTE "Status: ",0
    statusText BYTE "Environment ready",0
    resultLabel BYTE "Check value: ",0
    checkValue DWORD ?
    ; TODO: declare assigned inputs, constants and result variables.

.code
main PROC
    ; Stage 1: initialize registers, counters, and pointers as needed.
    ; Stage 2: implement your assigned computation here.
    mov eax,7
    add eax,5
    ; Stage 3: store all required results.
    mov checkValue,eax

resultsReady:
    nop                         ; breakpoint: checkValue = 12

    ; Stage 4: display named computed results.
    mov edx,OFFSET titleText
    call WriteString
    call Crlf
    COA_PrintText statusLabel,statusText
    COA_PrintArray resultLabel,checkValue,1,TYPE checkValue,0,0
    exit
main ENDP
END main
