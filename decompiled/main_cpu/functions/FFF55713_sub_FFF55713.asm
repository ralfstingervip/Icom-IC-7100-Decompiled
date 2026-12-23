; ============================================================================
; Function: sub_FFF55713
; Address:  0xFFF55713 - 0xFFF5572C (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF55730 (sub_FFF5572C) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF55051 (sub_FFF55051) [Code_Near_Call]
;   -> 0xFFF3C300 (sub_FFF3C300) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF55713:
  ; XREF IN: 0xFFF55730(Code_Near_Call)
  FFF55713  FB421AF20000      mov.l   #byte_F21A, r4  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55719  5845              movu.b  [r4], r5
  FFF5571B  6155              cmp     #5, r5
  FFF5571D  1C                bne.s   loc_FFF55721  ; XREF OUT: 0xFFF55721:loc_FFF55721
  FFF5571E  3933F9            bsr.w   sub_FFF55051  ; XREF OUT: 0xFFF55051:sub_FFF55051
loc_FFF55721:
  ; XREF IN: 0xFFF5571D(Code_Near_Jump)
  FFF55721  75417D            mov.l   #7Dh, r1 ; '}'
  FFF55724  05DC6BFE          bsr.a   sub_FFF3C300  ; XREF OUT: 0xFFF3C300:sub_FFF3C300
  FFF55728  044768FE          bra.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
