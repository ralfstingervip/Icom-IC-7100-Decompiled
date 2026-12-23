; ============================================================================
; Function: sub_FFF3B325
; Address:  0xFFF3B325 - 0xFFF3B345 (size=32 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF2B87B (sub_FFF2B87B) [Code_Near_Call]
;   -> 0xFFF5575A (sub_FFF5575A) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B325:
  ; XREF IN: 0xFFF86A78(Data_Offset)
  FFF3B325  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B32B  5845              movu.b  [r4], r5
  FFF3B32D  6105              cmp     #0, r5
  FFF3B32F  210C              bne.b   loc_FFF3B33B  ; XREF OUT: 0xFFF3B33B:loc_FFF3B33B
  FFF3B331  6601              mov.l   #0, r1
  FFF3B333  054805FF          bsr.a   sub_FFF2B87B  ; XREF OUT: 0xFFF2B87B:sub_FFF2B87B
  FFF3B337  0523A401          bsr.a   sub_FFF5575A  ; XREF OUT: 0xFFF5575A:sub_FFF5575A
loc_FFF3B33B:
  ; XREF IN: 0xFFF3B32F(Code_Near_Jump)
  FFF3B33B  6601              mov.l   #0, r1
  FFF3B33D  057005FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B341  04A440FD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
