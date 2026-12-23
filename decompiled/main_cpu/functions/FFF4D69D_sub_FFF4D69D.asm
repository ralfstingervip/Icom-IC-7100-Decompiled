; ============================================================================
; Function: sub_FFF4D69D
; Address:  0xFFF4D69D - 0xFFF4D6DB (size=62 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2636F (sub_FFF261D8) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF571AF (sub_FFF571AF) [Code_Near_Call]
;   -> 0xFFF57405 (sub_FFF57405) [Code_Near_Call]
;   -> 0xFFF5AE91 (sub_FFF5AE91) [Code_Near_Call]
; ============================================================================

sub_FFF4D69D:
  ; XREF IN: 0xFFF2636F(Code_Near_Call)
  FFF4D69D  7EA6              push.l  r6
  FFF4D69F  05109B00          bsr.a   sub_FFF571AF  ; XREF OUT: 0xFFF571AF:sub_FFF571AF
  FFF4D6A3  6606              mov.l   #0, r6
  FFF4D6A5  6111              cmp     #1, r1
  FFF4D6A7  2118              bne.b   loc_FFF4D6BF  ; XREF OUT: 0xFFF4D6BF:loc_FFF4D6BF
  FFF4D6A9  055C9D00          bsr.a   sub_FFF57405  ; XREF OUT: 0xFFF57405:sub_FFF57405
  FFF4D6AD  6121              cmp     #2, r1
  FFF4D6AF  17                beq.s   loc_FFF4D6B6  ; XREF OUT: 0xFFF4D6B6:loc_FFF4D6B6
  FFF4D6B0  6111              cmp     #1, r1
  FFF4D6B2  200D              beq.b   loc_FFF4D6BF  ; XREF OUT: 0xFFF4D6BF:loc_FFF4D6BF
  FFF4D6B4  2E13              bra.b   loc_FFF4D6C7  ; XREF OUT: 0xFFF4D6C7:loc_FFF4D6C7
loc_FFF4D6B6:
  ; XREF IN: 0xFFF4D6AF(Code_Near_Jump)
  FFF4D6B6  6601              mov.l   #0, r1
  FFF4D6B8  05D9D700          bsr.a   sub_FFF5AE91  ; XREF OUT: 0xFFF5AE91:sub_FFF5AE91
  FFF4D6BC  6101              cmp     #0, r1
  FFF4D6BE  11                beq.s   loc_FFF4D6C7  ; XREF OUT: 0xFFF4D6C7:loc_FFF4D6C7
loc_FFF4D6BF:
  ; XREF IN: 0xFFF4D6A7(Code_Near_Jump), 0xFFF4D6B2(Code_Near_Jump)
  FFF4D6BF  FB42D6E60000      mov.l   #byte_E6D6, r4  ; XREF OUT: 0x0000E6D6:byte_E6D6
  FFF4D6C5  B04E              movu.b  1[r4], r6
loc_FFF4D6C7:
  ; XREF IN: 0xFFF4D6B4(Code_Near_Jump), 0xFFF4D6BE(Code_Near_Jump)
  FFF4D6C7  FB42D6E60000      mov.l   #byte_E6D6, r4  ; XREF OUT: 0x0000E6D6:byte_E6D6
  FFF4D6CD  5845              movu.b  [r4], r5
  FFF4D6CF  6601              mov.l   #0, r1
  FFF4D6D1  6105              cmp     #0, r5
  FFF4D6D3  13                beq.s   loc_FFF4D6D6  ; XREF OUT: 0xFFF4D6D6:loc_FFF4D6D6
  FFF4D6D4  EF61              mov.l   r6, r1
loc_FFF4D6D6:
  ; XREF IN: 0xFFF4D6D3(Code_Near_Jump)
  FFF4D6D6  5B11              movu.b  r1, r1
  FFF4D6D8  3F6601            rtsd    #4, r6-r6
