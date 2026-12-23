; ============================================================================
; Function: sub_FFF3BA6A
; Address:  0xFFF3BA6A - 0xFFF3BA87 (size=29 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2B87B (sub_FFF2B87B) [Code_Near_Call]
;   -> 0xFFF3B0D7 (sub_FFF3B0D7) [Code_Near_Jump]
; ============================================================================

sub_FFF3BA6A:
  ; XREF IN: 0xFFF86760(Data_Offset)
  FFF3BA6A  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3BA70  5845              movu.b  [r4], r5
  FFF3BA72  6105              cmp     #0, r5
  FFF3BA74  2110              bne.b   loc_FFF3BA84  ; XREF OUT: 0xFFF3BA84:loc_FFF3BA84
  FFF3BA76  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF3BA7C  5A41F209          movu.b  9F2h[r4], r1
  FFF3BA80  05FBFDFE          bsr.a   sub_FFF2B87B  ; XREF OUT: 0xFFF2B87B:sub_FFF2B87B
loc_FFF3BA84:
  ; XREF IN: 0xFFF3BA74(Code_Near_Jump)
  FFF3BA84  3853F6            bra.w   sub_FFF3B0D7  ; XREF OUT: 0xFFF3B0D7:sub_FFF3B0D7
