; ============================================================================
; Function: sub_FFF366B6
; Address:  0xFFF366B6 - 0xFFF366E3 (size=45 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF04888 (sub_FFF04829) [Code_Near_Call]
;   <- 0xFFF086CA (sub_FFF086A4) [Code_Near_Call]
;   <- 0xFFF1F02F (sub_FFF1F00D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF36673 (sub_FFF36673) [Code_Near_Call]
; ============================================================================

sub_FFF366B6:
  ; XREF IN: 0xFFF04888(Code_Near_Call), 0xFFF086CA(Code_Near_Call), 0xFFF1F02F(Code_Near_Call)
  FFF366B6  FB3200D60000      mov.l   #byte_D600, r3  ; XREF OUT: 0x0000D600:byte_D600
  FFF366BC  5834              movu.b  [r3], r4
  FFF366BE  EF15              mov.l   r1, r5
  FFF366C0  6435              and     #3, r5
  FFF366C2  75243F            and     #3Fh, r4 ; '?'
  FFF366C5  6C65              shll    #6, r5
  FFF366C7  5754              or      r5, r4
  FFF366C9  5B11              movu.b  r1, r1
  FFF366CB  C334              mov.b   r4, [r3]
  FFF366CD  6101              cmp     #0, r1
  FFF366CF  13                beq.s   loc_FFF366D2  ; XREF OUT: 0xFFF366D2:loc_FFF366D2
  FFF366D0  F03D              bclr    #5, [r3].b
loc_FFF366D2:
  ; XREF IN: 0xFFF366CF(Code_Near_Jump)
  FFF366D2  39A1FF            bsr.w   sub_FFF36673  ; XREF OUT: 0xFFF36673:sub_FFF36673
  FFF366D5  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF366DB  5845              movu.b  [r4], r5
  FFF366DD  753570            or      #70h, r5 ; 'p'
  FFF366E0  C345              mov.b   r5, [r4]
  FFF366E2  02                rts
