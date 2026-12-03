; Main.asm - generic environment check and blank project framework.
; Replace only the sample declarations/computation/report for your assignment.
INCLUDE Irvine32.inc
INCLUDE COAOutput.inc

.data
    ;titleText BYTE "COA MASM x86 starter",0
    ;statusLabel BYTE "Status: ",0
    ;statusText BYTE "Environment ready",0
    ;resultLabel BYTE "Check value: ",0
    ;checkValue DWORD ?
    ; TODO: declare assigned inputs, constants and result variables.

    lookuptable WORD 10,20,30,40,100,200,300,65535

    encoded_indices BYTE 7,0,3,7,1,2


    decoded_values WORD 6 DUP(?)

    byteoffsets DWORD 6 DUP(?)
    totalvalues DWORD 0

    titletext      BYTE "LOOKUP TABLE DATA RECONSTRUCTION ENGINE", 0
    offsets_label   BYTE "Relative byte offsets: ", 0
    decoded_label   BYTE "Decoded values: ", 0
    total_label     BYTE "Total value: ", 0


.code
main PROC
    ; Stage 1: initialize registers, counters, and pointers as needed.
    
    mov ecx,LENGTHOF encoded_indices

    mov esi,0
    mov edi,0
    mov ebx,0
    mov edx,0
    
    ; Stage 2: implement your assigned computation here.

    ;mov eax,7 ;add eax,5

    loop1:
    movzx eax,encoded_indices[esi]

    add eax,eax
    mov byteoffsets[ebx],eax
    mov ax,lookuptable[eax]
    mov decoded_values[edi],ax
    movzx eax,ax
    add edx,eax

    inc esi
    add edi,2
    add ebx,4
    loop loop1



    ; Stage 3: store all required results.
    ;mov checkValue,eax

    mov totalvalues,edx

;resultsReady:
;    nop                         ; breakpoint: checkValue = 12

    ; Stage 4: display named computed results.
    mov edx,OFFSET titleText
    call WriteString
    call Crlf
    ;COA_PrintText statusLabel,statusText
    ;COA_PrintArray resultLabel,checkValue,1,TYPE checkValue,0,0
    
    COA_PrintArray offsets_label,byteoffsets,LENGTHOF byteoffsets,TYPE byteoffsets,0,0
    COA_PrintArray decoded_label,decoded_values,LENGTHOF decoded_values,TYPE decoded_values,0,0
    COA_PrintArray total_label,totalvalues,1,TYPE totalvalues,0,0
    
    exit
main ENDP
END main
