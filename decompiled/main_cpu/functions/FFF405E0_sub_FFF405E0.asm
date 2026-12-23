; ============================================================================
; Function: sub_FFF405E0
; Address:  0xFFF405E0 - 0xFFF40639 (size=89 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4051D (sub_FFF4050A) [Code_Near_Call]
; ============================================================================

sub_FFF405E0:
  ; XREF IN: 0xFFF4051D(Code_Near_Call)
  FFF405E0  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF405E5  F5507D            btst    #0, 7Dh[r5].b
  FFF405E8  2011              beq.b   loc_FFF405F9  ; XREF OUT: 0xFFF405F9:loc_FFF405F9
  FFF405EA  FB5214370000      mov.l   #byte_3714, r5  ; XREF OUT: 0x00003714:byte_3714
  FFF405F0  6614              mov.l   #1, r4
  FFF405F2  C354              mov.b   r4, [r5]
  FFF405F4  81D4              mov.b   r4, 6[r5]
  FFF405F6  8354              mov.b   r4, 0Ch[r5]
  FFF405F8  02                rts
loc_FFF405F9:
  ; XREF IN: 0xFFF405E8(Code_Near_Jump)
  FFF405F9  5F1F              movu.w  r1, r15
  FFF405FB  6631              mov.l   #3, r1
  FFF405FD  6602              mov.l   #0, r2
loc_FFF405FF:
  ; XREF IN: 0xFFF40636(Code_Near_Jump)
  FFF405FF  5B22              movu.b  r2, r2
  FFF40601  EF25              mov.l   r2, r5
  FFF40603  FB3214370000      mov.l   #byte_3714, r3  ; XREF OUT: 0x00003714:byte_3714
  FFF40609  6365              mul     #6, r5
  FFF4060B  4B53              add     r5, r3
  FFF4060D  5835              movu.b  [r3], r5
  FFF4060F  6105              cmp     #0, r5
  FFF40611  2121              bne.b   loc_FFF40632  ; XREF OUT: 0xFFF40632:loc_FFF40632
  FFF40613  B83D              movu.w  2[r3], r5
  FFF40615  B8B4              movu.w  4[r3], r4
  FFF40617  4745              cmp     r4, r5
  FFF40619  2806              bge.b   loc_FFF4061F  ; XREF OUT: 0xFFF4061F:loc_FFF4061F
  FFF4061B  47F4              cmp     r15, r4
  FFF4061D  2912              blt.b   loc_FFF4062F  ; XREF OUT: 0xFFF4062F:loc_FFF4062F
loc_FFF4061F:
  ; XREF IN: 0xFFF40619(Code_Near_Jump)
  FFF4061F  47F4              cmp     r15, r4
  FFF40621  2806              bge.b   loc_FFF40627  ; XREF OUT: 0xFFF40627:loc_FFF40627
  FFF40623  475F              cmp     r5, r15
  FFF40625  290A              blt.b   loc_FFF4062F  ; XREF OUT: 0xFFF4062F:loc_FFF4062F
loc_FFF40627:
  ; XREF IN: 0xFFF40621(Code_Near_Jump)
  FFF40627  475F              cmp     r5, r15
  FFF40629  2809              bge.b   loc_FFF40632  ; XREF OUT: 0xFFF40632:loc_FFF40632
  FFF4062B  4745              cmp     r4, r5
  FFF4062D  2805              bge.b   loc_FFF40632  ; XREF OUT: 0xFFF40632:loc_FFF40632
loc_FFF4062F:
  ; XREF IN: 0xFFF4061D(Code_Near_Jump), 0xFFF40625(Code_Near_Jump)
  FFF4062F  F83401            mov.b   #1, [r3]
loc_FFF40632:
  ; XREF IN: 0xFFF40611(Code_Near_Jump), 0xFFF40629(Code_Near_Jump), 0xFFF4062D(Code_Near_Jump)
  FFF40632  6212              add     #1, r2
  FFF40634  6011              sub     #1, r1
  FFF40636  21C9              bne.b   loc_FFF405FF  ; XREF OUT: 0xFFF405FF:loc_FFF405FF
  FFF40638  02                rts
