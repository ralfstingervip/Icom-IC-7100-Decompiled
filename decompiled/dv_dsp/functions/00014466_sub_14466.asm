; ============================================================================
; Function: sub_14466
; Address:  0x00014466 - 0x000144B0 (size=74 bytes, chunks=1)
; Callers (1):
;   <- 0x00012534 (sub_12517) [Code_Near_Call]
; Callees (4):
;   -> 0x00015CEB (sub_15CEB) [Code_Near_Call]
;   -> 0x000140A4 (sub_140A4) [Code_Near_Call]
;   -> 0x00016D0D (sub_16D0D) [Code_Near_Call]
;   -> 0x00016D94 (sub_16D94) [Code_Near_Call]
; ============================================================================

sub_14466:
  ; XREF IN: 0x00012534(Code_Near_Call)
  00014466  50D5              pshboth XAR5
  00014468  6C015CEB          call    sub_15CEB  ; XREF OUT: 0x00015CEB:sub_15CEB
  0001446C  E63100002DF8      mov     #0, *(#word_5BF0)  ; XREF OUT: 0x00005BF0:word_5BF0
  00014472  3C29              mov     #2, AR1
  00014474  124094            cmpu    T0 == AR1, TC1
  00014477  21                || nop
  00014478  64E4              bcc     loc_14483, TC1  ; XREF OUT: 0x00014483:loc_14483
  0001447A  3C19              mov     #1, AR1
  0001447C  124C94            cmpu    T0 != AR1, TC1
  0001447F  21                || nop
  00014480  046429            bcc     loc_144AC, TC1  ; XREF OUT: 0x000144AC:loc_144AC
loc_14483:
  ; XREF IN: 0x00014478(Code_Near_Jump)
  00014483  08FC1E            call    sub_140A4  ; XREF OUT: 0x000140A4:sub_140A4
  00014486  EC31DE001924      amar    *(#word_3248), XAR5  ; XREF OUT: 0x00003248:word_3248
  0001448C  ECA18E            amar    *AR5, XAR0
  0001448F  3D14              || mov #1, T0
  00014491  B40F0BF6          amar    *+AR0(#0BF6h)
  00014495  6C016D0D          call    sub_16D0D  ; XREF OUT: 0x00016D0D:sub_16D0D
  00014499  ECA18E            amar    *AR5, XAR0
  0001449C  3D14              || mov #1, T0
  0001449E  B40F0BEC          amar    *+AR0(#0BECh)
  000144A2  6C016D94          call    sub_16D94  ; XREF OUT: 0x00016D94:sub_16D94
  000144A6  E63101002DF8      mov     #1, *(#word_5BF0)  ; XREF OUT: 0x00005BF0:word_5BF0
loc_144AC:
  ; XREF IN: 0x00014480(Code_Near_Jump)
  000144AC  50D4              popboth XAR5
  000144AE  4804              ret
