; ============================================================================
; Function: sub_FFF36CB5
; Address:  0xFFF36CB5 - 0xFFF36CD9 (size=36 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF36A48 (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF36ABA (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF36B7F (sub_FFF3698E) [Code_Near_Call]
; ============================================================================

sub_FFF36CB5:
  ; XREF IN: 0xFFF36A48(Code_Near_Call), 0xFFF36ABA(Code_Near_Call), 0xFFF36B7F(Code_Near_Call)
  FFF36CB5  FB42B0D50000      mov.l   #byte_D5B0, r4  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF36CBB  5845              movu.b  [r4], r5
  FFF36CBD  6601              mov.l   #0, r1
  FFF36CBF  6105              cmp     #0, r5
  FFF36CC1  200F              beq.b   loc_FFF36CD0  ; XREF OUT: 0xFFF36CD0:loc_FFF36CD0
  FFF36CC3  FB32A4070000      mov.l   #byte_7A4, r3  ; XREF OUT: 0x000007A4:byte_7A4
  FFF36CC9  5834              movu.b  [r3], r4
  FFF36CCB  6104              cmp     #0, r4
  FFF36CCD  1B                bne.s   loc_FFF36CD0  ; XREF OUT: 0xFFF36CD0:loc_FFF36CD0
  FFF36CCE  6611              mov.l   #1, r1
loc_FFF36CD0:
  ; XREF IN: 0xFFF36CC1(Code_Near_Jump), 0xFFF36CCD(Code_Near_Jump)
  FFF36CD0  FB32A4070000      mov.l   #byte_7A4, r3  ; XREF OUT: 0x000007A4:byte_7A4
  FFF36CD6  C335              mov.b   r5, [r3]
  FFF36CD8  02                rts
