; ============================================================================
; Function: sub_FFF341A0
; Address:  0xFFF341A0 - 0xFFF341BC (size=28 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2BE08 (sub_FFF2BE08) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF341A0:
  ; XREF IN: 0xFFF7FB04(Data_Offset)
  FFF341A0  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF341A6  5C45              movu.w  [r4], r5
  FFF341A8  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF341AE  C745F7            mov.b   r5, 0F7h[r4]
  FFF341B1  7541A7            mov.l   #-59h, r1
  FFF341B4  05547CFF          bsr.a   sub_FFF2BE08  ; XREF OUT: 0xFFF2BE08:sub_FFF2BE08
  FFF341B8  04B77D00          bra.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
