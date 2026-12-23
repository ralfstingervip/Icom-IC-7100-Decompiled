; ============================================================================
; Function: sub_FFF4EE0F
; Address:  0xFFF4EE0F - 0xFFF4EE84 (size=117 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4ECDE (sub_FFF4EBC0) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF4DEC0 (sub_FFF4DEC0) [Code_Near_Call]
;   -> 0xFFF4715F (sub_FFF4715F) [Code_Near_Call]
;   -> 0xFFF466A9 (sub_FFF466A9) [Code_Near_Call]
;   -> 0xFFF4A2BD (sub_FFF4A2BD) [Code_Near_Call]
;   -> 0xFFF4AC54 (sub_FFF4AC54) [Code_Near_Call]
; ============================================================================

sub_FFF4EE0F:
  ; XREF IN: 0xFFF4ECDE(Code_Near_Call)
  FFF4EE0F  FB3248C30000      mov.l   #byte_C348, r3  ; XREF OUT: 0x0000C348:byte_C348
  FFF4EE15  5835              movu.b  [r3], r5
  FFF4EE17  6105              cmp     #0, r5
  FFF4EE19  2112              bne.b   loc_FFF4EE2B  ; XREF OUT: 0xFFF4EE2B:loc_FFF4EE2B
  FFF4EE1B  FB529CE80000      mov.l   #byte_E89C, r5  ; XREF OUT: 0x0000E89C:byte_E89C
  FFF4EE21  5854              movu.b  [r5], r4
  FFF4EE23  6104              cmp     #0, r4
  FFF4EE25  201F              beq.b   loc_FFF4EE44  ; XREF OUT: 0xFFF4EE44:loc_FFF4EE44
  FFF4EE27  6604              mov.l   #0, r4
  FFF4EE29  2E10              bra.b   loc_FFF4EE39  ; XREF OUT: 0xFFF4EE39:loc_FFF4EE39
loc_FFF4EE2B:
  ; XREF IN: 0xFFF4EE19(Code_Near_Jump)
  FFF4EE2B  FB529CE80000      mov.l   #byte_E89C, r5  ; XREF OUT: 0x0000E89C:byte_E89C
  FFF4EE31  5854              movu.b  [r5], r4
  FFF4EE33  6104              cmp     #0, r4
  FFF4EE35  210F              bne.b   loc_FFF4EE44  ; XREF OUT: 0xFFF4EE44:loc_FFF4EE44
  FFF4EE37  6614              mov.l   #1, r4
loc_FFF4EE39:
  ; XREF IN: 0xFFF4EE29(Code_Near_Jump)
  FFF4EE39  FB22E6E60000      mov.l   #byte_E6E6, r2  ; XREF OUT: 0x0000E6E6:byte_E6E6
  FFF4EE3F  F82401            mov.b   #1, [r2]
  FFF4EE42  C354              mov.b   r4, [r5]
loc_FFF4EE44:
  ; XREF IN: 0xFFF4EE25(Code_Near_Jump), 0xFFF4EE35(Code_Near_Jump)
  FFF4EE44  FB22E6E60000      mov.l   #byte_E6E6, r2  ; XREF OUT: 0x0000E6E6:byte_E6E6
  FFF4EE4A  5825              movu.b  [r2], r5
  FFF4EE4C  6105              cmp     #0, r5
  FFF4EE4E  2035              beq.b   loc_FFF4EE83  ; XREF OUT: 0xFFF4EE83:loc_FFF4EE83
  FFF4EE50  FB5200E70000      mov.l   #byte_E700, r5  ; XREF OUT: 0x0000E700:byte_E700
  FFF4EE56  F455              btst    #5, [r5].b
  FFF4EE58  2110              bne.b   loc_FFF4EE68  ; XREF OUT: 0xFFF4EE68:loc_FFF4EE68
  FFF4EE5A  6104              cmp     #0, r4
  FFF4EE5C  200C              beq.b   loc_FFF4EE68  ; XREF OUT: 0xFFF4EE68:loc_FFF4EE68
  FFF4EE5E  B0B5              movu.b  2[r3], r5
  FFF4EE60  6105              cmp     #0, r5
  FFF4EE62  16                beq.s   loc_FFF4EE68  ; XREF OUT: 0xFFF4EE68:loc_FFF4EE68
  FFF4EE63  055DF0FF          bsr.a   sub_FFF4DEC0  ; XREF OUT: 0xFFF4DEC0:sub_FFF4DEC0
  FFF4EE67  0B                bra.s   loc_FFF4EE6A  ; XREF OUT: 0xFFF4EE6A:loc_FFF4EE6A
loc_FFF4EE68:
  ; XREF IN: 0xFFF4EE58(Code_Near_Jump), 0xFFF4EE5C(Code_Near_Jump), 0xFFF4EE62(Code_Near_Jump)
  FFF4EE68  6601              mov.l   #0, r1
loc_FFF4EE6A:
  ; XREF IN: 0xFFF4EE67(Code_Near_Jump)
  FFF4EE6A  05F582FF          bsr.a   sub_FFF4715F  ; XREF OUT: 0xFFF4715F:sub_FFF4715F
  FFF4EE6E  053B78FF          bsr.a   sub_FFF466A9  ; XREF OUT: 0xFFF466A9:sub_FFF466A9
  FFF4EE72  054BB4FF          bsr.a   sub_FFF4A2BD  ; XREF OUT: 0xFFF4A2BD:sub_FFF4A2BD
  FFF4EE76  05DEBDFF          bsr.a   sub_FFF4AC54  ; XREF OUT: 0xFFF4AC54:sub_FFF4AC54
  FFF4EE7A  FB22E6E60000      mov.l   #byte_E6E6, r2  ; XREF OUT: 0x0000E6E6:byte_E6E6
  FFF4EE80  F82400            mov.b   #0, [r2]
loc_FFF4EE83:
  ; XREF IN: 0xFFF4EE4E(Code_Near_Jump)
  FFF4EE83  02                rts
