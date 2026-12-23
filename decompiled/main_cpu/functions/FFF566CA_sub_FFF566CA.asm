; ============================================================================
; Function: sub_FFF566CA
; Address:  0xFFF566CA - 0xFFF566E4 (size=26 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF37B50 (sub_FFF37B45) [Code_Near_Jump]
;   <- 0xFFF566BB (sub_FFF566B6) [Code_Near_Call]
; ============================================================================

sub_FFF566CA:
  ; XREF IN: 0xFFF37B50(Code_Near_Jump), 0xFFF566BB(Code_Near_Call)
  FFF566CA  5B15              movu.b  r1, r5
  FFF566CC  6611              mov.l   #1, r1
  FFF566CE  755551            cmp     #51h, r5 ; 'Q'
  FFF566D1  2112              bne.b   loc_FFF566E3  ; XREF OUT: 0xFFF566E3:loc_FFF566E3
  FFF566D3  FB42C4420000      mov.l   #byte_42C4, r4  ; XREF OUT: 0x000042C4:byte_42C4
  FFF566D9  5845              movu.b  [r4], r5
  FFF566DB  6115              cmp     #1, r5
  FFF566DD  14                beq.s   loc_FFF566E1  ; XREF OUT: 0xFFF566E1:loc_FFF566E1
  FFF566DE  6125              cmp     #2, r5
  FFF566E0  1B                bne.s   loc_FFF566E3  ; XREF OUT: 0xFFF566E3:loc_FFF566E3
loc_FFF566E1:
  ; XREF IN: 0xFFF566DD(Code_Near_Jump)
  FFF566E1  6601              mov.l   #0, r1
loc_FFF566E3:
  ; XREF IN: 0xFFF566D1(Code_Near_Jump), 0xFFF566E0(Code_Near_Jump)
  FFF566E3  02                rts
