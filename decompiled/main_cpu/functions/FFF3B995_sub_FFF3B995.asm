; ============================================================================
; Function: sub_FFF3B995
; Address:  0xFFF3B995 - 0xFFF3B9AE (size=25 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF2B87B (sub_FFF2B87B) [Code_Near_Call]
;   -> 0xFFF509DE (sub_FFF509DE) [Code_Near_Call]
;   -> 0xFFF3B0D7 (sub_FFF3B0D7) [Code_Near_Jump]
; ============================================================================

sub_FFF3B995:
  ; XREF IN: 0xFFF86CD0(Data_Offset)
  FFF3B995  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B99B  5845              movu.b  [r4], r5
  FFF3B99D  6105              cmp     #0, r5
  FFF3B99F  210C              bne.b   loc_FFF3B9AB  ; XREF OUT: 0xFFF3B9AB:loc_FFF3B9AB
  FFF3B9A1  6601              mov.l   #0, r1
  FFF3B9A3  05D8FEFE          bsr.a   sub_FFF2B87B  ; XREF OUT: 0xFFF2B87B:sub_FFF2B87B
  FFF3B9A7  05375001          bsr.a   sub_FFF509DE  ; XREF OUT: 0xFFF509DE:sub_FFF509DE
loc_FFF3B9AB:
  ; XREF IN: 0xFFF3B99F(Code_Near_Jump)
  FFF3B9AB  382CF7            bra.w   sub_FFF3B0D7  ; XREF OUT: 0xFFF3B0D7:sub_FFF3B0D7
