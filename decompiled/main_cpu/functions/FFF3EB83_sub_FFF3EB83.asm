; ============================================================================
; Function: sub_FFF3EB83
; Address:  0xFFF3EB83 - 0xFFF3EB9D (size=26 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF217C2 (sub_FFF217A8) [Code_Near_Call]
;   <- 0xFFF3EB9D (sub_FFF3EB9D) [Code_Near_Jump]
;   <- 0xFFF3EBA1 (sub_FFF3EB9F) [Code_Near_Call]
; ============================================================================

sub_FFF3EB83:
  ; XREF IN: 0xFFF217C2(Code_Near_Call), 0xFFF3EB9D(Code_Near_Jump), 0xFFF3EBA1(Code_Near_Call)
  FFF3EB83  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3EB89  6601              mov.l   #0, r1
  FFF3EB8B  F457              btst    #7, [r5].b
  FFF3EB8D  210D              bne.b   loc_FFF3EB9A  ; XREF OUT: 0xFFF3EB9A:loc_FFF3EB9A
  FFF3EB8F  F5574A            btst    #7, 4Ah[r5].b
  FFF3EB92  1D                bne.s   loc_FFF3EB97  ; XREF OUT: 0xFFF3EB97:loc_FFF3EB97
  FFF3EB93  F5564A            btst    #6, 4Ah[r5].b
  FFF3EB96  16                beq.s   loc_FFF3EB9C  ; XREF OUT: 0xFFF3EB9C:loc_FFF3EB9C
loc_FFF3EB97:
  ; XREF IN: 0xFFF3EB92(Code_Near_Jump)
  FFF3EB97  F456              btst    #6, [r5].b
  FFF3EB99  1B                bne.s   loc_FFF3EB9C  ; XREF OUT: 0xFFF3EB9C:loc_FFF3EB9C
loc_FFF3EB9A:
  ; XREF IN: 0xFFF3EB8D(Code_Near_Jump)
  FFF3EB9A  6611              mov.l   #1, r1
loc_FFF3EB9C:
  ; XREF IN: 0xFFF3EB96(Code_Near_Jump), 0xFFF3EB99(Code_Near_Jump)
  FFF3EB9C  02                rts
