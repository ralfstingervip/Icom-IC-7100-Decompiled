; ============================================================================
; Function: sub_FFF0AFFB
; Address:  0xFFF0AFFB - 0xFFF0B028 (size=45 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF36708 (sub_FFF36708) [Code_Near_Call]
; ============================================================================

sub_FFF0AFFB:
  ; XREF IN: 0xFFF7D978(Data_Offset)
  FFF0AFFB  7EA6              push.l  r6
  FFF0AFFD  EF16              mov.l   r1, r6
  FFF0AFFF  6040              sub     #4, sp
  FFF0B001  FB5200D60000      mov.l   #byte_D600, r5  ; XREF OUT: 0x0000D600:byte_D600
  FFF0B007  C050              mov.b   [r5], 4+var_4[sp]
  FFF0B009  FB52E9D50000      mov.l   #byte_D5E9, r5  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF0B00F  5851              movu.b  [r5], r1
  FFF0B011  05F7B602          bsr.a   sub_FFF36708  ; XREF OUT: 0xFFF36708:sub_FFF36708
  FFF0B015  6240              add     #4, sp
  FFF0B017  FB329181F9FF      mov.l   #unk_FFF98191, r3  ; XREF OUT: 0xFFF98191:unk_FFF98191
  FFF0B01D  FEC135            movu.b  [r1, r3], r5
  FFF0B020  716101            add     #1, r6, r1
  FFF0B023  C365              mov.b   r5, [r6]
  FFF0B025  3F6601            rtsd    #4, r6-r6
