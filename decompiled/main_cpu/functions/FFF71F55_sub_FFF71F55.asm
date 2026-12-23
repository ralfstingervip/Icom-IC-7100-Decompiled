; ============================================================================
; Function: sub_FFF71F55
; Address:  0xFFF71F55 - 0xFFF71F74 (size=31 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF7317C (sub_FFF730B0) [Code_Near_Call]
;   <- 0xFFF73189 (sub_FFF730B0) [Code_Near_Call]
; ============================================================================

sub_FFF71F55:
  ; XREF IN: 0xFFF7317C(Code_Near_Call), 0xFFF73189(Code_Near_Call)
  FFF71F55  7115FF            add     #-1, r1, r5
  FFF71F58  EF14              mov.l   r1, r4
  FFF71F5A  FC3351            tst     r5, r1
  FFF71F5D  2112              bne.b   loc_FFF71F6F  ; XREF OUT: 0xFFF71F6F:loc_FFF71F6F
  FFF71F5F  6601              mov.l   #0, r1
  FFF71F61  6104              cmp     #0, r4
  FFF71F63  200C              beq.b   loc_FFF71F6F  ; XREF OUT: 0xFFF71F6F:loc_FFF71F6F
loc_FFF71F65:
  ; XREF IN: 0xFFF71F6D(Code_Near_Jump)
  FFF71F65  7C04              btst    #0, r4
  FFF71F67  210C              bne.b   loc_FFF71F73  ; XREF OUT: 0xFFF71F73:loc_FFF71F73
  FFF71F69  6814              shlr    #1, r4
  FFF71F6B  6211              add     #1, r1
  FFF71F6D  2EF8              bra.b   loc_FFF71F65  ; XREF OUT: 0xFFF71F65:loc_FFF71F65
loc_FFF71F6F:
  ; XREF IN: 0xFFF71F5D(Code_Near_Jump), 0xFFF71F63(Code_Near_Jump)
  FFF71F6F  FB16FF            mov.l   #-1, r1
  FFF71F72  02                rts
loc_FFF71F73:
  ; XREF IN: 0xFFF71F67(Code_Near_Jump)
  FFF71F73  02                rts
