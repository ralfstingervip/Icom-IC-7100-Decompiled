; ============================================================================
; Function: sub_FFF09C73
; Address:  0xFFF09C73 - 0xFFF09C87 (size=20 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1CF2E (sub_FFF1CF2E) [Code_Near_Call]
; ============================================================================

sub_FFF09C73:
  ; XREF IN: 0xFFF7DBB4(Data_Offset)
  FFF09C73  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF09C79  B1C5              movu.b  6[r4], r5
  FFF09C7B  6621              mov.l   #2, r1
  FFF09C7D  6105              cmp     #0, r5
  FFF09C7F  1F                bne.s   loc_FFF09C86  ; XREF OUT: 0xFFF09C86:loc_FFF09C86
  FFF09C80  05AE3201          bsr.a   sub_FFF1CF2E  ; XREF OUT: 0xFFF1CF2E:sub_FFF1CF2E
  FFF09C84  6601              mov.l   #0, r1
loc_FFF09C86:
  ; XREF IN: 0xFFF09C7F(Code_Near_Jump)
  FFF09C86  02                rts
