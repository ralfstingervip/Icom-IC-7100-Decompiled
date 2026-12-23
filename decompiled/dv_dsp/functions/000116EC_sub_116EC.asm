; ============================================================================
; Function: sub_116EC
; Address:  0x000116EC - 0x00011713 (size=39 bytes, chunks=1)
; Callers (7):
;   <- 0x00011752 (sub_11713) [Code_Near_Call]
;   <- 0x000118D8 (sub_11808) [Code_Near_Call]
;   <- 0x000119DE (sub_119B9) [Code_Near_Call]
;   <- 0x000119F9 (sub_119B9) [Code_Near_Call]
;   <- 0x00011A07 (sub_119B9) [Code_Near_Call]
;   <- 0x00011A37 (sub_11A12) [Code_Near_Call]
;   <- 0x00011DA9 (sub_11D2F) [Code_Near_Call]
; Callees (1):
;   -> 0x000116BE (sub_116BE) [Code_Near_Call]
; ============================================================================

sub_116EC:
  ; XREF IN: 0x00011752(Code_Near_Call), 0x000118D8(Code_Near_Call), 0x000119DE(Code_Near_Call), 0x000119F9(Code_Near_Call), 0x00011A07(Code_Near_Call), 0x00011A37(Code_Near_Call), 0x00011DA9(Code_Near_Call)
  000116EC  4EFF              aadd    #-1, SP
  000116EE  EC019E            amar    *AR0, XAR1
  000116F1  142694            aadd    #26h, AR1
  000116F4  08FFC7            call    sub_116BE  ; XREF OUT: 0x000116BE:sub_116BE
  000116F7  3644              not     T0
  000116F9  A00D0028          mov     *AR0(#28h), AC0
  000116FD  100708            sftl    AC0, #8
  00011700  D60D900027        add     *AR0(#27h), AC0, AR1
  00011705  129C44            cmpu    AR1 != T0, TC1
  00011708  21                || nop
  00011709  3C04              mov     #0, T0
  0001170B  3C14              mov     #1, T0
  0001170D  9EE4              xccpart TC1
  0001170F  4E01              aadd    #1, SP
  00011711  4804              ret
