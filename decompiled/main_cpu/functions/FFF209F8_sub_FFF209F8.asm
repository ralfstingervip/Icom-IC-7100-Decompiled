; ============================================================================
; Function: sub_FFF209F8
; Address:  0xFFF209F8 - 0xFFF20A0A (size=18 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF209F8:
  ; XREF IN: 0xFFF209C5(Data_Offset)
  FFF209F8  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF209FE  B94D              movu.w  0Ah[r4], r5
  FFF20A00  6135              cmp     #3, r5
  FFF20A02  1D                bne.s   loc_FFF20A07  ; XREF OUT: 0xFFF20A07:loc_FFF20A07
  FFF20A03  056CB501          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF20A07:
  ; XREF IN: 0xFFF20A02(Code_Near_Jump)
  FFF20A07  6601              mov.l   #0, r1
  FFF20A09  02                rts
