; ============================================================================
; Function: sub_FFF222C8
; Address:  0xFFF222C8 - 0xFFF222FA (size=50 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF22247 (sub_FFF2223F) [Code_Near_Call]
;   <- 0xFFF22314 (sub_FFF222FA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF06B8E (sub_FFF06B8E) [Code_Near_Call]
; ============================================================================

sub_FFF222C8:
  ; XREF IN: 0xFFF22247(Code_Near_Call), 0xFFF22314(Code_Near_Call)
  FFF222C8  7EA6              push.l  r6
  FFF222CA  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF222D0  B145              movu.b  4[r4], r5
  FFF222D2  6616              mov.l   #1, r6
  FFF222D4  64F5              and     #0Fh, r5
  FFF222D6  6185              cmp     #8, r5
  FFF222D8  210C              bne.b   loc_FFF222E4  ; XREF OUT: 0xFFF222E4:loc_FFF222E4
  FFF222DA  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF222E0  F457              btst    #7, [r5].b
  FFF222E2  2111              bne.b   loc_FFF222F3  ; XREF OUT: 0xFFF222F3:loc_FFF222F3
loc_FFF222E4:
  ; XREF IN: 0xFFF222D8(Code_Near_Jump)
  FFF222E4  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF222EA  5851              movu.b  [r5], r1
  FFF222EC  05A248FE          bsr.a   sub_FFF06B8E  ; XREF OUT: 0xFFF06B8E:sub_FFF06B8E
  FFF222F0  6101              cmp     #0, r1
  FFF222F2  13                beq.s   loc_FFF222F5  ; XREF OUT: 0xFFF222F5:loc_FFF222F5
loc_FFF222F3:
  ; XREF IN: 0xFFF222E2(Code_Near_Jump)
  FFF222F3  6606              mov.l   #0, r6
loc_FFF222F5:
  ; XREF IN: 0xFFF222F2(Code_Near_Jump)
  FFF222F5  EF61              mov.l   r6, r1
  FFF222F7  3F6601            rtsd    #4, r6-r6
