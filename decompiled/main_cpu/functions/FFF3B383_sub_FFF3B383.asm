; ============================================================================
; Function: sub_FFF3B383
; Address:  0xFFF3B383 - 0xFFF3B395 (size=18 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF55657 (sub_FFF55657) [Code_Near_Call]
;   -> 0xFFF3B2DB (sub_FFF3B2CC) [Code_Near_Jump]
; ============================================================================

sub_FFF3B383:
  ; XREF IN: 0xFFF86AA8(Data_Offset)
  FFF3B383  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B389  5845              movu.b  [r4], r5
  FFF3B38B  6105              cmp     #0, r5
  FFF3B38D  1D                bne.s   loc_FFF3B392  ; XREF OUT: 0xFFF3B392:loc_FFF3B392
  FFF3B38E  05C9A201          bsr.a   sub_FFF55657  ; XREF OUT: 0xFFF55657:sub_FFF55657
loc_FFF3B392:
  ; XREF IN: 0xFFF3B38D(Code_Near_Jump)
  FFF3B392  3849FF            bra.w   loc_FFF3B2DB  ; XREF OUT: 0xFFF3B2DB:loc_FFF3B2DB
