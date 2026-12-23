; ============================================================================
; Function: sub_ED8F
; Address:  0x0000ED8F - 0x0000EDB2 (size=35 bytes, chunks=1)
; Callers (4):
;   <- 0x0000EDB6 (sub_EDB2) [Code_Near_Call]
;   <- 0x0000EDBB (sub_EDB2) [Code_Near_Call]
;   <- 0x0000EDDE (sub_EDB2) [Code_Near_Call]
;   <- 0x0000EDE7 (sub_EDB2) [Code_Near_Call]
; ============================================================================

sub_ED8F:
  ; XREF IN: 0x0000EDB6(Code_Near_Call), 0x0000EDBB(Code_Near_Call), 0x0000EDDE(Code_Near_Call), 0x0000EDE7(Code_Near_Call)
  0000ED8F  A931002802        mov     *(#word_5004), AR1  ; XREF OUT: 0x00005004:word_5004
  0000ED94  7A00000A          mov     #0 << #16, AC0
  0000ED98  7DFFFF19          and     #0FFFFh, AR1, AC1
  0000ED9C  7E2A0400          or      #2A04h, AC0, AC0
  0000EDA0  2410              add     AC1, AC0
  0000EDA2  900B              mov     AC0, XAR3
  0000EDA4  4019              add     #1, AR1
  0000EDA6  18FF99            and     #0FFh, AR1, AR1
  0000EDA9  C461              mov     T0, *AR3
  0000EDAB  C931002802        mov     AR1, *(#word_5004)  ; XREF OUT: 0x00005004:word_5004
  0000EDB0  4804              ret
