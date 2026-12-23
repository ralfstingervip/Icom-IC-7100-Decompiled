; ============================================================================
; Function: sub_FFF259EA
; Address:  0xFFF259EA - 0xFFF25A11 (size=39 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2669E (sub_FFF2652E) [Code_Near_Call]
; ============================================================================

sub_FFF259EA:
  ; XREF IN: 0xFFF2669E(Code_Near_Call)
  FFF259EA  FB52201A0100      mov.l   #byte_11A20, r5  ; XREF OUT: 0x00011A20:byte_11A20
  FFF259F0  B0DB              movu.b  3[r5], r3
  FFF259F2  5B11              movu.b  r1, r1
  FFF259F4  6863              shlr    #6, r3
  FFF259F6  6101              cmp     #0, r1
  FFF259F8  2002              beq.b   loc_FFF259FA  ; XREF OUT: 0xFFF259FA:loc_FFF259FA
loc_FFF259FA:
  ; XREF IN: 0xFFF259F8(Code_Near_Jump)
  FFF259FA  FB22F0B10000      mov.l   #byte_B1F0, r2  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25A00  592427            movu.b  27h[r2], r4
  FFF25A03  6433              and     #3, r3
  FFF25A05  7624F900          and     #0F9h, r4
  FFF25A09  6C13              shll    #1, r3
  FFF25A0B  5734              or      r3, r4
  FFF25A0D  C72427            mov.b   r4, 27h[r2]
  FFF25A10  02                rts
