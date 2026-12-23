; ============================================================================
; Function: sub_FFF4D474
; Address:  0xFFF4D474 - 0xFFF4D48E (size=26 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF3C809 (sub_FFF3C7F9) [Code_Near_Call]
;   <- 0xFFF3C8F0 (sub_FFF3C8E0) [Code_Near_Call]
;   <- 0xFFF5346B (sub_FFF53466) [Code_Near_Jump]
; ============================================================================

sub_FFF4D474:
  ; XREF IN: 0xFFF3C809(Code_Near_Call), 0xFFF3C8F0(Code_Near_Call), 0xFFF5346B(Code_Near_Jump)
  FFF4D474  FB52303E0000      mov.l   #byte_3E30, r5  ; XREF OUT: 0x00003E30:byte_3E30
  FFF4D47A  6611              mov.l   #1, r1
  FFF4D47C  F55701            btst    #7, 1[r5].b
  FFF4D47F  210E              bne.b   loc_FFF4D48D  ; XREF OUT: 0xFFF4D48D:loc_FFF4D48D
  FFF4D481  FB52343E0000      mov.l   #byte_3E34, r5  ; XREF OUT: 0x00003E34:byte_3E34
  FFF4D487  F55701            btst    #7, 1[r5].b
  FFF4D48A  1B                bne.s   loc_FFF4D48D  ; XREF OUT: 0xFFF4D48D:loc_FFF4D48D
  FFF4D48B  6601              mov.l   #0, r1
loc_FFF4D48D:
  ; XREF IN: 0xFFF4D47F(Code_Near_Jump), 0xFFF4D48A(Code_Near_Jump)
  FFF4D48D  02                rts
