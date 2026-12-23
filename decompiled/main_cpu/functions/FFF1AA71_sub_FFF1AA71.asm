; ============================================================================
; Function: sub_FFF1AA71
; Address:  0xFFF1AA71 - 0xFFF1AA89 (size=24 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF22A8B (sub_FFF22A0E) [Code_Near_Call]
;   <- 0xFFF2D545 (sub_FFF2D4F9) [Code_Near_Call]
;   <- 0xFFF2D607 (sub_FFF2D54C) [Code_Near_Call]
;   <- 0xFFF2DB2C (sub_FFF2DAAE) [Code_Near_Call]
;   <- 0xFFF2DC26 (sub_FFF2DBDA) [Code_Near_Call]
;   <- 0xFFF2DC8D (sub_FFF2DC36) [Code_Near_Call]
;   <- 0xFFF2DCEC (sub_FFF2DC9D) [Code_Near_Call]
;   <- 0xFFF2DD48 (sub_FFF2DCFC) [Code_Near_Call]
;   <- 0xFFF3D2B4 (sub_FFF3D28B) [Code_Near_Call]
;   <- 0xFFF61F37 (sub_FFF61F0F) [Code_Near_Call]
; ============================================================================

sub_FFF1AA71:
  ; XREF IN: 0xFFF22A8B(Code_Near_Call), 0xFFF2D545(Code_Near_Call), 0xFFF2D607(Code_Near_Call), 0xFFF2DB2C(Code_Near_Call), 0xFFF2DC26(Code_Near_Call), 0xFFF2DC8D(Code_Near_Call), 0xFFF2DCEC(Code_Near_Call), 0xFFF2DD48(Code_Near_Call), ... (+2)
  FFF1AA71  2E13              bra.b   loc_FFF1AA84  ; XREF OUT: 0xFFF1AA84:loc_FFF1AA84
loc_FFF1AA73:
  ; XREF IN: 0xFFF1AA86(Code_Near_Jump)
  FFF1AA73  5825              movu.b  [r2], r5
  FFF1AA75  6013              sub     #1, r3
  FFF1AA77  6A45              shar    #4, r5
  FFF1AA79  FD2015            mov.b   r5, [r1+]
  FFF1AA7C  FD3825            movu.b  [r2+], r5
  FFF1AA7F  64F5              and     #0Fh, r5
  FFF1AA81  FD2015            mov.b   r5, [r1+]
loc_FFF1AA84:
  ; XREF IN: 0xFFF1AA71(Code_Near_Jump)
  FFF1AA84  6103              cmp     #0, r3
  FFF1AA86  21ED              bne.b   loc_FFF1AA73  ; XREF OUT: 0xFFF1AA73:loc_FFF1AA73
  FFF1AA88  02                rts
