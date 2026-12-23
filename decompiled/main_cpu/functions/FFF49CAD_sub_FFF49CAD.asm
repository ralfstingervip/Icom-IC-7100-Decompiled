; ============================================================================
; Function: sub_FFF49CAD
; Address:  0xFFF49CAD - 0xFFF49CD3 (size=38 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF49A32 (sub_FFF499A6) [Code_Near_Call]
; ============================================================================

sub_FFF49CAD:
  ; XREF IN: 0xFFF49A32(Code_Near_Call)
  FFF49CAD  7543FF            mov.l   #-1, r3
  FFF49CB0  6604              mov.l   #0, r4
loc_FFF49CB2:
  ; XREF IN: 0xFFF49CC6(Code_Near_Jump)
  FFF49CB2  5815              movu.b  [r1], r5
  FFF49CB4  75553A            cmp     #3Ah, r5 ; ':'
  FFF49CB7  2011              beq.b   loc_FFF49CC8  ; XREF OUT: 0xFFF49CC8:loc_FFF49CC8
  FFF49CB9  61D5              cmp     #0Dh, r5
  FFF49CBB  2015              beq.b   loc_FFF49CD0  ; XREF OUT: 0xFFF49CD0:loc_FFF49CD0
  FFF49CBD  6214              add     #1, r4
  FFF49CBF  5B44              movu.b  r4, r4
  FFF49CC1  6211              add     #1, r1
  FFF49CC3  755439            cmp     #39h, r4 ; '9'
  FFF49CC6  29EC              blt.b   loc_FFF49CB2  ; XREF OUT: 0xFFF49CB2:loc_FFF49CB2
loc_FFF49CC8:
  ; XREF IN: 0xFFF49CB7(Code_Near_Jump)
  FFF49CC8  755438            cmp     #38h, r4 ; '8'
  FFF49CCB  2A05              bgt.b   loc_FFF49CD0  ; XREF OUT: 0xFFF49CD0:loc_FFF49CD0
  FFF49CCD  714301            add     #1, r4, r3
loc_FFF49CD0:
  ; XREF IN: 0xFFF49CBB(Code_Near_Jump), 0xFFF49CCB(Code_Near_Jump)
  FFF49CD0  5B31              movu.b  r3, r1
  FFF49CD2  02                rts
