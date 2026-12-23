; ============================================================================
; Function: sub_FFF38D31
; Address:  0xFFF38D31 - 0xFFF38D45 (size=20 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF2C9AD (sub_FFF2C9AD) [Code_Near_Call]
;   -> 0xFFF36EEE (sub_FFF36EEE) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF38D31:
  ; XREF IN: 0xFFF38D49(Data_Offset)
  FFF38D31  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF38D37  5C45              movu.w  [r4], r5
  FFF38D39  5B51              movu.b  r5, r1
  FFF38D3B  05723CFF          bsr.a   sub_FFF2C9AD  ; XREF OUT: 0xFFF2C9AD:sub_FFF2C9AD
  FFF38D3F  39AFE1            bsr.w   sub_FFF36EEE  ; XREF OUT: 0xFFF36EEE:sub_FFF36EEE
  FFF38D42  389CE6            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
