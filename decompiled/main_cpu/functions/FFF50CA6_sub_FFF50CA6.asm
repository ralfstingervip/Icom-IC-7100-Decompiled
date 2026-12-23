; ============================================================================
; Function: sub_FFF50CA6
; Address:  0xFFF50CA6 - 0xFFF50CD1 (size=43 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF50A96 (sub_FFF50A7E) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5901C (sub_FFF5901C) [Code_Near_Call]
;   -> 0xFFF50B97 (sub_FFF50B97) [Code_Near_Call]
; ============================================================================

sub_FFF50CA6:
  ; XREF IN: 0xFFF50A96(Code_Near_Call)
  FFF50CA6  FB32C40C0000      mov.l   #byte_CC4, r3  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF50CAC  B8B5              movu.w  4[r3], r5
  FFF50CAE  FB12700D0000      mov.l   #byte_D70, r1  ; XREF OUT: 0x00000D70:byte_D70
  FFF50CB4  06C93501          add     2[r3].uw, r5
  FFF50CB8  6215              add     #1, r5
  FFF50CBA  6613              mov.l   #1, r3
  FFF50CBC  5F52              movu.w  r5, r2
  FFF50CBE  055E8300          bsr.a   sub_FFF5901C  ; XREF OUT: 0xFFF5901C:sub_FFF5901C
  FFF50CC2  FB52C40C0000      mov.l   #byte_CC4, r5  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF50CC8  F157ED            bset    #7, 0EDh[r5].b
  FFF50CCB  39CCFE            bsr.w   sub_FFF50B97  ; XREF OUT: 0xFFF50B97:sub_FFF50B97
  FFF50CCE  6631              mov.l   #3, r1
  FFF50CD0  02                rts
