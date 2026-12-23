; ============================================================================
; Function: sub_FFF2AFBF
; Address:  0xFFF2AFBF - 0xFFF2AFDF (size=32 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2AEBF (sub_FFF2AE7B) [Code_Near_Call]
;   <- 0xFFF2AFEE (sub_FFF2AFDF) [Code_Near_Jump]
;   <- 0xFFF2B240 (sub_FFF2B1FC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Jump]
; ============================================================================

sub_FFF2AFBF:
  ; XREF IN: 0xFFF2AEBF(Code_Near_Call), 0xFFF2AFEE(Code_Near_Jump), 0xFFF2B240(Code_Near_Call)
  FFF2AFBF  EF14              mov.l   r1, r4
  FFF2AFC1  5B21              movu.b  r2, r1
  FFF2AFC3  755164            cmp     #64h, r1 ; 'd'
  FFF2AFC6  2904              blt.b   loc_FFF2AFCA  ; XREF OUT: 0xFFF2AFCA:loc_FFF2AFCA
  FFF2AFC8  6604              mov.l   #0, r4
loc_FFF2AFCA:
  ; XREF IN: 0xFFF2AFC6(Code_Near_Jump)
  FFF2AFCA  5B45              movu.b  r4, r5
  FFF2AFCC  7112FF            add     #-1, r1, r2
  FFF2AFCF  63E5              mul     #0Eh, r5
  FFF2AFD1  FB1282B90000      mov.l   #byte_B982, r1  ; XREF OUT: 0x0000B982:byte_B982
  FFF2AFD7  5B33              movu.b  r3, r3
  FFF2AFD9  4B51              add     r5, r1
  FFF2AFDB  04C5FAFE          bra.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
