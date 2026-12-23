; ============================================================================
; Function: sub_FFF6B778
; Address:  0xFFF6B778 - 0xFFF6B793 (size=27 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF68D42 (sub_FFF68CE0) [Code_Near_Call]
;   <- 0xFFF69D70 (sub_FFF69D19) [Code_Near_Call]
; ============================================================================

sub_FFF6B778:
  ; XREF IN: 0xFFF68D42(Code_Near_Call), 0xFFF69D70(Code_Near_Call)
  FFF6B778  6601              mov.l   #0, r1
  FFF6B77A  6644              mov.l   #4, r4
  FFF6B77C  FB5200230000      mov.l   #byte_2300, r5  ; XREF OUT: 0x00002300:byte_2300
loc_FFF6B782:
  ; XREF IN: 0xFFF6B78E(Code_Near_Jump)
  FFF6B782  F55790            btst    #7, 90h[r5].b
  FFF6B785  13                beq.s   loc_FFF6B788  ; XREF OUT: 0xFFF6B788:loc_FFF6B788
  FFF6B786  6211              add     #1, r1
loc_FFF6B788:
  ; XREF IN: 0xFFF6B785(Code_Near_Jump)
  FFF6B788  72559400          add     #94h, r5, r5
  FFF6B78C  6014              sub     #1, r4
  FFF6B78E  21F4              bne.b   loc_FFF6B782  ; XREF OUT: 0xFFF6B782:loc_FFF6B782
  FFF6B790  5B11              movu.b  r1, r1
  FFF6B792  02                rts
