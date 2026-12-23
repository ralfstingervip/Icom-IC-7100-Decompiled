; ============================================================================
; Function: sub_FFF259BC
; Address:  0xFFF259BC - 0xFFF259EA (size=46 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2665B (sub_FFF2652E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF425CF (sub_FFF425CF) [Code_Near_Call]
; ============================================================================

sub_FFF259BC:
  ; XREF IN: 0xFFF2665B(Code_Near_Call)
  FFF259BC  7EA6              push.l  r6
  FFF259BE  EF16              mov.l   r1, r6
  FFF259C0  050FCC01          bsr.a   sub_FFF425CF  ; XREF OUT: 0xFFF425CF:sub_FFF425CF
  FFF259C4  6101              cmp     #0, r1
  FFF259C6  2121              bne.b   loc_FFF259E7  ; XREF OUT: 0xFFF259E7:loc_FFF259E7
  FFF259C8  FB5294DA0000      mov.l   #byte_DA94, r5  ; XREF OUT: 0x0000DA94:byte_DA94
  FFF259CE  F457              btst    #7, [r5].b
  FFF259D0  FCDB52            scgeu.l r5
  FFF259D3  5B66              movu.b  r6, r6
  FFF259D5  EF54              mov.l   r5, r4
  FFF259D7  6106              cmp     #0, r6
  FFF259D9  2002              beq.b   loc_FFF259DB  ; XREF OUT: 0xFFF259DB:loc_FFF259DB
loc_FFF259DB:
  ; XREF IN: 0xFFF259D9(Code_Near_Jump)
  FFF259DB  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF259E1  7C04              btst    #0, r4
  FFF259E3  FCFD5227          bmgeu   #7, 27h[r5].b
loc_FFF259E7:
  ; XREF IN: 0xFFF259C6(Code_Near_Jump)
  FFF259E7  3F6601            rtsd    #4, r6-r6
