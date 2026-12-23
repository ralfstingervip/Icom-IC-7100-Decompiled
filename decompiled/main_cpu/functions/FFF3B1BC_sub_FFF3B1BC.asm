; ============================================================================
; Function: sub_FFF3B1BC
; Address:  0xFFF3B1BC - 0xFFF3B1F6 (size=58 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF36D10 (sub_FFF36D10) [Code_Near_Call]
;   -> 0xFFF6BE3A (sub_FFF6BE3A) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Jump]
; ============================================================================

sub_FFF3B1BC:
  ; XREF IN: 0xFFF86418(Data_Offset), 0xFFF86478(Data_Offset)
  FFF3B1BC  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B1C2  5845              movu.b  [r4], r5
  FFF3B1C4  6105              cmp     #0, r5
  FFF3B1C6  212F              bne.b   loc_FFF3B1F5  ; XREF OUT: 0xFFF3B1F5:loc_FFF3B1F5
  FFF3B1C8  0548BBFF          bsr.a   sub_FFF36D10  ; XREF OUT: 0xFFF36D10:sub_FFF36D10
  FFF3B1CC  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3B1D2  B94D              movu.w  0Ah[r4], r5
  FFF3B1D4  75553C            cmp     #3Ch, r5 ; '<'
  FFF3B1D7  1F                bne.s   loc_FFF3B1DE  ; XREF OUT: 0xFFF3B1DE:loc_FFF3B1DE
  FFF3B1D8  6611              mov.l   #1, r1
  FFF3B1DA  05600C03          bsr.a   sub_FFF6BE3A  ; XREF OUT: 0xFFF6BE3A:sub_FFF6BE3A
loc_FFF3B1DE:
  ; XREF IN: 0xFFF3B1D7(Code_Near_Jump)
  FFF3B1DE  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3B1E4  F056              bset    #6, [r5].b
  FFF3B1E6  FB4288AF0000      mov.l   #byte_AF88, r4  ; XREF OUT: 0x0000AF88:byte_AF88
  FFF3B1EC  F84400            mov.b   #0, [r4]
  FFF3B1EF  6601              mov.l   #0, r1
  FFF3B1F1  0468D5FE          bra.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
loc_FFF3B1F5:
  ; XREF IN: 0xFFF3B1C6(Code_Near_Jump)
  FFF3B1F5  02                rts
