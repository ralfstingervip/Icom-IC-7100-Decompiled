; ============================================================================
; Function: sub_11E9A
; Address:  0x00011E9A - 0x00011ED0 (size=54 bytes, chunks=1)
; Callers (2):
;   <- 0x00011F02 (sub_11ED0) [Code_Near_Call]
;   <- 0x000137AC (sub_133B3) [Code_Near_Call]
; Callees (1):
;   -> 0x000116BE (sub_116BE) [Code_Near_Call]
; ============================================================================

sub_11E9A:
  ; XREF IN: 0x00011F02(Code_Near_Call), 0x000137AC(Code_Near_Call)
  00011E9A  50D5              pshboth XAR5
  00011E9C  20                nop
  00011E9D  20                nop
  00011E9E  20                nop
  00011E9F  EC31DE004572      amar    *(#word_8AE4), XAR5  ; XREF OUT: 0x00008AE4:word_8AE4
  00011EA5  ECA1BE            amar    *AR5, XAR3
  00011EA8  4D26              || rpt #26h
  00011EAA  800594            mov     *AR0+, *AR3+
  00011EAD  ECA19E            amar    *AR5, XAR1
  00011EB0  ECA18E            amar    *AR5, XAR0
  00011EB3  142694            aadd    #26h, AR1
  00011EB6  08F805            call    sub_116BE  ; XREF OUT: 0x000116BE:sub_116BE
  00011EB9  2240              mov     T0, AC0
  00011EBB  3600              not     AC0
  00011EBD  18FF10            and     #0FFh, AC0, AC1
  00011EC0  C1AD0027          mov     AC1, *AR5(#27h)
  00011EC4  76FF0090          bfxtr   #0FF00h, AC0, AR1
  00011EC8  C9AD0028          mov     AR1, *AR5(#28h)
  00011ECC  50D4              popboth XAR5
  00011ECE  4804              ret
