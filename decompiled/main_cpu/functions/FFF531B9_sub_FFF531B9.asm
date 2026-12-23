; ============================================================================
; Function: sub_FFF531B9
; Address:  0xFFF531B9 - 0xFFF53209 (size=80 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF31812 (sub_FFF31812) [Code_Near_Call]
; ============================================================================

sub_FFF531B9:
  ; XREF IN: 0xFFF31812(Code_Near_Call)
  FFF531B9  FB1204090000      mov.l   #byte_904, r1  ; XREF OUT: 0x00000904:byte_904
  FFF531BF  FB2267EB0000      mov.l   #byte_EB67, r2  ; XREF OUT: 0x0000EB67:byte_EB67
  FFF531C5  754340            mov.l   #40h, r3 ; '@'
  FFF531C8  7F8F              smovf
  FFF531CA  FB1244090000      mov.l   #byte_944, r1  ; XREF OUT: 0x00000944:byte_944
  FFF531D0  FB22A7EB0000      mov.l   #byte_EBA7, r2  ; XREF OUT: 0x0000EBA7:byte_EBA7
  FFF531D6  754320            mov.l   #20h, r3 ; ' '
  FFF531D9  7F8F              smovf
  FFF531DB  FB1278090000      mov.l   #byte_978, r1  ; XREF OUT: 0x00000978:byte_978
  FFF531E1  FB22C7EB0000      mov.l   #byte_EBC7, r2  ; XREF OUT: 0x0000EBC7:byte_EBC7
  FFF531E7  754320            mov.l   #20h, r3 ; ' '
  FFF531EA  7F8F              smovf
  FFF531EC  FB4274090000      mov.l   #byte_974, r4  ; XREF OUT: 0x00000974:byte_974
  FFF531F2  FB5264090000      mov.l   #byte_964, r5  ; XREF OUT: 0x00000964:byte_964
  FFF531F8  6643              mov.l   #4, r3
  FFF531FA  6601              mov.l   #0, r1
  FFF531FC  6612              mov.l   #1, r2
loc_FFF531FE:
  ; XREF IN: 0xFFF53206(Code_Near_Jump)
  FFF531FE  FD2251            mov.l   r1, [r5+]
  FFF53201  FD2042            mov.b   r2, [r4+]
  FFF53204  6013              sub     #1, r3
  FFF53206  21F8              bne.b   loc_FFF531FE  ; XREF OUT: 0xFFF531FE:loc_FFF531FE
  FFF53208  02                rts
