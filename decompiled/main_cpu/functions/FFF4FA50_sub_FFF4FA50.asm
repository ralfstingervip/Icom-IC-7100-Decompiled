; ============================================================================
; Function: sub_FFF4FA50
; Address:  0xFFF4FA50 - 0xFFF4FA7D (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2F6EB (sub_FFF2F639) [Code_Near_Call]
; ============================================================================

sub_FFF4FA50:
  ; XREF IN: 0xFFF2F6EB(Code_Near_Call)
  FFF4FA50  FB42443F0000      mov.l   #byte_3F44, r4  ; XREF OUT: 0x00003F44:byte_3F44
  FFF4FA56  5845              movu.b  [r4], r5
  FFF4FA58  6105              cmp     #0, r5
  FFF4FA5A  201A              beq.b   loc_FFF4FA74  ; XREF OUT: 0xFFF4FA74:loc_FFF4FA74
  FFF4FA5C  6135              cmp     #3, r5
  FFF4FA5E  1A                bne.s   loc_FFF4FA68  ; XREF OUT: 0xFFF4FA68:loc_FFF4FA68
  FFF4FA5F  754312            mov.l   #12h, r3
  FFF4FA62  754220            mov.l   #20h, r2 ; ' '
  FFF4FA65  7F88              sstr.b
  FFF4FA67  02                rts
loc_FFF4FA68:
  ; XREF IN: 0xFFF4FA5E(Code_Near_Jump)
  FFF4FA68  FB22DFE80000      mov.l   #byte_E8DF, r2  ; XREF OUT: 0x0000E8DF:byte_E8DF
  FFF4FA6E  754312            mov.l   #12h, r3
  FFF4FA71  7F8F              smovf
  FFF4FA73  02                rts
loc_FFF4FA74:
  ; XREF IN: 0xFFF4FA5A(Code_Near_Jump)
  FFF4FA74  754312            mov.l   #12h, r3
  FFF4FA77  754220            mov.l   #20h, r2 ; ' '
  FFF4FA7A  7F88              sstr.b
  FFF4FA7C  02                rts
