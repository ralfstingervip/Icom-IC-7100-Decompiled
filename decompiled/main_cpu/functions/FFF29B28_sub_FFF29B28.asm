; ============================================================================
; Function: sub_FFF29B28
; Address:  0xFFF29B28 - 0xFFF29B50 (size=40 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF06B9C (sub_FFF06B8E) [Code_Near_Call]
;   <- 0xFFF0D096 (sub_FFF0D035) [Code_Near_Call]
;   <- 0xFFF0D8FD (sub_FFF0D8E7) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF29B69 (sub_FFF29B69) [Code_Near_Call]
; ============================================================================

sub_FFF29B28:
  ; XREF IN: 0xFFF06B9C(Code_Near_Call), 0xFFF0D096(Code_Near_Call), 0xFFF0D8FD(Code_Near_Call)
  FFF29B28  394100            bsr.w   sub_FFF29B69  ; XREF OUT: 0xFFF29B69:sub_FFF29B69
  FFF29B2B  6371              mul     #7, r1
  FFF29B2D  FB5213C2F9FF      mov.l   #(aCallCh+11h), r5; ""  ; XREF OUT: 0xFFF9C213
  FFF29B33  FEC153            movu.b  [r1, r5], r3
  FFF29B36  FB521AAF0000      mov.l   #byte_AF1A, r5  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF29B3C  F451              btst    #1, [r5].b
  FFF29B3E  FCDB42            scgeu.l r4
  FFF29B41  F55501            btst    #5, 1[r5].b
  FFF29B44  FCDB52            scgeu.l r5
  FFF29B47  FC3354            tst     r5, r4
  FFF29B4A  1B                bne.s   loc_FFF29B4D  ; XREF OUT: 0xFFF29B4D:loc_FFF29B4D
  FFF29B4B  6603              mov.l   #0, r3
loc_FFF29B4D:
  ; XREF IN: 0xFFF29B4A(Code_Near_Jump)
  FFF29B4D  EF31              mov.l   r3, r1
  FFF29B4F  02                rts
