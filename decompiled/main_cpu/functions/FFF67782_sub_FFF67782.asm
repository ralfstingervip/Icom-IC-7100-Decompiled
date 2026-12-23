; ============================================================================
; Function: sub_FFF67782
; Address:  0xFFF67782 - 0xFFF677BA (size=56 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF67626 (sub_FFF6760A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF67763 (sub_FFF67763) [Code_Near_Call]
; ============================================================================

sub_FFF67782:
  ; XREF IN: 0xFFF67626(Code_Near_Call)
  FFF67782  7EA6              push.l  r6
  FFF67784  FB52DCEC0007      mov.l   #700ECDCh, r5
  FFF6778A  5E526D6F          movu.w  0DEDAh[r5], r2
  FFF6778E  5E516E6F          movu.w  0DEDCh[r5], r1
  FFF67792  FB3A5E01          mov.l   #15Eh, r3
  FFF67796  39CDFF            bsr.w   sub_FFF67763  ; XREF OUT: 0xFFF67763:sub_FFF67763
  FFF67799  FB4A5D01          mov.l   #15Dh, r4
  FFF6779D  4314              sub     r1, r4
  FFF6779F  5F45              movu.w  r4, r5
  FFF677A1  FB32AAD3F8FF      mov.l   #unk_FFF8D3AA, r3  ; XREF OUT: 0xFFF8D3AA:unk_FFF8D3AA
  FFF677A7  6606              mov.l   #0, r6
  FFF677A9  0B                bra.s   loc_FFF677AC  ; XREF OUT: 0xFFF677AC:loc_FFF677AC
loc_FFF677AA:
  ; XREF IN: 0xFFF677B3(Code_Near_Jump)
  FFF677AA  6216              add     #1, r6
loc_FFF677AC:
  ; XREF IN: 0xFFF677A9(Code_Near_Jump)
  FFF677AC  5B66              movu.b  r6, r6
  FFF677AE  FED634            movu.w  [r6, r3], r4
  FFF677B1  4745              cmp     r4, r5
  FFF677B3  2AF7              bgt.b   loc_FFF677AA  ; XREF OUT: 0xFFF677AA:loc_FFF677AA
  FFF677B5  EF61              mov.l   r6, r1
  FFF677B7  3F6601            rtsd    #4, r6-r6
