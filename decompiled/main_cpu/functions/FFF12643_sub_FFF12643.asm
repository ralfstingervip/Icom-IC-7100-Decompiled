; ============================================================================
; Function: sub_FFF12643
; Address:  0xFFF12643 - 0xFFF12663 (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF34BFD (sub_FFF34BE3) [Code_Near_Call]
; ============================================================================

sub_FFF12643:
  ; XREF IN: 0xFFF34BFD(Code_Near_Call)
  FFF12643  FB52D0040000      mov.l   #byte_4D0, r5  ; XREF OUT: 0x000004D0:byte_4D0
  FFF12649  6601              mov.l   #0, r1
  FFF1264B  F55601            btst    #6, 1[r5].b
  FFF1264E  2014              beq.b   loc_FFF12662  ; XREF OUT: 0xFFF12662:loc_FFF12662
  FFF12650  B3D4              movu.b  0Eh[r5], r4
  FFF12652  61C4              cmp     #0Ch, r4
  FFF12654  200C              beq.b   loc_FFF12660  ; XREF OUT: 0xFFF12660:loc_FFF12660
  FFF12656  61B4              cmp     #0Bh, r4
  FFF12658  10                beq.s   loc_FFF12660  ; XREF OUT: 0xFFF12660:loc_FFF12660
  FFF12659  61D4              cmp     #0Dh, r4
  FFF1265B  15                beq.s   loc_FFF12660  ; XREF OUT: 0xFFF12660:loc_FFF12660
  FFF1265C  755410            cmp     #10h, r4
  FFF1265F  1B                bne.s   loc_FFF12662  ; XREF OUT: 0xFFF12662:loc_FFF12662
loc_FFF12660:
  ; XREF IN: 0xFFF12654(Code_Near_Jump), 0xFFF12658(Code_Near_Jump), 0xFFF1265B(Code_Near_Jump)
  FFF12660  6611              mov.l   #1, r1
loc_FFF12662:
  ; XREF IN: 0xFFF1264E(Code_Near_Jump), 0xFFF1265F(Code_Near_Jump)
  FFF12662  02                rts
