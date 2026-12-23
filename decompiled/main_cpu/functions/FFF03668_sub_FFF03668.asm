; ============================================================================
; Function: sub_FFF03668
; Address:  0xFFF03668 - 0xFFF03691 (size=41 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF039D0 (sub_FFF039D0) [Code_Near_Call]
; ============================================================================

sub_FFF03668:
  ; XREF IN: 0xFFF7FAB4(Data_Offset)
  FFF03668  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF0366E  5845              movu.b  [r4], r5
  FFF03670  6601              mov.l   #0, r1
  FFF03672  6105              cmp     #0, r5
  FFF03674  10                beq.s   loc_FFF0367C  ; XREF OUT: 0xFFF0367C:loc_FFF0367C
  FFF03675  395B03            bsr.w   sub_FFF039D0  ; XREF OUT: 0xFFF039D0:sub_FFF039D0
  FFF03678  754112            mov.l   #12h, r1
  FFF0367B  02                rts
loc_FFF0367C:
  ; XREF IN: 0xFFF03674(Code_Near_Jump)
  FFF0367C  B3C5              movu.b  0Eh[r4], r5
  FFF0367E  6105              cmp     #0, r5
  FFF03680  2010              beq.b   loc_FFF03690  ; XREF OUT: 0xFFF03690:loc_FFF03690
  FFF03682  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF03688  F054              bset    #4, [r5].b
  FFF0368A  3C4E00            mov.b   #0, 0Eh[r4]
  FFF0368D  754112            mov.l   #12h, r1
loc_FFF03690:
  ; XREF IN: 0xFFF03680(Code_Near_Jump)
  FFF03690  02                rts
