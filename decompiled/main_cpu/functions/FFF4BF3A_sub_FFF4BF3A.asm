; ============================================================================
; Function: sub_FFF4BF3A
; Address:  0xFFF4BF3A - 0xFFF4BF8A (size=80 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2F770 (sub_FFF2F770) [Code_Near_Call]
; ============================================================================

sub_FFF4BF3A:
  ; XREF IN: 0xFFF2F770(Code_Near_Call)
  FFF4BF3A  FB1204090000      mov.l   #byte_904, r1  ; XREF OUT: 0x00000904:byte_904
  FFF4BF40  FB22063A0000      mov.l   #byte_3A06, r2  ; XREF OUT: 0x00003A06:byte_3A06
  FFF4BF46  754340            mov.l   #40h, r3 ; '@'
  FFF4BF49  7F8F              smovf
  FFF4BF4B  FB1244090000      mov.l   #byte_944, r1  ; XREF OUT: 0x00000944:byte_944
  FFF4BF51  FB22463A0000      mov.l   #byte_3A46, r2  ; XREF OUT: 0x00003A46:byte_3A46
  FFF4BF57  754320            mov.l   #20h, r3 ; ' '
  FFF4BF5A  7F8F              smovf
  FFF4BF5C  FB1278090000      mov.l   #byte_978, r1  ; XREF OUT: 0x00000978:byte_978
  FFF4BF62  FB22663A0000      mov.l   #byte_3A66, r2  ; XREF OUT: 0x00003A66:byte_3A66
  FFF4BF68  754320            mov.l   #20h, r3 ; ' '
  FFF4BF6B  7F8F              smovf
  FFF4BF6D  FB4274090000      mov.l   #byte_974, r4  ; XREF OUT: 0x00000974:byte_974
  FFF4BF73  FB5264090000      mov.l   #byte_964, r5  ; XREF OUT: 0x00000964:byte_964
  FFF4BF79  6643              mov.l   #4, r3
  FFF4BF7B  6601              mov.l   #0, r1
  FFF4BF7D  6612              mov.l   #1, r2
loc_FFF4BF7F:
  ; XREF IN: 0xFFF4BF87(Code_Near_Jump)
  FFF4BF7F  FD2251            mov.l   r1, [r5+]
  FFF4BF82  FD2042            mov.b   r2, [r4+]
  FFF4BF85  6013              sub     #1, r3
  FFF4BF87  21F8              bne.b   loc_FFF4BF7F  ; XREF OUT: 0xFFF4BF7F:loc_FFF4BF7F
  FFF4BF89  02                rts
