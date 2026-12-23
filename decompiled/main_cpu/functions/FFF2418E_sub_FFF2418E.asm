; ============================================================================
; Function: sub_FFF2418E
; Address:  0xFFF2418E - 0xFFF241B6 (size=40 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF16738 (sub_FFF16738) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF2418E:
  ; XREF IN: 0xFFF7F9C4(Data_Offset)
  FFF2418E  6602              mov.l   #0, r2
  FFF24190  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF24196  6614              mov.l   #1, r4
  FFF24198  EF23              mov.l   r2, r3
  FFF2419A  39B6AA            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2419D  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF241A3  5851              movu.b  [r5], r1
  FFF241A5  059325FF          bsr.a   sub_FFF16738  ; XREF OUT: 0xFFF16738:sub_FFF16738
  FFF241A9  6601              mov.l   #0, r1
  FFF241AB  05DC03FF          bsr.a   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF241AF  05599C02          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF241B3  6611              mov.l   #1, r1
  FFF241B5  02                rts
