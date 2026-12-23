; ============================================================================
; Function: sub_FFF6B7AA
; Address:  0xFFF6B7AA - 0xFFF6B7CF (size=37 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2B56B (sub_FFF2B535) [Code_Near_Call]
;   <- 0xFFF2F128 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF32E59 (sub_FFF32E1E) [Code_Near_Call]
; ============================================================================

sub_FFF6B7AA:
  ; XREF IN: 0xFFF2B56B(Code_Near_Call), 0xFFF2F128(Code_Near_Call), 0xFFF32E59(Code_Near_Call)
  FFF6B7AA  FB4210210000      mov.l   #byte_2110, r4  ; XREF OUT: 0x00002110:byte_2110
  FFF6B7B0  EC45              mov.l   [r4], r5
  FFF6B7B2  6105              cmp     #0, r5
  FFF6B7B4  2915              blt.b   loc_FFF6B7C9  ; XREF OUT: 0xFFF6B7C9:loc_FFF6B7C9
  FFF6B7B6  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6B7BC  5845              movu.b  [r4], r5
  FFF6B7BE  6105              cmp     #0, r5
  FFF6B7C0  200C              beq.b   loc_FFF6B7CC  ; XREF OUT: 0xFFF6B7CC:loc_FFF6B7CC
  FFF6B7C2  755517            cmp     #17h, r5
  FFF6B7C5  17                beq.s   loc_FFF6B7CC  ; XREF OUT: 0xFFF6B7CC:loc_FFF6B7CC
  FFF6B7C6  6145              cmp     #4, r5
  FFF6B7C8  14                beq.s   loc_FFF6B7CC  ; XREF OUT: 0xFFF6B7CC:loc_FFF6B7CC
loc_FFF6B7C9:
  ; XREF IN: 0xFFF6B7B4(Code_Near_Jump)
  FFF6B7C9  6601              mov.l   #0, r1
  FFF6B7CB  02                rts
loc_FFF6B7CC:
  ; XREF IN: 0xFFF6B7C0(Code_Near_Jump), 0xFFF6B7C5(Code_Near_Jump), 0xFFF6B7C8(Code_Near_Jump)
  FFF6B7CC  6611              mov.l   #1, r1
  FFF6B7CE  02                rts
