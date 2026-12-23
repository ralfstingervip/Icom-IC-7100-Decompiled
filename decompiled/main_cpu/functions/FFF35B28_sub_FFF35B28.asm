; ============================================================================
; Function: sub_FFF35B28
; Address:  0xFFF35B28 - 0xFFF35B54 (size=44 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1BB82 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1C7F6 (sub_FFF1C774) [Code_Near_Call]
;   <- 0xFFF3CB41 (sub_FFF3CB41) [Code_Near_Jump]
; ============================================================================

sub_FFF35B28:
  ; XREF IN: 0xFFF1BB82(Code_Near_Call), 0xFFF1C7F6(Code_Near_Call), 0xFFF3CB41(Code_Near_Jump)
  FFF35B28  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF35B2E  B6B4              movu.b  1Ah[r3], r4
  FFF35B30  6655              mov.l   #5, r5
  FFF35B32  6104              cmp     #0, r4
  FFF35B34  13                beq.s   loc_FFF35B37  ; XREF OUT: 0xFFF35B37:loc_FFF35B37
  FFF35B35  66A5              mov.l   #0Ah, r5
loc_FFF35B37:
  ; XREF IN: 0xFFF35B34(Code_Near_Jump)
  FFF35B37  FB42C8B10000      mov.l   #byte_B1C8, r4  ; XREF OUT: 0x0000B1C8:byte_B1C8
  FFF35B3D  FB3214BC0000      mov.l   #byte_BC14, r3  ; XREF OUT: 0x0000BC14:byte_BC14
  FFF35B43  C345              mov.b   r5, [r4]
  FFF35B45  5834              movu.b  [r3], r4
  FFF35B47  FC1754            min     r5, r4
  FFF35B4A  C334              mov.b   r4, [r3]
  FFF35B4C  B03C              movu.b  1[r3], r4
  FFF35B4E  FC1754            min     r5, r4
  FFF35B51  803C              mov.b   r4, 1[r3]
  FFF35B53  02                rts
