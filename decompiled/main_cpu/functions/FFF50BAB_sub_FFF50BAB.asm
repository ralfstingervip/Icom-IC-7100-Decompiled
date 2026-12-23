; ============================================================================
; Function: sub_FFF50BAB
; Address:  0xFFF50BAB - 0xFFF50BD4 (size=41 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF50ABD (sub_FFF50AA5) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5901C (sub_FFF5901C) [Code_Near_Call]
;   -> 0xFFF50B97 (sub_FFF50B97) [Code_Near_Call]
; ============================================================================

sub_FFF50BAB:
  ; XREF IN: 0xFFF50ABD(Code_Near_Call)
  FFF50BAB  FB32C40C0000      mov.l   #byte_CC4, r3  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF50BB1  B8B5              movu.w  4[r3], r5
  FFF50BB3  FB12700D0000      mov.l   #byte_D70, r1  ; XREF OUT: 0x00000D70:byte_D70
  FFF50BB9  06C93501          add     2[r3].uw, r5
  FFF50BBD  6603              mov.l   #0, r3
  FFF50BBF  5F52              movu.w  r5, r2
  FFF50BC1  055B8400          bsr.a   sub_FFF5901C  ; XREF OUT: 0xFFF5901C:sub_FFF5901C
  FFF50BC5  FB52C40C0000      mov.l   #byte_CC4, r5  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF50BCB  F156ED            bset    #6, 0EDh[r5].b
  FFF50BCE  39C9FF            bsr.w   sub_FFF50B97  ; XREF OUT: 0xFFF50B97:sub_FFF50B97
  FFF50BD1  6631              mov.l   #3, r1
  FFF50BD3  02                rts
