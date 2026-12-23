; ============================================================================
; Function: sub_FFF05F31
; Address:  0xFFF05F31 - 0xFFF05F65 (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF06138 (sub_FFF06096) [Code_Near_Call]
; ============================================================================

sub_FFF05F31:
  ; XREF IN: 0xFFF06138(Code_Near_Call)
  FFF05F31  FB3E488208        mov.l   #SCI1_BASE, r3  ; XREF OUT: 0x00088248:SCI1_BASE
  FFF05F36  B135              movu.b  4[r3], r5
  FFF05F38  6614              mov.l   #1, r4
  FFF05F3A  FD74C578          tst     #78h, r5 ; 'x'
  FFF05F3E  2024              beq.b   loc_FFF05F62  ; XREF OUT: 0xFFF05F62:loc_FFF05F62
  FFF05F40  FD74C560          tst     #60h, r5 ; '`'
  FFF05F44  16                beq.s   loc_FFF05F4A  ; XREF OUT: 0xFFF05F4A:loc_FFF05F4A
  FFF05F45  C13105            mov.b   5[r3], [r1]
  FFF05F48  6604              mov.l   #0, r4
loc_FFF05F4A:
  ; XREF IN: 0xFFF05F44(Code_Near_Jump)
  FFF05F4A  B135              movu.b  4[r3], r5
  FFF05F4C  FD74C538          tst     #38h, r5 ; '8'
  FFF05F50  2012              beq.b   loc_FFF05F62  ; XREF OUT: 0xFFF05F62:loc_FFF05F62
  FFF05F52  B135              movu.b  4[r3], r5
  FFF05F54  7625C700          and     #0C7h, r5
  FFF05F58  8135              mov.b   r5, 4[r3]
loc_FFF05F5A:
  ; XREF IN: 0xFFF05F60(Code_Near_Jump)
  FFF05F5A  B135              movu.b  4[r3], r5
  FFF05F5C  FD74C538          tst     #38h, r5 ; '8'
  FFF05F60  21FA              bne.b   loc_FFF05F5A  ; XREF OUT: 0xFFF05F5A:loc_FFF05F5A
loc_FFF05F62:
  ; XREF IN: 0xFFF05F3E(Code_Near_Jump), 0xFFF05F50(Code_Near_Jump)
  FFF05F62  EF41              mov.l   r4, r1
  FFF05F64  02                rts
