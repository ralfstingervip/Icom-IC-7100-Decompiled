; ============================================================================
; Function: sub_FFF0362E
; Address:  0xFFF0362E - 0xFFF0364A (size=28 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF039A5 (sub_FFF039A5) [Code_Near_Call]
; ============================================================================

sub_FFF0362E:
  ; XREF IN: 0xFFF7FA9C(Data_Offset)
  FFF0362E  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF03634  5851              movu.b  [r5], r1
  FFF03636  396F03            bsr.w   sub_FFF039A5  ; XREF OUT: 0xFFF039A5:sub_FFF039A5
  FFF03639  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF0363F  5845              movu.b  [r4], r5
  FFF03641  66F1              mov.l   #0Fh, r1
  FFF03643  6105              cmp     #0, r5
  FFF03645  1C                bne.s   loc_FFF03649  ; XREF OUT: 0xFFF03649:loc_FFF03649
  FFF03646  754112            mov.l   #12h, r1
loc_FFF03649:
  ; XREF IN: 0xFFF03645(Code_Near_Jump)
  FFF03649  02                rts
