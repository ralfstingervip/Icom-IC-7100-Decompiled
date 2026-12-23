; ============================================================================
; Function: sub_FFF1FC03
; Address:  0xFFF1FC03 - 0xFFF1FC19 (size=22 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3BDDB (sub_FFF3BDDB) [Code_Near_Call]
;   -> 0xFFF2CA1E (sub_FFF2CA1E) [Code_Near_Call]
; ============================================================================

sub_FFF1FC03:
  ; XREF IN: 0xFFF1FBF0(Data_Offset)
  FFF1FC03  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1FC09  B959              movu.w  0Ah[r5], r1
  FFF1FC0B  05D0C101          bsr.a   sub_FFF3BDDB  ; XREF OUT: 0xFFF3BDDB:sub_FFF3BDDB
  FFF1FC0F  6101              cmp     #0, r1
  FFF1FC11  15                beq.s   loc_FFF1FC16  ; XREF OUT: 0xFFF1FC16:loc_FFF1FC16
  FFF1FC12  050CCE00          bsr.a   sub_FFF2CA1E  ; XREF OUT: 0xFFF2CA1E:sub_FFF2CA1E
loc_FFF1FC16:
  ; XREF IN: 0xFFF1FC11(Code_Near_Jump)
  FFF1FC16  6601              mov.l   #0, r1
  FFF1FC18  02                rts
