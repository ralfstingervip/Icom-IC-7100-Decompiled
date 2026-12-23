; ============================================================================
; Function: sub_FFF3CA04
; Address:  0xFFF3CA04 - 0xFFF3CA36 (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3CC61 (sub_FFF3CC6D) [Code_Near_Call]
; ============================================================================

sub_FFF3CA04:
  ; XREF IN: 0xFFF3CC61(Code_Near_Call)
  FFF3CA04  5B11              movu.b  r1, r1
  FFF3CA06  FB42E7C20000      mov.l   #byte_C2E7, r4  ; XREF OUT: 0x0000C2E7:byte_C2E7
  FFF3CA0C  FEC145            movu.b  [r1, r4], r5
  FFF3CA0F  6105              cmp     #0, r5
  FFF3CA11  2110              bne.b   loc_FFF3CA21  ; XREF OUT: 0xFFF3CA21:loc_FFF3CA21
  FFF3CA13  FB42EEC20000      mov.l   #byte_C2EE, r4  ; XREF OUT: 0x0000C2EE:byte_C2EE
  FFF3CA19  FEC145            movu.b  [r1, r4], r5
  FFF3CA1C  755519            cmp     #19h, r5
  FFF3CA1F  2016              beq.b   loc_FFF3CA35  ; XREF OUT: 0xFFF3CA35:loc_FFF3CA35
loc_FFF3CA21:
  ; XREF IN: 0xFFF3CA11(Code_Near_Jump)
  FFF3CA21  FB52F5C20000      mov.l   #byte_C2F5, r5  ; XREF OUT: 0x0000C2F5:byte_C2F5
  FFF3CA27  6654              mov.l   #5, r4
  FFF3CA29  FE0154            mov.b   r4, [r1, r5]
  FFF3CA2C  FB52FAC20000      mov.l   #byte_C2FA, r5  ; XREF OUT: 0x0000C2FA:byte_C2FA
  FFF3CA32  FE0154            mov.b   r4, [r1, r5]
loc_FFF3CA35:
  ; XREF IN: 0xFFF3CA1F(Code_Near_Jump)
  FFF3CA35  02                rts
