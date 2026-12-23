; ============================================================================
; Function: sub_FFF20046
; Address:  0xFFF20046 - 0xFFF20066 (size=32 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF4B45C (sub_FFF4B45C) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF4B3A5 (sub_FFF4B3A5) [Code_Near_Call]
; ============================================================================

sub_FFF20046:
  ; XREF IN: 0xFFF20025(Data_Offset)
  FFF20046  0516B402          bsr.a   sub_FFF4B45C  ; XREF OUT: 0xFFF4B45C:sub_FFF4B45C
  FFF2004A  FB421AD60000      mov.l   #byte_D61A, r4  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF20050  6011              sub     #1, r1
  FFF20052  454102            cmp     2[r4], r1
  FFF20055  1E                bne.s   loc_FFF2005B  ; XREF OUT: 0xFFF2005B:loc_FFF2005B
  FFF20056  0519BF01          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF2005A  09                bra.s   loc_FFF20063  ; XREF OUT: 0xFFF20063:loc_FFF20063
loc_FFF2005B:
  ; XREF IN: 0xFFF20055(Code_Near_Jump)
  FFF2005B  6602              mov.l   #0, r2
  FFF2005D  6611              mov.l   #1, r1
  FFF2005F  0546B302          bsr.a   sub_FFF4B3A5  ; XREF OUT: 0xFFF4B3A5:sub_FFF4B3A5
loc_FFF20063:
  ; XREF IN: 0xFFF2005A(Code_Near_Jump)
  FFF20063  6601              mov.l   #0, r1
  FFF20065  02                rts
