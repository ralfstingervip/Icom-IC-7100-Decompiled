; ============================================================================
; Function: sub_FFF6B59B
; Address:  0xFFF6B59B - 0xFFF6B5B4 (size=25 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2B550 (sub_FFF2B535) [Code_Near_Call]
;   <- 0xFFF2F082 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF32E0B (sub_FFF32E08) [Code_Near_Call]
; ============================================================================

sub_FFF6B59B:
  ; XREF IN: 0xFFF2B550(Code_Near_Call), 0xFFF2F082(Code_Near_Call), 0xFFF32E0B(Code_Near_Call)
  FFF6B59B  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6B5A1  5845              movu.b  [r4], r5
  FFF6B5A3  6611              mov.l   #1, r1
  FFF6B5A5  6105              cmp     #0, r5
  FFF6B5A7  200C              beq.b   loc_FFF6B5B3  ; XREF OUT: 0xFFF6B5B3:loc_FFF6B5B3
  FFF6B5A9  755539            cmp     #39h, r5 ; '9'
  FFF6B5AC  17                beq.s   loc_FFF6B5B3  ; XREF OUT: 0xFFF6B5B3:loc_FFF6B5B3
  FFF6B5AD  755519            cmp     #19h, r5
  FFF6B5B0  13                beq.s   loc_FFF6B5B3  ; XREF OUT: 0xFFF6B5B3:loc_FFF6B5B3
  FFF6B5B1  6601              mov.l   #0, r1
loc_FFF6B5B3:
  ; XREF IN: 0xFFF6B5A7(Code_Near_Jump), 0xFFF6B5AC(Code_Near_Jump), 0xFFF6B5B0(Code_Near_Jump)
  FFF6B5B3  02                rts
