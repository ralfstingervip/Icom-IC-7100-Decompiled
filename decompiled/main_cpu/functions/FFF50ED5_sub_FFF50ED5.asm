; ============================================================================
; Function: sub_FFF50ED5
; Address:  0xFFF50ED5 - 0xFFF50F09 (size=52 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3483E (sub_FFF34832) [Code_Near_Call]
;   <- 0xFFF34858 (sub_FFF3484C) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF59139 (sub_FFF59139) [Code_Near_Call]
;   -> 0xFFF51CB3 (sub_FFF51CB3) [Code_Near_Call]
;   -> 0xFFF50B97 (sub_FFF50B97) [Code_Near_Jump]
; ============================================================================

sub_FFF50ED5:
  ; XREF IN: 0xFFF3483E(Code_Near_Call), 0xFFF34858(Code_Near_Call)
  FFF50ED5  FB32C40C0000      mov.l   #byte_CC4, r3  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF50EDB  B83D              movu.w  2[r3], r5
  FFF50EDD  B8B4              movu.w  4[r3], r4
  FFF50EDF  06E1053503        min     6[r3].uw, r5
  FFF50EE4  903D              mov.w   r5, 2[r3]
  FFF50EE6  FF2254            add     r5, r4, r2
  FFF50EE9  B93D              movu.w  0Ah[r3], r5
  FFF50EEB  5F22              movu.w  r2, r2
  FFF50EED  4B45              add     r4, r5
  FFF50EEF  5F51              movu.w  r5, r1
  FFF50EF1  05488200          bsr.a   sub_FFF59139  ; XREF OUT: 0xFFF59139:sub_FFF59139
  FFF50EF5  FB32C40C0000      mov.l   #byte_CC4, r3  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF50EFB  06C13102          sub     4[r3].uw, r1
  FFF50EFF  9039              mov.w   r1, 2[r3]
  FFF50F01  6601              mov.l   #0, r1
  FFF50F03  39B00D            bsr.w   sub_FFF51CB3  ; XREF OUT: 0xFFF51CB3:sub_FFF51CB3
  FFF50F06  3891FC            bra.w   sub_FFF50B97  ; XREF OUT: 0xFFF50B97:sub_FFF50B97
