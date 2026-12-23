; ============================================================================
; Function: sub_FFF21A61
; Address:  0xFFF21A61 - 0xFFF21A70 (size=15 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF21A70 (sub_FFF21A70) [Code_Near_Call]
; ============================================================================

sub_FFF21A61:
  ; XREF IN: 0xFFF7F354(Data_Offset)
  FFF21A61  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF21A67  F456              btst    #6, [r5].b
  FFF21A69  1C                bne.s   loc_FFF21A6D  ; XREF OUT: 0xFFF21A6D:loc_FFF21A6D
  FFF21A6A  390600            bsr.w   sub_FFF21A70  ; XREF OUT: 0xFFF21A70:sub_FFF21A70
loc_FFF21A6D:
  ; XREF IN: 0xFFF21A69(Code_Near_Jump)
  FFF21A6D  6601              mov.l   #0, r1
  FFF21A6F  02                rts
