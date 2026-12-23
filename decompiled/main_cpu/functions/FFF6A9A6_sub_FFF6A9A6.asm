; ============================================================================
; Function: sub_FFF6A9A6
; Address:  0xFFF6A9A6 - 0xFFF6A9DF (size=57 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6A9EC (sub_FFF6A9DF) [Code_Near_Call]
;   <- 0xFFF6AA0D (sub_FFF6A9F6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF11025 (sub_FFF11025) [Code_Near_Call]
; ============================================================================

sub_FFF6A9A6:
  ; XREF IN: 0xFFF6A9EC(Code_Near_Call), 0xFFF6AA0D(Code_Near_Call)
  FFF6A9A6  FB42302C0000      mov.l   #byte_2C30, r4  ; XREF OUT: 0x00002C30:byte_2C30
  FFF6A9AC  F84500            mov.w   #0, [r4]
  FFF6A9AF  6615              mov.l   #1, r5
  FFF6A9B1  FB42C38A0000      mov.l   #byte_8AC3, r4  ; XREF OUT: 0x00008AC3:byte_8AC3
  FFF6A9B7  C345              mov.b   r5, [r4]
  FFF6A9B9  FB42C58A0000      mov.l   #byte_8AC5, r4  ; XREF OUT: 0x00008AC5:byte_8AC5
  FFF6A9BF  C345              mov.b   r5, [r4]
  FFF6A9C1  FB42C28A0000      mov.l   #byte_8AC2, r4  ; XREF OUT: 0x00008AC2:byte_8AC2
  FFF6A9C7  5845              movu.b  [r4], r5
  FFF6A9C9  FB2285A9F6FF      mov.l   #sub_FFF6A985, r2  ; XREF OUT: 0xFFF6A985:sub_FFF6A985
  FFF6A9CF  75411B            mov.l   #1Bh, r1
  FFF6A9D2  6105              cmp     #0, r5
  FFF6A9D4  14                beq.s   loc_FFF6A9D8  ; XREF OUT: 0xFFF6A9D8:loc_FFF6A9D8
  FFF6A9D5  75411C            mov.l   #1Ch, r1
loc_FFF6A9D8:
  ; XREF IN: 0xFFF6A9D4(Code_Near_Jump)
  FFF6A9D8  054D66FA          bsr.a   sub_FFF11025  ; XREF OUT: 0xFFF11025:sub_FFF11025
  FFF6A9DC  6611              mov.l   #1, r1
  FFF6A9DE  02                rts
