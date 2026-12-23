; ============================================================================
; Function: sub_11A12
; Address:  0x00011A12 - 0x00011A4D (size=59 bytes, chunks=1)
; Callers (1):
;   <- 0x00011AE4 (sub_11A4D) [Code_Near_Call]
; Callees (1):
;   -> 0x000116EC (sub_116EC) [Code_Near_Call]
; ============================================================================

sub_11A12:
  ; XREF IN: 0x00011AE4(Code_Near_Call)
  00011A12  5066              psh     T2
  00011A14  50D5              pshboth XAR5
  00011A16  4EFF              aadd    #-1, SP
  00011A18  EC318E0045AE      amar    *(#word_8B5C), XAR0  ; XREF OUT: 0x00008B5C:word_8B5C
  00011A1E  2241              mov     T0, AC1
  00011A20  9080              mov     XAR0, AC0
  00011A22  7B005211          add     #52h, AC1
  00011A26  2410              add     AC1, AC0
  00011A28  900D              mov     AC0, XAR5
  00011A2A  145284            aadd    #52h, AR0
  00011A2D  76003058          mov     #30h, T1
  00011A31  76003A68          mov     #3Ah, T2
loc_11A35:
  ; XREF IN: 0x00011A42(Code_Near_Jump)
  00011A35  C5A1              mov     T1, *AR5
  00011A37  08FCB2            call    sub_116EC  ; XREF OUT: 0x000116EC:sub_116EC
  00011A3A  6484              bcc     loc_11A45, T0 == #0  ; XREF OUT: 0x00011A45:loc_11A45
  00011A3C  4015              add     #1, T1
  00011A3E  125460            cmp     T1 < T2, TC1
  00011A41  21                || nop
  00011A42  0464F0            bcc     loc_11A35, TC1  ; XREF OUT: 0x00011A35:loc_11A35
loc_11A45:
  ; XREF IN: 0x00011A3A(Code_Near_Jump)
  00011A45  4E01              aadd    #1, SP
  00011A47  50D4              popboth XAR5
  00011A49  5062              pop     T2
  00011A4B  4804              ret
