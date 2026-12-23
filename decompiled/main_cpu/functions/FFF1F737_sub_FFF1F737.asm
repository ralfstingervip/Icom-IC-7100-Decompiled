; ============================================================================
; Function: sub_FFF1F737
; Address:  0xFFF1F737 - 0xFFF1F761 (size=42 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF22226 (sub_FFF22226) [Code_Near_Call]
;   -> 0xFFF2A711 (sub_FFF2A711) [Code_Near_Call]
;   -> 0xFFF3F175 (sub_FFF3F175) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF1F737:
  ; XREF IN: 0xFFF1F6F2(Data_Offset)
  FFF1F737  7EA6              push.l  r6
  FFF1F739  39ED2A            bsr.w   sub_FFF22226  ; XREF OUT: 0xFFF22226:sub_FFF22226
  FFF1F73C  6602              mov.l   #0, r2
  FFF1F73E  05D3AF00          bsr.a   sub_FFF2A711  ; XREF OUT: 0xFFF2A711:sub_FFF2A711
  FFF1F742  6626              mov.l   #2, r6
  FFF1F744  6101              cmp     #0, r1
  FFF1F746  2112              bne.b   loc_FFF1F758  ; XREF OUT: 0xFFF1F758:loc_FFF1F758
  FFF1F748  FB5254080000      mov.l   #byte_854, r5  ; XREF OUT: 0x00000854:byte_854
  FFF1F74E  B5D2              movu.b  16h[r5], r2
  FFF1F750  B5D9              movu.b  17h[r5], r1
  FFF1F752  6636              mov.l   #3, r6
  FFF1F754  0521FA01          bsr.a   sub_FFF3F175  ; XREF OUT: 0xFFF3F175:sub_FFF3F175
loc_FFF1F758:
  ; XREF IN: 0xFFF1F746(Code_Near_Jump)
  FFF1F758  0517C801          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF1F75C  EF61              mov.l   r6, r1
  FFF1F75E  3F6601            rtsd    #4, r6-r6
