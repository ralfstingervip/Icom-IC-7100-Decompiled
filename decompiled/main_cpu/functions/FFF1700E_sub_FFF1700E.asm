; ============================================================================
; Function: sub_FFF1700E
; Address:  0xFFF1700E - 0xFFF1705B (size=77 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF16FA6 (sub_FFF16F90) [Code_Near_Call]
;   <- 0xFFF1706B (sub_FFF1705B) [Code_Near_Call]
; ============================================================================

sub_FFF1700E:
  ; XREF IN: 0xFFF16FA6(Code_Near_Call), 0xFFF1706B(Code_Near_Call)
  FFF1700E  FB2248060000      mov.l   #byte_648, r2  ; XREF OUT: 0x00000648:byte_648
  FFF17014  B22D              movu.b  9[r2], r5
  FFF17016  6601              mov.l   #0, r1
  FFF17018  6135              cmp     #3, r5
  FFF1701A  2115              bne.b   loc_FFF1702F  ; XREF OUT: 0xFFF1702F:loc_FFF1702F
  FFF1701C  6643              mov.l   #4, r3
  FFF1701E  EC24              mov.l   [r2], r4
loc_FFF17020:
  ; XREF IN: 0xFFF1702B(Code_Near_Jump)
  FFF17020  5845              movu.b  [r4], r5
  FFF17022  755520            cmp     #20h, r5 ; ' '
  FFF17025  2132              bne.b   loc_FFF17057  ; XREF OUT: 0xFFF17057:loc_FFF17057
  FFF17027  6214              add     #1, r4
  FFF17029  6013              sub     #1, r3
  FFF1702B  21F5              bne.b   loc_FFF17020  ; XREF OUT: 0xFFF17020:loc_FFF17020
  FFF1702D  2E2D              bra.b   loc_FFF1705A  ; XREF OUT: 0xFFF1705A:loc_FFF1705A
loc_FFF1702F:
  ; XREF IN: 0xFFF1701A(Code_Near_Jump)
  FFF1702F  6125              cmp     #2, r5
  FFF17031  2415              bgtu.b  loc_FFF17046  ; XREF OUT: 0xFFF17046:loc_FFF17046
  FFF17033  6633              mov.l   #3, r3
  FFF17035  EC24              mov.l   [r2], r4
loc_FFF17037:
  ; XREF IN: 0xFFF17042(Code_Near_Jump)
  FFF17037  5845              movu.b  [r4], r5
  FFF17039  755520            cmp     #20h, r5 ; ' '
  FFF1703C  211B              bne.b   loc_FFF17057  ; XREF OUT: 0xFFF17057:loc_FFF17057
  FFF1703E  6214              add     #1, r4
  FFF17040  6013              sub     #1, r3
  FFF17042  21F5              bne.b   loc_FFF17037  ; XREF OUT: 0xFFF17037:loc_FFF17037
  FFF17044  2E16              bra.b   loc_FFF1705A  ; XREF OUT: 0xFFF1705A:loc_FFF1705A
loc_FFF17046:
  ; XREF IN: 0xFFF17031(Code_Near_Jump)
  FFF17046  6623              mov.l   #2, r3
  FFF17048  EC24              mov.l   [r2], r4
loc_FFF1704A:
  ; XREF IN: 0xFFF17054(Code_Near_Jump)
  FFF1704A  5845              movu.b  [r4], r5
  FFF1704C  755520            cmp     #20h, r5 ; ' '
  FFF1704F  18                bne.s   loc_FFF17057  ; XREF OUT: 0xFFF17057:loc_FFF17057
  FFF17050  6214              add     #1, r4
  FFF17052  6013              sub     #1, r3
  FFF17054  21F6              bne.b   loc_FFF1704A  ; XREF OUT: 0xFFF1704A:loc_FFF1704A
  FFF17056  0C                bra.s   loc_FFF1705A  ; XREF OUT: 0xFFF1705A:loc_FFF1705A
loc_FFF17057:
  ; XREF IN: 0xFFF17025(Code_Near_Jump), 0xFFF1703C(Code_Near_Jump), 0xFFF1704F(Code_Near_Jump)
  FFF17057  6611              mov.l   #1, r1
  FFF17059  02                rts
loc_FFF1705A:
  ; XREF IN: 0xFFF1702D(Code_Near_Jump), 0xFFF17044(Code_Near_Jump), 0xFFF17056(Code_Near_Jump)
  FFF1705A  02                rts
